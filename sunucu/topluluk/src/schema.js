// Veritabanı şeması (Durable Object içindeki SQLite). Her açılışta güvenle yeniden çalışır.
export const SCHEMA = `
-- Netice Sınav topluluk sunucusu (Durable Object SQLite). Hesap yok: cihaz kimliği + takma ad.
CREATE TABLE IF NOT EXISTS weekly (week TEXT NOT NULL, exam TEXT NOT NULL, device TEXT NOT NULL, nick TEXT NOT NULL, xp INTEGER NOT NULL DEFAULT 0, tier INTEGER NOT NULL DEFAULT 0, grp INTEGER NOT NULL DEFAULT 0, updated INTEGER NOT NULL, PRIMARY KEY (week, exam, device));
CREATE INDEX IF NOT EXISTS weekly_grp ON weekly (week, exam, tier, grp);
CREATE TABLE IF NOT EXISTS mock (week TEXT NOT NULL, exam TEXT NOT NULL, device TEXT NOT NULL, nick TEXT NOT NULL, net REAL NOT NULL, total INTEGER NOT NULL, seconds INTEGER NOT NULL, created INTEGER NOT NULL, PRIMARY KEY (week, exam, device));
CREATE INDEX IF NOT EXISTS mock_net ON mock (week, exam, net);
CREATE TABLE IF NOT EXISTS room (room TEXT NOT NULL, device TEXT NOT NULL, nick TEXT NOT NULL, at INTEGER NOT NULL, until INTEGER NOT NULL, PRIMARY KEY (room, device));
CREATE INDEX IF NOT EXISTS room_at ON room (room, at);
CREATE TABLE IF NOT EXISTS groups (code TEXT PRIMARY KEY, name TEXT NOT NULL, exam TEXT NOT NULL, owner TEXT NOT NULL, task TEXT NOT NULL DEFAULT '', task_at INTEGER NOT NULL DEFAULT 0, created INTEGER NOT NULL);
CREATE TABLE IF NOT EXISTS members (code TEXT NOT NULL, device TEXT NOT NULL, nick TEXT NOT NULL, share INTEGER NOT NULL DEFAULT 1, stats TEXT NOT NULL DEFAULT '{}', xp INTEGER NOT NULL DEFAULT 0, week TEXT NOT NULL DEFAULT '', joined INTEGER NOT NULL, PRIMARY KEY (code, device));
CREATE INDEX IF NOT EXISTS members_device ON members (device);
CREATE TABLE IF NOT EXISTS comments (id INTEGER PRIMARY KEY AUTOINCREMENT, qid TEXT NOT NULL, device TEXT NOT NULL, nick TEXT NOT NULL, text TEXT NOT NULL, created INTEGER NOT NULL, likes INTEGER NOT NULL DEFAULT 0, reports INTEGER NOT NULL DEFAULT 0, hidden INTEGER NOT NULL DEFAULT 0);
CREATE INDEX IF NOT EXISTS comments_q ON comments (qid, hidden, likes);
CREATE INDEX IF NOT EXISTS comments_device ON comments (device, created);
CREATE TABLE IF NOT EXISTS votes (cid INTEGER NOT NULL, device TEXT NOT NULL, kind TEXT NOT NULL, PRIMARY KEY (cid, device, kind));
CREATE TABLE IF NOT EXISTS races (code TEXT PRIMARY KEY, kind TEXT NOT NULL, exam TEXT NOT NULL, bank TEXT NOT NULL DEFAULT '', grp TEXT NOT NULL DEFAULT '', title TEXT NOT NULL DEFAULT '', qids TEXT NOT NULL, secs INTEGER NOT NULL, owner TEXT NOT NULL, starts INTEGER NOT NULL DEFAULT 0, ends INTEGER NOT NULL, created INTEGER NOT NULL);
CREATE INDEX IF NOT EXISTS races_open ON races (kind, exam, bank, ends);
CREATE INDEX IF NOT EXISTS races_grp ON races (grp, created);
CREATE TABLE IF NOT EXISTS racers (code TEXT NOT NULL, device TEXT NOT NULL, nick TEXT NOT NULL, score INTEGER NOT NULL DEFAULT 0, correct INTEGER NOT NULL DEFAULT 0, done INTEGER NOT NULL DEFAULT 0, finished INTEGER NOT NULL DEFAULT 0, joined INTEGER NOT NULL, at INTEGER NOT NULL, PRIMARY KEY (code, device));
CREATE TABLE IF NOT EXISTS race_day (day TEXT NOT NULL, exam TEXT NOT NULL, device TEXT NOT NULL, nick TEXT NOT NULL, score INTEGER NOT NULL, correct INTEGER NOT NULL, total INTEGER NOT NULL, created INTEGER NOT NULL, PRIMARY KEY (day, exam, device));
CREATE INDEX IF NOT EXISTS race_day_score ON race_day (day, exam, score);
CREATE TABLE IF NOT EXISTS hits (key TEXT PRIMARY KEY, n INTEGER NOT NULL);
`;
