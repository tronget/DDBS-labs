CREATE TABLESPACE ts_drj25 LOCATION '/var/db/postgres5/drj25';
CREATE TABLESPACE ts_eud79 LOCATION '/var/db/postgres5/eud79';

CREATE DATABASE darkbluemath TEMPLATE template0;

CREATE ROLE dbuser WITH
    LOGIN
    PASSWORD 'dbuser_pass';

GRANT CONNECT ON DATABASE darkbluemath TO dbuser;

GRANT CREATE ON DATABASE darkbluemath TO dbuser;

GRANT CREATE ON TABLESPACE ts_drj25 TO dbuser;
GRANT CREATE ON TABLESPACE ts_eud79 TO dbuser;

\c darkbluemath
GRANT USAGE ON SCHEMA public TO dbuser;
GRANT CREATE ON SCHEMA public TO dbuser;
