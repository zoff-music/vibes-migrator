CREATE TABLE room_restrictions (
    room_id text NOT NULL,
    user_id text NOT NULL,
    action text NOT NULL CHECK (action IN ('ban','timeout','unban')),
    expires_at timestamptz,
    redacted_at timestamptz NOT NULL,
    banned_at timestamptz,
    PRIMARY KEY (room_id, user_id),
    CHECK ((action = 'timeout') = (expires_at IS NOT NULL))
);

CREATE TABLE room_moderation_log (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    room_id text NOT NULL,
    actor_id text NOT NULL,
    user_id text NOT NULL,
    action text NOT NULL CHECK (action IN ('ban','timeout','unban')),
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE FUNCTION room_can_participate(target_room text, target_user text)
RETURNS boolean LANGUAGE sql STABLE AS $$
    SELECT NOT EXISTS (
        SELECT 1 FROM room_restrictions
        WHERE room_id = target_room AND user_id = target_user
          AND (action = 'ban' OR expires_at > statement_timestamp())
    )
$$;

CREATE FUNCTION require_room_participation(target_room text, target_user text)
RETURNS boolean LANGUAGE plpgsql AS $$
BEGIN
    IF NOT room_can_participate(target_room, target_user) THEN
        RAISE EXCEPTION 'Listener is restricted in this room' USING ERRCODE = 'V0001';
    END IF;
    RETURN true;
END;
$$;

CREATE FUNCTION enforce_room_host_eligibility()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF NEW.host_id <> '' AND NOT room_can_participate(NEW.id, NEW.host_id) THEN
        NEW.host_id := '';
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER room_host_eligibility BEFORE INSERT OR UPDATE OF host_id ON rooms
FOR EACH ROW EXECUTE FUNCTION enforce_room_host_eligibility();
