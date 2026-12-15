-- vistas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict VcPggifKLHYYZHvawEWb4HNdJQDOswootKZT7Hpb9vLOaiTPlDQpQQgZPOSU4Vg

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
-- Name: vw_reporte_coord_docentes; Type: VIEW; Schema: academico; Owner: sgra_backup
--

CREATE VIEW academico.vw_reporte_coord_docentes AS
 SELECT d.iddocente,
    u.identificador AS cedula,
    u.nombres,
    u.apellidos,
    count(DISTINCT c.idclase) AS total_clases_asignadas,
    string_agg(DISTINCT a.asignatura, ', '::text) AS materias_impartidas
   FROM (((academico.tbdocentes d
     JOIN general.tbusuarios u ON ((d.idusuario = u.idusuario)))
     LEFT JOIN academico.tbclases c ON (((d.iddocente = c.iddocente) AND (c.estado = true) AND (c.idperiodo = academico.fn_sl_id_periodo_activo()))))
     LEFT JOIN academico.tbasignaturas a ON ((c.idasignatura = a.idasignatura)))
  WHERE (d.estado = true)
  GROUP BY d.iddocente, u.identificador, u.nombres, u.apellidos
  ORDER BY u.apellidos;


ALTER VIEW academico.vw_reporte_coord_docentes OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict VcPggifKLHYYZHvawEWb4HNdJQDOswootKZT7Hpb9vLOaiTPlDQpQQgZPOSU4Vg

