-- stocks role bootstrap
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'stocks') THEN
    CREATE ROLE stocks LOGIN;
  END IF;
END
$$;

ALTER ROLE stocks WITH REPLICATION;
