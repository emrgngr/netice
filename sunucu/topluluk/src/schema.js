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
CREATE TABLE IF NOT EXISTS votes (cid INTEGER NOT NULL, device TEXT NOT NULL, kind TEXT NOT NULL, PRIMARY KEY (cid, device, kind));
CREATE TABLE IF NOT EXISTS hits (key TEXT PRIMARY KEY, n INTEGER NOT NULL);
`;
