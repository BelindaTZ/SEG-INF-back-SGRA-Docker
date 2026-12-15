-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict WfKMc1AyrmyaVQ3mp95g1p3trr3al8EP6F0af47VnOifYOpYwESWAnO9agb8sfk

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
-- Name: SEQUENCE tbschedulesbackup_id_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,USAGE ON SEQUENCE general.tbschedulesbackup_id_seq TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict WfKMc1AyrmyaVQ3mp95g1p3trr3al8EP6F0af47VnOifYOpYwESWAnO9agb8sfk

