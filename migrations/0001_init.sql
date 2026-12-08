PRAGMA foreign_keys = ON;
CREATE TABLE tournaments (id TEXT PRIMARY KEY, name TEXT NOT NULL, description TEXT NOT NULL DEFAULT '', status TEXT NOT NULL DEFAULT 'lobby', created_at TEXT NOT NULL, organizer_hash TEXT NOT NULL, settings TEXT NOT NULL, state_json TEXT NOT NULL);
CREATE TABLE candidates (id TEXT PRIMARY KEY, tournament_id TEXT NOT NULL REFERENCES tournaments(id) ON DELETE CASCADE, name TEXT NOT NULL, image_url TEXT NOT NULL DEFAULT '', seed INTEGER NOT NULL);
CREATE TABLE participants (id TEXT PRIMARY KEY, tournament_id TEXT NOT NULL REFERENCES tournaments(id) ON DELETE CASCADE, name TEXT NOT NULL, session_hash TEXT NOT NULL, joined_at TEXT NOT NULL, UNIQUE(tournament_id, name));
CREATE TABLE matches (id TEXT PRIMARY KEY, tournament_id TEXT NOT NULL REFERENCES tournaments(id) ON DELETE CASCADE, bracket_type TEXT NOT NULL, round INTEGER NOT NULL, match_number INTEGER NOT NULL, candidate1_id TEXT, candidate2_id TEXT, winner_id TEXT, loser_id TEXT, status TEXT NOT NULL, data TEXT NOT NULL);
CREATE TABLE votes (id TEXT PRIMARY KEY, match_id TEXT NOT NULL REFERENCES matches(id) ON DELETE CASCADE, participant_id TEXT NOT NULL REFERENCES participants(id) ON DELETE CASCADE, candidate_id TEXT NOT NULL, created_at TEXT NOT NULL, UNIQUE(match_id, participant_id));
CREATE INDEX votes_match ON votes(match_id);
CREATE INDEX participants_tournament ON participants(tournament_id);
