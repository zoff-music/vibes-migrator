DROP TRIGGER playback_review_on_delete ON playlist_items;
DROP FUNCTION invalidate_deleted_playback_reviews();
DROP TRIGGER playback_review_on_duration ON playlist_items;
DROP FUNCTION invalidate_playback_review_duration();
DROP TRIGGER playback_review_on_state ON playback_state;
DROP FUNCTION set_playback_review_at();
ALTER TABLE playback_state DROP COLUMN review_at;
