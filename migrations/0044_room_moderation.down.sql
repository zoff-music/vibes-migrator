DROP TRIGGER room_host_eligibility ON rooms;
DROP FUNCTION enforce_room_host_eligibility();
DROP FUNCTION require_room_participation(text,text);
DROP FUNCTION room_can_participate(text,text);
DROP TABLE room_moderation_log;
DROP TABLE room_restrictions;
