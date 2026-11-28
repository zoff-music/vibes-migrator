CREATE INDEX CONCURRENTLY rooms_assigned_hosts ON rooms (id)
WHERE mode = 'host' AND host_id <> '';
