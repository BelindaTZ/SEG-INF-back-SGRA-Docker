SELECT extname, extversion, nspname, pg_get_userbyid(extowner)
FROM pg_extension JOIN pg_namespace ON pg_namespace.oid = extnamespace
ORDER BY extname;

SELECT current_setting('TimeZone'), pg_get_userbyid(datdba),
       pg_encoding_to_char(encoding), datlocprovider, datcollate, datctype
FROM pg_database
WHERE datname = current_database();
