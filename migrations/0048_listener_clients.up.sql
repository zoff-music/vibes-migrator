ALTER TABLE room_users
    ADD COLUMN listener_client text NOT NULL DEFAULT 'unknown'
        CHECK (listener_client IN ('unknown', 'web', 'mobile', 'desktop', 'tv', 'embed', 'cast', 'mcp', 'okhttp')),
    ADD COLUMN listener_device text NOT NULL DEFAULT 'unknown'
        CHECK (listener_device IN ('unknown', 'ios', 'android', 'android-tv', 'tizen', 'macos', 'windows', 'linux', 'chromeos'));
