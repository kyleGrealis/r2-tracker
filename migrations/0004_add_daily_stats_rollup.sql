CREATE TABLE IF NOT EXISTS daily_stats (
  project TEXT NOT NULL,
  day TEXT NOT NULL,
  count INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (project, day)
);

INSERT OR REPLACE INTO daily_stats (project, day, count)
SELECT
  project,
  date(downloads_at) AS day,
  COUNT(*) AS count
FROM downloads
GROUP BY project, date(downloads_at);

