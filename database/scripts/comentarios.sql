-- comentarios; esquema: -
--
-- PostgreSQL database dump
--

\restrict cZcHB8UTP1SbeqEQmRQVvO7mBbjR97BfysnljgbDIiAYpIZHqcqaZvk3O0CbFPt

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- PostgreSQL database dump complete
--

\unrestrict cZcHB8UTP1SbeqEQmRQVvO7mBbjR97BfysnljgbDIiAYpIZHqcqaZvk3O0CbFPt

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict mjecLJ4XjncbeI7gIlhZkzc6iGDaJhGnjOfygKiOM2cKpnoSYpCEfDRvKQzPtBT

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: FUNCTION fn_credenciales_batch(p_idrol integer); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON FUNCTION seguridad.fn_credenciales_batch(p_idrol integer) IS 'Genera credenciales en lote para todos los usuarios sin acceso de un rol dado.
   Uso: SELECT * FROM seguridad.fn_credenciales_batch(4) → todos los Estudiantes nuevos.
   SELECT * FROM seguridad.fn_credenciales_batch() → todos los roles.';


--
-- PostgreSQL database dump complete
--

\unrestrict mjecLJ4XjncbeI7gIlhZkzc6iGDaJhGnjOfygKiOM2cKpnoSYpCEfDRvKQzPtBT

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict u37dOaz31KPeVInK7dsRt51V52XdGOvrmyDB6KycQUuudWNbedkRErx04AJZvL6

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: FUNCTION fn_generar_nombreusuario(p_nombres text, p_apellidos text); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON FUNCTION seguridad.fn_generar_nombreusuario(p_nombres text, p_apellidos text) IS 'Genera un nombreusuario único para tbaccesos basado en nombres y apellidos del usuario.';


--
-- PostgreSQL database dump complete
--

\unrestrict u37dOaz31KPeVInK7dsRt51V52XdGOvrmyDB6KycQUuudWNbedkRErx04AJZvL6

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict rWXDvIZPebC2dhdANefmUnuEOvV4p5BmCJ0GQgGlaeKVHCGqYioSlnyba66aDgI

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: FUNCTION fn_normalizar_texto(p_texto text); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON FUNCTION seguridad.fn_normalizar_texto(p_texto text) IS 'Normaliza texto eliminando tildes, pasando a minúsculas y reemplazando espacios por "_". Uso interno para generación de usernames.';


--
-- PostgreSQL database dump complete
--

\unrestrict rWXDvIZPebC2dhdANefmUnuEOvV4p5BmCJ0GQgGlaeKVHCGqYioSlnyba66aDgI

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict V8DDekbuSjGeCJvDzLflcBFMWoCVeViVt1VE81Vh4pzcckc2XaDBenrglfYaURW

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: PROCEDURE sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) IS 'Crea credenciales de acceso APP (tbaccesos) para un usuario nuevo cargado vía Excel.
   Estado inicial = ''C'' (Cambiar contraseña). Contraseña temporal = cédula hasheada con bcrypt.
   Llamar DESPUÉS de que el usuario ya exista en general.tbusuarios.';


--
-- PostgreSQL database dump complete
--

\unrestrict V8DDekbuSjGeCJvDzLflcBFMWoCVeViVt1VE81Vh4pzcckc2XaDBenrglfYaURW

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict lpQoiKeVCkGV4uNq2ogpeeV1lEIxM7U51tq7JBCPEWdEH37gVBmnxg7QtqQdPVG

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: PROCEDURE sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON PROCEDURE seguridad.sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) IS 'Procesa el primer cambio de contraseña (estado=''C'').
   Pipeline completo: actualiza tbaccesos a estado=''A'', crea usuario PostgreSQL SERVER
   vía sp_in_creargusuario, y vincula en tbusuariosgestionusuarios.
   Recibe la nueva contraseña en texto plano (el SP se encarga de ambos hasheos).';


--
-- PostgreSQL database dump complete
--

\unrestrict lpQoiKeVCkGV4uNq2ogpeeV1lEIxM7U51tq7JBCPEWdEH37gVBmnxg7QtqQdPVG

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 2KQMPfi9XF4c2HvaNcTarMn7Vv5RQ09JQGaMYBiAmvXPU0I2iW4mgY0aacFgUSn

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbareasacademicas; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbareasacademicas IS '{"tipo": null, "nombre": "Áreas Académicas", "descripcion": "Esta tabla es la encargada de listar las Áreas Académicas"}';


--
-- PostgreSQL database dump complete
--

\unrestrict 2KQMPfi9XF4c2HvaNcTarMn7Vv5RQ09JQGaMYBiAmvXPU0I2iW4mgY0aacFgUSn

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict BtEiL9VJgkzc6v1CSoLxEnRzoaSfvzORCHpYMVz3eKwcCqDWkShBb1GX6nUjnbg

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbasignaturacarreras; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbasignaturacarreras IS '{"tipo": null, "nombre": "Asignaturas por Carreras", "descripcion": "Esta tabla relaciona las Asignaturas por Carreras"}';


--
-- PostgreSQL database dump complete
--

\unrestrict BtEiL9VJgkzc6v1CSoLxEnRzoaSfvzORCHpYMVz3eKwcCqDWkShBb1GX6nUjnbg

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict OxTs0amsckAytrl1MGOdbVOdkjualflDEG6InaE2IMlzPOHJHdxYlWe5DWQzQwV

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbasignaturas; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbasignaturas IS '{"tipo": null, "nombre": "Asignaturas", "descripcion": "Esta tabla almacena las Asignaturas"}';


--
-- PostgreSQL database dump complete
--

\unrestrict OxTs0amsckAytrl1MGOdbVOdkjualflDEG6InaE2IMlzPOHJHdxYlWe5DWQzQwV

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict en0Bf3f3VSXnfhfuX5RwoDrdk0SslBqTP8i94TFnzKUDEY7vn3yXFScGCl5JWaI

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbcarreras; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbcarreras IS '{"tipo": null, "nombre": "Carreras", "descripcion": "Esta tabla almacena las Carreras"}';


--
-- PostgreSQL database dump complete
--

\unrestrict en0Bf3f3VSXnfhfuX5RwoDrdk0SslBqTP8i94TFnzKUDEY7vn3yXFScGCl5JWaI

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict tZkeeaFW69296odszDkTd6egqf9F0umcIdHDI40bnPKWecBda3SpRMeg5OzgMVq

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbclases; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbclases IS '{"tipo": null, "nombre": "Clases", "descripcion": "Esta tabla registra las Clases programadas"}';


--
-- PostgreSQL database dump complete
--

\unrestrict tZkeeaFW69296odszDkTd6egqf9F0umcIdHDI40bnPKWecBda3SpRMeg5OzgMVq

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict lC2GNmopemePAEU5U6fDXMThrQBzBI9AXA9EsaI5eiblpgjxgtX1CScG2uGfMSj

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbcoordinaciones; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbcoordinaciones IS '{"tipo": null, "nombre": "Coordinaciones Académicas", "descripcion": "Esta tabla gestiona las Coordinaciones Académicas"}';


--
-- PostgreSQL database dump complete
--

\unrestrict lC2GNmopemePAEU5U6fDXMThrQBzBI9AXA9EsaI5eiblpgjxgtX1CScG2uGfMSj

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict c2RFO57oxl8xZfKgrVNcAO2rdPVm6Mna0Kulfj81rG1fkY92o6Y5eARb3EsDMrK

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbdetallematricula; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbdetallematricula IS '{"tipo": null, "nombre": "Detalles de Matrículas", "descripcion": "Esta tabla contiene los Detalles de Matrículas"}';


--
-- PostgreSQL database dump complete
--

\unrestrict c2RFO57oxl8xZfKgrVNcAO2rdPVm6Mna0Kulfj81rG1fkY92o6Y5eARb3EsDMrK

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 5qtdDWb2aX6U6gSHVoCpsoTNbdzMMjf1RDvQ2FDDyyAuc2em30yvAluHffWFHnb

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbdocentes; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbdocentes IS '{"tipo": null, "nombre": "Docentes", "descripcion": "Esta tabla almacena los Docentes"}';


--
-- PostgreSQL database dump complete
--

\unrestrict 5qtdDWb2aX6U6gSHVoCpsoTNbdzMMjf1RDvQ2FDDyyAuc2em30yvAluHffWFHnb

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Ic5ZuBJTflAcGNr08BM3u7vLF3PcF5T8zngDQuQfj9wAxMjOg7F5ZVerjgNDIDv

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbestudiantes; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbestudiantes IS '{"tipo": null, "nombre": "Estudiantes", "descripcion": "Esta tabla almacena los Estudiantes"}';


--
-- PostgreSQL database dump complete
--

\unrestrict Ic5ZuBJTflAcGNr08BM3u7vLF3PcF5T8zngDQuQfj9wAxMjOg7F5ZVerjgNDIDv

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict LnpzoydjMspVd0ScsoJ3lVNKxVLhXY1gZZgz5wKYO5Sa7OwszBiE9Lmb3xnJJC8

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbfranjashorarias; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbfranjashorarias IS '{"tipo": null, "nombre": "Franjas Horarias", "descripcion": "Esta tabla define las Franjas Horarias"}';


--
-- PostgreSQL database dump complete
--

\unrestrict LnpzoydjMspVd0ScsoJ3lVNKxVLhXY1gZZgz5wKYO5Sa7OwszBiE9Lmb3xnJJC8

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict A9ySgSPzGC4Ir5QHP8hwj5vONmfJJaQSaxln7bMtbhC19UttNoCy07xBU1bNzdK

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbmatriculas; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbmatriculas IS '{"tipo": null, "nombre": "Matrículas", "descripcion": "Esta tabla registra las Matrículas"}';


--
-- PostgreSQL database dump complete
--

\unrestrict A9ySgSPzGC4Ir5QHP8hwj5vONmfJJaQSaxln7bMtbhC19UttNoCy07xBU1bNzdK

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ZOvP4BvpQJX4fes6nEGdvFeK9D3TfMLFVhjqtY7tw7NGPVs9gRSJ1Drc3L4ZYQx

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbmodalidades; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbmodalidades IS '{"tipo": "maestra", "nombre": "Modalidades de Estudio", "descripcion": "Esta tabla lista las Modalidades de Estudio"}';


--
-- PostgreSQL database dump complete
--

\unrestrict ZOvP4BvpQJX4fes6nEGdvFeK9D3TfMLFVhjqtY7tw7NGPVs9gRSJ1Drc3L4ZYQx

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict U3ibRz9v1kNiIyHERe4RTkiMAgs9mscMkiQvRmMJSe3OvcSbjIcZbw5IUZBViJE

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbparalelos; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbparalelos IS '{"tipo": null, "nombre": "Paralelos", "descripcion": "Esta tabla contiene los Paralelos"}';


--
-- PostgreSQL database dump complete
--

\unrestrict U3ibRz9v1kNiIyHERe4RTkiMAgs9mscMkiQvRmMJSe3OvcSbjIcZbw5IUZBViJE

-- comentarios; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 8Ma9gkrYZfyE6KwUOU0PZYV2k0uTUlgRgY5847KBsI3aN7u9wtPEjnei7MfR5BE

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbperiodos; Type: COMMENT; Schema: academico; Owner: sgra_backup
--

COMMENT ON TABLE academico.tbperiodos IS '{"tipo": null, "nombre": "Periodos Académicos", "descripcion": "Esta tabla define los Periodos Académicos"}';


--
-- PostgreSQL database dump complete
--

\unrestrict 8Ma9gkrYZfyE6KwUOU0PZYV2k0uTUlgRgY5847KBsI3aN7u9wtPEjnei7MfR5BE

-- comentarios; esquema: general
--
-- PostgreSQL database dump
--

\restrict 7WFn6Lyv70KPKIAtyeRYTXtBt8KTidADKyDHmPShoiKr5EKAZ3RG9GJUbsuYbd7

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbusuarios; Type: COMMENT; Schema: general; Owner: sgra_backup
--

COMMENT ON TABLE general.tbusuarios IS '{"tipo": null, "nombre": "Usuarios Generales", "descripcion": "Esta tabla almacena los Usuarios Generales"}';


--
-- PostgreSQL database dump complete
--

\unrestrict 7WFn6Lyv70KPKIAtyeRYTXtBt8KTidADKyDHmPShoiKr5EKAZ3RG9GJUbsuYbd7

-- comentarios; esquema: general
--
-- PostgreSQL database dump
--

\restrict N1eKsBBPXarvNX3bFfweRsafKoF0tqRTRPhvGhfDGXYqw6rfHvaPi6D77jzOLi3

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbcanalesnotificaciones; Type: COMMENT; Schema: general; Owner: sgra_backup
--

COMMENT ON TABLE general.tbcanalesnotificaciones IS '{"tipo": "maestra", "nombre": "Canales de Notificaciones", "descripcion": "Esta tabla es la encargada de listar los Canales de Notificaciones"}';


--
-- PostgreSQL database dump complete
--

\unrestrict N1eKsBBPXarvNX3bFfweRsafKoF0tqRTRPhvGhfDGXYqw6rfHvaPi6D77jzOLi3

-- comentarios; esquema: general
--
-- PostgreSQL database dump
--

\restrict g46hnzVMXYA5geeGBOPQ2i6Vdnp9MPOcanwUR0iOHlKi9TxWthWVJXb48haRIfk

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbgeneros; Type: COMMENT; Schema: general; Owner: sgra_backup
--

COMMENT ON TABLE general.tbgeneros IS '{"tipo": "maestra", "nombre": "Géneros", "descripcion": "Esta tabla es la encargada de listar los Géneros"}';


--
-- PostgreSQL database dump complete
--

\unrestrict g46hnzVMXYA5geeGBOPQ2i6Vdnp9MPOcanwUR0iOHlKi9TxWthWVJXb48haRIfk

-- comentarios; esquema: general
--
-- PostgreSQL database dump
--

\restrict XNnWUL9VjLzuetFU0gXtGHdag7ck8YvDyFLFUXHTDgqWdekqMpsYjZdOaOWwhVj

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbinstituciones; Type: COMMENT; Schema: general; Owner: sgra_backup
--

COMMENT ON TABLE general.tbinstituciones IS '{"tipo": "maestra", "nombre": "Instituciones", "descripcion": "Esta tabla es la encargada de listar las Instituciones"}';


--
-- PostgreSQL database dump complete
--

\unrestrict XNnWUL9VjLzuetFU0gXtGHdag7ck8YvDyFLFUXHTDgqWdekqMpsYjZdOaOWwhVj

-- comentarios; esquema: general
--
-- PostgreSQL database dump
--

\restrict Z4EucnDy8Qjhk3RdRDdz7slvywkCvvETVuwkq48n3fDYVLIunEmQ9jkvQQsbsVa

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbnotificaciones; Type: COMMENT; Schema: general; Owner: sgra_backup
--

COMMENT ON TABLE general.tbnotificaciones IS '{"tipo": null, "nombre": "Notificaciones a Usuarios", "descripcion": "Esta tabla registra las Notificaciones a Usuarios"}';


--
-- PostgreSQL database dump complete
--

\unrestrict Z4EucnDy8Qjhk3RdRDdz7slvywkCvvETVuwkq48n3fDYVLIunEmQ9jkvQQsbsVa

-- comentarios; esquema: general
--
-- PostgreSQL database dump
--

\restrict lnN1QR1yhw11bZc08baMjj65BnPbjwWxmdRwTuFfUMpB1FtFSUc1MdnGcKeN2Yy

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbpreferencias; Type: COMMENT; Schema: general; Owner: sgra_backup
--

COMMENT ON TABLE general.tbpreferencias IS '{"tipo": null, "nombre": "Preferencias", "descripcion": "Esta tabla guarda las Preferencias"}';


--
-- PostgreSQL database dump complete
--

\unrestrict lnN1QR1yhw11bZc08baMjj65BnPbjwWxmdRwTuFfUMpB1FtFSUc1MdnGcKeN2Yy

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict fha8SNPqi7TGDDhbjhZLsPqC2CeuaditjJ74ltXmvg96gwd6utIJlCO41PUNVOW

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbareastrabajos; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbareastrabajos IS '{"tipo": null, "nombre": "Áreas de Trabajo", "descripcion": "Esta tabla registra las Áreas de Trabajo"}';


--
-- PostgreSQL database dump complete
--

\unrestrict fha8SNPqi7TGDDhbjhZLsPqC2CeuaditjJ74ltXmvg96gwd6utIJlCO41PUNVOW

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ONgQ0Z0ekxXJYCgyf38ByTZCDDWgOcjrKh3F59b0Z95vO1uSD6YMxvbolKSUbZC

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbasistenciasrefuerzos; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbasistenciasrefuerzos IS '{"tipo": null, "nombre": "Asistencias a Sesiones de Refuerzo", "descripcion": "Esta tabla controla las Asistencias a Sesiones de Refuerzo"}';


--
-- PostgreSQL database dump complete
--

\unrestrict ONgQ0Z0ekxXJYCgyf38ByTZCDDWgOcjrKh3F59b0Z95vO1uSD6YMxvbolKSUbZC

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict b2gp6UG5cuz57Tza6JPBdSgBKrvAvV5IZbBgkpQiCJg2vxBbWWvPGd2bz6TmUFD

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbdetallesrefuerzosprogramadas; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbdetallesrefuerzosprogramadas IS '{"tipo": null, "nombre": "Detalles de Refuerzos Programados", "descripcion": "Esta tabla contiene los Detalles de Refuerzos Programados"}';


--
-- PostgreSQL database dump complete
--

\unrestrict b2gp6UG5cuz57Tza6JPBdSgBKrvAvV5IZbBgkpQiCJg2vxBbWWvPGd2bz6TmUFD

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 9Ilh0CaG0jfUpD0spVEq3y0F6FStNdqy5kuflawfmIP0lupJOsVQEJ8biN9Nhtb

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbestadosrefuerzosprogramados; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbestadosrefuerzosprogramados IS '{"tipo": "maestra", "nombre": "Estado de los Refuerzos Programados", "descripcion": "Esta tabla es la encargada de listar los Estados de los Refuerzos Programados"}';


--
-- PostgreSQL database dump complete
--

\unrestrict 9Ilh0CaG0jfUpD0spVEq3y0F6FStNdqy5kuflawfmIP0lupJOsVQEJ8biN9Nhtb

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict lqXztNE6CyKqWpeE6ifj56FTK0qqu5WWQyDrT9ebq31jbHJm1GzrQBOGy0OdGyD

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbestadossolicitudesrefuerzos; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbestadossolicitudesrefuerzos IS '{"tipo": "maestra", "nombre": "Estados de las Solicitudes de Refuerzos", "descripcion": "Esta tabla es la encargada de listar los Estados de las Solicitudes de Refuerzos"}';


--
-- PostgreSQL database dump complete
--

\unrestrict lqXztNE6CyKqWpeE6ifj56FTK0qqu5WWQyDrT9ebq31jbHJm1GzrQBOGy0OdGyD

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict CUwFs9zphRZmFGSyMILgpO3L3y3DdMr9pks6oCxMbjtqaDwrBB6hl1GsF2abrjR

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbgestorareastrabajos; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbgestorareastrabajos IS '{"tipo": null, "nombre": "Gestor de Areas de Trabajo", "descripcion": "Esta tabla registra los Encargados de las Areas de Trabajo"}';


--
-- PostgreSQL database dump complete
--

\unrestrict CUwFs9zphRZmFGSyMILgpO3L3y3DdMr9pks6oCxMbjtqaDwrBB6hl1GsF2abrjR

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict iOS8y7n1B5CLYaKG7QWtRaONLbhV0x6dYZIcyCywmsCBZEe92ysHM6LiUdZ0jE4

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbparticipantes; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbparticipantes IS '{"tipo": null, "nombre": "Estudiantes Participantes en Refuerzos", "descripcion": "Esta tabla registra los Estudiantes Participantes en Refuerzos"}';


--
-- PostgreSQL database dump complete
--

\unrestrict iOS8y7n1B5CLYaKG7QWtRaONLbhV0x6dYZIcyCywmsCBZEe92ysHM6LiUdZ0jE4

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZBDb5mIVjeCVnHqZywG38dgBogUgRlYxipdxgbYcio62q1Icwo9Vd7E9KHmdjJj

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbrecursosrefuerzosprogramados; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbrecursosrefuerzosprogramados IS '{"tipo": null, "nombre": "Recursos de archivos para refuerzos programados", "descripcion": "Esta tabla se encarga de guardar los url de los archivos de los refuerzos programados"}';


--
-- PostgreSQL database dump complete
--

\unrestrict ZBDb5mIVjeCVnHqZywG38dgBogUgRlYxipdxgbYcio62q1Icwo9Vd7E9KHmdjJj

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict laEeVf29lI0tfhNuXEHB5gYFbBbqEbecTTYRfWX3158H8JXbbcqnQXDsRGKe6Ir

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbrecursossolicitudesrefuerzos; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbrecursossolicitudesrefuerzos IS '{"tipo": null, "nombre": "Recursos de archivos para solicitudes de refuerzos", "descripcion": "Esta tabla se encarga de guardar los url de los archivos de las solicitudes de refuerzos"}';


--
-- PostgreSQL database dump complete
--

\unrestrict laEeVf29lI0tfhNuXEHB5gYFbBbqEbecTTYRfWX3158H8JXbbcqnQXDsRGKe6Ir

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict zL6me9jfenz2ItTRKRjU538f3ezS1MLDKkalyWcWDs7DdYh9dNubI6TM33Kh9hm

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbrefuerzospresenciales; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbrefuerzospresenciales IS '{"tipo": null, "nombre": "Refuerzos en Modalidad Presencial", "descripcion": "Esta tabla detalla los Refuerzos en Modalidad Presencial"}';


--
-- PostgreSQL database dump complete
--

\unrestrict zL6me9jfenz2ItTRKRjU538f3ezS1MLDKkalyWcWDs7DdYh9dNubI6TM33Kh9hm

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 8LZ7E8U31GJPr4KLupziokMz0uWexS8mvFwpuFDhqQzhdOsSbXfdge50Fffo7Y7

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbrefuerzosprogramados; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbrefuerzosprogramados IS '{"tipo": null, "nombre": "Programación de Refuerzos Académicos", "descripcion": "Esta tabla administra la Programación de Refuerzos Académicos"}';


--
-- PostgreSQL database dump complete
--

\unrestrict 8LZ7E8U31GJPr4KLupziokMz0uWexS8mvFwpuFDhqQzhdOsSbXfdge50Fffo7Y7

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict KFvOnxDqziav7mEcUqY0xewQbQvvoQ6gXODigSS7gW5uXFXEt7rOH5JBVTdwy1z

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbrefuerzosrealizados; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbrefuerzosrealizados IS '{"tipo": null, "nombre": "Refuerzos Académicos Realizados", "descripcion": "Esta tabla registra los Refuerzos Académicos Realizados"}';


--
-- PostgreSQL database dump complete
--

\unrestrict KFvOnxDqziav7mEcUqY0xewQbQvvoQ6gXODigSS7gW5uXFXEt7rOH5JBVTdwy1z

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 0GRty0ZLobhMzyb81ObavgLP47At2ACKpm1k464LKgyyAfbxkRSZhdbnDg44Zqd

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbsolicitudesrefuerzos; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbsolicitudesrefuerzos IS '{"tipo": null, "nombre": "Solicitudes de Refuerzos de Estudiantes", "descripcion": "Esta tabla gestiona las Solicitudes de Refuerzos de Estudiantes"}';


--
-- PostgreSQL database dump complete
--

\unrestrict 0GRty0ZLobhMzyb81ObavgLP47At2ACKpm1k464LKgyyAfbxkRSZhdbnDg44Zqd

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict K0WHfxAgBvemcRYxkNcMGhjR08RVLyX79CxRQQRMn5xXiSRQrZbW9Ngdwf4etaC

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbtiposareastrabajos; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbtiposareastrabajos IS '{"tipo": "maestra", "nombre": "Tipos de Áreas de Trabajo", "descripcion": "Esta tabla es la encargada de listar los Tipos de Áreas de Trabajo"}';


--
-- PostgreSQL database dump complete
--

\unrestrict K0WHfxAgBvemcRYxkNcMGhjR08RVLyX79CxRQQRMn5xXiSRQrZbW9Ngdwf4etaC

-- comentarios; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict UKn4ckw0iEvZV5LgFaCXdAeIot3Y2AePebCbauRJ6H1lwb6gAgS9LyIBtK9pSsB

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbtipossesiones; Type: COMMENT; Schema: reforzamiento; Owner: sgra_backup
--

COMMENT ON TABLE reforzamiento.tbtipossesiones IS '{"tipo": "maestra", "nombre": "Tipos de Sesiones de Refuerzo", "descripcion": "Esta tabla es la encargada de listar los Tipos de Sesiones de Refuerzo"}';


--
-- PostgreSQL database dump complete
--

\unrestrict UKn4ckw0iEvZV5LgFaCXdAeIot3Y2AePebCbauRJ6H1lwb6gAgS9LyIBtK9pSsB

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict rRrvfqeBwnrAfQK5CzDrIWN1UtIzZ8bWtv8gQVpWsPK9XvyL8V7ms4FgMXBoasP

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbaccesos; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbaccesos IS '{"tipo": null, "nombre": "Credenciales de Accesos", "descripcion": "Esta tabla almacena las Credenciales de Accesos"}';


--
-- PostgreSQL database dump complete
--

\unrestrict rRrvfqeBwnrAfQK5CzDrIWN1UtIzZ8bWtv8gQVpWsPK9XvyL8V7ms4FgMXBoasP

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict TzZZU2SlSKaEAbi1QxqGzf89S4SvhAmGicXNgGI5EGE1bf7rdbw8S5Dyzzt3X8A

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbconfiguracionescorreos; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbconfiguracionescorreos IS '{"tipo": null, "nombre": "Configuraciones de correo", "descripcion": "Esta tabla almacena las Credenciales de configuracion para el correo"}';


--
-- PostgreSQL database dump complete
--

\unrestrict TzZZU2SlSKaEAbi1QxqGzf89S4SvhAmGicXNgGI5EGE1bf7rdbw8S5Dyzzt3X8A

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict dOqCKAJBLLNzdJYtrDshvwO06ugJZvYDEzGcDNpyqxTqH832m92WWTZH9WCi3Xj

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbgestionroles; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbgestionroles IS '{"tipo": null, "nombre": "Gestión Roles (Servidor)", "descripcion": "Esta tabla administra la Gestión Roles"}';


--
-- PostgreSQL database dump complete
--

\unrestrict dOqCKAJBLLNzdJYtrDshvwO06ugJZvYDEzGcDNpyqxTqH832m92WWTZH9WCi3Xj

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict hvt4uSdylBL6x4uvzJHIcvTZac6wndwGUsa7DslJpKapUheRaDys6cfQOocTWWp

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbgestionrolesroles; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbgestionrolesroles IS '{"tipo": null, "nombre": "Relación entre rol del aplicativo y rol de servidor", "descripcion": "Esta tabla define la Relación entre rol del aplicativo y el rol del servidor"}';


--
-- PostgreSQL database dump complete
--

\unrestrict hvt4uSdylBL6x4uvzJHIcvTZac6wndwGUsa7DslJpKapUheRaDys6cfQOocTWWp

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Ur8bYawHaDa1UMpozGaSFOD7gIfPiFXAyjisCxYDzCXLPzYmvbley2RalhEKi57

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbgestionusuarios; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbgestionusuarios IS '{"tipo": null, "nombre": "Gestión de Usuarios (Servidor)", "descripcion": "Esta tabla administra la Gestión de Usuarios"}';


--
-- PostgreSQL database dump complete
--

\unrestrict Ur8bYawHaDa1UMpozGaSFOD7gIfPiFXAyjisCxYDzCXLPzYmvbley2RalhEKi57

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict sHgKvvwiGjK1PeoVmwWVbU7S1fJoJQckC5xM4EfRDOKavADKdFHEPcnwdk4R9go

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbgestionusuariosroles; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbgestionusuariosroles IS '{"tipo": null, "nombre": "Relación de Roles asignados a Usuarios (Servidor)", "descripcion": "Esta tabla vincula la Relación de Roles asignados a Usuarios"}';


--
-- PostgreSQL database dump complete
--

\unrestrict sHgKvvwiGjK1PeoVmwWVbU7S1fJoJQckC5xM4EfRDOKavADKdFHEPcnwdk4R9go

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict HA45UT3VhtAUlnSBNe87tEAp9Wa4mMmw8DXjcZoYOZhvMgIgeoJR5uQ0CjXhDKO

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tblogoinstituciones; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tblogoinstituciones IS '{"tipo": null, "nombre": "Logo de Instituciones", "descripcion": "Esta tabla es la encargada guardar el logo que pertenece a las instituciones"}';


--
-- PostgreSQL database dump complete
--

\unrestrict HA45UT3VhtAUlnSBNe87tEAp9Wa4mMmw8DXjcZoYOZhvMgIgeoJR5uQ0CjXhDKO

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict EfYqYwBlqZZO8K6PLUkD4g3VocfxG4WrQVpKhDlWcaoqduAA9TH3rZGvZbeuvqW

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbroles; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbroles IS '{"tipo": "maestra", "nombre": "Roles", "descripcion": "Esta tabla es la encargada de listar los Roles"}';


--
-- PostgreSQL database dump complete
--

\unrestrict EfYqYwBlqZZO8K6PLUkD4g3VocfxG4WrQVpKhDlWcaoqduAA9TH3rZGvZbeuvqW

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 9i4qj1LjNNTx2eJmrSOzq9Va5Zg76f0wodUniLa16oGVpLStnq6J7dXU8nZVz7H

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbusuariosgestionusuarios; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbusuariosgestionusuarios IS '{"tipo": null, "nombre": "Relación entre Usuario General y Usuario de Gestión (Servidor)", "descripcion": "Esta tabla define la Relación entre Usuario General y Usuario de Gestión"}';


--
-- PostgreSQL database dump complete
--

\unrestrict 9i4qj1LjNNTx2eJmrSOzq9Va5Zg76f0wodUniLa16oGVpLStnq6J7dXU8nZVz7H

-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict JS93OLqhhhZM4yyyTKfHdYV6Is2O2TG9CAaVmzXtuRTSbqftRVKWmrsZV75gWGm

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE tbusuariosroles; Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON TABLE seguridad.tbusuariosroles IS '{"tipo": null, "nombre": "Roles Asignados a Usuarios Generales", "descripcion": "Esta tabla contiene los Roles Asignados a Usuarios Generales"}';


--
-- PostgreSQL database dump complete
--

\unrestrict JS93OLqhhhZM4yyyTKfHdYV6Is2O2TG9CAaVmzXtuRTSbqftRVKWmrsZV75gWGm

