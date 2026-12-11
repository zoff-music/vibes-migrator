-- Keep votes cast after the upgrade while restoring the old rule for future writes.
ALTER TABLE changelog_reactions
    DROP CONSTRAINT changelog_reactions_emoji_check,
    ADD CONSTRAINT changelog_reactions_emoji_check CHECK (emoji IN ('👏', '💜', '🪩', '🫠')) NOT VALID;
