-- Apply before deploying the backend that prepares measurement queries.
-- A row is a cumulative page view. Neither identifier refers to an account.
CREATE TABLE measurements (
    view_id UUID PRIMARY KEY,
    visit_id UUID NOT NULL,
    received_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    entry TEXT NOT NULL,
    page TEXT NOT NULL,
    source TEXT NOT NULL,
    device TEXT NOT NULL,
    variant TEXT NOT NULL,
    active_ms INTEGER NOT NULL CHECK (active_ms BETWEEN 0 AND 1800000),
    depth SMALLINT NOT NULL CHECK (depth BETWEEN 0 AND 100),
    present INTEGER NOT NULL CHECK (present BETWEEN 0 AND 8191),
    seen INTEGER NOT NULL CHECK ((seen & present) = seen),
    clicked INTEGER NOT NULL CHECK ((clicked & seen) = clicked),
    clicks INTEGER NOT NULL CHECK (clicks BETWEEN 0 AND 10000),
    submitted BOOLEAN NOT NULL,
    created BOOLEAN NOT NULL CHECK (NOT created OR submitted)
);

CREATE INDEX measurements_received_at_idx ON measurements (received_at);
CREATE INDEX measurements_visit_id_idx ON measurements (visit_id);
