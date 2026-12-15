-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 50yEilh8NelSXqtIuHvZXh6U5RcaCU5bGX3JnXaWbWkfKbyeD4TWTJjuhmnZNZD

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
-- Name: vw_refuerzo_presencial_areatrabajo; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_refuerzo_presencial_areatrabajo AS
 SELECT rpre.idrefuerzopresencial,
    rpro.idrefuerzoprogramado,
    u.idusuario,
    fh.horainicio,
    fh.horariofin,
    rpro.fechaprogramadarefuerzo,
    ts.tiposesion,
    concat(u.apellidos, ' ', u.nombres) AS docente,
    p.idparticipante,
    p.participacion,
    c.idareaacademica,
    rpre.idtipoareatrabajo,
    rpro.idestadorefuerzoprogramado,
    rpre.idareatrabajo
   FROM ((((((((((reforzamiento.tbrefuerzospresenciales rpre
     JOIN reforzamiento.tbrefuerzosprogramados rpro ON ((rpre.idrefuerzoprogramado = rpro.idrefuerzoprogramado)))
     JOIN reforzamiento.tbdetallesrefuerzosprogramadas drpro ON ((rpro.idrefuerzoprogramado = drpro.idrefuerzoprogramado)))
     JOIN reforzamiento.tbsolicitudesrefuerzos sr ON ((sr.idsolicitudrefuerzo = drpro.idsolicitudrefuerzo)))
     JOIN academico.tbestudiantes e ON ((e.idestudiante = sr.idestudiante)))
     LEFT JOIN academico.tbcarreras c ON ((c.idcarrera = e.idcarrera)))
     LEFT JOIN reforzamiento.tbtipossesiones ts ON ((ts.idtiposesion = rpro.idtiposesion)))
     LEFT JOIN academico.tbfranjashorarias fh ON ((fh.idfranjahoraria = rpro.idfranjahoraria)))
     LEFT JOIN academico.tbdocentes d ON ((d.iddocente = sr.iddocente)))
     LEFT JOIN general.tbusuarios u ON ((u.idusuario = d.idusuario)))
     LEFT JOIN reforzamiento.tbparticipantes p ON ((p.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)));


ALTER VIEW reforzamiento.vw_refuerzo_presencial_areatrabajo OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 50yEilh8NelSXqtIuHvZXh6U5RcaCU5bGX3JnXaWbWkfKbyeD4TWTJjuhmnZNZD

