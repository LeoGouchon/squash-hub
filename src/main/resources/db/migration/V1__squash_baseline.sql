CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE players
(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    firstname VARCHAR(255),
    lastname VARCHAR(255)
);

CREATE TABLE users
(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) NOT NULL UNIQUE,
    identity_user_id UUID UNIQUE,
    role VARCHAR(32) NOT NULL DEFAULT 'USER',
    players_id UUID UNIQUE,
    CONSTRAINT fk_users_player FOREIGN KEY (players_id) REFERENCES players (id),
    CONSTRAINT chk_users_role CHECK (role IN ('USER', 'MODERATOR', 'ADMIN'))
);

CREATE TABLE teams
(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    shortname VARCHAR(15) NOT NULL,
    is_kicker BOOLEAN NOT NULL DEFAULT FALSE,
    is_squash BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE player_team
(
    player_id UUID NOT NULL REFERENCES players (id),
    team_id UUID NOT NULL REFERENCES teams (id),
    PRIMARY KEY (player_id, team_id)
);

CREATE TABLE squash_matches
(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    final_score_a INTEGER,
    final_score_b INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    player_a_id UUID REFERENCES players (id),
    player_b_id UUID REFERENCES players (id)
);

CREATE TABLE squash_points
(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    squash_match_id UUID NOT NULL REFERENCES squash_matches (id) ON DELETE CASCADE,
    point_order INTEGER NOT NULL,
    created_at TIMESTAMP,
    server VARCHAR(16) NOT NULL,
    service_side VARCHAR(16) NOT NULL,
    scorer VARCHAR(16) NOT NULL,
    score_a INTEGER NOT NULL,
    score_b INTEGER NOT NULL,
    CONSTRAINT uq_squash_points_match_order UNIQUE (squash_match_id, point_order)
);

CREATE INDEX idx_squash_points_match_id ON squash_points (squash_match_id);
