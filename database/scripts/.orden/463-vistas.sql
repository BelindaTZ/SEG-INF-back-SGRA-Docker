-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 3A7YDAlDMAOlX9ozGKc9bDJv5Qf7hjpBjmZRfAP1MpR58uIEtqcFbdx8oLg7a2U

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
-- Name: vw_sl_base_asistencias_completa; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_sl_base_asistencias_completa AS
 SELECT rr.idrefuerzorealizado,
    rr.duracion,
    rr.observacion,
    rp.idrefuerzoprogramado,
    rp.fechacreacion AS fecha_programada,
    rp.idmodalidad,
    mod.modalidad,
    ar.idasistencia,
    ar.asistencia,
    part.idparticipante,
    part.idestudiante,
    sr.idsolicitudrefuerzo,
    sr.idperiodo,
    sr.fechahoracreacion,
    a.idasignatura,
    a.asignatura,
    a.semestre,
    doc.iddocente,
    concat(ud.nombres, ' ', ud.apellidos) AS nombre_docente,
    concat(ue.nombres, ' ', ue.apellidos) AS nombre_estudiante,
    ts.tiposesion,
    p.idparalelo,
    p.paralelo
   FROM (((((((((((((((reforzamiento.tbrefuerzosrealizados rr
     JOIN reforzamiento.tbrefuerzosprogramados rp ON ((rr.idrefuerzoprogramado = rp.idrefuerzoprogramado)))
     JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp ON ((rp.idrefuerzoprogramado = drp.idrefuerzoprogramado)))
     JOIN reforzamiento.tbsolicitudesrefuerzos sr ON ((drp.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)))
     JOIN academico.tbasignaturas a ON ((sr.idasignatura = a.idasignatura)))
     JOIN academico.tbdocentes doc ON ((sr.iddocente = doc.iddocente)))
     JOIN general.tbusuarios ud ON ((doc.idusuario = ud.idusuario)))
     LEFT JOIN academico.tbmodalidades mod ON ((rp.idmodalidad = mod.idmodalidad)))
     LEFT JOIN reforzamiento.tbtipossesiones ts ON ((rp.idtiposesion = ts.idtiposesion)))
     LEFT JOIN reforzamiento.tbparticipantes part ON ((part.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)))
     LEFT JOIN reforzamiento.tbasistenciasrefuerzos ar ON (((ar.idrefuerzoprogramado = rp.idrefuerzoprogramado) AND (ar.idparticipante = part.idparticipante))))
     LEFT JOIN academico.tbestudiantes e ON ((part.idestudiante = e.idestudiante)))
     LEFT JOIN general.tbusuarios ue ON ((e.idusuario = ue.idusuario)))
     LEFT JOIN academico.tbmatriculas mat ON (((mat.idestudiante = part.idestudiante) AND (mat.idperiodo = sr.idperiodo))))
     LEFT JOIN academico.tbdetallematricula dm ON (((dm.idmatricula = mat.idmatricula) AND (dm.idasignatura = sr.idasignatura))))
     LEFT JOIN academico.tbparalelos p ON ((p.idparalelo = dm.idparalelo)));


ALTER VIEW reforzamiento.vw_sl_base_asistencias_completa OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 3A7YDAlDMAOlX9ozGKc9bDJv5Qf7hjpBjmZRfAP1MpR58uIEtqcFbdx8oLg7a2U

