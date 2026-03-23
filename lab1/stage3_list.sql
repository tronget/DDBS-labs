\echo '=== Табличные пространства кластера ==='
SELECT
    spc.spcname                                     AS tablespace,
    pg_catalog.pg_get_userbyid(spc.spcowner)        AS owner,
    pg_catalog.pg_tablespace_location(spc.oid)      AS location
FROM pg_catalog.pg_tablespace spc
ORDER BY spc.spcname;

\echo '=== База: darkbluemath — объекты по tablespace ==='

SELECT
    COALESCE(t.spcname, 'pg_default (inherited)')   AS tablespace,
    n.nspname                                       AS schema,
    c.relname                                       AS object_name,
    CASE c.relkind
        WHEN 'r' THEN 'таблица'
        WHEN 'i' THEN 'индекс'
        WHEN 'p' THEN 'партиционированная таблица'
        WHEN 'S' THEN 'последовательность'
    END                                             AS type
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
LEFT JOIN pg_tablespace t ON t.oid = c.reltablespace
WHERE n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
  AND c.relkind IN ('r', 'i', 'p', 'S')
ORDER BY t.spcname NULLS LAST, c.relname;
