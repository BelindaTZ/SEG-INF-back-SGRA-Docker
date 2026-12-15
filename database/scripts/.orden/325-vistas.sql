-- vistas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict f6re7bCn28i4VhScE9okhhk6JJJbEcCzR6T0VWo8ubHdIv5Mem2cWb6BxEvgTMf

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
-- Name: vw_materias_matriculadas_activas; Type: VIEW; Schema: academico; Owner: sgra_backup
--

CREATE VIEW academico.vw_materias_matriculadas_activas AS
 SELECT u.identificador AS cedula,
    u.nombres,
    u.apellidos,
    a.idasignatura,
    a.asignatura AS materia,
    a.semestre AS nivel,
    p.paralelo
   FROM (((((academico.tbdetallematricula dm
     JOIN academico.tbmatriculas m ON ((dm.idmatricula = m.idmatricula)))
     JOIN academico.tbestudiantes e ON ((m.idestudiante = e.idestudiante)))
     JOIN general.tbusuarios u ON ((e.idusuario = u.idusuario)))
     JOIN academico.tbasignaturas a ON ((dm.idasignatura = a.idasignatura)))
     JOIN academico.tbparalelos p ON ((dm.idparalelo = p.idparalelo)))
  WHERE ((dm.estado = true) AND (m.estado = true) AND (m.idperiodo = academico.fn_sl_id_periodo_activo()));


ALTER VIEW academico.vw_materias_matriculadas_activas OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict f6re7bCn28i4VhScE9okhhk6JJJbEcCzR6T0VWo8ubHdIv5Mem2cWb6BxEvgTMf

