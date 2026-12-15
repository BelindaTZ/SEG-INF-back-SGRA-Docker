-- vistas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict tPBTHJCi01csVrC9kadSOC8oyGVMq8MumLybfDbm7GleH7zOTluqUCZWwXrWum7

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
-- Name: vw_resumen_carga_actual; Type: VIEW; Schema: academico; Owner: sgra_backup
--

CREATE VIEW academico.vw_resumen_carga_actual AS
 SELECT row_number() OVER (ORDER BY p.idperiodo DESC, c.nombrecarrera) AS id_vista,
    p.idperiodo,
    p.periodo,
    p.fechainicio,
    p.fechafin,
    c.idcarrera,
    c.nombrecarrera,
    count(DISTINCT e.idestudiante) AS total_estudiantes_matriculados,
    count(DISTINCT cl.iddocente) AS total_docentes_con_carga
   FROM ((((((academico.tbperiodos p
     CROSS JOIN academico.tbcarreras c)
     LEFT JOIN academico.tbmatriculas m ON (((p.idperiodo = m.idperiodo) AND (m.estado = true))))
     LEFT JOIN academico.tbestudiantes e ON (((m.idestudiante = e.idestudiante) AND (e.idcarrera = c.idcarrera) AND (e.estado = true))))
     LEFT JOIN academico.tbasignaturacarreras ac ON ((c.idcarrera = ac.idcarrera)))
     LEFT JOIN academico.tbasignaturas asig ON ((ac.idasignatura = asig.idasignatura)))
     LEFT JOIN academico.tbclases cl ON (((asig.idasignatura = cl.idasignatura) AND (cl.idperiodo = p.idperiodo) AND (cl.estado = true))))
  WHERE ((p.estado = true) AND (c.estado = true))
  GROUP BY p.idperiodo, p.periodo, p.fechainicio, p.fechafin, c.idcarrera, c.nombrecarrera;


ALTER VIEW academico.vw_resumen_carga_actual OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict tPBTHJCi01csVrC9kadSOC8oyGVMq8MumLybfDbm7GleH7zOTluqUCZWwXrWum7

