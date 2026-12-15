-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict od9fEymZAPTBj2QracXGPT53zGVGHMbsUTpAakOlsbMs0IhjiLRlZSR359hAz0c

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
-- Name: vw_sl_base_preview_general; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_sl_base_preview_general AS
 SELECT sr.idsolicitudrefuerzo,
    sr.idperiodo,
    sr.fechahoracreacion,
    a.idasignatura,
    a.asignatura,
    a.semestre,
    ests.idestudiante,
    u.nombres,
    u.apellidos,
    ar.idasistencia,
    ar.asistencia
   FROM (((((((reforzamiento.tbsolicitudesrefuerzos sr
     JOIN academico.tbasignaturas a ON ((sr.idasignatura = a.idasignatura)))
     JOIN academico.tbestudiantes ests ON ((sr.idestudiante = ests.idestudiante)))
     JOIN general.tbusuarios u ON ((ests.idusuario = u.idusuario)))
     LEFT JOIN reforzamiento.tbparticipantes part ON ((part.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)))
     LEFT JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON ((d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)))
     LEFT JOIN reforzamiento.tbrefuerzosprogramados rp ON ((rp.idrefuerzoprogramado = d.idrefuerzoprogramado)))
     LEFT JOIN reforzamiento.tbasistenciasrefuerzos ar ON (((ar.idrefuerzoprogramado = rp.idrefuerzoprogramado) AND (ar.idparticipante = part.idparticipante))));


ALTER VIEW reforzamiento.vw_sl_base_preview_general OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict od9fEymZAPTBj2QracXGPT53zGVGHMbsUTpAakOlsbMs0IhjiLRlZSR359hAz0c

