-- permisos; esquema: -
--
-- PostgreSQL database dump
--

\restrict gZzTEcBjMD0b8F59YbnwuupiTB9hl0dzeFOh3D9uN25FZAM8WwxS7oDwSDGkSGP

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
-- Name: SCHEMA academico; Type: ACL; Schema: -; Owner: sgra_backup
--

GRANT ALL ON SCHEMA academico TO role_administrador;
GRANT USAGE ON SCHEMA academico TO role_estudiante;
GRANT USAGE ON SCHEMA academico TO role_coordinador;
GRANT USAGE ON SCHEMA academico TO role_docente;
GRANT USAGE ON SCHEMA academico TO sgra_app;
GRANT USAGE ON SCHEMA academico TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict gZzTEcBjMD0b8F59YbnwuupiTB9hl0dzeFOh3D9uN25FZAM8WwxS7oDwSDGkSGP

-- permisos; esquema: -
--
-- PostgreSQL database dump
--

\restrict yawxv7gO8srry0bDSHVLdob9paNcSBgzovvkc8rnIqAcoi5zFFC0L13TQKwfZPK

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
-- Name: SCHEMA general; Type: ACL; Schema: -; Owner: sgra_backup
--

GRANT ALL ON SCHEMA general TO role_administrador;
GRANT USAGE ON SCHEMA general TO role_estudiante;
GRANT USAGE ON SCHEMA general TO role_coordinador;
GRANT USAGE ON SCHEMA general TO role_docente;
GRANT USAGE ON SCHEMA general TO sgra_app;
GRANT USAGE ON SCHEMA general TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict yawxv7gO8srry0bDSHVLdob9paNcSBgzovvkc8rnIqAcoi5zFFC0L13TQKwfZPK

-- permisos; esquema: -
--
-- PostgreSQL database dump
--

\restrict 5QgyUcs2CqznIfCZz7eVgWgliPXz4zz8Ru0rXZ1dQ4RgpzOEx31bnXrrfPMfoJA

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
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: azure_pg_admin
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO role_admin;
GRANT USAGE ON SCHEMA public TO sgra_app;
GRANT USAGE ON SCHEMA public TO role_administrador;
GRANT USAGE ON SCHEMA public TO sgra;
GRANT USAGE ON SCHEMA public TO sgra_backup;


--
-- PostgreSQL database dump complete
--

\unrestrict 5QgyUcs2CqznIfCZz7eVgWgliPXz4zz8Ru0rXZ1dQ4RgpzOEx31bnXrrfPMfoJA

-- permisos; esquema: -
--
-- PostgreSQL database dump
--

\restrict W0nG2hS3gRpQhVJAfg6FKvi0n8pN4PvSW8bhWKQxY0xL6KYywNqAMm7oBXcSmjy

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
-- Name: SCHEMA reforzamiento; Type: ACL; Schema: -; Owner: sgra_backup
--

GRANT USAGE ON SCHEMA reforzamiento TO role_estudiante;
GRANT USAGE ON SCHEMA reforzamiento TO role_coordinador;
GRANT USAGE ON SCHEMA reforzamiento TO role_docente;
GRANT USAGE ON SCHEMA reforzamiento TO sgra_app;
GRANT USAGE ON SCHEMA reforzamiento TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict W0nG2hS3gRpQhVJAfg6FKvi0n8pN4PvSW8bhWKQxY0xL6KYywNqAMm7oBXcSmjy

-- permisos; esquema: -
--
-- PostgreSQL database dump
--

\restrict XLZCXqmeHbhMDD9I6czUn2TVCShAIxMdqcoCeJXZTb3ZWhSsKej6AuRtj7tePG1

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
-- Name: SCHEMA seguridad; Type: ACL; Schema: -; Owner: sgra_backup
--

GRANT ALL ON SCHEMA seguridad TO role_administrador;
GRANT USAGE ON SCHEMA seguridad TO sgra_app;
GRANT USAGE ON SCHEMA seguridad TO role_coordinador;
GRANT USAGE ON SCHEMA seguridad TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict XLZCXqmeHbhMDD9I6czUn2TVCShAIxMdqcoCeJXZTb3ZWhSsKej6AuRtj7tePG1

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict pXQUYFTlFOljhHzdus9O7feic4kv4gZgelTS5oU9AriIes6YPuSfkpzHH1dTPTa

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
-- Name: FUNCTION fn_sl_id_periodo_activo(); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_sl_id_periodo_activo() TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_sl_id_periodo_activo() TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_sl_id_periodo_activo() TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict pXQUYFTlFOljhHzdus9O7feic4kv4gZgelTS5oU9AriIes6YPuSfkpzHH1dTPTa

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict NenVbZ1Lvtc9UvJERwobg1DFKhMFue1kc0vToLEPeKC6tFDXLnB5I0tTcEz0mCn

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
-- Name: FUNCTION fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying) TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying) TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict NenVbZ1Lvtc9UvJERwobg1DFKhMFue1kc0vToLEPeKC6tFDXLnB5I0tTcEz0mCn

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ngkifqLBrOzFfw93zgXFUQuYrSp4M5iGNr4mm6NO7jFH5pzgHIaW0FTh6ovPXpD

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
-- Name: FUNCTION fn_sl_info_usuario_carga(p_identificador character varying); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_sl_info_usuario_carga(p_identificador character varying) TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_sl_info_usuario_carga(p_identificador character varying) TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_sl_info_usuario_carga(p_identificador character varying) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict ngkifqLBrOzFfw93zgXFUQuYrSp4M5iGNr4mm6NO7jFH5pzgHIaW0FTh6ovPXpD

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict uU0qarggE4CZoh8a9EEWeEOtUsdndXgeHIGKJpWELyLetBQ978NvXo8Bc5WBh7S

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
-- Name: FUNCTION fn_tg_validar_eliminacion_periodo(); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_tg_validar_eliminacion_periodo() TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict uU0qarggE4CZoh8a9EEWeEOtUsdndXgeHIGKJpWELyLetBQ978NvXo8Bc5WBh7S

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict GTbOpstbwT3xxNuUYsKn9eeg0G0wkI4Kik8jicdZuZtzeesofGQpswC7WHsD1Sj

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
-- Name: FUNCTION fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict GTbOpstbwT3xxNuUYsKn9eeg0G0wkI4Kik8jicdZuZtzeesofGQpswC7WHsD1Sj

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ZYl1b7T6ttGlQOTOT9KmIePL2gGkeFvmTEFMWAVQuf1ZaIc2SDIX3oaH4BoLK8L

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
-- Name: FUNCTION fn_vlboolean_estudiante_matriculado(p_identificador character varying, p_id_periodo integer); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_vlboolean_estudiante_matriculado(p_identificador character varying, p_id_periodo integer) TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_vlboolean_estudiante_matriculado(p_identificador character varying, p_id_periodo integer) TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_vlboolean_estudiante_matriculado(p_identificador character varying, p_id_periodo integer) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict ZYl1b7T6ttGlQOTOT9KmIePL2gGkeFvmTEFMWAVQuf1ZaIc2SDIX3oaH4BoLK8L

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict r3CEinNF5AZmtBIUZM5x3TpIwPd8UKH1o3fpCEzDY6v6HLsXh3hO0PySqQChAue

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
-- Name: FUNCTION fn_vlinteger_existe_asignatura_periodo(p_nombre_asignatura character varying, p_id_carrera integer); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_vlinteger_existe_asignatura_periodo(p_nombre_asignatura character varying, p_id_carrera integer) TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_vlinteger_existe_asignatura_periodo(p_nombre_asignatura character varying, p_id_carrera integer) TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_vlinteger_existe_asignatura_periodo(p_nombre_asignatura character varying, p_id_carrera integer) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict r3CEinNF5AZmtBIUZM5x3TpIwPd8UKH1o3fpCEzDY6v6HLsXh3hO0PySqQChAue

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 25f2KTa9gI8Cq948cXIhA4ktvRYsvzwO13DVaJMTNFMCzSqq6b1s4xcsi6TWo2E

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
-- Name: FUNCTION fn_vlinteger_id_paralelo(p_nombre_paralelo character varying); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_vlinteger_id_paralelo(p_nombre_paralelo character varying) TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_vlinteger_id_paralelo(p_nombre_paralelo character varying) TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_vlinteger_id_paralelo(p_nombre_paralelo character varying) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 25f2KTa9gI8Cq948cXIhA4ktvRYsvzwO13DVaJMTNFMCzSqq6b1s4xcsi6TWo2E

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Uzfwqz0toah85MgtPTt4J0w9WpzlpIOhIuJPIpzdGgfHnaUEdOLK14E1LFZMCxI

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
-- Name: PROCEDURE sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE academico.sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean) TO role_coordinador;
GRANT ALL ON PROCEDURE academico.sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict Uzfwqz0toah85MgtPTt4J0w9WpzlpIOhIuJPIpzdGgfHnaUEdOLK14E1LFZMCxI

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 3jle9mfOV1ZPnjZgzAWAIRdbNaGxe4eISrbP4mxNeCc0g0zTC28fSZYvipbKdO8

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
-- Name: PROCEDURE sp_in_carga_docente(IN p_json_data jsonb, INOUT p_mensaje character varying, INOUT p_exito boolean); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE academico.sp_in_carga_docente(IN p_json_data jsonb, INOUT p_mensaje character varying, INOUT p_exito boolean) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 3jle9mfOV1ZPnjZgzAWAIRdbNaGxe4eISrbP4mxNeCc0g0zTC28fSZYvipbKdO8

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 6T0ljqLx0o3Pw0XGKgmMFzVlZdbGGJCyvyIHpLehptSyRQQhrNX848gXc89oNin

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
-- Name: PROCEDURE sp_in_carga_estudiante(IN p_json_data jsonb, IN p_idusuario_coordinador integer, OUT p_mensaje character varying, OUT p_exito boolean); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE academico.sp_in_carga_estudiante(IN p_json_data jsonb, IN p_idusuario_coordinador integer, OUT p_mensaje character varying, OUT p_exito boolean) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 6T0ljqLx0o3Pw0XGKgmMFzVlZdbGGJCyvyIHpLehptSyRQQhrNX848gXc89oNin

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict pJIw9TwSPYWn2japPxIuiG58TeLh5GSw1vl6hsDgbhypBm3UyxOegocw5eOc5Yl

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
-- Name: PROCEDURE sp_in_periodoacademico(IN p_periodo character varying, IN p_fechainicio text, IN p_fechafin text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE academico.sp_in_periodoacademico(IN p_periodo character varying, IN p_fechainicio text, IN p_fechafin text, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict pJIw9TwSPYWn2japPxIuiG58TeLh5GSw1vl6hsDgbhypBm3UyxOegocw5eOc5Yl

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict 3C20flA12D4STQSegiUTb8oSNfqR8l4TvBB3o2oN7u8eHcO7XnB9MyaoEfSdl3j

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
-- Name: FUNCTION fn_sl_configrespaldolocal(p_master_key text); Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON FUNCTION general.fn_sl_configrespaldolocal(p_master_key text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 3C20flA12D4STQSegiUTb8oSNfqR8l4TvBB3o2oN7u8eHcO7XnB9MyaoEfSdl3j

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict 0IAopPn4YHfBxMzcgHJFSWv6S0sWfYSxcbOcAP9ZwC5dzRdMPsbf3Eo9vTJagC4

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
-- Name: FUNCTION fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying); Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON FUNCTION general.fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying) TO sgra_app;
GRANT ALL ON FUNCTION general.fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying) TO role_coordinador;
GRANT ALL ON FUNCTION general.fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 0IAopPn4YHfBxMzcgHJFSWv6S0sWfYSxcbOcAP9ZwC5dzRdMPsbf3Eo9vTJagC4

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict XH6kP8svrzLJ00gsdbaizmCRmB9DoE6IWmDmd4ikmmTYP7gJGJEtckYftbaEA9l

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
-- Name: PROCEDURE sp_sv_configrespaldolocal(IN p_ruta text, IN p_idusuario integer, IN p_master_key text); Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE general.sp_sv_configrespaldolocal(IN p_ruta text, IN p_idusuario integer, IN p_master_key text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict XH6kP8svrzLJ00gsdbaizmCRmB9DoE6IWmDmd4ikmmTYP7gJGJEtckYftbaEA9l

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict Xp3FiDcQRB6HWS3yBamxCqjNJi3vAhdyWlvbtuMghbOj9exHNmGaKC5Gz1a9rql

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
-- Name: PROCEDURE sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer); Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE general.sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer) TO role_estudiante;
GRANT ALL ON PROCEDURE general.sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict Xp3FiDcQRB6HWS3yBamxCqjNJi3vAhdyWlvbtuMghbOj9exHNmGaKC5Gz1a9rql

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Yu9L3SyabQFMnwTydRooZYJ6E6ckn7gq1FzNQdpAYiMGQu9YMWLI1VUItVpUCFY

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
-- Name: FUNCTION fn_get_estudiante_chat_context(p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_get_estudiante_chat_context(p_user_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_get_estudiante_chat_context(p_user_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict Yu9L3SyabQFMnwTydRooZYJ6E6ckn7gq1FzNQdpAYiMGQu9YMWLI1VUItVpUCFY

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict bKHV3itgbnEMRQ8TdGfEG3e5Yo48qylKCsW8Aubu22eLvgj545kf3pLEYNGs0lQ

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
-- Name: FUNCTION fn_get_estudiante_request_context(p_request_id integer, p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_get_estudiante_request_context(p_request_id integer, p_user_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_get_estudiante_request_context(p_request_id integer, p_user_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict bKHV3itgbnEMRQ8TdGfEG3e5Yo48qylKCsW8Aubu22eLvgj545kf3pLEYNGs0lQ

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict QvX6DfFdarRtN3Ke81hj445lzA43Fo895Wqqgh7kyc7z33JVyfPKMKWqocChePG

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
-- Name: FUNCTION fn_get_estudiante_session_context(p_session_id integer, p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_get_estudiante_session_context(p_session_id integer, p_user_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_get_estudiante_session_context(p_session_id integer, p_user_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict QvX6DfFdarRtN3Ke81hj445lzA43Fo895Wqqgh7kyc7z33JVyfPKMKWqocChePG

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict DtrhsufFN4C6mf4JiFl1NKbY1iqF8eDujncM5NEkjKcuh0gxFejbaxAzs28hRoo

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
-- Name: FUNCTION fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint, p_preferred_slot integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint, p_preferred_slot integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint, p_preferred_slot integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict DtrhsufFN4C6mf4JiFl1NKbY1iqF8eDujncM5NEkjKcuh0gxFejbaxAzs28hRoo

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict B7RrMZoNf2gNhoBirUkU9EDkpsSUHf4UP8MrddU0dBj7RLdJWFfLzIfBqSdVHua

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
-- Name: FUNCTION fn_in_participante_solicitud(p_request_id integer, p_student_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_in_participante_solicitud(p_request_id integer, p_student_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_in_participante_solicitud(p_request_id integer, p_student_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict B7RrMZoNf2gNhoBirUkU9EDkpsSUHf4UP8MrddU0dBj7RLdJWFfLzIfBqSdVHua

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict rtrg5PfSHaQeH3enViTxS8iT1vqs0C82564KGG90yh9dPjvRg1jFuaP8Non1DyR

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
-- Name: FUNCTION fn_in_recurso_solicitud(p_request_id integer, p_file_url text); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_in_recurso_solicitud(p_request_id integer, p_file_url text) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_in_recurso_solicitud(p_request_id integer, p_file_url text) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict rtrg5PfSHaQeH3enViTxS8iT1vqs0C82564KGG90yh9dPjvRg1jFuaP8Non1DyR

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict DTB6CTx7pIBX8WRf0egVfdwltSdBqY2w0cdUDclsu01SdoxalJcz8on78snBoRT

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
-- Name: FUNCTION fn_sl_asignaturas_estudiante(p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_asignaturas_estudiante(p_user_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_asignaturas_estudiante(p_user_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict DTB6CTx7pIBX8WRf0egVfdwltSdBqY2w0cdUDclsu01SdoxalJcz8on78snBoRT

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict m7jkQnnFkpP7abSPH2Veaz1jnm0xVoWz165rvnhCYjK3xXwJvcOMH48LQTEc9JH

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
-- Name: FUNCTION fn_sl_cat_tipos_sesion(); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_cat_tipos_sesion() TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_cat_tipos_sesion() TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict m7jkQnnFkpP7abSPH2Veaz1jnm0xVoWz165rvnhCYjK3xXwJvcOMH48LQTEc9JH

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict HA4nfatnKeMbcpSQiGlJ2c6c3F9wwEXq3THGfWoRa2coK5Kev4nMnVauOgfZOcW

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
-- Name: FUNCTION fn_sl_companeros_por_asignatura(p_subject_id integer, p_current_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_companeros_por_asignatura(p_subject_id integer, p_current_user_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_companeros_por_asignatura(p_subject_id integer, p_current_user_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict HA4nfatnKeMbcpSQiGlJ2c6c3F9wwEXq3THGfWoRa2coK5Kev4nMnVauOgfZOcW

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict hzCu07KDfok4xNbH2r5iimyw0W2TZyqmVYIqzbq4H4j86gVbm6FJClhaOr0CrXc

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
-- Name: FUNCTION fn_sl_dashboard_estudiante_ui(p_user_id integer, p_period_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_dashboard_estudiante_ui(p_user_id integer, p_period_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_dashboard_estudiante_ui(p_user_id integer, p_period_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict hzCu07KDfok4xNbH2r5iimyw0W2TZyqmVYIqzbq4H4j86gVbm6FJClhaOr0CrXc

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict eDOQCOxni9uP3YhE0VH0mHgE3RyOsZEAna6VRtweEwGs0F0OdrkgJaC9Vmg7Yb0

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
-- Name: FUNCTION fn_sl_detalle_solicitud_estudiante(p_user_id integer, p_request_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_detalle_solicitud_estudiante(p_user_id integer, p_request_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_detalle_solicitud_estudiante(p_user_id integer, p_request_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict eDOQCOxni9uP3YhE0VH0mHgE3RyOsZEAna6VRtweEwGs0F0OdrkgJaC9Vmg7Yb0

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 3qkaCldjs2XzTd8UgdfGC2oQIj7U4NOkcTPC8Xo96X8rc2iN0fHlnqrcr4upzUV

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
-- Name: FUNCTION fn_sl_docente_por_asignatura_estudiante(p_user_id integer, p_subject_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_docente_por_asignatura_estudiante(p_user_id integer, p_subject_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_docente_por_asignatura_estudiante(p_user_id integer, p_subject_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 3qkaCldjs2XzTd8UgdfGC2oQIj7U4NOkcTPC8Xo96X8rc2iN0fHlnqrcr4upzUV

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Ev7K8I1peGBjh1arPtmPZCaHkLpzC3afX1IMMiUfCTD1z52TPVHbfPbf4EmEMnf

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
-- Name: FUNCTION fn_sl_historial_invitaciones_estudiante(p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_historial_invitaciones_estudiante(p_user_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_historial_invitaciones_estudiante(p_user_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict Ev7K8I1peGBjh1arPtmPZCaHkLpzC3afX1IMMiUfCTD1z52TPVHbfPbf4EmEMnf

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict xxfL5WkbT4OeDEUmRWcozIFJ7R3aIoO9E72qljqYjBI6y4hNFxZ5VCTtBVxPREk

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
-- Name: FUNCTION fn_sl_historial_solicitudes_estudiante_ui(p_user_id integer, p_period_id integer, p_page integer, p_size integer, p_status_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_historial_solicitudes_estudiante_ui(p_user_id integer, p_period_id integer, p_page integer, p_size integer, p_status_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_historial_solicitudes_estudiante_ui(p_user_id integer, p_period_id integer, p_page integer, p_size integer, p_status_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict xxfL5WkbT4OeDEUmRWcozIFJ7R3aIoO9E72qljqYjBI6y4hNFxZ5VCTtBVxPREk

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict L3FxElJX65J5TQrTP2ODbdmgu9j3fYm9254xinz8cKx63bQdjijEkbKobqjURW4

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
-- Name: FUNCTION fn_sl_invitaciones_grupales_estudiante(p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_invitaciones_grupales_estudiante(p_user_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_invitaciones_grupales_estudiante(p_user_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict L3FxElJX65J5TQrTP2ODbdmgu9j3fYm9254xinz8cKx63bQdjijEkbKobqjURW4

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict y19ynXv19dT4oxPab4SVkrZBXsbtgcMvfjW1EDjqqkQ9bwA6jDL9GldWJy4KVCs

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
-- Name: FUNCTION fn_sl_mis_solicitudes_chips(p_user_id integer, p_period_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_mis_solicitudes_chips(p_user_id integer, p_period_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_mis_solicitudes_chips(p_user_id integer, p_period_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict y19ynXv19dT4oxPab4SVkrZBXsbtgcMvfjW1EDjqqkQ9bwA6jDL9GldWJy4KVCs

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ihfhBePltqjJUtcoWtwwt9A1wstpDHhXG9pLlYwSejMvpOatggzcNsyXK1CBpfV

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
-- Name: FUNCTION fn_sl_mis_solicitudes_resumen(p_user_id integer, p_period_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_mis_solicitudes_resumen(p_user_id integer, p_period_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_mis_solicitudes_resumen(p_user_id integer, p_period_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict ihfhBePltqjJUtcoWtwwt9A1wstpDHhXG9pLlYwSejMvpOatggzcNsyXK1CBpfV

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict eJSbomPbD8Kp8NSoWV4tRKSOGWiUivzZaYjmy1OYTv2BfvtqVd3UbA7zyrLa3vD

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
-- Name: FUNCTION fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer, p_status_id integer, p_session_type_id integer, p_subject_id integer, p_search character varying, p_page integer, p_size integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer, p_status_id integer, p_session_type_id integer, p_subject_id integer, p_search character varying, p_page integer, p_size integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer, p_status_id integer, p_session_type_id integer, p_subject_id integer, p_search character varying, p_page integer, p_size integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict eJSbomPbD8Kp8NSoWV4tRKSOGWiUivzZaYjmy1OYTv2BfvtqVd3UbA7zyrLa3vD

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict v5Ro51ExSXKbV5ySMwcJWYa2KTpQI7qUHKuNntBjn5uwWtOkG3jwxegsBau1hHg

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
-- Name: FUNCTION fn_sl_periodo_activo(); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_periodo_activo() TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_periodo_activo() TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict v5Ro51ExSXKbV5ySMwcJWYa2KTpQI7qUHKuNntBjn5uwWtOkG3jwxegsBau1hHg

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict imRXeGri0cBPkA0jVhukWBDVu2MSi7wkGDFCnZy8HJojW3YKGfrkVK0qakeqxHS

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
-- Name: FUNCTION fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict imRXeGri0cBPkA0jVhukWBDVu2MSi7wkGDFCnZy8HJojW3YKGfrkVK0qakeqxHS

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict JRXgDZNBUC9cfkmeHJtV4ztAkJUABiGxOAJFEMWcWBr0N5Adn6gyNQPj8Vdj1GN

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
-- Name: FUNCTION fn_sl_reporte_detalles_asistencia(p_periodo_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_detalles_asistencia(p_periodo_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict JRXgDZNBUC9cfkmeHJtV4ztAkJUABiGxOAJFEMWcWBr0N5Adn6gyNQPj8Vdj1GN

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict tBN9UuCqohAKtnMCNsx4pdeAshCxtfPVFMVMgo2WcUdHqRJaJ2fLbk3rYvr6igY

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
-- Name: FUNCTION fn_sl_reporte_detalles_solicitudes(p_periodo_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_detalles_solicitudes(p_periodo_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict tBN9UuCqohAKtnMCNsx4pdeAshCxtfPVFMVMgo2WcUdHqRJaJ2fLbk3rYvr6igY

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 4bxJBxcAqRPVxLVMIOK9Dyh9bpzu2GPwIdmJvoIs4jwHXzXp0obs0K1UgkOBSBh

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
-- Name: FUNCTION fn_sl_reporte_preview_asignatura(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_asignatura(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 4bxJBxcAqRPVxLVMIOK9Dyh9bpzu2GPwIdmJvoIs4jwHXzXp0obs0K1UgkOBSBh

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict IX2kPC3c2CpZZy0NsuWlnVYYKUohedRWMrS6mjpPnXjXd3yhxBgYq483eDpJ4XQ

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
-- Name: FUNCTION fn_sl_reporte_preview_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict IX2kPC3c2CpZZy0NsuWlnVYYKUohedRWMrS6mjpPnXjXd3yhxBgYq483eDpJ4XQ

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 90IXFLO3fL2TcoPz6AKxqKKttpKf1UqN0exeILWaBNCvaBx2ZZzUogeQDA8TAOb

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
-- Name: FUNCTION fn_sl_reporte_preview_docente(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_docente(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 90IXFLO3fL2TcoPz6AKxqKKttpKf1UqN0exeILWaBNCvaBx2ZZzUogeQDA8TAOb

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict VZ4wLaGbcIbANraGpS3BQpxSq96oh55jEdpTGJGl33XJM1Kh1TV8t2xRtRVP9ZM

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
-- Name: FUNCTION fn_sl_reporte_preview_estudiante(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict VZ4wLaGbcIbANraGpS3BQpxSq96oh55jEdpTGJGl33XJM1Kh1TV8t2xRtRVP9ZM

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 02s0oJ0v5eBBiVi2uY6l9Y9G1hRw1U6G7bylz03VepCOmGAZeamhMvptTR0WboM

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
-- Name: FUNCTION fn_sl_reporte_preview_materia(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_materia(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 02s0oJ0v5eBBiVi2uY6l9Y9G1hRw1U6G7bylz03VepCOmGAZeamhMvptTR0WboM

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 36ssZdeg9OcpVD0pBunAy9FTSMdnZ1MGUpLRY5QOhjutZXZhnyWMZHfVlR98mQp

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
-- Name: FUNCTION fn_sl_reporte_preview_paralelo(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 36ssZdeg9OcpVD0pBunAy9FTSMdnZ1MGUpLRY5QOhjutZXZhnyWMZHfVlR98mQp

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict TnRhFhuohta2iJdFCNUI8m0fEqgBtVVEczCDDyJf9khiKpNFjT4k42dOdTnI3oc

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
-- Name: FUNCTION fn_sl_reporte_preview_paralelo_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO role_administrador;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict TnRhFhuohta2iJdFCNUI8m0fEqgBtVVEczCDDyJf9khiKpNFjT4k42dOdTnI3oc

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict rvzQNYAWFbHs4nxvB8BbbKQO1r8gZtmRwrVXW8fblufKiekfUKzLLHtBTa6eUBH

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
-- Name: FUNCTION fn_sl_resumen_solicitud_notif(p_request_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_resumen_solicitud_notif(p_request_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_resumen_solicitud_notif(p_request_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_resumen_solicitud_notif(p_request_id integer) TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict rvzQNYAWFbHs4nxvB8BbbKQO1r8gZtmRwrVXW8fblufKiekfUKzLLHtBTa6eUBH

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict r7i6qsrHF6PdFhArGf1CRvWvtSWVhsvXWdbGU1vnA7TFw7COgz21O2IZXldRQXN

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
-- Name: FUNCTION fn_sl_sesiones_anteriores_estudiante_ui(p_user_id integer, p_page integer, p_size integer, p_only_attended boolean); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_sesiones_anteriores_estudiante_ui(p_user_id integer, p_page integer, p_size integer, p_only_attended boolean) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_sesiones_anteriores_estudiante_ui(p_user_id integer, p_page integer, p_size integer, p_only_attended boolean) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict r7i6qsrHF6PdFhArGf1CRvWvtSWVhsvXWdbGU1vnA7TFw7COgz21O2IZXldRQXN

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict UUtrUPWOTek5u3Yc5XIzdyw3b6wUp0Vs4d3cSg0EgMu45tjivst6ScqMThTZiSw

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
-- Name: FUNCTION fn_sl_teacher_active_sessions(p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_active_sessions(p_user_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_active_sessions(p_user_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_active_sessions(p_user_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict UUtrUPWOTek5u3Yc5XIzdyw3b6wUp0Vs4d3cSg0EgMu45tjivst6ScqMThTZiSw

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict EHC50d8Aqz5YHtVRpdIJWvaMijKhABWIKzx7rsxmj0NbCulQ3c7Pm35yxlA5Dam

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
-- Name: FUNCTION fn_sl_teacher_availability(p_userid integer, p_periodid integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_availability(p_userid integer, p_periodid integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_availability(p_userid integer, p_periodid integer) TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict EHC50d8Aqz5YHtVRpdIJWvaMijKhABWIKzx7rsxmj0NbCulQ3c7Pm35yxlA5Dam

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict uBUZQAIiRDVSbzz9hBBedxYd5cTat103FN7ZuPZjgnBiT8XQAsrLm0TNtqBKlgn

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
-- Name: FUNCTION fn_sl_teacher_availability_for_student(p_teacherid integer, p_periodid integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_availability_for_student(p_teacherid integer, p_periodid integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_availability_for_student(p_teacherid integer, p_periodid integer) TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict uBUZQAIiRDVSbzz9hBBedxYd5cTat103FN7ZuPZjgnBiT8XQAsrLm0TNtqBKlgn

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict hccKaAQ6WwVqNx1zMwH3XTT2IfrmOakrjkNS0nCfrAjQ9F6fFio92zadOnW7Kc3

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
-- Name: FUNCTION fn_sl_teacher_incoming_requests_count(p_user_id integer, p_status_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_count(p_user_id integer, p_status_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_count(p_user_id integer, p_status_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_count(p_user_id integer, p_status_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict hccKaAQ6WwVqNx1zMwH3XTT2IfrmOakrjkNS0nCfrAjQ9F6fFio92zadOnW7Kc3

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict bZHAe4uZHM2ND51P1xvEf69LG3ESqXfVdhBwFbCwwxQyIcW5OF1YQeeXuCWYd3B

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
-- Name: FUNCTION fn_sl_teacher_incoming_requests_page(p_user_id integer, p_status_id integer, p_page integer, p_size integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_page(p_user_id integer, p_status_id integer, p_page integer, p_size integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_page(p_user_id integer, p_status_id integer, p_page integer, p_size integer) TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict bZHAe4uZHM2ND51P1xvEf69LG3ESqXfVdhBwFbCwwxQyIcW5OF1YQeeXuCWYd3B

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict UCivFGy4eei0sGBFSfzQJYIcDxfetQUQczz7ZmiCpgXYMdYSE8oDePoHI48of4z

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
-- Name: FUNCTION fn_sl_teacher_session_attendance(p_user_id integer, p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_attendance(p_user_id integer, p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_attendance(p_user_id integer, p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_attendance(p_user_id integer, p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict UCivFGy4eei0sGBFSfzQJYIcDxfetQUQczz7ZmiCpgXYMdYSE8oDePoHI48of4z

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 8nV0jR4PD94iKXezvBLdjqXsjXmOT83HN2RoKBEGC8snqQDfGanELJW7RJNxCeM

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
-- Name: FUNCTION fn_sl_teacher_session_history_count(p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_count(p_user_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_count(p_user_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_count(p_user_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 8nV0jR4PD94iKXezvBLdjqXsjXmOT83HN2RoKBEGC8snqQDfGanELJW7RJNxCeM

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict uDVJtDIZeuutRXA6dS2Ve2FeEs6LrHVeCnIXdeOCOesVhmweBC3xY8RDTI9sBfZ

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
-- Name: FUNCTION fn_sl_teacher_session_history_detail_attendance(p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_attendance(p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_attendance(p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_attendance(p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict uDVJtDIZeuutRXA6dS2Ve2FeEs6LrHVeCnIXdeOCOesVhmweBC3xY8RDTI9sBfZ

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict k96NDRskuVDAhqtTpndwguPXoi37zMhQwrRA1UyOofWbNuzKh2y0Efil5PcsdD4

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
-- Name: FUNCTION fn_sl_teacher_session_history_detail_base(p_user_id integer, p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_base(p_user_id integer, p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_base(p_user_id integer, p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_base(p_user_id integer, p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict k96NDRskuVDAhqtTpndwguPXoi37zMhQwrRA1UyOofWbNuzKh2y0Efil5PcsdD4

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict uiQbAcsmIaHFL5EnaPDLdaRfzOxglOkOFa3GX4jb79G9Iytvihn7L94PCUZPQyu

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
-- Name: FUNCTION fn_sl_teacher_session_history_detail_performed(p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_performed(p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_performed(p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_performed(p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict uiQbAcsmIaHFL5EnaPDLdaRfzOxglOkOFa3GX4jb79G9Iytvihn7L94PCUZPQyu

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict GzxGUXoRBckchtRAhaxMBJwgKRY0g03OFKWGyfGzk49VNK3EMoBaOsuOBSwaZdv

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
-- Name: FUNCTION fn_sl_teacher_session_history_detail_resources(p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_resources(p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_resources(p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_resources(p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict GzxGUXoRBckchtRAhaxMBJwgKRY0g03OFKWGyfGzk49VNK3EMoBaOsuOBSwaZdv

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 9wzcpAmK4m7UfB2pCxQimzK1BcA8L9ozTbWKOLPHQcID8VmDBJ7sfOW37MCEmAX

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
-- Name: FUNCTION fn_sl_teacher_session_history_detail_virtual_links(p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_virtual_links(p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_virtual_links(p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_virtual_links(p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 9wzcpAmK4m7UfB2pCxQimzK1BcA8L9ozTbWKOLPHQcID8VmDBJ7sfOW37MCEmAX

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict KruYmL60m1qPERSYcUUCOL3K4iVZbeewcSEqh5dfg6H4wbEDhkbfHhtcrjxqI30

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
-- Name: FUNCTION fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict KruYmL60m1qPERSYcUUCOL3K4iVZbeewcSEqh5dfg6H4wbEDhkbfHhtcrjxqI30

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict obBQvYom8MCgKQgmjhsrWOh7T4WJyf7EdvJHSh17LTeaSiactoxt1SAJmRCSYg7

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
-- Name: FUNCTION fn_sl_teacher_session_links(p_user_id integer, p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_links(p_user_id integer, p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_links(p_user_id integer, p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_links(p_user_id integer, p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict obBQvYom8MCgKQgmjhsrWOh7T4WJyf7EdvJHSh17LTeaSiactoxt1SAJmRCSYg7

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict jE7NwnCdeXwCPFjp6i2CQI7r1rP09Cq8tNRTtO5b3HHYNVkfMzHB3vhmfVgBGSh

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
-- Name: FUNCTION fn_sl_teacher_session_request_resources(p_user_id integer, p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_request_resources(p_user_id integer, p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_request_resources(p_user_id integer, p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_request_resources(p_user_id integer, p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict jE7NwnCdeXwCPFjp6i2CQI7r1rP09Cq8tNRTtO5b3HHYNVkfMzHB3vhmfVgBGSh

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict d4bb72ZnhXchQCVBCkO6RUYRlotmheXutvvueTxgbWYnWWdMgqxalYLLITeNnNm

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
-- Name: FUNCTION fn_sl_teacher_session_resources(p_user_id integer, p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_resources(p_user_id integer, p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_resources(p_user_id integer, p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_resources(p_user_id integer, p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict d4bb72ZnhXchQCVBCkO6RUYRlotmheXutvvueTxgbWYnWWdMgqxalYLLITeNnNm

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict yVdSpADbyFXSOS4ye6bc1FGoKSiRsxhGUorkDkWBSg46lSOWKC4SPE6qg15qB6b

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
-- Name: FUNCTION fn_teacher_owns_session(p_user_id integer, p_scheduled_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_teacher_owns_session(p_user_id integer, p_scheduled_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_teacher_owns_session(p_user_id integer, p_scheduled_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_teacher_owns_session(p_user_id integer, p_scheduled_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict yVdSpADbyFXSOS4ye6bc1FGoKSiRsxhGUorkDkWBSg46lSOWKC4SPE6qg15qB6b

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict f8KzAeVOSZhnb5FNiaKvs7vo2YEwanlWvYyAyW11rfJ5xZwevdmVgDyu4g8QgaK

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
-- Name: FUNCTION fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict f8KzAeVOSZhnb5FNiaKvs7vo2YEwanlWvYyAyW11rfJ5xZwevdmVgDyu4g8QgaK

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ILBzL2rdnZpMHrSV3YA4HcjonMGUCGw2RbvVAvh1vwdgrjunQXd5uzhFfhcmKoP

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
-- Name: FUNCTION fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict ILBzL2rdnZpMHrSV3YA4HcjonMGUCGw2RbvVAvh1vwdgrjunQXd5uzhFfhcmKoP

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict tGsRcsboCKLdyRVEhKPuAyl6AAEimU9WUamFIJrWZgK80P55UkoH62ObMlNEr6j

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
-- Name: FUNCTION fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict tGsRcsboCKLdyRVEhKPuAyl6AAEimU9WUamFIJrWZgK80P55UkoH62ObMlNEr6j

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict zF4HpYo5YG4oMyBKyTAvWhZsJqgTmRkc6vOaFSxgeZHSVI0DPoBqE9assImfCc1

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
-- Name: FUNCTION fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict zF4HpYo5YG4oMyBKyTAvWhZsJqgTmRkc6vOaFSxgeZHSVI0DPoBqE9assImfCc1

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict faTnNb6GA5mszCRNbDdGACydjJemK5XPilh3qdx7Zz0LeaaVNzfB9n9zbuiRdOm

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
-- Name: FUNCTION fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict faTnNb6GA5mszCRNbDdGACydjJemK5XPilh3qdx7Zz0LeaaVNzfB9n9zbuiRdOm

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict oVhIgT609V0brUBUG7HZ308eNkRFbUHjjA7bIFC3VNdBOHM6Jph8y8ZomIsCSiL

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
-- Name: FUNCTION fn_tx_teacher_reject_request(p_user_id integer, p_request_id integer, p_reason text); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reject_request(p_user_id integer, p_request_id integer, p_reason text) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reject_request(p_user_id integer, p_request_id integer, p_reason text) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reject_request(p_user_id integer, p_request_id integer, p_reason text) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict oVhIgT609V0brUBUG7HZ308eNkRFbUHjjA7bIFC3VNdBOHM6Jph8y8ZomIsCSiL

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict vh7G2qKej5Kkn7mpKesMwdQh6wmgqzD5hmB5XBZuGlZNVQafUg4N413EFMIoyvl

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
-- Name: FUNCTION fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict vh7G2qKej5Kkn7mpKesMwdQh6wmgqzD5hmB5XBZuGlZNVQafUg4N413EFMIoyvl

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Ux892gFYtaZzLt4UTM4lHuyEnubakEfYK2Y78fVwvZnHmu6JIax0z60u8rcok9j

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
-- Name: FUNCTION fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict Ux892gFYtaZzLt4UTM4lHuyEnubakEfYK2Y78fVwvZnHmu6JIax0z60u8rcok9j

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict PPoiBx3DwaZLonEcmbzCEAhzKxkPfwO1Yqjd1fJMazeId98DtVLDNLfESSCL6Yw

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
-- Name: FUNCTION fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict PPoiBx3DwaZLonEcmbzCEAhzKxkPfwO1Yqjd1fJMazeId98DtVLDNLfESSCL6Yw

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict cUV8RbFAc3UPHN819rFCF75QiaWziXqxJHV9Elz2uQ3PhdFviDyUrcS1DXahPGH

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
-- Name: FUNCTION fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date text, p_time_slot_id integer, p_modality_id integer, p_estimated_duration text, p_reason text, p_work_area_type_id integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict cUV8RbFAc3UPHN819rFCF75QiaWziXqxJHV9Elz2uQ3PhdFviDyUrcS1DXahPGH

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Eyr7LDcCi4ftG7k6DRUlMBysKNWZa8H7WiMJbcxLQaxuxqVcSPGOCVHiSVpa5PT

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
-- Name: FUNCTION fn_tx_teacher_save_availability(p_userid integer, p_periodid integer, p_slots jsonb); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_save_availability(p_userid integer, p_periodid integer, p_slots jsonb) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_save_availability(p_userid integer, p_periodid integer, p_slots jsonb) TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict Eyr7LDcCi4ftG7k6DRUlMBysKNWZa8H7WiMJbcxLQaxuxqVcSPGOCVHiSVpa5PT

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict dxxuQfJxGfyb3nbOzsMamFGWWYTk1D7c2LIpGhvoLZR0b46gTSvBnGlJhuGZQQ1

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
-- Name: FUNCTION fn_up_cancelar_solicitud_estudiante(p_user_id integer, p_request_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_up_cancelar_solicitud_estudiante(p_user_id integer, p_request_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_up_cancelar_solicitud_estudiante(p_user_id integer, p_request_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict dxxuQfJxGfyb3nbOzsMamFGWWYTk1D7c2LIpGhvoLZR0b46gTSvBnGlJhuGZQQ1

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict id3ApbxGaN5y4nUKdo8VeoDbIac7hlXP2SHhPfOU9GyCB9SembBxmdB2bFr8ZD5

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
-- Name: FUNCTION fn_up_responder_invitacion_grupal(p_user_id integer, p_participant_id integer, p_accept boolean); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_up_responder_invitacion_grupal(p_user_id integer, p_participant_id integer, p_accept boolean) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_up_responder_invitacion_grupal(p_user_id integer, p_participant_id integer, p_accept boolean) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict id3ApbxGaN5y4nUKdo8VeoDbIac7hlXP2SHhPfOU9GyCB9SembBxmdB2bFr8ZD5

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict f5FlaH4C0UVahpWb9DPaZcYDfHJLAsjvvGh4npU04MC9u6ErdcKdn3Cbdy4zivQ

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
-- Name: PROCEDURE sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE reforzamiento.sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean) TO l_pedro_gestor;
GRANT ALL ON PROCEDURE reforzamiento.sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean) TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict f5FlaH4C0UVahpWb9DPaZcYDfHJLAsjvvGh4npU04MC9u6ErdcKdn3Cbdy4zivQ

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict BsBFNNGtsnljXr1hagwWumc1CuTuggaXJiI1bsXFftx32lbVdPAJZC9aHc3b5hX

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
-- Name: FUNCTION fn_credenciales_batch(p_idrol integer); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_credenciales_batch(p_idrol integer) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_credenciales_batch(p_idrol integer) TO role_administrador;
GRANT ALL ON FUNCTION seguridad.fn_credenciales_batch(p_idrol integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict BsBFNNGtsnljXr1hagwWumc1CuTuggaXJiI1bsXFftx32lbVdPAJZC9aHc3b5hX

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Ifl2Boe6uEifhYXTTZVq4sTJjpS0DNEhvLxrXBUSgpSZWG1263TrShpMsgrvI3c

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
-- Name: FUNCTION fn_credenciales_batch(p_nombre_rol character varying); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_credenciales_batch(p_nombre_rol character varying) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_credenciales_batch(p_nombre_rol character varying) TO role_administrador;
GRANT ALL ON FUNCTION seguridad.fn_credenciales_batch(p_nombre_rol character varying) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict Ifl2Boe6uEifhYXTTZVq4sTJjpS0DNEhvLxrXBUSgpSZWG1263TrShpMsgrvI3c

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict C53i2hom6ieDqRj5GX1DtFCnhmqy65TefmBVM7siywtnMCHvQluPHRr0cVKWicS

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
-- Name: FUNCTION fn_generar_nombreusuario(p_nombres text, p_apellidos text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_generar_nombreusuario(p_nombres text, p_apellidos text) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_generar_nombreusuario(p_nombres text, p_apellidos text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict C53i2hom6ieDqRj5GX1DtFCnhmqy65TefmBVM7siywtnMCHvQluPHRr0cVKWicS

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict XQAxo1MlFAqCbcSl9RbkNXURqkRFH7FpCjPiVebTt07fKTyJ1gad64vtjck0oE9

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
-- Name: FUNCTION fn_get_config_correo_activa(p_master_key text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_get_config_correo_activa(p_master_key text) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_get_config_correo_activa(p_master_key text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict XQAxo1MlFAqCbcSl9RbkNXURqkRFH7FpCjPiVebTt07fKTyJ1gad64vtjck0oE9

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict qyoOhduXKIA6ogqIHaKal3nGsG1pTmlvU6Lc0KOoKQEhfjq1UeDmQeG4DtqmtPH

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
-- Name: FUNCTION fn_get_server_credential(p_idusuario integer, p_master_key text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

REVOKE ALL ON FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) FROM PUBLIC;
GRANT ALL ON FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict qyoOhduXKIA6ogqIHaKal3nGsG1pTmlvU6Lc0KOoKQEhfjq1UeDmQeG4DtqmtPH

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict KFk85aVrlWUVXB9B7VwaazNZYNxFntj0xSMdVJRTm5LMNcbOKI82r6gyVJu63wr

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
-- Name: FUNCTION fn_normalizar_texto(p_texto text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_normalizar_texto(p_texto text) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_normalizar_texto(p_texto text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict KFk85aVrlWUVXB9B7VwaazNZYNxFntj0xSMdVJRTm5LMNcbOKI82r6gyVJu63wr

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 1DMerfsRxBySkakncHsEyrL77lu73eBRxno54E9ETDzKTIW8Udnh9f3Vijcejd5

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
-- Name: FUNCTION fn_sl_auditoriaacceso(); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_auditoriaacceso() TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 1DMerfsRxBySkakncHsEyrL77lu73eBRxno54E9ETDzKTIW8Udnh9f3Vijcejd5

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 0WeHwWnd7ns5UPoVsxC6iAi7h1naiJQTaMbcqIYe8fmXoXwzBWm7hltCZmIBbUZ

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
-- Name: FUNCTION fn_sl_auditoriadatos(p_fechafiltro date); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_auditoriadatos(p_fechafiltro date) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 0WeHwWnd7ns5UPoVsxC6iAi7h1naiJQTaMbcqIYe8fmXoXwzBWm7hltCZmIBbUZ

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict II088Tfux3dbdeDv4R0TY2dCizjsMxbalgDHHivIi6wR4vip2IckFgyrLIL1vvM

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
-- Name: FUNCTION fn_sl_datos_tablas_maestras(p_esquematabla text, p_filtro text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_datos_tablas_maestras(p_esquematabla text, p_filtro text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict II088Tfux3dbdeDv4R0TY2dCizjsMxbalgDHHivIi6wR4vip2IckFgyrLIL1vvM

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict TLGjtdB7cXhJilXCI1Ti3y486jUHk7DjiH5vfNRqh9Tq8HeLzeReZr1qchHrD0a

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
-- Name: FUNCTION fn_sl_gconfiguracioncorreo(p_filtro_texto text, p_estado boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_gconfiguracioncorreo(p_filtro_texto text, p_estado boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict TLGjtdB7cXhJilXCI1Ti3y486jUHk7DjiH5vfNRqh9Tq8HeLzeReZr1qchHrD0a

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict zQpjY8joCOclElMQrQmpT1Hhn5PmqUwjJlIIUGLodMMgAFyGXBqLGJIa5bPB2jX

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
-- Name: FUNCTION fn_sl_groles(p_filtro_texto text, p_estado boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_groles(p_filtro_texto text, p_estado boolean) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_sl_groles(p_filtro_texto text, p_estado boolean) TO role_admin;
GRANT ALL ON FUNCTION seguridad.fn_sl_groles(p_filtro_texto text, p_estado boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict zQpjY8joCOclElMQrQmpT1Hhn5PmqUwjJlIIUGLodMMgAFyGXBqLGJIa5bPB2jX

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict e7QFYup5gjOSlpymRfT2CBAepi4rYAAXPoqU5cAbZagJ8IMqWuiNVUVmElHT7EU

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
-- Name: FUNCTION fn_sl_gusuarios(p_filtro_usuario text, p_fecha date, p_estado boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_gusuarios(p_filtro_usuario text, p_fecha date, p_estado boolean) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_sl_gusuarios(p_filtro_usuario text, p_fecha date, p_estado boolean) TO role_admin;
GRANT ALL ON FUNCTION seguridad.fn_sl_gusuarios(p_filtro_usuario text, p_fecha date, p_estado boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict e7QFYup5gjOSlpymRfT2CBAepi4rYAAXPoqU5cAbZagJ8IMqWuiNVUVmElHT7EU

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict HKGYzStUZXLPgUGZRruFtpHn1mdFhdyjeYvk60O4FmQJrrjOGYbruB3OMC0WlDd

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
-- Name: FUNCTION fn_sl_logoinstitucion(); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_logoinstitucion() TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict HKGYzStUZXLPgUGZRruFtpHn1mdFhdyjeYvk60O4FmQJrrjOGYbruB3OMC0WlDd

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict ysy4FpdyW0hhUGuVDlrIms2pJpSh1kweLxYZrdDMfAT4MmMVjIpsUBpOnQSLg6L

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
-- Name: FUNCTION fn_sl_privilegios_tablas_roles(rol text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_privilegios_tablas_roles(rol text) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_sl_privilegios_tablas_roles(rol text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict ysy4FpdyW0hhUGuVDlrIms2pJpSh1kweLxYZrdDMfAT4MmMVjIpsUBpOnQSLg6L

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict VhR8KaVof0FH0GZJ2FObmgqPMzylTusKlj6XWsLjNIlEFH5h4EXc0iC2sgRfblf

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
-- Name: FUNCTION fn_sl_rolservidor_rolapp(); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_rolservidor_rolapp() TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict VhR8KaVof0FH0GZJ2FObmgqPMzylTusKlj6XWsLjNIlEFH5h4EXc0iC2sgRfblf

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict FPUVKj43zRavf66ZRFByIYUBeMELnuiFctGdEFOy7CaOuHCOEEO5R2tuL8uFzUm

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
-- Name: FUNCTION fn_sl_tablas_maestras(); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_tablas_maestras() TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_sl_tablas_maestras() TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict FPUVKj43zRavf66ZRFByIYUBeMELnuiFctGdEFOy7CaOuHCOEEO5R2tuL8uFzUm

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict sJ2XRLBdaKJXMu6qmMrhefM4pWzI2ThuaTHKQrcHRVTFv50YYTGAFlIpKwMBi0d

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
-- Name: FUNCTION fn_sl_up_configuracioncorreo(p_idconfiguracioncorreo integer); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_up_configuracioncorreo(p_idconfiguracioncorreo integer) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict sJ2XRLBdaKJXMu6qmMrhefM4pWzI2ThuaTHKQrcHRVTFv50YYTGAFlIpKwMBi0d

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict PTXqa9tldf5B6KHEElqzGApcmVZt9rZbvQEXoN0zsLDJFGWjOl9SnvMfaigGrz5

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
-- Name: FUNCTION fn_sl_up_gusuariosroles(p_iduserg integer); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_up_gusuariosroles(p_iduserg integer) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_sl_up_gusuariosroles(p_iduserg integer) TO role_admin;
GRANT ALL ON FUNCTION seguridad.fn_sl_up_gusuariosroles(p_iduserg integer) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict PTXqa9tldf5B6KHEElqzGApcmVZt9rZbvQEXoN0zsLDJFGWjOl9SnvMfaigGrz5

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict gaLRvEnji3MBUS1u0f2bqkneuXdCYcbaz1kahxDSkUE1vDWRW2mA1FFFO3aHOXr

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
-- Name: FUNCTION fn_vlinteger_usuarioidusuario(p_usuario text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_vlinteger_usuarioidusuario(p_usuario text) TO l_pedro_gestor;
GRANT ALL ON FUNCTION seguridad.fn_vlinteger_usuarioidusuario(p_usuario text) TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict gaLRvEnji3MBUS1u0f2bqkneuXdCYcbaz1kahxDSkUE1vDWRW2mA1FFFO3aHOXr

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict d2hTrLdfRThaSHuSotzhamZGmNDiJGf6SCdPzt2g6ruhiGoz6GQPp2GKVCf9aht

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
-- Name: PROCEDURE sp_in_configuracioncorreo(IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_in_configuracioncorreo(IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict d2hTrLdfRThaSHuSotzhamZGmNDiJGf6SCdPzt2g6ruhiGoz6GQPp2GKVCf9aht

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict r6wHl8cB4ehioxyIwXqTuUyT9YJhI1qHsHD9CPs22zidrocYaUA07HCbJpmpVLd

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
-- Name: PROCEDURE sp_in_creargrol(IN p_grol character varying, IN p_descripcion text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_in_creargrol(IN p_grol character varying, IN p_descripcion text, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;
GRANT ALL ON PROCEDURE seguridad.sp_in_creargrol(IN p_grol character varying, IN p_descripcion text, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict r6wHl8cB4ehioxyIwXqTuUyT9YJhI1qHsHD9CPs22zidrocYaUA07HCbJpmpVLd

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict m8A8ctRUzRSWAii7fR2PdGsCDp9jS7x8JccKUDwI5EDPJG0K8Hw0t7eJfD2KbnT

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
-- Name: PROCEDURE sp_in_creargusuario(IN p_gusuario character varying, IN p_gcontrasena text, IN p_roles text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_in_creargusuario(IN p_gusuario character varying, IN p_gcontrasena text, IN p_roles text, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict m8A8ctRUzRSWAii7fR2PdGsCDp9jS7x8JccKUDwI5EDPJG0K8Hw0t7eJfD2KbnT

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict y9kh5lRIpRB40KZgm5e2Ni8XnJSbgRd81qnhhdd36YIcdMAYkpueIUbK1n1ypIP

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
-- Name: PROCEDURE sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;
GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;
GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict y9kh5lRIpRB40KZgm5e2Ni8XnJSbgRd81qnhhdd36YIcdMAYkpueIUbK1n1ypIP

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict eCGRLqHgmEBXEnFVHn2MMzIeObwTF4tcG6iy0gDAWhyV1SUHMZ2pGi3QqOoqlnf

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
-- Name: PROCEDURE sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;
GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;
GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict eCGRLqHgmEBXEnFVHn2MMzIeObwTF4tcG6iy0gDAWhyV1SUHMZ2pGi3QqOoqlnf

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict GDFPtRdcgtB84WfGdnJXBA5fTG7H7GpbXsdqivrzd91RPea6s36QueLjFatUQjO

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
-- Name: PROCEDURE sp_in_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_in_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict GDFPtRdcgtB84WfGdnJXBA5fTG7H7GpbXsdqivrzd91RPea6s36QueLjFatUQjO

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 5VhgZWaIGKi3Cv8rc9OWhaIPj57gnZ0FmPdqV8v0pbM843US6qSCy9U0LUmEHKT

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
-- Name: PROCEDURE sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying) TO role_estudiante;
GRANT ALL ON PROCEDURE seguridad.sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying) TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict 5VhgZWaIGKi3Cv8rc9OWhaIPj57gnZ0FmPdqV8v0pbM843US6qSCy9U0LUmEHKT

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict jmOa68QIlRqARLrrnPGqPUfriQ7qF5ccXccO2IHzFu3JDZ7lLtsijigxJ32B4nY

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
-- Name: PROCEDURE sp_up_cambiar_contrasena(IN p_idusuario integer, IN p_contrasena_actual text, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_cambiar_contrasena(IN p_idusuario integer, IN p_contrasena_actual text, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict jmOa68QIlRqARLrrnPGqPUfriQ7qF5ccXccO2IHzFu3JDZ7lLtsijigxJ32B4nY

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict BxNOGfJU9nPyVczTLQYizhwFMjYrRW0X5zD4nd5FJVS9S9ddof8plOFaDgsiYxr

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
-- Name: PROCEDURE sp_up_configuracioncorreo(IN p_idconfiguracioncorreo integer, IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_configuracioncorreo(IN p_idconfiguracioncorreo integer, IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict BxNOGfJU9nPyVczTLQYizhwFMjYrRW0X5zD4nd5FJVS9S9ddof8plOFaDgsiYxr

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict H78IilOecVRI7hCiJhYRigcVsotmEJi6nTfXqmqj6EbaP3wfR1ycq4e30aNh5sa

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
-- Name: PROCEDURE sp_up_grol(IN p_idgrol integer, IN p_grol character varying, IN p_descripcion text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_grol(IN p_idgrol integer, IN p_grol character varying, IN p_descripcion text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;
GRANT ALL ON PROCEDURE seguridad.sp_up_grol(IN p_idgrol integer, IN p_grol character varying, IN p_descripcion text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict H78IilOecVRI7hCiJhYRigcVsotmEJi6nTfXqmqj6EbaP3wfR1ycq4e30aNh5sa

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict eQ4vLEb6fIPIFGBcugPQsS4jmoKhtvtFEuBPRkXbghDb4oqwgNsa0JQRjbyv56o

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
-- Name: PROCEDURE sp_up_gusuario(IN p_json_usuario text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_gusuario(IN p_json_usuario text, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;
GRANT ALL ON PROCEDURE seguridad.sp_up_gusuario(IN p_json_usuario text, OUT p_mensaje text, OUT p_exito boolean) TO role_admin;
GRANT ALL ON PROCEDURE seguridad.sp_up_gusuario(IN p_json_usuario text, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict eQ4vLEb6fIPIFGBcugPQsS4jmoKhtvtFEuBPRkXbghDb4oqwgNsa0JQRjbyv56o

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict jd8nXe7aHS2mysRe9B5SBzJi9jVgZCpdgumTFeeOCcPesiuPNeJDg8NeZHtNjMm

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
-- Name: PROCEDURE sp_up_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict jd8nXe7aHS2mysRe9B5SBzJi9jVgZCpdgumTFeeOCcPesiuPNeJDg8NeZHtNjMm

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict FA0zQka2EnVyb62yMOHYaIDsFjYnmjjLhhRNBQLqTlJ3etzPoF9haqp8Ja5WL4y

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
-- Name: PROCEDURE sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict FA0zQka2EnVyb62yMOHYaIDsFjYnmjjLhhRNBQLqTlJ3etzPoF9haqp8Ja5WL4y

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict IkwdPrygggJbl2JjCtWpKaTlY0RjzKaS2GfDSIgkQ5q3hmuvMBqJGXZVsg1Mzp0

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
-- Name: PROCEDURE sp_up_recuperar_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_recuperar_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict IkwdPrygggJbl2JjCtWpKaTlY0RjzKaS2GfDSIgkQ5q3hmuvMBqJGXZVsg1Mzp0

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict psAnLh4oJt3Gg8k2eqoOzkt7t6XK3ZXkKqyxnfiC1AiEa6bpMkx3uaSlPzhoJBp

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
-- Name: TABLE tbareasacademicas; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbareasacademicas TO role_administrador;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_estudiante;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_coordinador;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_docente;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_gestor_espacios_fisicos;
GRANT SELECT,DELETE ON TABLE academico.tbareasacademicas TO role_probando;
GRANT SELECT,INSERT ON TABLE academico.tbareasacademicas TO role_futbolista;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_barbaro10101;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict psAnLh4oJt3Gg8k2eqoOzkt7t6XK3ZXkKqyxnfiC1AiEa6bpMkx3uaSlPzhoJBp

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict CWvZdp8Obf3APghZQ77ogbRc1ALPC9Zsqj74b6AIBNhrsx3lajeF7AHWf8TQbF9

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
-- Name: SEQUENCE tbareasacademicas_idareaacademica_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbareasacademicas_idareaacademica_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbareasacademicas_idareaacademica_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict CWvZdp8Obf3APghZQ77ogbRc1ALPC9Zsqj74b6AIBNhrsx3lajeF7AHWf8TQbF9

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict B7yKc5i4bS4OCvGYfllL1yIsNuss0zJEgCXOkAyQXx7mbayFAozQAAB0OIRed8g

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
-- Name: TABLE tbasignaturacarreras; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbasignaturacarreras TO role_administrador;
GRANT SELECT ON TABLE academico.tbasignaturacarreras TO role_estudiante;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.tbasignaturacarreras TO role_coordinador;
GRANT SELECT ON TABLE academico.tbasignaturacarreras TO role_docente;
GRANT INSERT,DELETE ON TABLE academico.tbasignaturacarreras TO role_probando;
GRANT INSERT ON TABLE academico.tbasignaturacarreras TO role_barbaro10101;
GRANT SELECT ON TABLE academico.tbasignaturacarreras TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict B7yKc5i4bS4OCvGYfllL1yIsNuss0zJEgCXOkAyQXx7mbayFAozQAAB0OIRed8g

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict HqX1B6qElggAcYzR771wV5FBB9czcgzsETXqKynfNpsH8Qxnu7ukhEg6H2AfIJq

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
-- Name: SEQUENCE tbasignaturacarreras_idasignaturacarrera_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbasignaturacarreras_idasignaturacarrera_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbasignaturacarreras_idasignaturacarrera_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict HqX1B6qElggAcYzR771wV5FBB9czcgzsETXqKynfNpsH8Qxnu7ukhEg6H2AfIJq

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict BNs5HmuBA3NLfVTIp0UIhXF5FmhwbRvGJFC7o1XztPmFIw7dZhPf424uIykr2xI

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
-- Name: TABLE tbasignaturas; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbasignaturas TO role_administrador;
GRANT SELECT ON TABLE academico.tbasignaturas TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.tbasignaturas TO role_coordinador;
GRANT SELECT ON TABLE academico.tbasignaturas TO role_docente;
GRANT INSERT,DELETE,UPDATE ON TABLE academico.tbasignaturas TO role_probando;
GRANT INSERT ON TABLE academico.tbasignaturas TO role_barbaro10101;
GRANT SELECT ON TABLE academico.tbasignaturas TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict BNs5HmuBA3NLfVTIp0UIhXF5FmhwbRvGJFC7o1XztPmFIw7dZhPf424uIykr2xI

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict g8074U3qomAsqQWfupMnXaUd2bkFLEGx3CDFvFWK4LEeas37daw9zNdS5Pxtl71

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
-- Name: SEQUENCE tbasignaturas_idasignatura_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbasignaturas_idasignatura_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbasignaturas_idasignatura_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict g8074U3qomAsqQWfupMnXaUd2bkFLEGx3CDFvFWK4LEeas37daw9zNdS5Pxtl71

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict DbUrtVZhcWjPYJNVI8UaxeQ01XIyMnhazVDHc39JM5vOFoDXxLbS2yvkyQRaTyI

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
-- Name: TABLE tbcarreras; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbcarreras TO role_administrador;
GRANT SELECT ON TABLE academico.tbcarreras TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.tbcarreras TO role_coordinador;
GRANT SELECT ON TABLE academico.tbcarreras TO role_docente;
GRANT INSERT,DELETE,UPDATE ON TABLE academico.tbcarreras TO role_probando;
GRANT SELECT ON TABLE academico.tbcarreras TO role_barbaro10101;
GRANT SELECT ON TABLE academico.tbcarreras TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict DbUrtVZhcWjPYJNVI8UaxeQ01XIyMnhazVDHc39JM5vOFoDXxLbS2yvkyQRaTyI

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 6Uz33ktMkPpCYIt0F1oZAS1l3iwDrZgTRLvPje8AO62gB62DqGEMZKyTOIqLjjV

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
-- Name: SEQUENCE tbcarreras_idcarrera_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbcarreras_idcarrera_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbcarreras_idcarrera_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 6Uz33ktMkPpCYIt0F1oZAS1l3iwDrZgTRLvPje8AO62gB62DqGEMZKyTOIqLjjV

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict lDDSaZ62lJRTVzE4HeyOycb2JOVfpgjtBJL6EXI1WVquBnTnGccfCXuHn5aOtMJ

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
-- Name: TABLE tbclases; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbclases TO role_administrador;
GRANT SELECT ON TABLE academico.tbclases TO role_estudiante;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.tbclases TO role_coordinador;
GRANT SELECT ON TABLE academico.tbclases TO role_docente;
GRANT SELECT ON TABLE academico.tbclases TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict lDDSaZ62lJRTVzE4HeyOycb2JOVfpgjtBJL6EXI1WVquBnTnGccfCXuHn5aOtMJ

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 7z2BuAFWdMETufmIHsQoEEbLFhwhZV5j9bcG1DEBCm1iKZPSI3bgpFgWD5Z8trM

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
-- Name: SEQUENCE tbclases_idclase_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbclases_idclase_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbclases_idclase_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 7z2BuAFWdMETufmIHsQoEEbLFhwhZV5j9bcG1DEBCm1iKZPSI3bgpFgWD5Z8trM

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict R58tIfiUIAigsjK93BoUv0ajgMs3tJUAtBg5YLedP7WtFydQsRSE0gL2EC30Vzd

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
-- Name: TABLE tbcoordinaciones; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbcoordinaciones TO role_administrador;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.tbcoordinaciones TO role_coordinador;
GRANT SELECT ON TABLE academico.tbcoordinaciones TO role_docente;
GRANT SELECT ON TABLE academico.tbcoordinaciones TO role_pruebaprese;
GRANT SELECT ON TABLE academico.tbcoordinaciones TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict R58tIfiUIAigsjK93BoUv0ajgMs3tJUAtBg5YLedP7WtFydQsRSE0gL2EC30Vzd

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict YyRGi8SPeo04zI9dJOxaWkLa8qiW9NNkICyznSEh54LkTOhXAavDlDTHVVCfKcK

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
-- Name: SEQUENCE tbcoordinaciones_idcoordinacion_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbcoordinaciones_idcoordinacion_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbcoordinaciones_idcoordinacion_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict YyRGi8SPeo04zI9dJOxaWkLa8qiW9NNkICyznSEh54LkTOhXAavDlDTHVVCfKcK

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict gCSL9YUzEiMZT774aGGTsy7PexQCd1BHaOXZtKnszhby3aGQCfmWf2hj7by0DJp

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
-- Name: TABLE tbdetallematricula; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbdetallematricula TO role_administrador;
GRANT SELECT ON TABLE academico.tbdetallematricula TO role_estudiante;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.tbdetallematricula TO role_coordinador;
GRANT SELECT ON TABLE academico.tbdetallematricula TO role_docente;
GRANT SELECT ON TABLE academico.tbdetallematricula TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict gCSL9YUzEiMZT774aGGTsy7PexQCd1BHaOXZtKnszhby3aGQCfmWf2hj7by0DJp

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict IeK2b1wWippNccenVj5TdI1ctUVDsJPkkpEgxPu7Md9rhAmbWgyr8u7Zf2HcDtQ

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
-- Name: SEQUENCE tbdetallematricula_iddetallematricula_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbdetallematricula_iddetallematricula_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbdetallematricula_iddetallematricula_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict IeK2b1wWippNccenVj5TdI1ctUVDsJPkkpEgxPu7Md9rhAmbWgyr8u7Zf2HcDtQ

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict lAxylPtkVVWiyEkD01sIx9urES50uW10F6mP8yM5kZb720O19lzOVkhH9xfgaah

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
-- Name: TABLE tbdocentes; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbdocentes TO role_administrador;
GRANT SELECT ON TABLE academico.tbdocentes TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.tbdocentes TO role_coordinador;
GRANT SELECT ON TABLE academico.tbdocentes TO role_docente;
GRANT SELECT ON TABLE academico.tbdocentes TO role_pruebaprese;
GRANT SELECT ON TABLE academico.tbdocentes TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict lAxylPtkVVWiyEkD01sIx9urES50uW10F6mP8yM5kZb720O19lzOVkhH9xfgaah

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict IceN0M1pjXBowGZAQfe7IYNl4ccrxAKT6hYxr07kbcE9A8P6I4QclvD2ksHliwa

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
-- Name: SEQUENCE tbdocentes_iddocente_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbdocentes_iddocente_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbdocentes_iddocente_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict IceN0M1pjXBowGZAQfe7IYNl4ccrxAKT6hYxr07kbcE9A8P6I4QclvD2ksHliwa

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 9JN8jFIddNhnJPcmQI3L8XcoDl4rtBcot7LWZhCaXYD6oYC5b2Y8FVfJ6ndpR1W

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
-- Name: TABLE tbestudiantes; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbestudiantes TO role_administrador;
GRANT SELECT ON TABLE academico.tbestudiantes TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.tbestudiantes TO role_coordinador;
GRANT SELECT ON TABLE academico.tbestudiantes TO role_docente;
GRANT SELECT ON TABLE academico.tbestudiantes TO role_pruebaprese;
GRANT SELECT ON TABLE academico.tbestudiantes TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 9JN8jFIddNhnJPcmQI3L8XcoDl4rtBcot7LWZhCaXYD6oYC5b2Y8FVfJ6ndpR1W

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict UKkglTwNpAXQTxmnQg5UcQH6HzRE1kyW5kIzZR80AqOdce0ovTdxLa2SuaHbWQg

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
-- Name: SEQUENCE tbestudiantes_idestudiante_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbestudiantes_idestudiante_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbestudiantes_idestudiante_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict UKkglTwNpAXQTxmnQg5UcQH6HzRE1kyW5kIzZR80AqOdce0ovTdxLa2SuaHbWQg

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 8w827nw0GF9wkzbcevosQw4M2w4K6xD3vfmOygPWr86TJVAuk388PkG1rKD8XS9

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
-- Name: TABLE tbfranjashorarias; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbfranjashorarias TO role_administrador;
GRANT SELECT ON TABLE academico.tbfranjashorarias TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.tbfranjashorarias TO role_coordinador;
GRANT SELECT ON TABLE academico.tbfranjashorarias TO role_docente;
GRANT SELECT ON TABLE academico.tbfranjashorarias TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE academico.tbfranjashorarias TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict 8w827nw0GF9wkzbcevosQw4M2w4K6xD3vfmOygPWr86TJVAuk388PkG1rKD8XS9

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 6HH8KggJVpSvqlyFMJNJ3fXXSgrN9ARViMZE0fPY9nqHoLZzveRIOvL2GLk8zAv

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
-- Name: SEQUENCE tbfranjashorarias_idfranjahoraria_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbfranjashorarias_idfranjahoraria_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbfranjashorarias_idfranjahoraria_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 6HH8KggJVpSvqlyFMJNJ3fXXSgrN9ARViMZE0fPY9nqHoLZzveRIOvL2GLk8zAv

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict cNYLiAustyMjYNgce1jnfmbY2yCbVOhU4ht5Taoj2NhprYUch3q1Uke01UccgmU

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
-- Name: TABLE tbhorarioclases; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.tbhorarioclases TO role_estudiante;
GRANT SELECT ON TABLE academico.tbhorarioclases TO role_docente;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.tbhorarioclases TO role_coordinador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbhorarioclases TO role_administrador;
GRANT SELECT ON TABLE academico.tbhorarioclases TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict cNYLiAustyMjYNgce1jnfmbY2yCbVOhU4ht5Taoj2NhprYUch3q1Uke01UccgmU

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict B2YLKt3o5aDtYDNwkPYJeIwMfaAEkJtD90M7DFpNZPmtTCjsjT4tarjcHzkGzGP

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
-- Name: SEQUENCE tbhorarioclases_idhorarioclases_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbhorarioclases_idhorarioclases_seq TO role_coordinador;
GRANT ALL ON SEQUENCE academico.tbhorarioclases_idhorarioclases_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict B2YLKt3o5aDtYDNwkPYJeIwMfaAEkJtD90M7DFpNZPmtTCjsjT4tarjcHzkGzGP

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict LhYsyOfcrH2mlukHZ8hvgCb6OSoKKZRXcNlXDRSMRyibp1yZnkaJ8iSpnt6tX2B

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
-- Name: TABLE tbmatriculas; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbmatriculas TO role_administrador;
GRANT SELECT ON TABLE academico.tbmatriculas TO role_estudiante;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.tbmatriculas TO role_coordinador;
GRANT SELECT ON TABLE academico.tbmatriculas TO role_docente;
GRANT SELECT ON TABLE academico.tbmatriculas TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict LhYsyOfcrH2mlukHZ8hvgCb6OSoKKZRXcNlXDRSMRyibp1yZnkaJ8iSpnt6tX2B

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 2QCkBLcqzDgpSoyhAdSfpnF7zrqxXladuhEZf3Cx0mfJCuiTeG01TNP7XY2EJXi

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
-- Name: SEQUENCE tbmatriculas_idmatricula_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbmatriculas_idmatricula_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbmatriculas_idmatricula_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 2QCkBLcqzDgpSoyhAdSfpnF7zrqxXladuhEZf3Cx0mfJCuiTeG01TNP7XY2EJXi

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict u1wtbXQuhRscex885kUcqNeu1tJxRNogAD2cTeEOWSzPwmWbNEFDZHxUX9Wi8Nm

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
-- Name: TABLE tbmodalidades; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbmodalidades TO role_administrador;
GRANT SELECT ON TABLE academico.tbmodalidades TO role_estudiante;
GRANT SELECT ON TABLE academico.tbmodalidades TO role_coordinador;
GRANT SELECT ON TABLE academico.tbmodalidades TO role_docente;
GRANT SELECT ON TABLE academico.tbmodalidades TO role_pruebaprese;
GRANT SELECT ON TABLE academico.tbmodalidades TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict u1wtbXQuhRscex885kUcqNeu1tJxRNogAD2cTeEOWSzPwmWbNEFDZHxUX9Wi8Nm

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict SjoRQj2iZQu1TTxdFRlOSNpvf7dU2uPY8Q8jeImeMe3wz6QDyzhSsAH0j5weC4B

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
-- Name: SEQUENCE tbmodalidades_idmodalidad_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbmodalidades_idmodalidad_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbmodalidades_idmodalidad_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict SjoRQj2iZQu1TTxdFRlOSNpvf7dU2uPY8Q8jeImeMe3wz6QDyzhSsAH0j5weC4B

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ha0Kiho8P7et7pjTmaqsgAynZnp3jbpU7ilafpVYB5o2THvmhFQBh3zwgDsxcrK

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
-- Name: TABLE tbparalelos; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbparalelos TO role_administrador;
GRANT SELECT ON TABLE academico.tbparalelos TO role_estudiante;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.tbparalelos TO role_coordinador;
GRANT SELECT ON TABLE academico.tbparalelos TO role_docente;
GRANT SELECT ON TABLE academico.tbparalelos TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict ha0Kiho8P7et7pjTmaqsgAynZnp3jbpU7ilafpVYB5o2THvmhFQBh3zwgDsxcrK

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict pmANegwUhflDHcSg2JcrMFWEgE1DJeYypdqeFFWhHwK3rREg14PvmSljhlVNK3I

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
-- Name: SEQUENCE tbparalelos_idparalelo_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbparalelos_idparalelo_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbparalelos_idparalelo_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict pmANegwUhflDHcSg2JcrMFWEgE1DJeYypdqeFFWhHwK3rREg14PvmSljhlVNK3I

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict hYdGYrPnKt5jq1G0iBgrDoyvi8zkWx7BfEtyq6PWqjhiVxfwf9dVQj52YLMeiXn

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
-- Name: TABLE tbperiodos; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbperiodos TO role_administrador;
GRANT SELECT ON TABLE academico.tbperiodos TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.tbperiodos TO role_coordinador;
GRANT SELECT ON TABLE academico.tbperiodos TO role_docente;
GRANT SELECT ON TABLE academico.tbperiodos TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE academico.tbperiodos TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict hYdGYrPnKt5jq1G0iBgrDoyvi8zkWx7BfEtyq6PWqjhiVxfwf9dVQj52YLMeiXn

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 6oHYndMm9w54uMsK3n2X3NjMbLFV9O8I8WYgm5z4cMDpcjtx6s28ECSm25iWMVp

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
-- Name: SEQUENCE tbperiodos_idperiodo_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbperiodos_idperiodo_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbperiodos_idperiodo_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 6oHYndMm9w54uMsK3n2X3NjMbLFV9O8I8WYgm5z4cMDpcjtx6s28ECSm25iWMVp

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict KdAdcpHePg3V7ELTVOeB8y4jubrzAdDEfnV4FrmqtlnwhaobdbgGell8wUkAeSv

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
-- Name: TABLE vw_catalogo_asignaturas_activas; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_catalogo_asignaturas_activas TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_catalogo_asignaturas_activas TO role_docente;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_catalogo_asignaturas_activas TO role_coordinador;
GRANT ALL ON TABLE academico.vw_catalogo_asignaturas_activas TO role_administrador;
GRANT SELECT ON TABLE academico.vw_catalogo_asignaturas_activas TO sgra_app;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_catalogo_asignaturas_activas TO role_admin;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_catalogo_asignaturas_activas TO role_sistema;


--
-- PostgreSQL database dump complete
--

\unrestrict KdAdcpHePg3V7ELTVOeB8y4jubrzAdDEfnV4FrmqtlnwhaobdbgGell8wUkAeSv

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict H1NJTtHGrc57ZAS3znQS2Rtci5VidtDb7sJ4RNH292EnyZJ33OaljkGLJoH07KL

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
-- Name: TABLE vw_estructura_academica; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_estructura_academica TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_estructura_academica TO role_docente;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_estructura_academica TO role_coordinador;
GRANT ALL ON TABLE academico.vw_estructura_academica TO role_administrador;
GRANT SELECT ON TABLE academico.vw_estructura_academica TO sgra_app;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_estructura_academica TO role_admin;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_estructura_academica TO role_sistema;


--
-- PostgreSQL database dump complete
--

\unrestrict H1NJTtHGrc57ZAS3znQS2Rtci5VidtDb7sJ4RNH292EnyZJ33OaljkGLJoH07KL

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict RLCF846atQGc9YatcGo4YiqagA5yWATm1ygaiF43uRgdc9oPl8cp7V17iEgNZxO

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
-- Name: TABLE tbusuarios; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbusuarios TO role_administrador;
GRANT SELECT ON TABLE general.tbusuarios TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE general.tbusuarios TO role_coordinador;
GRANT SELECT ON TABLE general.tbusuarios TO role_docente;
GRANT SELECT ON TABLE general.tbusuarios TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE general.tbusuarios TO role_pruebaprese;
GRANT SELECT ON TABLE general.tbusuarios TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict RLCF846atQGc9YatcGo4YiqagA5yWATm1ygaiF43uRgdc9oPl8cp7V17iEgNZxO

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 7dWKgkngtDUL5Yg7bZJt5jEWY88EQfO2FhMeLu7EIQQfr7EVEGh6sfP4BKeqnHd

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
-- Name: TABLE vw_materias_matriculadas_activas; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_materias_matriculadas_activas TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_materias_matriculadas_activas TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.vw_materias_matriculadas_activas TO role_coordinador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.vw_materias_matriculadas_activas TO role_administrador;
GRANT SELECT ON TABLE academico.vw_materias_matriculadas_activas TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE academico.vw_materias_matriculadas_activas TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 7dWKgkngtDUL5Yg7bZJt5jEWY88EQfO2FhMeLu7EIQQfr7EVEGh6sfP4BKeqnHd

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict wSZzgcHcHdQoR9LHGp3y0bfaMZVsgc4ZycIoBu3g7HlIvd7NduWoJbkNAotcxBq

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
-- Name: TABLE vw_reporte_coord_docentes; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_reporte_coord_docentes TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_reporte_coord_docentes TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.vw_reporte_coord_docentes TO role_coordinador;
GRANT ALL ON TABLE academico.vw_reporte_coord_docentes TO role_administrador;
GRANT SELECT ON TABLE academico.vw_reporte_coord_docentes TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict wSZzgcHcHdQoR9LHGp3y0bfaMZVsgc4ZycIoBu3g7HlIvd7NduWoJbkNAotcxBq

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 0DMYE7cGY1a3OcfOKcRkAvZV3uQOPqyFCfsDp88ZrXRoqYwBB67fDr3OAemttRo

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
-- Name: TABLE vw_resumen_carga_actual; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_resumen_carga_actual TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_resumen_carga_actual TO role_docente;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_resumen_carga_actual TO role_coordinador;
GRANT ALL ON TABLE academico.vw_resumen_carga_actual TO role_administrador;
GRANT SELECT ON TABLE academico.vw_resumen_carga_actual TO sgra_app;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_resumen_carga_actual TO role_admin;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_resumen_carga_actual TO role_sistema;


--
-- PostgreSQL database dump complete
--

\unrestrict 0DMYE7cGY1a3OcfOKcRkAvZV3uQOPqyFCfsDp88ZrXRoqYwBB67fDr3OAemttRo

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict uoo4pBBaozXRGiLKiLR1nhZZ7UZmkEhhgXv2Tnut1Stn6jDW4pE7HAcfpW3uJEW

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
-- Name: TABLE vw_validacion_existencia_usuarios; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_validacion_existencia_usuarios TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_validacion_existencia_usuarios TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.vw_validacion_existencia_usuarios TO role_coordinador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.vw_validacion_existencia_usuarios TO role_administrador;
GRANT SELECT ON TABLE academico.vw_validacion_existencia_usuarios TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict uoo4pBBaozXRGiLKiLR1nhZZ7UZmkEhhgXv2Tnut1Stn6jDW4pE7HAcfpW3uJEW

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict btrNgJfDMZ7DxA2nkS1MKGfTEZETafZWipDMiDf0lAahrWnfUPwjR8Ry9hxRS8e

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
-- Name: TABLE tbcanalesnotificaciones; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbcanalesnotificaciones TO role_administrador;
GRANT SELECT ON TABLE general.tbcanalesnotificaciones TO role_estudiante;
GRANT SELECT ON TABLE general.tbcanalesnotificaciones TO role_coordinador;
GRANT SELECT ON TABLE general.tbcanalesnotificaciones TO role_docente;
GRANT SELECT ON TABLE general.tbcanalesnotificaciones TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict btrNgJfDMZ7DxA2nkS1MKGfTEZETafZWipDMiDf0lAahrWnfUPwjR8Ry9hxRS8e

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict O05tLVIsmuNgnk1vI5hvNkxsc74Rg5248Zk491kpohVuLJfmdhCuVEeGTTs9iB2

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
-- Name: SEQUENCE tbcanalesnotificaciones_idcanalnotificacion_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_administrador;
GRANT SELECT,USAGE ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_estudiante;
GRANT ALL ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_coordinador;
GRANT SELECT,USAGE ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_docente;
GRANT SELECT,USAGE ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict O05tLVIsmuNgnk1vI5hvNkxsc74Rg5248Zk491kpohVuLJfmdhCuVEeGTTs9iB2

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict NUOk4FKsS0cRDcp8GsSQzY0fBK2hfmRdm2gyyRXIXusnNQqs0oEZbX3BhgkDxME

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
-- Name: TABLE tbconfigrespaldolocal; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT ON TABLE general.tbconfigrespaldolocal TO role_estudiante;
GRANT SELECT ON TABLE general.tbconfigrespaldolocal TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE general.tbconfigrespaldolocal TO role_coordinador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbconfigrespaldolocal TO role_administrador;
GRANT SELECT,INSERT,UPDATE ON TABLE general.tbconfigrespaldolocal TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict NUOk4FKsS0cRDcp8GsSQzY0fBK2hfmRdm2gyyRXIXusnNQqs0oEZbX3BhgkDxME

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict FN84AolXSoy69YOoqUfQHnaKIZmBckWPeD6GlJACDhOLDSdvLoOUCO6JiXL9eBc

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
-- Name: SEQUENCE tbconfigrespaldolocal_idconfigrespaldolocal_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbconfigrespaldolocal_idconfigrespaldolocal_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict FN84AolXSoy69YOoqUfQHnaKIZmBckWPeD6GlJACDhOLDSdvLoOUCO6JiXL9eBc

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict 7VTtGDbC4CFWnvUUmslaYNWfy2zj9pBjqMMT65NeG1mWx59dSboF46quPTIbSCe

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
-- Name: TABLE tbgeneros; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbgeneros TO role_administrador;
GRANT SELECT ON TABLE general.tbgeneros TO role_estudiante;
GRANT SELECT ON TABLE general.tbgeneros TO role_coordinador;
GRANT SELECT ON TABLE general.tbgeneros TO role_docente;
GRANT SELECT ON TABLE general.tbgeneros TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict 7VTtGDbC4CFWnvUUmslaYNWfy2zj9pBjqMMT65NeG1mWx59dSboF46quPTIbSCe

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict 2xnHQ28ZC0940EhUPd9dKudXtvfej0tlMVGGruuDv8isKcFgiwA46tlAz3wondI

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
-- Name: SEQUENCE tbgeneros_idgenero_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbgeneros_idgenero_seq TO role_administrador;
GRANT SELECT,USAGE ON SEQUENCE general.tbgeneros_idgenero_seq TO role_estudiante;
GRANT ALL ON SEQUENCE general.tbgeneros_idgenero_seq TO role_coordinador;
GRANT SELECT,USAGE ON SEQUENCE general.tbgeneros_idgenero_seq TO role_docente;
GRANT SELECT,USAGE ON SEQUENCE general.tbgeneros_idgenero_seq TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict 2xnHQ28ZC0940EhUPd9dKudXtvfej0tlMVGGruuDv8isKcFgiwA46tlAz3wondI

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict yZerlpY1qJnnVb5tRqNV4XwQscptr5ov0euSdVzKNE5oYARUcNPZ6NFhoshhUoJ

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
-- Name: TABLE tbinstituciones; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbinstituciones TO role_administrador;
GRANT SELECT ON TABLE general.tbinstituciones TO role_estudiante;
GRANT SELECT ON TABLE general.tbinstituciones TO role_coordinador;
GRANT SELECT ON TABLE general.tbinstituciones TO role_docente;
GRANT SELECT ON TABLE general.tbinstituciones TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE general.tbinstituciones TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict yZerlpY1qJnnVb5tRqNV4XwQscptr5ov0euSdVzKNE5oYARUcNPZ6NFhoshhUoJ

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict FrHw8wEWhfaOjXS2aHsgfH4NrUSyH2hhAuNeGSWAaO4EKo1kp2FCfmajL79K52M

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
-- Name: SEQUENCE tbinstituciones_idinstitucion_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbinstituciones_idinstitucion_seq TO role_administrador;
GRANT SELECT,USAGE ON SEQUENCE general.tbinstituciones_idinstitucion_seq TO role_estudiante;
GRANT ALL ON SEQUENCE general.tbinstituciones_idinstitucion_seq TO role_coordinador;
GRANT SELECT,USAGE ON SEQUENCE general.tbinstituciones_idinstitucion_seq TO role_docente;
GRANT SELECT,USAGE ON SEQUENCE general.tbinstituciones_idinstitucion_seq TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict FrHw8wEWhfaOjXS2aHsgfH4NrUSyH2hhAuNeGSWAaO4EKo1kp2FCfmajL79K52M

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict prf3a3iZk2JjWIl1qV5vtXOgRZago7NkuQ1VpmmAKgh2au9GzPwhFda5G2v5n7U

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
-- Name: TABLE tbnotificaciones; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbnotificaciones TO role_administrador;
GRANT SELECT,INSERT ON TABLE general.tbnotificaciones TO role_estudiante;
GRANT SELECT,INSERT ON TABLE general.tbnotificaciones TO role_docente;
GRANT SELECT,INSERT ON TABLE general.tbnotificaciones TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE general.tbnotificaciones TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict prf3a3iZk2JjWIl1qV5vtXOgRZago7NkuQ1VpmmAKgh2au9GzPwhFda5G2v5n7U

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict KJr9lspOGtBcZM3eQdB4SdbhU6M9xd36PEQ0uQ8AIa3QE72PAb6DHrpncwcjaZ7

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
-- Name: SEQUENCE tbnotificaciones_idnotificacion_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbnotificaciones_idnotificacion_seq TO role_administrador;
GRANT SELECT,USAGE ON SEQUENCE general.tbnotificaciones_idnotificacion_seq TO role_estudiante;
GRANT ALL ON SEQUENCE general.tbnotificaciones_idnotificacion_seq TO role_coordinador;
GRANT SELECT,USAGE ON SEQUENCE general.tbnotificaciones_idnotificacion_seq TO role_docente;
GRANT SELECT,USAGE ON SEQUENCE general.tbnotificaciones_idnotificacion_seq TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict KJr9lspOGtBcZM3eQdB4SdbhU6M9xd36PEQ0uQ8AIa3QE72PAb6DHrpncwcjaZ7

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict H2ZpaI60CVxfcuyHbsXvg9zz2A7YLpeRm8AnyafXccFRMvQ9QunSjucDIWqUhvK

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
-- Name: TABLE tbpreferencias; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbpreferencias TO role_administrador;
GRANT SELECT,INSERT,UPDATE ON TABLE general.tbpreferencias TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE general.tbpreferencias TO role_docente;
GRANT SELECT ON TABLE general.tbpreferencias TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict H2ZpaI60CVxfcuyHbsXvg9zz2A7YLpeRm8AnyafXccFRMvQ9QunSjucDIWqUhvK

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict GrLPjsC3icjNgVSwruVGOhUx1kCCFLeh5PKh4wcDEZeAa3cs9IbhFVBeyLsWegD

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
-- Name: SEQUENCE tbpreferencias_idpreferencia_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_administrador;
GRANT SELECT,USAGE ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_estudiante;
GRANT ALL ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_coordinador;
GRANT SELECT,USAGE ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_docente;
GRANT SELECT,USAGE ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict GrLPjsC3icjNgVSwruVGOhUx1kCCFLeh5PKh4wcDEZeAa3cs9IbhFVBeyLsWegD

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict i8zIWKD7BOr3gg34TgaD0FRfsZmqfvtp7tjQwIRkprOOAe6RLlHGQJru5rRatzf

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
-- Name: TABLE tbprogramacionrespaldo; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE general.tbprogramacionrespaldo TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict i8zIWKD7BOr3gg34TgaD0FRfsZmqfvtp7tjQwIRkprOOAe6RLlHGQJru5rRatzf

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

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict pkQ3ITzm12juUXf2pZN6dAfiK2eHgkbNgffsIigx76RVqHn8abSz3KlFqxOmzvw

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
-- Name: SEQUENCE tbusuarios_idusuario_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbusuarios_idusuario_seq TO role_administrador;
GRANT SELECT,USAGE ON SEQUENCE general.tbusuarios_idusuario_seq TO role_estudiante;
GRANT ALL ON SEQUENCE general.tbusuarios_idusuario_seq TO role_coordinador;
GRANT SELECT,USAGE ON SEQUENCE general.tbusuarios_idusuario_seq TO role_docente;
GRANT SELECT,USAGE ON SEQUENCE general.tbusuarios_idusuario_seq TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict pkQ3ITzm12juUXf2pZN6dAfiK2eHgkbNgffsIigx76RVqHn8abSz3KlFqxOmzvw

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict hWhtQcnQZuU3p6lwM5lWC7dYXiDjsheuDCofGZHv2MXSHge8IebKF164kuWr6lB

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
-- Name: TABLE vw_canales_activos; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT ON TABLE general.vw_canales_activos TO role_estudiante;
GRANT SELECT ON TABLE general.vw_canales_activos TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE general.vw_canales_activos TO role_coordinador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.vw_canales_activos TO role_administrador;
GRANT SELECT ON TABLE general.vw_canales_activos TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict hWhtQcnQZuU3p6lwM5lWC7dYXiDjsheuDCofGZHv2MXSHge8IebKF164kuWr6lB

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict nHRViDWWzQ7tOdqU8GjwMwCFiCd1UNrV5KJadKodurjqHARrP5d8Dc7cnDLDx4A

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
-- Name: TABLE vw_preferencia_usuario; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT ON TABLE general.vw_preferencia_usuario TO role_estudiante;
GRANT SELECT ON TABLE general.vw_preferencia_usuario TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE general.vw_preferencia_usuario TO role_coordinador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.vw_preferencia_usuario TO role_administrador;
GRANT SELECT ON TABLE general.vw_preferencia_usuario TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict nHRViDWWzQ7tOdqU8GjwMwCFiCd1UNrV5KJadKodurjqHARrP5d8Dc7cnDLDx4A

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Rl0k3E3dVIEHAv12U3EmntZGNnord8Os1dsvxkNeL3piQ8JZH6VcQUH5AT7meDV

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
-- Name: TABLE tbareastrabajos; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.tbareastrabajos TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbareastrabajos TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbareastrabajos TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbareastrabajos TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbareastrabajos TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbareastrabajos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict Rl0k3E3dVIEHAv12U3EmntZGNnord8Os1dsvxkNeL3piQ8JZH6VcQUH5AT7meDV

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict RuQJGObOClQ5HGh2DlPOu1OV72RqYtISnPMtJrTwKq61qtsMemtQYHAKeK4h6Nc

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
-- Name: SEQUENCE tbareastrabajos_idareatrabajo_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbareastrabajos_idareatrabajo_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbareastrabajos_idareatrabajo_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbareastrabajos_idareatrabajo_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict RuQJGObOClQ5HGh2DlPOu1OV72RqYtISnPMtJrTwKq61qtsMemtQYHAKeK4h6Nc

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict eb8IbV7JbWsdxg6Z3MCcgk6uXGL8WLeg1OaceNULwrhIs2QU3mF1Kmhox7cBdHu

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
-- Name: TABLE tbasistenciasrefuerzos; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.tbasistenciasrefuerzos TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbasistenciasrefuerzos TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbasistenciasrefuerzos TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbasistenciasrefuerzos TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbasistenciasrefuerzos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict eb8IbV7JbWsdxg6Z3MCcgk6uXGL8WLeg1OaceNULwrhIs2QU3mF1Kmhox7cBdHu

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZhDaomVDgibUzQcK4I2UaogoWONJHCa12Y9u9Vs7anR9Z1zBUMxav94sDdus4Ua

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
-- Name: SEQUENCE tbasistenciasrefuerzos_idasistencia_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbasistenciasrefuerzos_idasistencia_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbasistenciasrefuerzos_idasistencia_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbasistenciasrefuerzos_idasistencia_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict ZhDaomVDgibUzQcK4I2UaogoWONJHCa12Y9u9Vs7anR9Z1zBUMxav94sDdus4Ua

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict hRjByqoaM0gvVxys7p1l2E76elSijLqR4YnGAKAQww1090nohBrDzo4cZMovNQ9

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
-- Name: TABLE tbdetallesrefuerzosprogramadas; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbdetallesrefuerzosprogramadas TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbdetallesrefuerzosprogramadas TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbdetallesrefuerzosprogramadas TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbdetallesrefuerzosprogramadas TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbdetallesrefuerzosprogramadas TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbdetallesrefuerzosprogramadas TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict hRjByqoaM0gvVxys7p1l2E76elSijLqR4YnGAKAQww1090nohBrDzo4cZMovNQ9

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict vKG48k9CPLEvQ6aS4V67zqRdSVA2GNAtztMVfU1JToeU9cZPfq8uvTiJLEYD6md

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
-- Name: SEQUENCE tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict vKG48k9CPLEvQ6aS4V67zqRdSVA2GNAtztMVfU1JToeU9cZPfq8uvTiJLEYD6md

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict e2TQxfbIR1Ln5LfJ8lL5nWjurXTuMXRhpoXcth1pUAf2bGtBIdi7jXTE6CbEnyb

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
-- Name: TABLE tbdisponibilidaddocente; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.tbdisponibilidaddocente TO role_estudiante;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbdisponibilidaddocente TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbdisponibilidaddocente TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbdisponibilidaddocente TO role_gestor_espacios_fisicos;
GRANT ALL ON TABLE reforzamiento.tbdisponibilidaddocente TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict e2TQxfbIR1Ln5LfJ8lL5nWjurXTuMXRhpoXcth1pUAf2bGtBIdi7jXTE6CbEnyb

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict dY0jLmW2druWcPbFTRs48BpQFbgBdd6j3yTUX3qQkB7QtW4QEA5Abcp3dR0Z2O7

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
-- Name: SEQUENCE tbdisponibilidaddocente_iddisponibilidad_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbdisponibilidaddocente_iddisponibilidad_seq TO sgra_app;
GRANT USAGE ON SEQUENCE reforzamiento.tbdisponibilidaddocente_iddisponibilidad_seq TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict dY0jLmW2druWcPbFTRs48BpQFbgBdd6j3yTUX3qQkB7QtW4QEA5Abcp3dR0Z2O7

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict csoMwkgyivlobv9kKi9h2BFx0Za5ArqDJ1axGkAkWTcbvmdRaLCzjDKFmCyiWxa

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
-- Name: TABLE tbestadosrefuerzosprogramados; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.tbestadosrefuerzosprogramados TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbestadosrefuerzosprogramados TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbestadosrefuerzosprogramados TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbestadosrefuerzosprogramados TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbestadosrefuerzosprogramados TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbestadosrefuerzosprogramados TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict csoMwkgyivlobv9kKi9h2BFx0Za5ArqDJ1axGkAkWTcbvmdRaLCzjDKFmCyiWxa

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict LbvLVSq4AflrejNgNcmqb8YzR7Fp81rdjN0M0TMM6tFbhtE20aOTFhA6Cv4EZ7S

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
-- Name: SEQUENCE tbestadosrefuerzosprogramados_idestadorefuerzoprogramado_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbestadosrefuerzosprogramados_idestadorefuerzoprogramado_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbestadosrefuerzosprogramados_idestadorefuerzoprogramado_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbestadosrefuerzosprogramados_idestadorefuerzoprogramado_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict LbvLVSq4AflrejNgNcmqb8YzR7Fp81rdjN0M0TMM6tFbhtE20aOTFhA6Cv4EZ7S

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict HjFcN8j0NBVaQhFEp2sX5zCafhsD7lnvyxzbgptCmVLHOCZbFr6r8uqjcRdHNQQ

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
-- Name: TABLE tbestadossolicitudesrefuerzos; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.tbestadossolicitudesrefuerzos TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbestadossolicitudesrefuerzos TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbestadossolicitudesrefuerzos TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbestadossolicitudesrefuerzos TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbestadossolicitudesrefuerzos TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbestadossolicitudesrefuerzos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict HjFcN8j0NBVaQhFEp2sX5zCafhsD7lnvyxzbgptCmVLHOCZbFr6r8uqjcRdHNQQ

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 5ohXpFg4UVf0P2oxWsYt3rwdh7MEht3MS9BuaC9OT03RtibbEGYnKdgVFaNpMb8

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
-- Name: SEQUENCE tbestadossolicitudesrefuerzos_idestadosolicitudrefuerzo_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbestadossolicitudesrefuerzos_idestadosolicitudrefuerzo_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbestadossolicitudesrefuerzos_idestadosolicitudrefuerzo_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbestadossolicitudesrefuerzos_idestadosolicitudrefuerzo_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict 5ohXpFg4UVf0P2oxWsYt3rwdh7MEht3MS9BuaC9OT03RtibbEGYnKdgVFaNpMb8

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict NODgK3wkdGAEFIhMdr12xsA1qeLNCy3nL0N805amxRCZxDe6ECjnVnpRMgnyRxf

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
-- Name: TABLE tbgestorareastrabajos; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.tbgestorareastrabajos TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbgestorareastrabajos TO role_administrador;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict NODgK3wkdGAEFIhMdr12xsA1qeLNCy3nL0N805amxRCZxDe6ECjnVnpRMgnyRxf

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict YjJ6Q0kubjI078nYunTQyr3ryE184jDA6Mo1sQzzwF3ESBmZVILeCo8TOeuQl6O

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
-- Name: SEQUENCE tbgestorareastrabajos_idgestorareatrabajo_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbgestorareastrabajos_idgestorareatrabajo_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbgestorareastrabajos_idgestorareatrabajo_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbgestorareastrabajos_idgestorareatrabajo_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict YjJ6Q0kubjI078nYunTQyr3ryE184jDA6Mo1sQzzwF3ESBmZVILeCo8TOeuQl6O

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict AwLhgBj8t0bbFeEKhKYO0MyWsGNP6IYkJXETgyozhtWShex2v5z25TbvIIt6Hfo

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
-- Name: TABLE tbparticipantes; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.tbparticipantes TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbparticipantes TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbparticipantes TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbparticipantes TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbparticipantes TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbparticipantes TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict AwLhgBj8t0bbFeEKhKYO0MyWsGNP6IYkJXETgyozhtWShex2v5z25TbvIIt6Hfo

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict YqvSO0M8iPrkck0nsqZEzevfspO9BG7YXsew0OvDAyUjir1KGDAbbRZNGNSMCgQ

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
-- Name: SEQUENCE tbparticipantes_idparticipante_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbparticipantes_idparticipante_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbparticipantes_idparticipante_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbparticipantes_idparticipante_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict YqvSO0M8iPrkck0nsqZEzevfspO9BG7YXsew0OvDAyUjir1KGDAbbRZNGNSMCgQ

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Cds6QhJP9LTB2lddakQskE7BhsLTxiCmcgBeGyWWQKm9sbBN200ulLsofoaLHfo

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
-- Name: TABLE tbrecursosrefuerzosprogramados; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbrecursosrefuerzosprogramados TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbrecursosrefuerzosprogramados TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbrecursosrefuerzosprogramados TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbrecursosrefuerzosprogramados TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbrecursosrefuerzosprogramados TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict Cds6QhJP9LTB2lddakQskE7BhsLTxiCmcgBeGyWWQKm9sbBN200ulLsofoaLHfo

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict x5Zi5cZUhcVnR5LQLb1vYktkWyo9s36oe9YnMkAMrqcjPZHjedQvUKmVx7Z4Bv9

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
-- Name: SEQUENCE tbrecursosrefuerzosprogramados_idrecursorefuerzoprogramado_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbrecursosrefuerzosprogramados_idrecursorefuerzoprogramado_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbrecursosrefuerzosprogramados_idrecursorefuerzoprogramado_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbrecursosrefuerzosprogramados_idrecursorefuerzoprogramado_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict x5Zi5cZUhcVnR5LQLb1vYktkWyo9s36oe9YnMkAMrqcjPZHjedQvUKmVx7Z4Bv9

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 6gtLZZLuRBgLTSAxan5TuDLAWvUSupbaYAv8XMIQX018EnZP4xvtopauT5HcbPs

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
-- Name: TABLE tbrecursossolicitudesrefuerzos; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,DELETE ON TABLE reforzamiento.tbrecursossolicitudesrefuerzos TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbrecursossolicitudesrefuerzos TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbrecursossolicitudesrefuerzos TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbrecursossolicitudesrefuerzos TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbrecursossolicitudesrefuerzos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 6gtLZZLuRBgLTSAxan5TuDLAWvUSupbaYAv8XMIQX018EnZP4xvtopauT5HcbPs

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict lrUnz37EtPmKvkgP9ucLYdtrDJ9AcYfiveS2WJCjWf0VY80WvI1z14ubbO2TBYH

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
-- Name: SEQUENCE tbrecursossolicitudesrefuerzos_idrecursosolicitudrefuerzo_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbrecursossolicitudesrefuerzos_idrecursosolicitudrefuerzo_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbrecursossolicitudesrefuerzos_idrecursosolicitudrefuerzo_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbrecursossolicitudesrefuerzos_idrecursosolicitudrefuerzo_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict lrUnz37EtPmKvkgP9ucLYdtrDJ9AcYfiveS2WJCjWf0VY80WvI1z14ubbO2TBYH

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict qlWyRWZBThfuzmchxcdzYptY7EuR9FWD2MEedPhZGxCtUwXumm7ivqPSaZULPd8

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
-- Name: TABLE tbrefuerzospresenciales; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.tbrefuerzospresenciales TO role_docente;
GRANT SELECT,UPDATE ON TABLE reforzamiento.tbrefuerzospresenciales TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzospresenciales TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzospresenciales TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzospresenciales TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbrefuerzospresenciales TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict qlWyRWZBThfuzmchxcdzYptY7EuR9FWD2MEedPhZGxCtUwXumm7ivqPSaZULPd8

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Cq6ErIIlZaqGc0G2nEwPx3V4EfTDYizC3UsjZG7bSlhGA3f6zNm2lOrDvXwUsY0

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
-- Name: SEQUENCE tbrefuerzospresenciales_idrefuerzopresencial_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbrefuerzospresenciales_idrefuerzopresencial_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbrefuerzospresenciales_idrefuerzopresencial_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbrefuerzospresenciales_idrefuerzopresencial_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict Cq6ErIIlZaqGc0G2nEwPx3V4EfTDYizC3UsjZG7bSlhGA3f6zNm2lOrDvXwUsY0

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict QEJXMCuhnX4AQUAB1sUYgYBmUAd1vHohIp6OQ4spiBBOFBxK8uLZmyQnP0mrccI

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
-- Name: TABLE tbrefuerzosprogramados; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.tbrefuerzosprogramados TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzosprogramados TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzosprogramados TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzosprogramados TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzosprogramados TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbrefuerzosprogramados TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict QEJXMCuhnX4AQUAB1sUYgYBmUAd1vHohIp6OQ4spiBBOFBxK8uLZmyQnP0mrccI

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 9jr54kRcJrEded7pBOJpeKhlO9a4wbvHtNM5is8i5juiCx07ynnausf3ULuciv3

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
-- Name: SEQUENCE tbrefuerzosprogramados_idrefuerzoprogramado_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbrefuerzosprogramados_idrefuerzoprogramado_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbrefuerzosprogramados_idrefuerzoprogramado_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbrefuerzosprogramados_idrefuerzoprogramado_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict 9jr54kRcJrEded7pBOJpeKhlO9a4wbvHtNM5is8i5juiCx07ynnausf3ULuciv3

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict n2D42gPVgQbN6y3bve51wtdMM1e1ThkBUBxjaAK2cTxQKsuBjXp8aw3abNoQsfp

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
-- Name: TABLE tbrefuerzosrealizados; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.tbrefuerzosrealizados TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzosrealizados TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzosrealizados TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbrefuerzosrealizados TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbrefuerzosrealizados TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict n2D42gPVgQbN6y3bve51wtdMM1e1ThkBUBxjaAK2cTxQKsuBjXp8aw3abNoQsfp

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FRw9W6V5kzMycmMtuZwB6rNYBGVjaBBvAaN9DAMVaEuMtkjqOlrkSDDRhy9mYrW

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
-- Name: SEQUENCE tbrefuerzosrealizados_idrefuerzorealizado_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbrefuerzosrealizados_idrefuerzorealizado_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbrefuerzosrealizados_idrefuerzorealizado_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbrefuerzosrealizados_idrefuerzorealizado_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict FRw9W6V5kzMycmMtuZwB6rNYBGVjaBBvAaN9DAMVaEuMtkjqOlrkSDDRhy9mYrW

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict yn2PRI2HOJJsDf7UKQ8f1FnzCeW8eV4idFyGPWflk4LavPEi4cpLWJoMm1Btwjh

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
-- Name: TABLE tbsolicitudesrefuerzos; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.tbsolicitudesrefuerzos TO role_estudiante;
GRANT SELECT,UPDATE ON TABLE reforzamiento.tbsolicitudesrefuerzos TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbsolicitudesrefuerzos TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbsolicitudesrefuerzos TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbsolicitudesrefuerzos TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbsolicitudesrefuerzos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict yn2PRI2HOJJsDf7UKQ8f1FnzCeW8eV4idFyGPWflk4LavPEi4cpLWJoMm1Btwjh

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict TxRAhADGkd5ohFjAKsZZZ4MetXSiE5B0cTTuM54fcF7ns1cfRknZH15fZeHvZpA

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
-- Name: SEQUENCE tbsolicitudesrefuerzos_idsolicitudrefuerzo_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbsolicitudesrefuerzos_idsolicitudrefuerzo_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbsolicitudesrefuerzos_idsolicitudrefuerzo_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbsolicitudesrefuerzos_idsolicitudrefuerzo_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict TxRAhADGkd5ohFjAKsZZZ4MetXSiE5B0cTTuM54fcF7ns1cfRknZH15fZeHvZpA

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict HO9wn3NDCwVWXniGdGNR85Qw2Xs7SWmpFRzvtcTWucgdkxfvGgGkFc9X40LMhhn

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
-- Name: TABLE tbtiposareastrabajos; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.tbtiposareastrabajos TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbtiposareastrabajos TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbtiposareastrabajos TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbtiposareastrabajos TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbtiposareastrabajos TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbtiposareastrabajos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict HO9wn3NDCwVWXniGdGNR85Qw2Xs7SWmpFRzvtcTWucgdkxfvGgGkFc9X40LMhhn

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict JHzIqG0DynEBaHmLYYH6OUoiiiTZV0qFRJcLGbaTxs7n99lNaBgeX9rscSisWYS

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
-- Name: SEQUENCE tbtiposareastrabajos_idtipoareatrabajo_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbtiposareastrabajos_idtipoareatrabajo_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbtiposareastrabajos_idtipoareatrabajo_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbtiposareastrabajos_idtipoareatrabajo_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict JHzIqG0DynEBaHmLYYH6OUoiiiTZV0qFRJcLGbaTxs7n99lNaBgeX9rscSisWYS

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict yqIfx75eBq88y1FzJeCvSEPv182R3e8goJEw1yhuvniO0gfK9wpZtO7GfJ50bQh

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
-- Name: TABLE tbtipossesiones; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.tbtipossesiones TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbtipossesiones TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbtipossesiones TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbtipossesiones TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbtipossesiones TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbtipossesiones TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict yqIfx75eBq88y1FzJeCvSEPv182R3e8goJEw1yhuvniO0gfK9wpZtO7GfJ50bQh

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FeQfyk5JN3lgI0Qh7bVv6X7vUJkQ9NdRi5RbCYPVYRUOpcrGDP2MBx7fUgXdMrT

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
-- Name: SEQUENCE tbtipossesiones_idtiposesion_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbtipossesiones_idtiposesion_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbtipossesiones_idtiposesion_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbtipossesiones_idtiposesion_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict FeQfyk5JN3lgI0Qh7bVv6X7vUJkQ9NdRi5RbCYPVYRUOpcrGDP2MBx7fUgXdMrT

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 5D3845fkoOhE16eEE4OP7dUbsi74G9OD4j6SgiIOvqQfv2XunKi9017xrN4HHsX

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
-- Name: TABLE vw_dashboard_asistencia; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_dashboard_asistencia TO role_administrador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_asistencia TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_asistencia TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_asistencia TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_asistencia TO sgra_app;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_dashboard_asistencia TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict 5D3845fkoOhE16eEE4OP7dUbsi74G9OD4j6SgiIOvqQfv2XunKi9017xrN4HHsX

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict QRf4y3lJFhvEnklUtmJ2cZeoq9ag1dOQ2caNLw3pIUAZsQHRj3Af4QGUSKMhmtD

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
-- Name: TABLE vw_dashboard_kpis_solicitudes; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_administrador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO sgra_app;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict QRf4y3lJFhvEnklUtmJ2cZeoq9ag1dOQ2caNLw3pIUAZsQHRj3Af4QGUSKMhmtD

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZuCE6UZfaDRVW8YnBkXnapejjQiJcC5ra3cfYBLwKM9E1lmW2PWyVdFLOtiT2jQ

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
-- Name: TABLE vw_dashboard_modalidad; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_dashboard_modalidad TO role_administrador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_modalidad TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_modalidad TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_modalidad TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_modalidad TO sgra_app;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_dashboard_modalidad TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict ZuCE6UZfaDRVW8YnBkXnapejjQiJcC5ra3cfYBLwKM9E1lmW2PWyVdFLOtiT2jQ

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict nGil5yFJhljMNwkTTYA4oMWZjmaGecM40IU8fzsE3PfBOAjFLiZP27XYEDIrbeI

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
-- Name: TABLE vw_dashboard_solicitudes_materia; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_dashboard_solicitudes_materia TO role_administrador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_solicitudes_materia TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_solicitudes_materia TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_solicitudes_materia TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_solicitudes_materia TO sgra_app;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_dashboard_solicitudes_materia TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict nGil5yFJhljMNwkTTYA4oMWZjmaGecM40IU8fzsE3PfBOAjFLiZP27XYEDIrbeI

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict bHtcopstJmyxuKtyUQWSzjsnbl0xKK3ZhkfS8rxIGkyIPnPAom17u8l3HZbIeKt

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
-- Name: TABLE vw_ocupacion_horarios; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_ocupacion_horarios TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_ocupacion_horarios TO role_docente;
GRANT SELECT ON TABLE reforzamiento.vw_ocupacion_horarios TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_ocupacion_horarios TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict bHtcopstJmyxuKtyUQWSzjsnbl0xKK3ZhkfS8rxIGkyIPnPAom17u8l3HZbIeKt

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict BycKUad1AMQA1mC4Wzlc8X1FcYqaUipVeuVQprhburnokObUAGedDqDNEaYDgmb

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
-- Name: TABLE vw_refuerzo_presencial_areatrabajo; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_refuerzo_presencial_areatrabajo TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_refuerzo_presencial_areatrabajo TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.vw_refuerzo_presencial_areatrabajo TO role_gestor_espacios_fisicos;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_refuerzo_presencial_areatrabajo TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict BycKUad1AMQA1mC4Wzlc8X1FcYqaUipVeuVQprhburnokObUAGedDqDNEaYDgmb

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict sXBUEa4i2c0zw482425fmmbWcprHBR47byqIkJ7Ai8SLS3DsTMxS1qnB37prwt3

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
-- Name: TABLE vw_sl_base_asistencias_completa; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_sl_base_asistencias_completa TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_asistencias_completa TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_asistencias_completa TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_asistencias_completa TO sgra_app;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_sl_base_asistencias_completa TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict sXBUEa4i2c0zw482425fmmbWcprHBR47byqIkJ7Ai8SLS3DsTMxS1qnB37prwt3

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 1AhtSgZUZGwn9snQbSksdnXJWXb0xDDSabxWplYw0UfdgkY9IYM6JLBGrQXqEeP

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
-- Name: TABLE vw_sl_base_preview_general; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_sl_base_preview_general TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_preview_general TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_preview_general TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_preview_general TO sgra_app;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_sl_base_preview_general TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict 1AhtSgZUZGwn9snQbSksdnXJWXb0xDDSabxWplYw0UfdgkY9IYM6JLBGrQXqEeP

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict wPLlnxALLSxO8S818vNvoCSr2vN4etmaB7YWnSo5l4LRjDxDmDfrLamydQq3Tne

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
-- Name: TABLE vw_sl_base_solicitudes_completa; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_sl_base_solicitudes_completa TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_sl_base_solicitudes_completa TO role_docente;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_solicitudes_completa TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_solicitudes_completa TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.vw_sl_base_solicitudes_completa TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict wPLlnxALLSxO8S818vNvoCSr2vN4etmaB7YWnSo5l4LRjDxDmDfrLamydQq3Tne

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict hDekyeWupFXZXoAu5ABV6MfIB0uKabatb0sWLrCpZPBg2RTaTts6zkgUeskaejd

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
-- Name: TABLE tbaccesos; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbaccesos TO role_administrador;
GRANT SELECT ON TABLE seguridad.tbaccesos TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict hDekyeWupFXZXoAu5ABV6MfIB0uKabatb0sWLrCpZPBg2RTaTts6zkgUeskaejd

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 25n9pRZRZVNb4NnD3DWLwBI0FSHzE7ei2wH5zDty8XWs8Zea0uMJPeJOLB1bDRz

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
-- Name: SEQUENCE tbaccesos_idaccesso_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbaccesos_idaccesso_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 25n9pRZRZVNb4NnD3DWLwBI0FSHzE7ei2wH5zDty8XWs8Zea0uMJPeJOLB1bDRz

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 4VwmCzCJo8o432lX2A6wmBpSvaiBWYKuNDjPbPwUk4yW0KMnOhj9mtKpglQZnbU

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
-- Name: TABLE tbauditoriaacceso; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE seguridad.tbauditoriaacceso TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 4VwmCzCJo8o432lX2A6wmBpSvaiBWYKuNDjPbPwUk4yW0KMnOhj9mtKpglQZnbU

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict KdxxXvCquRUqzel3OfFqXXXagGV9IN871bpow31kkEwOh8HaJeNKSPqrdW18mwN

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
-- Name: SEQUENCE tbauditoriaacceso_idauditoriaacceso_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbauditoriaacceso_idauditoriaacceso_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict KdxxXvCquRUqzel3OfFqXXXagGV9IN871bpow31kkEwOh8HaJeNKSPqrdW18mwN

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict L2jWkYmZn0jTh3qr2hbZ1OUyf7o8KhVHYDSReiSPyYVudAubh2k58g8ERamm8md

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
-- Name: TABLE tbauditoriadatos; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE seguridad.tbauditoriadatos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict L2jWkYmZn0jTh3qr2hbZ1OUyf7o8KhVHYDSReiSPyYVudAubh2k58g8ERamm8md

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict ggMdDLYEmIXT23tTqrgUJyAU2kXx6N1BHhnEKdnMItHBBMO5Vvm3bS4PwPtFosS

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
-- Name: SEQUENCE tbauditoriadatos_idauditoria_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbauditoriadatos_idauditoria_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict ggMdDLYEmIXT23tTqrgUJyAU2kXx6N1BHhnEKdnMItHBBMO5Vvm3bS4PwPtFosS

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict QtHJcLKTMYzyFSIrYCeHIuwLOGeuuhftJE4QugJYrg13ve5M2ecSG4Tei91K4EI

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
-- Name: TABLE tbconfiguracionescorreos; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbconfiguracionescorreos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict QtHJcLKTMYzyFSIrYCeHIuwLOGeuuhftJE4QugJYrg13ve5M2ecSG4Tei91K4EI

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict TmeBlabrfLtV9fgrgLauvBDtL75x2y8H7zVNrQZjBGnf1vArOXt9rJHVS7rgXZY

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
-- Name: SEQUENCE tbconfiguracionescorreos_idconfiguracioncorreo_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbconfiguracionescorreos_idconfiguracioncorreo_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict TmeBlabrfLtV9fgrgLauvBDtL75x2y8H7zVNrQZjBGnf1vArOXt9rJHVS7rgXZY

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict jlJv2V1AWCCwyUzuvFa3v71yHtILjt7o66Sp13MzdkLG9klrbDPyfJJgh3ZJ6yH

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
-- Name: TABLE tbgestionroles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbgestionroles TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict jlJv2V1AWCCwyUzuvFa3v71yHtILjt7o66Sp13MzdkLG9klrbDPyfJJgh3ZJ6yH

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict IamaIxUwsOtlPc9e7m8SmFxCJFoJGQFpvoUelYc8OWdv8belwRGATVh5gU8SUaD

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
-- Name: SEQUENCE tbgestionroles_idgrol_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbgestionroles_idgrol_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict IamaIxUwsOtlPc9e7m8SmFxCJFoJGQFpvoUelYc8OWdv8belwRGATVh5gU8SUaD

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict SpbVC5nwtJ5SnKwbCbUwvThsJVigZe79XdL0iwNbFxYBVeHX0p9NEB3dDtl9iZZ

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
-- Name: TABLE tbgestionrolesroles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbgestionrolesroles TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict SpbVC5nwtJ5SnKwbCbUwvThsJVigZe79XdL0iwNbFxYBVeHX0p9NEB3dDtl9iZZ

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Qbjs2zT273bVohuhj5zKoeIsKmhtwrpGWbnDhqrHREKWaGcryIClehyV6p6WwuD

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
-- Name: SEQUENCE tbgestionrolesroles_idgrolrol_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbgestionrolesroles_idgrolrol_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict Qbjs2zT273bVohuhj5zKoeIsKmhtwrpGWbnDhqrHREKWaGcryIClehyV6p6WwuD

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict OFmOd7eFebQkRQgTnjLHyefDFlsfbsdOdKMb3pJq86NBChs1xZMfXgySuXmmJnT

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
-- Name: TABLE tbgestionusuarios; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbgestionusuarios TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict OFmOd7eFebQkRQgTnjLHyefDFlsfbsdOdKMb3pJq86NBChs1xZMfXgySuXmmJnT

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 4RQsKqinvURQhBp5HscrhkLMUoeb91YAHjEfE8DfUCMefR6o0EnAWgZQSvj0ZWB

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
-- Name: SEQUENCE tbgestionusuarios_idgusuario_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbgestionusuarios_idgusuario_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 4RQsKqinvURQhBp5HscrhkLMUoeb91YAHjEfE8DfUCMefR6o0EnAWgZQSvj0ZWB

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict ts2Tb8SILRfiy3Sx4ab3INwk8qmIafRruGMewEs7xmRCbvLm100CqYQcBZ0qxAh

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
-- Name: TABLE tbgestionusuariosroles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbgestionusuariosroles TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict ts2Tb8SILRfiy3Sx4ab3INwk8qmIafRruGMewEs7xmRCbvLm100CqYQcBZ0qxAh

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict vB8vBzi6YL59OL6E8aRwLUZS8lZwgVLfMI96TAFwBro7HTv7BRP9zHivtYJyLME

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
-- Name: SEQUENCE tbgestionusuariosroles_idgusuariorol_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbgestionusuariosroles_idgusuariorol_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict vB8vBzi6YL59OL6E8aRwLUZS8lZwgVLfMI96TAFwBro7HTv7BRP9zHivtYJyLME

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict EbPxaL9oyFVSPwPFu9SZHNyB1tPsTosrtiVXOh2TxDBXbqzFAsplZjkJW7ixdav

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
-- Name: TABLE tblogoinstituciones; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE seguridad.tblogoinstituciones TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict EbPxaL9oyFVSPwPFu9SZHNyB1tPsTosrtiVXOh2TxDBXbqzFAsplZjkJW7ixdav

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 1bM5BwFHgTQzXToC3djni9lFOk1jATCgJUphrMbBNwtUedK4JkW20tUxPjmK3D8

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
-- Name: SEQUENCE tblogoinstitucion_idlogoinstitucion_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tblogoinstitucion_idlogoinstitucion_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 1bM5BwFHgTQzXToC3djni9lFOk1jATCgJUphrMbBNwtUedK4JkW20tUxPjmK3D8

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict TpPwRMSRpcR0ZOodbbMh2ifgf6zF9RMC37YhD9j7TEu70lUso4GQN29aoA5zwCQ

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
-- Name: TABLE tbroles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbroles TO role_administrador;
GRANT SELECT ON TABLE seguridad.tbroles TO role_coordinador;
GRANT SELECT ON TABLE seguridad.tbroles TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict TpPwRMSRpcR0ZOodbbMh2ifgf6zF9RMC37YhD9j7TEu70lUso4GQN29aoA5zwCQ

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict QGTkziwNfbNFejk1gzcPDDsfr3dfKAfd1nka42X13zdbdbr6TgDoefvxS52IV8X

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
-- Name: SEQUENCE tbroles_idrol_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbroles_idrol_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict QGTkziwNfbNFejk1gzcPDDsfr3dfKAfd1nka42X13zdbdbr6TgDoefvxS52IV8X

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 44F80npfw2PXBdjXdFTYG6Vw2Ayc4acP5ZFg2f1sQ0DIIj16VCAJMwNBWkvII0e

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
-- Name: TABLE tbusuariosgestionusuarios; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbusuariosgestionusuarios TO role_administrador;
GRANT SELECT ON TABLE seguridad.tbusuariosgestionusuarios TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 44F80npfw2PXBdjXdFTYG6Vw2Ayc4acP5ZFg2f1sQ0DIIj16VCAJMwNBWkvII0e

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict p9ZRWMd7o8tVYE4iKTNZFqCUatXOt8lDnCEllsXDC5BO0djY8OOUUVGVK6PU3I0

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
-- Name: SEQUENCE tbusuariosgestionusuarios_idusuariogusuario_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbusuariosgestionusuarios_idusuariogusuario_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict p9ZRWMd7o8tVYE4iKTNZFqCUatXOt8lDnCEllsXDC5BO0djY8OOUUVGVK6PU3I0

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict exY3VreQK9HCZXCJTIVGaylTaEQdf6c6p0CismUv157autFyTurRJZUTeudu7eX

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
-- Name: TABLE tbusuariosroles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbusuariosroles TO role_administrador;
GRANT SELECT,INSERT,UPDATE ON TABLE seguridad.tbusuariosroles TO role_coordinador;
GRANT SELECT ON TABLE seguridad.tbusuariosroles TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict exY3VreQK9HCZXCJTIVGaylTaEQdf6c6p0CismUv157autFyTurRJZUTeudu7eX

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict VrJd53WZMYNcDGgpOcZ3PwuxjGjLnyrac148csO2G5jbHfFlhLZ6tHxgLoWA2rS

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
-- Name: SEQUENCE tbusuariosroles_idusuariorol_seq; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE seguridad.tbusuariosroles_idusuariorol_seq TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict VrJd53WZMYNcDGgpOcZ3PwuxjGjLnyrac148csO2G5jbHfFlhLZ6tHxgLoWA2rS

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict zTAv96LasleDYPqaAb7TBLMVMj4MwkNU29wgrQj2Kp3LgCLkbds2bf2mZgAdkdZ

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
-- Name: TABLE vw_conexion_rol_grol; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE seguridad.vw_conexion_rol_grol TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict zTAv96LasleDYPqaAb7TBLMVMj4MwkNU29wgrQj2Kp3LgCLkbds2bf2mZgAdkdZ

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 92fmudKNQCYA0vW5Q7cDt6IcTBpyXWn1moaeEkFyoEfTT3jY9JsjFfqzugM77bA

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
-- Name: TABLE vw_groles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE seguridad.vw_groles TO role_administrador;
GRANT SELECT ON TABLE seguridad.vw_groles TO sgra_app;
GRANT SELECT ON TABLE seguridad.vw_groles TO role_admin;


--
-- PostgreSQL database dump complete
--

\unrestrict 92fmudKNQCYA0vW5Q7cDt6IcTBpyXWn1moaeEkFyoEfTT3jY9JsjFfqzugM77bA

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict WbIECSiTeFBRqRRyzGVfahQS97iLXvGk1c8oTHit4DcyS1aF59dRg6DLslKMTX5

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
-- Name: TABLE vw_gusuariosgroles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.vw_gusuariosgroles TO role_administrador;
GRANT ALL ON TABLE seguridad.vw_gusuariosgroles TO sgra_app;
GRANT SELECT ON TABLE seguridad.vw_gusuariosgroles TO role_admin;


--
-- PostgreSQL database dump complete
--

\unrestrict WbIECSiTeFBRqRRyzGVfahQS97iLXvGk1c8oTHit4DcyS1aF59dRg6DLslKMTX5

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict eAh40A8T4u3saqgooZWfBxzc2ywUGdGQQdvOWaakoUaijYciFuBQHFfuZRiqqR1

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
-- Name: TABLE vw_vw_privilegios_tablas_roles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE seguridad.vw_vw_privilegios_tablas_roles TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict eAh40A8T4u3saqgooZWfBxzc2ywUGdGQQdvOWaakoUaijYciFuBQHFfuZRiqqR1

-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict MNsFtZYoU7Fp8ENTWjKDdyzGPQ4hSKJVPItKfYYKFBn7BdoezJji8sQG0DlNRID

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
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: academico; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA academico GRANT ALL ON SEQUENCES TO role_administrador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA academico GRANT ALL ON SEQUENCES TO role_coordinador;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: academico; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA academico GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLES TO role_administrador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA academico GRANT SELECT,INSERT,UPDATE ON TABLES TO role_coordinador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA academico GRANT SELECT ON TABLES TO role_docente;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA academico GRANT SELECT ON TABLES TO role_estudiante;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA academico GRANT SELECT ON TABLES TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict MNsFtZYoU7Fp8ENTWjKDdyzGPQ4hSKJVPItKfYYKFBn7BdoezJji8sQG0DlNRID

-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict rXAUD0KCzBK2GgT4Rr3eK4GIK5QUa50hIINcagJ7Z082Hcq9sEztFmxzYL32tyM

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
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: general; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT ALL ON SEQUENCES TO role_administrador;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: general; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLES TO role_administrador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT SELECT,INSERT,UPDATE ON TABLES TO role_coordinador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT SELECT ON TABLES TO role_docente;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT SELECT ON TABLES TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict rXAUD0KCzBK2GgT4Rr3eK4GIK5QUa50hIINcagJ7Z082Hcq9sEztFmxzYL32tyM

-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict lrnraLGlroAGZXcT2ZlkveuhglS84YCvEMkElXULS6y8p85ToXYJHKiBFqSjxMT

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
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: reforzamiento; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA reforzamiento GRANT SELECT ON TABLES TO role_coordinador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA reforzamiento GRANT SELECT,INSERT,UPDATE ON TABLES TO role_docente;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA reforzamiento GRANT SELECT ON TABLES TO role_estudiante;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA reforzamiento GRANT SELECT ON TABLES TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict lrnraLGlroAGZXcT2ZlkveuhglS84YCvEMkElXULS6y8p85ToXYJHKiBFqSjxMT

-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict dTgYFwrzxEMb0DQVk8c3MtrvKfZmPx8gDPQ7vL5wc077FQGYFoLQLA7BW8aw1cC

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
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: seguridad; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA seguridad GRANT ALL ON SEQUENCES TO role_administrador;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: seguridad; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA seguridad GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLES TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict dTgYFwrzxEMb0DQVk8c3MtrvKfZmPx8gDPQ7vL5wc077FQGYFoLQLA7BW8aw1cC

