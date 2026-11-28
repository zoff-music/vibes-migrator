-- Hold writers across the backfill and trigger installation so each change is counted once.
LOCK TABLE playlist_items IN SHARE ROW EXCLUSIVE MODE;

CREATE TABLE room_playlist_item_counts (
    room_id TEXT NOT NULL,
    source_type TEXT NOT NULL,
    item_count BIGINT NOT NULL CHECK (item_count >= 0),
    PRIMARY KEY (room_id, source_type)
);

INSERT INTO room_playlist_item_counts (room_id, source_type, item_count)
SELECT room_id, source_type, COUNT(*) FROM playlist_items GROUP BY room_id, source_type;

CREATE FUNCTION count_inserted_playlist_items() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO room_playlist_item_counts (room_id, source_type, item_count)
    SELECT room_id, source_type, COUNT(*) FROM inserted_items
    GROUP BY room_id, source_type ORDER BY room_id, source_type
    ON CONFLICT (room_id, source_type) DO UPDATE
    SET item_count = room_playlist_item_counts.item_count + EXCLUDED.item_count;
    RETURN NULL;
END;
$$;

CREATE TRIGGER count_playlist_item_inserts AFTER INSERT ON playlist_items
REFERENCING NEW TABLE AS inserted_items FOR EACH STATEMENT
EXECUTE FUNCTION count_inserted_playlist_items();

CREATE FUNCTION count_deleted_playlist_items() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    UPDATE room_playlist_item_counts a SET item_count = a.item_count - b.item_count
    FROM (SELECT room_id, source_type, COUNT(*) AS item_count FROM deleted_items
          GROUP BY room_id, source_type) b
    WHERE a.room_id = b.room_id AND a.source_type = b.source_type;

    DELETE FROM room_playlist_item_counts a USING deleted_items b
    WHERE a.room_id = b.room_id AND a.source_type = b.source_type AND a.item_count = 0;
    RETURN NULL;
END;
$$;

CREATE TRIGGER count_playlist_item_deletes AFTER DELETE ON playlist_items
REFERENCING OLD TABLE AS deleted_items FOR EACH STATEMENT
EXECUTE FUNCTION count_deleted_playlist_items();

CREATE FUNCTION count_moved_playlist_item() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    UPDATE room_playlist_item_counts SET item_count = item_count - 1
    WHERE room_id = OLD.room_id AND source_type = OLD.source_type;
    DELETE FROM room_playlist_item_counts WHERE room_id = OLD.room_id
    AND source_type = OLD.source_type AND item_count = 0;

    INSERT INTO room_playlist_item_counts (room_id, source_type, item_count)
    VALUES (NEW.room_id, NEW.source_type, 1)
    ON CONFLICT (room_id, source_type) DO UPDATE
    SET item_count = room_playlist_item_counts.item_count + 1;
    RETURN NULL;
END;
$$;

CREATE TRIGGER count_playlist_item_moves AFTER UPDATE OF room_id, source_type ON playlist_items
FOR EACH ROW WHEN ((OLD.room_id, OLD.source_type) IS DISTINCT FROM (NEW.room_id, NEW.source_type))
EXECUTE FUNCTION count_moved_playlist_item();

CREATE FUNCTION clear_playlist_item_counts() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    TRUNCATE room_playlist_item_counts;
    RETURN NULL;
END;
$$;

CREATE TRIGGER count_playlist_item_truncation AFTER TRUNCATE ON playlist_items
FOR EACH STATEMENT EXECUTE FUNCTION clear_playlist_item_counts();
