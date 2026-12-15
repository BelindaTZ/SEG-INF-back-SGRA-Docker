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

