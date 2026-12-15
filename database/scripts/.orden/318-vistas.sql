-- vistas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 1sOT7CjZ2H8JVNsES4mabEFQrEsE0Fwn9pZmPsnkgQr7KCMslTiwOmJWaLesSil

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
-- Name: vw_catalogo_asignaturas_activas; Type: VIEW; Schema: academico; Owner: sgra_backup
--

CREATE VIEW academico.vw_catalogo_asignaturas_activas AS
 SELECT a.idasignatura,
    a.asignatura AS nombre_asignatura,
    a.semestre,
    c.idcarrera,
    c.nombrecarrera
   FROM ((academico.tbasignaturas a
     JOIN academico.tbasignaturacarreras ac ON ((a.idasignatura = ac.idasignatura)))
     JOIN academico.tbcarreras c ON ((ac.idcarrera = c.idcarrera)))
  WHERE ((a.estado = true) AND (c.estado = true));


ALTER VIEW academico.vw_catalogo_asignaturas_activas OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 1sOT7CjZ2H8JVNsES4mabEFQrEsE0Fwn9pZmPsnkgQr7KCMslTiwOmJWaLesSil

