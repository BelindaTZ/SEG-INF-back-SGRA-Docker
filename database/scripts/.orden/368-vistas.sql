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

