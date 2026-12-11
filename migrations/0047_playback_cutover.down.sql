CREATE OR REPLACE FUNCTION set_playback_review_at() RETURNS TRIGGER LANGUAGE plpgsql AS $$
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

UPDATE playback_state
SET review_at = review_at - INTERVAL '400 milliseconds'
WHERE is_playing AND review_at IS NOT NULL;
