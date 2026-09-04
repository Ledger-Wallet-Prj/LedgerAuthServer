CREATE EXTENSION IF NOT EXISTS pg_cron;

-- This runs every day at 03:00 PostgreSQL server time.
SELECT cron.schedule(
    'outbox-events-cleanup',
    '0 3 * * *',
    $$
        DELETE FROM public.outbox_events
        WHERE timestamp < NOW() - INTERVAL '7 days';
    $$
);