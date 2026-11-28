DROP TRIGGER count_playlist_item_truncation ON playlist_items;
DROP FUNCTION clear_playlist_item_counts();
DROP TRIGGER count_playlist_item_moves ON playlist_items;
DROP FUNCTION count_moved_playlist_item();
DROP TRIGGER count_playlist_item_deletes ON playlist_items;
DROP FUNCTION count_deleted_playlist_items();
DROP TRIGGER count_playlist_item_inserts ON playlist_items;
DROP FUNCTION count_inserted_playlist_items();
DROP TABLE room_playlist_item_counts;
