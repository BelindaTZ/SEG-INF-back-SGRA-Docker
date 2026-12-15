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

-- vistas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict CW8HBuRyNmM0izH1nqFPGMTQpc1fDeggQuODjWkAAylN3swR92Dh5RxMKdrUyxO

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
-- Name: vw_validacion_existencia_usuarios; Type: VIEW; Schema: academico; Owner: sgra_backup
--

CREATE VIEW academico.vw_validacion_existencia_usuarios AS
 SELECT u.idusuario,
    u.identificador AS cedula,
    u.correo,
    u.nombres,
    u.apellidos,
    e.idestudiante,
        CASE
            WHEN (e.idestudiante IS NOT NULL) THEN true
            ELSE false
        END AS es_estudiante,
    e.idcarrera AS id_carrera_estudiante,
    d.iddocente,
        CASE
            WHEN (d.iddocente IS NOT NULL) THEN true
            ELSE false
        END AS es_docente
   FROM ((general.tbusuarios u
     LEFT JOIN academico.tbestudiantes e ON (((u.idusuario = e.idusuario) AND (e.estado = true))))
     LEFT JOIN academico.tbdocentes d ON (((u.idusuario = d.idusuario) AND (d.estado = true))));


ALTER VIEW academico.vw_validacion_existencia_usuarios OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict CW8HBuRyNmM0izH1nqFPGMTQpc1fDeggQuODjWkAAylN3swR92Dh5RxMKdrUyxO

-- vistas; esquema: general
--
-- PostgreSQL database dump
--

\restrict 09ee80GlvTLR1E98r7yxYzmHnLdxMDRqAjekwXWNwstZO7JAXhu3g0pEOmasfh3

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
-- Name: vw_canales_activos; Type: VIEW; Schema: general; Owner: sgra_backup
--

CREATE VIEW general.vw_canales_activos AS
 SELECT idcanalnotificacion,
    nombrecanal
   FROM general.tbcanalesnotificaciones cn
  WHERE (estado = true)
  ORDER BY nombrecanal;


ALTER VIEW general.vw_canales_activos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 09ee80GlvTLR1E98r7yxYzmHnLdxMDRqAjekwXWNwstZO7JAXhu3g0pEOmasfh3

-- vistas; esquema: general
--
-- PostgreSQL database dump
--

\restrict 5OTN4HMS0n7zv02lKFJS17fNdd3qcohIHrEiPtRn0XsDa2sPI8bSkA4nOoeWkUw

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
-- Name: vw_preferencia_usuario; Type: VIEW; Schema: general; Owner: sgra_backup
--

CREATE VIEW general.vw_preferencia_usuario AS
 SELECT p.idpreferencia,
    p.idusuario,
    p.idcanalnotificacion,
    cn.nombrecanal,
    p.anticipacionrecordatorio
   FROM (general.tbpreferencias p
     JOIN general.tbcanalesnotificaciones cn ON ((cn.idcanalnotificacion = p.idcanalnotificacion)));


ALTER VIEW general.vw_preferencia_usuario OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 5OTN4HMS0n7zv02lKFJS17fNdd3qcohIHrEiPtRn0XsDa2sPI8bSkA4nOoeWkUw

-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict CJxbdNNwSt860DFUgwTuS6T52sZdd5ISln7206C2Q2WFheivO4fbgmyekdSwFaG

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
-- Name: vw_dashboard_asistencia; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_dashboard_asistencia AS
 SELECT sr.idperiodo,
    count(ar.idasistencia) AS total_sesiones_registradas,
    sum(
        CASE
            WHEN (ar.asistencia = true) THEN 1
            ELSE 0
        END) AS total_asistencias,
    sum(
        CASE
            WHEN (ar.asistencia = false) THEN 1
            ELSE 0
        END) AS total_inasistencias,
    COALESCE(round((((sum(
        CASE
            WHEN (ar.asistencia = true) THEN 1
            ELSE 0
        END))::numeric / (NULLIF(count(ar.idasistencia), 0))::numeric) * (100)::numeric), 2), (0)::numeric) AS porcentaje_asistencia,
    COALESCE(round((((sum(
        CASE
            WHEN (ar.asistencia = false) THEN 1
            ELSE 0
        END))::numeric / (NULLIF(count(ar.idasistencia), 0))::numeric) * (100)::numeric), 2), (0)::numeric) AS tasa_inasistencia
   FROM ((reforzamiento.tbasistenciasrefuerzos ar
     JOIN reforzamiento.tbparticipantes p ON ((ar.idparticipante = p.idparticipante)))
     JOIN reforzamiento.tbsolicitudesrefuerzos sr ON ((p.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)))
  GROUP BY sr.idperiodo;


ALTER VIEW reforzamiento.vw_dashboard_asistencia OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict CJxbdNNwSt860DFUgwTuS6T52sZdd5ISln7206C2Q2WFheivO4fbgmyekdSwFaG

-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict iM2E8rDcUet1IXjO8nJhvuzfjJDAsKYwBjWACjEVSud3ShuXoG2keFuVxMJgaqu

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
-- Name: vw_dashboard_kpis_solicitudes; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_dashboard_kpis_solicitudes AS
 SELECT sr.idperiodo,
    count(sr.idsolicitudrefuerzo) AS total_solicitudes,
    sum(
        CASE
            WHEN ((esr.nombreestado)::text = 'Pendiente'::text) THEN 1
            ELSE 0
        END) AS pendientes,
    sum(
        CASE
            WHEN ((esr.nombreestado)::text <> 'Pendiente'::text) THEN 1
            ELSE 0
        END) AS gestionadas
   FROM (reforzamiento.tbsolicitudesrefuerzos sr
     JOIN reforzamiento.tbestadossolicitudesrefuerzos esr ON ((sr.idestadosolicitudrefuerzo = esr.idestadosolicitudrefuerzo)))
  GROUP BY sr.idperiodo;


ALTER VIEW reforzamiento.vw_dashboard_kpis_solicitudes OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict iM2E8rDcUet1IXjO8nJhvuzfjJDAsKYwBjWACjEVSud3ShuXoG2keFuVxMJgaqu

-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict p1oagSlHeodFyyyPhpji0rLcvfb6YXyLoUdYRNCoZYyePxmTxr7OiqhvrnByoXZ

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
-- Name: vw_dashboard_modalidad; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_dashboard_modalidad AS
 SELECT sr.idperiodo,
    COALESCE(m_prog.modalidad, m_car.modalidad, 'No Definida'::character varying) AS modalidad,
    count(DISTINCT sr.idsolicitudrefuerzo) AS total
   FROM ((((((reforzamiento.tbsolicitudesrefuerzos sr
     JOIN academico.tbestudiantes e ON ((sr.idestudiante = e.idestudiante)))
     JOIN academico.tbcarreras c ON ((e.idcarrera = c.idcarrera)))
     LEFT JOIN academico.tbmodalidades m_car ON ((c.idmodalidad = m_car.idmodalidad)))
     LEFT JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp ON ((sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo)))
     LEFT JOIN reforzamiento.tbrefuerzosprogramados rp ON ((drp.idrefuerzoprogramado = rp.idrefuerzoprogramado)))
     LEFT JOIN academico.tbmodalidades m_prog ON ((rp.idmodalidad = m_prog.idmodalidad)))
  GROUP BY sr.idperiodo, COALESCE(m_prog.modalidad, m_car.modalidad, 'No Definida'::character varying);


ALTER VIEW reforzamiento.vw_dashboard_modalidad OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict p1oagSlHeodFyyyPhpji0rLcvfb6YXyLoUdYRNCoZYyePxmTxr7OiqhvrnByoXZ

-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict sfQ2a4e7EjLXsA8Nlh41gSbGrlhpX3ELVi2eMVgPlsxLdRmhBFwXaItG0ta2x88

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
-- Name: vw_dashboard_solicitudes_materia; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_dashboard_solicitudes_materia AS
 SELECT sr.idperiodo,
    a.asignatura,
    count(sr.idsolicitudrefuerzo) AS total_materia,
    sum(
        CASE
            WHEN ((esr.nombreestado)::text = 'Pendiente'::text) THEN 1
            ELSE 0
        END) AS pendientes,
    sum(
        CASE
            WHEN ((esr.nombreestado)::text <> 'Pendiente'::text) THEN 1
            ELSE 0
        END) AS gestionadas
   FROM ((reforzamiento.tbsolicitudesrefuerzos sr
     JOIN academico.tbasignaturas a ON ((sr.idasignatura = a.idasignatura)))
     JOIN reforzamiento.tbestadossolicitudesrefuerzos esr ON ((sr.idestadosolicitudrefuerzo = esr.idestadosolicitudrefuerzo)))
  GROUP BY sr.idperiodo, a.asignatura
  ORDER BY (count(sr.idsolicitudrefuerzo)) DESC;


ALTER VIEW reforzamiento.vw_dashboard_solicitudes_materia OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict sfQ2a4e7EjLXsA8Nlh41gSbGrlhpX3ELVi2eMVgPlsxLdRmhBFwXaItG0ta2x88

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

-- vistas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict fAVA9xemEFAM0kGwEVjDb7UoxF0vv7xKFPGSZ8bzhZL2ra5MIJy3Guf43aeZTYG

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
-- Name: vw_conexion_rol_grol; Type: VIEW; Schema: seguridad; Owner: sgra_backup
--

CREATE VIEW seguridad.vw_conexion_rol_grol AS
 SELECT r.idrol,
    r.rol,
    r.estado AS estadorol,
    gr.idgrol,
    gr.grol,
    gr.descripcion,
    gr.estado AS estadorolg,
        CASE
            WHEN (grr.idgrolrol IS NULL) THEN false
            ELSE grr.estado
        END AS relacion
   FROM ((seguridad.tbroles r
     CROSS JOIN seguridad.tbgestionroles gr)
     LEFT JOIN seguridad.tbgestionrolesroles grr ON (((grr.idgrol = gr.idgrol) AND (grr.idrol = r.idrol))));


ALTER VIEW seguridad.vw_conexion_rol_grol OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict fAVA9xemEFAM0kGwEVjDb7UoxF0vv7xKFPGSZ8bzhZL2ra5MIJy3Guf43aeZTYG

-- vistas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict hDhJpVEvTdijWTDxrijiF8cKcdarE5izUo7g29ZcOMnN6XjIhYLaVt58L6UPRX9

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
-- Name: vw_groles; Type: VIEW; Schema: seguridad; Owner: sgra_backup
--

CREATE VIEW seguridad.vw_groles AS
 SELECT gr.idgrol,
    gr.grol AS nombre,
    gr.descripcion,
    gr.estado,
    count(DISTINCT rtg.table_schema) AS permisos,
    (gr.fechahoracreacion)::date AS fechahoracreacion
   FROM (seguridad.tbgestionroles gr
     LEFT JOIN information_schema.role_table_grants rtg ON ((((gr.rolservidor)::text = (rtg.grantee)::name) AND ((rtg.table_schema)::name <> ALL (ARRAY['information_schema'::name, 'pg_catalog'::name])))))
  GROUP BY gr.idgrol, gr.grol, gr.descripcion, gr.estado, ((gr.fechahoracreacion)::date);


ALTER VIEW seguridad.vw_groles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict hDhJpVEvTdijWTDxrijiF8cKcdarE5izUo7g29ZcOMnN6XjIhYLaVt58L6UPRX9

-- vistas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict l4afJYaGDdI6rTgESWoGmUqeKUNjNfKZYirFenUBpCTV5vgmFtvM8ZkTZYz7LK4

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
-- Name: vw_gusuariosgroles; Type: VIEW; Schema: seguridad; Owner: sgra_backup
--

CREATE VIEW seguridad.vw_gusuariosgroles AS
 SELECT gu.idgusuario,
    (gu.usuario)::text AS usuario,
    (gu.fechahoracreacion)::date AS fechahoracreacion,
        CASE
            WHEN (gu.estado = true) THEN 'Activo'::text
            ELSE 'Inactivo'::text
        END AS estadousuario,
    gr.idgrol,
    gr.grol,
        CASE
            WHEN (gur.estado = true) THEN 'activo'::text
            ELSE 'inactivo'::text
        END AS estadousuariorol
   FROM ((seguridad.tbgestionusuarios gu
     JOIN seguridad.tbgestionusuariosroles gur ON ((gu.idgusuario = gur.idgusuario)))
     JOIN seguridad.tbgestionroles gr ON ((gur.idgrol = gr.idgrol)));


ALTER VIEW seguridad.vw_gusuariosgroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict l4afJYaGDdI6rTgESWoGmUqeKUNjNfKZYirFenUBpCTV5vgmFtvM8ZkTZYz7LK4

-- vistas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict gFAwDG48QzZJsVe71tKLGTH0KjFxFGigthkBr5hpn35My8maCAL33YaFZPj9iNC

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
-- Name: vw_vw_privilegios_tablas_roles; Type: VIEW; Schema: seguridad; Owner: sgra_backup
--

CREATE VIEW seguridad.vw_vw_privilegios_tablas_roles AS
 SELECT n.nspname AS esquema,
    c.relname AS tabla,
    concat(n.nspname, '.', c.relname) AS esquematabla,
    ((d.description)::json ->> 'nombre'::text) AS nombre,
    ((d.description)::json ->> 'descripcion'::text) AS descripcion,
    ((d.description)::json ->> 'tipo'::text) AS tipo,
    COALESCE(bool_or(((iesr.privilege_type)::text = 'SELECT'::text)), false) AS pselect,
    COALESCE(bool_or(((iesr.privilege_type)::text = 'INSERT'::text)), false) AS pinsert,
    COALESCE(bool_or(((iesr.privilege_type)::text = 'UPDATE'::text)), false) AS pupdate,
    COALESCE(bool_or(((iesr.privilege_type)::text = 'DELETE'::text)), false) AS pdelete,
    gr.rolservidor,
    gr.grol AS rolmostrar
   FROM ((((pg_class c
     JOIN pg_namespace n ON ((n.oid = c.relnamespace)))
     JOIN pg_description d ON ((d.objoid = c.oid)))
     CROSS JOIN seguridad.tbgestionroles gr)
     LEFT JOIN information_schema.role_table_grants iesr ON ((((iesr.table_schema)::name = n.nspname) AND ((iesr.table_name)::name = c.relname) AND (TRIM(BOTH FROM lower((iesr.grantee)::text)) = TRIM(BOTH FROM lower((gr.rolservidor)::text))))))
  WHERE ((c.relkind = 'r'::"char") AND (d.description ~~* '{%'::text))
  GROUP BY n.nspname, c.relname, d.description, gr.rolservidor, gr.grol;


ALTER VIEW seguridad.vw_vw_privilegios_tablas_roles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gFAwDG48QzZJsVe71tKLGTH0KjFxFGigthkBr5hpn35My8maCAL33YaFZPj9iNC

