CREATE TABLE IF NOT EXISTS crm_customers (
    customer_id   bigserial PRIMARY KEY,
    full_name     text NOT NULL,
    email         text NOT NULL,
    prosthesis_id bigint NOT NULL
);

CREATE TABLE IF NOT EXISTS telemetry_events (
    event_id      bigserial PRIMARY KEY,
    prosthesis_id bigint NOT NULL,
    event_ts      timestamp NOT NULL,
    duration_sec  integer NOT NULL,
    error_flag    boolean NOT NULL DEFAULT false
);

INSERT INTO crm_customers (full_name, email, prosthesis_id) VALUES
('User One', 'user1@example.com', 101),
('User Two', 'user2@example.com', 102);

INSERT INTO telemetry_events (prosthesis_id, event_ts, duration_sec, error_flag) VALUES
(101, now() - interval '1 day', 600, false),
(101, now() - interval '1 day', 900, true),
(102, now() - interval '1 day', 300, false);
