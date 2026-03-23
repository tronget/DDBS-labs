ALTER SYSTEM SET
 port = '9914';

ALTER SYSTEM SET
 max_connections = '100';
ALTER SYSTEM SET
 shared_buffers = '256MB';
ALTER SYSTEM SET
 temp_buffers = '8MB';
ALTER SYSTEM SET
 work_mem = '32MB';
ALTER SYSTEM SET
 effective_cache_size = '3GB';

ALTER SYSTEM SET
 checkpoint_timeout = '15min';
ALTER SYSTEM SET
 fsync = 'on';
ALTER SYSTEM SET
 commit_delay = '100';

ALTER SYSTEM SET
 logging_collector = 'on';
ALTER SYSTEM SET
 log_filename = 'postgresql-%Y-%m-%d.log';
ALTER SYSTEM SET
 log_min_messages = 'NOTICE';
ALTER SYSTEM SET
 log_disconnections = 'on';
ALTER SYSTEM SET
 log_duration = 'on';
ALTER SYSTEM SET
 log_destination = 'stderr';
ALTER SYSTEM SET
 listen_addresses = 'localhost';
