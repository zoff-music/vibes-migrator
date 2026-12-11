CREATE TABLE changelog_reactions (
    platform text NOT NULL CHECK (platform IN ('desktop', 'mobile')),
    version varchar(32) NOT NULL CHECK (version ~ '^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$'),
    user_id uuid NOT NULL,
    emoji text NOT NULL CHECK (emoji IN ('👏', '💜', '🪩', '🫠')),
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (platform, version, user_id)
);
