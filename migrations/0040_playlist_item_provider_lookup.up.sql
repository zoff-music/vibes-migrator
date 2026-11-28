CREATE INDEX CONCURRENTLY idx_playlist_items_provider_lookup
ON playlist_items (source_type, source_id);
