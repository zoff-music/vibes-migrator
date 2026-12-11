ALTER TABLE changelog_reactions
    DROP CONSTRAINT changelog_reactions_emoji_check,
    ADD CONSTRAINT changelog_reactions_emoji_check CHECK (octet_length(emoji) BETWEEN 1 AND 128);
