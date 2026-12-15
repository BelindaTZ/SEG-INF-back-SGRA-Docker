-- Las rutinas del SGRA cuyo propietario es sgra_backup usan pgcrypto en public.
-- En Azure este acceso se obtenía por la membresía administrada de Azure.
GRANT USAGE ON SCHEMA public TO sgra_backup;
