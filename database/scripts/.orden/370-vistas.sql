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

