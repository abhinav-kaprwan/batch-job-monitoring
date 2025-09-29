CREATE table if not exists batch_jobs(
    job_id  SERIAL  PRIMARY KEY,
    job_name    VARCHAR(100)    NOT NULL, 
    status VARCHAR(20) NOT NULL,
    runtime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    error_message TEXT
);

CREATE INDEX IF NOT EXISTS idx_batchjobs_runtime ON batch_jobs (runtime);