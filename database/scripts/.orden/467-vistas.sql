-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict xOvT8kLQB5vgxRufSHFR79d20ZkK3gwaXBzYvYCye6G977qZF80WK2QRevsO0Ww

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
-- Name: vw_sl_base_solicitudes_completa; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_sl_base_solicitudes_completa AS
 SELECT sr.idsolicitudrefuerzo,
    sr.idperiodo,
    sr.fechahoracreacion,
    sr.motivo,
    sr.idasignatura,
    a.asignatura,
    a.semestre,
    sr.idestadosolicitudrefuerzo,
    est.nombreestado AS estado_solicitud,
    sr.idestudiante,
    concat(ue.nombres, ' ', ue.apellidos) AS nombre_estudiante,
    sr.iddocente,
    concat(ud.nombres, ' ', ud.apellidos) AS nombre_docente,
    sr.idtiposesion,
    ts.tiposesion
   FROM (((((((reforzamiento.tbsolicitudesrefuerzos sr
     JOIN academico.tbasignaturas a ON ((sr.idasignatura = a.idasignatura)))
     JOIN reforzamiento.tbestadossolicitudesrefuerzos est ON ((sr.idestadosolicitudrefuerzo = est.idestadosolicitudrefuerzo)))
     JOIN academico.tbestudiantes e ON ((sr.idestudiante = e.idestudiante)))
     JOIN general.tbusuarios ue ON ((e.idusuario = ue.idusuario)))
     JOIN academico.tbdocentes doc ON ((sr.iddocente = doc.iddocente)))
     JOIN general.tbusuarios ud ON ((doc.idusuario = ud.idusuario)))
     JOIN reforzamiento.tbtipossesiones ts ON ((sr.idtiposesion = ts.idtiposesion)));


ALTER VIEW reforzamiento.vw_sl_base_solicitudes_completa OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xOvT8kLQB5vgxRufSHFR79d20ZkK3gwaXBzYvYCye6G977qZF80WK2QRevsO0Ww

