CREATE TABLE IF NOT EXISTS public.jobs (
  id SERIAL PRIMARY KEY,
  url TEXT UNIQUE NOT NULL,
  company TEXT,
  role TEXT,
  posted_date DATE NULL,
  portal TEXT,
  visa TEXT,
  applied BOOLEAN NULL DEFAULT FALSE,
  last_checked TIMESTAMP NULL,
  active BOOLEAN NULL DEFAULT TRUE,
  first_seen_at TIMESTAMP DEFAULT NOW() NULL,
  updated_at TIMESTAMP DEFAULT NOW() NULL
);

CREATE INDEX IF NOT EXISTS idx_jobs_posted_date ON public.jobs (posted_date);
CREATE INDEX IF NOT EXISTS idx_jobs_active ON public.jobs (active);