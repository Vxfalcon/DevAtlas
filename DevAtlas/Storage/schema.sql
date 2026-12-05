CREATE TABLE IF NOT EXISTS article (
    row_id INTEGER PRIMARY KEY,
    id TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    category TEXT NOT NULL,
    summary TEXT NOT NULL,
    keywords TEXT NOT NULL,
    search_text TEXT NOT NULL,
    document_json TEXT NOT NULL CHECK (json_valid(document_json))
);
CREATE TABLE IF NOT EXISTS bookmark (
    article_id TEXT PRIMARY KEY,
    saved_at TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS installed_update (article_id TEXT PRIMARY KEY);
CREATE TABLE IF NOT EXISTS progress (
    article_id TEXT PRIMARY KEY,
    state TEXT NOT NULL CHECK (state IN ('Introduced','Practised with assistance','Completed independently','Needs revision','Demonstrated proficiency')),
    updated_at TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS personal_item (
    id TEXT PRIMARY KEY,
    kind TEXT NOT NULL CHECK (kind IN ('Note','Snippet','Article','Collection')),
    title TEXT NOT NULL,
    body TEXT NOT NULL,
    tags TEXT NOT NULL,
    reference_id TEXT,
    updated_at TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS activity (
    kind TEXT NOT NULL CHECK (kind IN ('view','search')),
    value TEXT NOT NULL,
    visits INTEGER NOT NULL,
    updated_at TEXT NOT NULL,
    PRIMARY KEY (kind,value)
);
CREATE TABLE IF NOT EXISTS workspace_value (
    name TEXT PRIMARY KEY,
    value TEXT NOT NULL
);
CREATE VIRTUAL TABLE IF NOT EXISTS article_search USING fts5(title, keywords, summary, search_text,
    content='article', content_rowid='row_id', tokenize='unicode61', prefix='3 4');

CREATE TRIGGER IF NOT EXISTS article_insert AFTER INSERT ON article BEGIN
    INSERT INTO article_search(rowid, title, keywords, summary, search_text)
    VALUES (new.row_id, new.title, new.keywords, new.summary, new.search_text);
END;
CREATE TRIGGER IF NOT EXISTS article_delete AFTER DELETE ON article BEGIN
    INSERT INTO article_search(article_search, rowid, title, keywords, summary, search_text)
    VALUES ('delete', old.row_id, old.title, old.keywords, old.summary, old.search_text);
END;
CREATE TRIGGER IF NOT EXISTS article_update AFTER UPDATE ON article BEGIN
    INSERT INTO article_search(article_search, rowid, title, keywords, summary, search_text)
    VALUES ('delete', old.row_id, old.title, old.keywords, old.summary, old.search_text);
    INSERT INTO article_search(rowid, title, keywords, summary, search_text)
    VALUES (new.row_id, new.title, new.keywords, new.summary, new.search_text);
END;
PRAGMA user_version = 1;

