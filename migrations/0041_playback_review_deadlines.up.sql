ALTER TABLE playback_state ADD COLUMN review_at TIMESTAMPTZ;

-- A locked or missing item leaves review_at NULL so the worker still checks
-- its live duration. A successful share lock serializes this calculation with
-- duration changes until the playback write commits.
CREATE FUNCTION set_playback_review_at() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    NEW.review_at := NULL;
    IF NEW.is_playing THEN
        SELECT NEW.updated_at::timestamptz
            + (a.duration::bigint * 1000 - 500 - NEW.position_ms) * INTERVAL '1 millisecond'
        INTO NEW.review_at
        FROM playlist_items a
        WHERE a.id = NEW.current_playlist_item_id
        FOR SHARE OF a SKIP LOCKED;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER playback_review_on_state
BEFORE INSERT OR UPDATE OF current_playlist_item_id, position_ms, is_playing, updated_at
ON playback_state FOR EACH ROW EXECUTE FUNCTION set_playback_review_at();

CREATE FUNCTION invalidate_playback_review_duration() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    UPDATE playback_state SET review_at = NULL
    WHERE current_playlist_item_id = OLD.id AND review_at IS NOT NULL;
    RETURN NULL;
END;
$$;

CREATE TRIGGER playback_review_on_duration
AFTER UPDATE OF duration ON playlist_items FOR EACH ROW
WHEN (OLD.duration IS DISTINCT FROM NEW.duration)
EXECUTE FUNCTION invalidate_playback_review_duration();

CREATE FUNCTION invalidate_deleted_playback_reviews() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    UPDATE playback_state a SET review_at = NULL
    FROM deleted_items b
    WHERE a.current_playlist_item_id = b.id AND a.review_at IS NOT NULL;
    RETURN NULL;
END;
$$;

CREATE TRIGGER playback_review_on_delete
AFTER DELETE ON playlist_items REFERENCING OLD TABLE AS deleted_items
FOR EACH STATEMENT EXECUTE FUNCTION invalidate_deleted_playback_reviews();

UPDATE playback_state a
SET review_at = a.updated_at::timestamptz
    + (b.duration::bigint * 1000 - 500 - a.position_ms) * INTERVAL '1 millisecond'
FROM playlist_items b
WHERE a.is_playing AND a.current_playlist_item_id = b.id;

CREATE INDEX playback_state_review_at
ON playback_state (COALESCE(review_at, '-infinity'::timestamptz)) WHERE is_playing;
