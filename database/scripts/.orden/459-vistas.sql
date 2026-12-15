-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict HeylJjMAup8OxZkP8G3wRoat9qBzOd7keo0iofZ6WPYkWwppS8ok4CPWMUkyoD5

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
-- Name: vw_ocupacion_horarios; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_ocupacion_horarios AS
 SELECT DISTINCT rpre.idrefuerzopresencial AS pidocupacion,
    atr.idareatrabajo AS pidareatrabajo,
    atr.areatrabajo AS pareatrabajo,
    atr.numeroarea AS pnumeroarea,
        CASE EXTRACT(isodow FROM rpro.fechaprogramadarefuerzo)
            WHEN 1 THEN 'Lunes'::text
            WHEN 2 THEN 'Martes'::text
            WHEN 3 THEN 'Miércoles'::text
            WHEN 4 THEN 'Jueves'::text
            WHEN 5 THEN 'Viernes'::text
            WHEN 6 THEN 'Sábado'::text
            WHEN 7 THEN 'Domingo'::text
            ELSE NULL::text
        END AS pdiasemana,
    rpro.fechaprogramadarefuerzo AS pfecha,
    fh.horainicio AS phorainicio,
    fh.horariofin AS phorafin,
    concat(u.apellidos, ' ', u.nombres) AS pdocente,
    asig.asignatura AS pmateria,
    ts.tiposesion AS ptiposesion
   FROM (((((((((reforzamiento.tbrefuerzospresenciales rpre
     JOIN reforzamiento.tbareastrabajos atr ON ((rpre.idareatrabajo = atr.idareatrabajo)))
     JOIN reforzamiento.tbrefuerzosprogramados rpro ON ((rpre.idrefuerzoprogramado = rpro.idrefuerzoprogramado)))
     JOIN academico.tbfranjashorarias fh ON ((rpro.idfranjahoraria = fh.idfranjahoraria)))
     JOIN reforzamiento.tbtipossesiones ts ON ((rpro.idtiposesion = ts.idtiposesion)))
     JOIN reforzamiento.tbdetallesrefuerzosprogramadas drpro ON ((rpro.idrefuerzoprogramado = drpro.idrefuerzoprogramado)))
     JOIN reforzamiento.tbsolicitudesrefuerzos sr ON ((drpro.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)))
     JOIN academico.tbasignaturas asig ON ((sr.idasignatura = asig.idasignatura)))
     JOIN academico.tbdocentes doc ON ((sr.iddocente = doc.iddocente)))
     JOIN general.tbusuarios u ON ((doc.idusuario = u.idusuario)))
  WHERE ((rpre.estado = true) AND (rpro.idestadorefuerzoprogramado = 5));


ALTER VIEW reforzamiento.vw_ocupacion_horarios OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict HeylJjMAup8OxZkP8G3wRoat9qBzOd7keo0iofZ6WPYkWwppS8ok4CPWMUkyoD5

