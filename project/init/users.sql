CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS users (
    id          SERIAL PRIMARY KEY,
    email       VARCHAR(255) NOT NULL UNIQUE,
    first_name  VARCHAR(255) NOT NULL,
    last_name   VARCHAR(255) NOT NULL,
    password    VARCHAR(60)  NOT NULL,
    user_active INTEGER      NOT NULL DEFAULT 0,
    created_at  TIMESTAMP    NOT NULL DEFAULT now(),
    updated_at  TIMESTAMP    NOT NULL DEFAULT now()
);

-- Demo account used by the "Test Auth" button. Remove it for anything real.
INSERT INTO users (email, first_name, last_name, password, user_active)
VALUES ('admin@example.com', 'Admin', 'User', crypt('verysecret', gen_salt('bf', 12)), 1)
ON CONFLICT (email) DO NOTHING;
