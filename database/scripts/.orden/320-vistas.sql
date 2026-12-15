-- vistas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict dDVHnl6YvAFE2vW0WSyXt3EwkzsoDFRAMpWh5IxzRom7eK6ohDAQRP5byvVibqs

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: vw_estructura_academica; Type: VIEW; Schema: academico; Owner: sgra_backup
--

CREATE VIEW academico.vw_estructura_academica AS
 SELECT c.idcarrera,
    c.nombrecarrera,
    a.idareaacademica,
    a.nombre AS nombre_area,
    a.abreviatura AS abreviatura_area,
    m.idmodalidad,
    m.modalidad
   FROM ((academico.tbcarreras c
     JOIN academico.tbareasacademicas a ON ((c.idareaacademica = a.idareaacademica)))
     JOIN academico.tbmodalidades m ON ((c.idmodalidad = m.idmodalidad)))
  WHERE ((c.estado = true) AND (a.estado = true) AND (m.estado = true));


ALTER VIEW academico.vw_estructura_academica OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict dDVHnl6YvAFE2vW0WSyXt3EwkzsoDFRAMpWh5IxzRom7eK6ohDAQRP5byvVibqs

