-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict CM2b8w4Bu9jSh439jGxrdQdTF5d7TWh5LVdeGv9HDw1KWeQ2DGzHMzRTBgvtdK0

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbareasacademicas; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbareasacademicas (
    idareaacademica integer NOT NULL,
    abreviatura character(10) NOT NULL,
    ubicacion character varying(150) NOT NULL,
    nombre character varying(200) NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idinstitucion integer
);


ALTER TABLE academico.tbareasacademicas OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict CM2b8w4Bu9jSh439jGxrdQdTF5d7TWh5LVdeGv9HDw1KWeQ2DGzHMzRTBgvtdK0

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 0ciZyPM5Cwgx5e74nrecc98bPLTVET11z5nV4h0CV2TqauIkxajkYnV9aiXMBNq

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbasignaturacarreras; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbasignaturacarreras (
    idasignaturacarrera integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idcarrera integer,
    idasignatura integer
);


ALTER TABLE academico.tbasignaturacarreras OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 0ciZyPM5Cwgx5e74nrecc98bPLTVET11z5nV4h0CV2TqauIkxajkYnV9aiXMBNq

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 3X5KiZrKs6M7ZE9xEtN9k8YnNkdRVjWIcsxGxabDToC1nUnrvRsLbPKp4RYQk4r

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbasignaturas; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbasignaturas (
    idasignatura integer NOT NULL,
    semestre smallint NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    asignatura text NOT NULL
);


ALTER TABLE academico.tbasignaturas OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 3X5KiZrKs6M7ZE9xEtN9k8YnNkdRVjWIcsxGxabDToC1nUnrvRsLbPKp4RYQk4r

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict xB7qjIR4e7z2X8InFfFvYUUZF9miCh9lF9yPtFecbdq8ILFgITDQ5kiuU12vUhv

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbcarreras; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbcarreras (
    idcarrera integer NOT NULL,
    nombrecarrera character varying(200) NOT NULL,
    semestres smallint NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idareaacademica integer,
    idmodalidad integer
);


ALTER TABLE academico.tbcarreras OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xB7qjIR4e7z2X8InFfFvYUUZF9miCh9lF9yPtFecbdq8ILFgITDQ5kiuU12vUhv

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 2pci49FcIjAUmKbnfQqQei4Be2dHfJuo7RrjTU0EuJvWXWKLXEfU4zIf8g4jGhB

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbclases; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbclases (
    idclase integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idparalelo integer,
    idperiodo integer,
    idasignatura integer,
    iddocente integer
);


ALTER TABLE academico.tbclases OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 2pci49FcIjAUmKbnfQqQei4Be2dHfJuo7RrjTU0EuJvWXWKLXEfU4zIf8g4jGhB

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict DvOKjWckGTCdXkuF7lqKc8js2CayGQzZ1eBA4DphGHfJTjfEcyxYz18NzIRgQxn

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbcoordinaciones; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbcoordinaciones (
    idcoordinacion integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idcarrera integer,
    idusuario integer
);


ALTER TABLE academico.tbcoordinaciones OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict DvOKjWckGTCdXkuF7lqKc8js2CayGQzZ1eBA4DphGHfJTjfEcyxYz18NzIRgQxn

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Qa6SsMzXuiIkz62NqxEt3b3jTxBwRi9Ngs0Ps1aleNq52ruxJTD7QFpsI4nShPv

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbdetallematricula; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbdetallematricula (
    iddetallematricula integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idparalelo integer,
    idmatricula integer,
    idasignatura integer
);


ALTER TABLE academico.tbdetallematricula OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Qa6SsMzXuiIkz62NqxEt3b3jTxBwRi9Ngs0Ps1aleNq52ruxJTD7QFpsI4nShPv

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Q7qk9qaxWVzzw18JM0dVc6kqzgHIWPhGFGEkJFdO2fzhSvZuxmW3RdJaZ8lifY2

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbdocentes; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbdocentes (
    iddocente integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idusuario integer
);


ALTER TABLE academico.tbdocentes OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Q7qk9qaxWVzzw18JM0dVc6kqzgHIWPhGFGEkJFdO2fzhSvZuxmW3RdJaZ8lifY2

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict bRNaMbVCwsDwmxdrDHiL5PgdcVvqhmOwHhko2I2mGHOIVCsCNP6raXjGoOCCzC5

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbestudiantes; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbestudiantes (
    idestudiante integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idcarrera integer,
    idusuario integer
);


ALTER TABLE academico.tbestudiantes OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict bRNaMbVCwsDwmxdrDHiL5PgdcVvqhmOwHhko2I2mGHOIVCsCNP6raXjGoOCCzC5

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ovr7MY1EozVOL95Xy5qJdzrpeB5wfWi2Hndrm8CEKfNjQwoFdl0ZSiKlkJTIzYw

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbfranjashorarias; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbfranjashorarias (
    idfranjahoraria integer NOT NULL,
    horariofin time without time zone NOT NULL,
    horainicio time without time zone NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE academico.tbfranjashorarias OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ovr7MY1EozVOL95Xy5qJdzrpeB5wfWi2Hndrm8CEKfNjQwoFdl0ZSiKlkJTIzYw

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict GGacX51QJ7QNF4c5WOZ1FAeZvAq6gIbqFfRSbBXN1K6ypgC6tBhOmHzwzX5d8rn

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbhorarioclases; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbhorarioclases (
    idhorarioclases integer NOT NULL,
    idfranjahorario integer NOT NULL,
    idclases integer NOT NULL,
    idperiodo integer NOT NULL,
    dia smallint NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE academico.tbhorarioclases OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict GGacX51QJ7QNF4c5WOZ1FAeZvAq6gIbqFfRSbBXN1K6ypgC6tBhOmHzwzX5d8rn

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 7uMW1g2EzBF2ROOggWIqVekCY04hpl8qCH92hIwHu9dJYaJFRdKNF48ZSAzad11

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbmatriculas; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbmatriculas (
    idmatricula integer NOT NULL,
    fechainscripcion date NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idperiodo integer,
    idestudiante integer
);


ALTER TABLE academico.tbmatriculas OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7uMW1g2EzBF2ROOggWIqVekCY04hpl8qCH92hIwHu9dJYaJFRdKNF48ZSAzad11

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ijBYWWnuT5rXGGqtOcTJjrfWBWCThMfKfp8lsNX7gLozob3SxprSDn3KZIFw8Au

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbmodalidades; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbmodalidades (
    idmodalidad integer NOT NULL,
    modalidad character varying(15) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE academico.tbmodalidades OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ijBYWWnuT5rXGGqtOcTJjrfWBWCThMfKfp8lsNX7gLozob3SxprSDn3KZIFw8Au

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict HSw1cxZVUfyNfFbYbYoS3SRuDt08UYSFGOah3e5c6mNhdXhCYJ9uQ3PODDBmD9n

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbparalelos; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbparalelos (
    idparalelo integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    paralelo character(5) NOT NULL
);


ALTER TABLE academico.tbparalelos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict HSw1cxZVUfyNfFbYbYoS3SRuDt08UYSFGOah3e5c6mNhdXhCYJ9uQ3PODDBmD9n

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict vDRzyMXVDMst76vg4szMVLAIh5mrYLnsK8QMdCQX76I1CMkMqjP71Il5dM4HodL

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbperiodos; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbperiodos (
    idperiodo integer NOT NULL,
    fechafin date NOT NULL,
    periodo character varying(10) NOT NULL,
    fechainicio date NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE academico.tbperiodos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict vDRzyMXVDMst76vg4szMVLAIh5mrYLnsK8QMdCQX76I1CMkMqjP71Il5dM4HodL

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict nLi0B5mXlyUro7OwPTSIfB57V9AkZZogLmaGFaQ4Vb79FSdCqPOvaPwPnlWXt2h

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbusuarios; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbusuarios (
    idusuario integer NOT NULL,
    correo character varying(200) NOT NULL,
    nombres character varying(100) NOT NULL,
    identificador character varying(13) NOT NULL,
    apellidos character varying(100) NOT NULL,
    telefono character(10),
    idgenero integer,
    idinstitucion integer
);


ALTER TABLE general.tbusuarios OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict nLi0B5mXlyUro7OwPTSIfB57V9AkZZogLmaGFaQ4Vb79FSdCqPOvaPwPnlWXt2h

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict LOzoAYv2GCBDhvvF1r0ZmWH65HF5NH4kGmDXZShA3v5rYIpbZ8K21QBpxZIq3xZ

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbcanalesnotificaciones; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbcanalesnotificaciones (
    idcanalnotificacion integer NOT NULL,
    nombrecanal character varying(10) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE general.tbcanalesnotificaciones OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict LOzoAYv2GCBDhvvF1r0ZmWH65HF5NH4kGmDXZShA3v5rYIpbZ8K21QBpxZIq3xZ

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict MexgIPn5I9iIXKymmmsJMclW5Mu8Ydsg66Y300IQcARXW8yjyrM4XYv1DA6CJ2E

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbconfigrespaldolocal; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbconfigrespaldolocal (
    idconfigrespaldolocal integer NOT NULL,
    ruta bytea,
    idusuario integer,
    fecha_configuracion timestamp without time zone DEFAULT now()
);


ALTER TABLE general.tbconfigrespaldolocal OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict MexgIPn5I9iIXKymmmsJMclW5Mu8Ydsg66Y300IQcARXW8yjyrM4XYv1DA6CJ2E

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict 8qmPMJnVEghahhvvJgePIysHP1mVHgz0FgyT8fABjdjwNJbPjtlToVKFAsITuog

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbgeneros; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbgeneros (
    idgenero integer NOT NULL,
    nombregenero character varying(15) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE general.tbgeneros OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 8qmPMJnVEghahhvvJgePIysHP1mVHgz0FgyT8fABjdjwNJbPjtlToVKFAsITuog

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict lYPqycOqMo3XSfbxadO1ItiEDQnqKJJ1dijyFMSUJJujXlut9xMCR3wuGhY55Yz

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbinstituciones; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbinstituciones (
    idinstitucion integer NOT NULL,
    nombreinstitucion text NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE general.tbinstituciones OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict lYPqycOqMo3XSfbxadO1ItiEDQnqKJJ1dijyFMSUJJujXlut9xMCR3wuGhY55Yz

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict d1kJZfHiPyEs9crgNpAwMwxleLXlXWV63SaDVWjtFoIzGHwzeso7uRkPujQ8LJj

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbnotificaciones; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbnotificaciones (
    idnotificacion integer NOT NULL,
    fechaenvio timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    mensaje text NOT NULL,
    titulo character varying(100) NOT NULL,
    idusuario integer NOT NULL,
    idrefuerzoprogramado integer
);


ALTER TABLE general.tbnotificaciones OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict d1kJZfHiPyEs9crgNpAwMwxleLXlXWV63SaDVWjtFoIzGHwzeso7uRkPujQ8LJj

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict wn9UsP1lnzOIoUuWGAuE9aoQ5BEub4WVL7dLfB95quoqLIJke8uQ2gfFK5rPetj

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbpreferencias; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbpreferencias (
    idpreferencia integer NOT NULL,
    anticipacionrecordatorio integer NOT NULL,
    idcanalnotificacion integer NOT NULL,
    idusuario integer NOT NULL
);


ALTER TABLE general.tbpreferencias OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict wn9UsP1lnzOIoUuWGAuE9aoQ5BEub4WVL7dLfB95quoqLIJke8uQ2gfFK5rPetj

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict 9UOxeBoSOw9sXxBFaOEi1IjJNOCKnwbYwdgemOJaO73e4jXKWOYK6OvdqHP2V2j

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbprogramacionrespaldo; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbprogramacionrespaldo (
    idprogramacionrespaldo integer NOT NULL,
    habilitado boolean DEFAULT true NOT NULL,
    frecuencia character varying(10) DEFAULT 'DIARIO'::character varying NOT NULL,
    dia_semana character varying(200),
    dia_mes character varying(200),
    hora integer DEFAULT 2 NOT NULL,
    minuto integer DEFAULT 0 NOT NULL,
    fecha_ultima_ejecucion timestamp without time zone,
    resultado_ultima_ejecucion character varying(500),
    fecha_creacion timestamp without time zone DEFAULT now(),
    idusuario integer,
    meses character varying(200) DEFAULT '*'::character varying,
    CONSTRAINT tbschedulesbackup_hora_check CHECK (((hora >= 0) AND (hora <= 23))),
    CONSTRAINT tbschedulesbackup_minuto_check CHECK (((minuto >= 0) AND (minuto <= 59)))
);


ALTER TABLE general.tbprogramacionrespaldo OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 9UOxeBoSOw9sXxBFaOEi1IjJNOCKnwbYwdgemOJaO73e4jXKWOYK6OvdqHP2V2j

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict yDJudTTxlwXbLh5aAxcQZB6qKBjOXEpAerqym2Sf4A1T1rjaZQIPq04QhJgt8qQ

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbareastrabajos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbareastrabajos (
    idareatrabajo integer NOT NULL,
    numeroarea character(5) NOT NULL,
    disponibilidad character(1) DEFAULT 'D'::bpchar NOT NULL,
    capacidad integer NOT NULL,
    planta smallint NOT NULL,
    areatrabajo character varying(25) NOT NULL,
    idareaacademica integer NOT NULL,
    idtipoareatrabajo integer NOT NULL,
    CONSTRAINT tbareastrabajos_disponibilidad_check CHECK ((disponibilidad = ANY (ARRAY['O'::bpchar, 'D'::bpchar])))
);


ALTER TABLE reforzamiento.tbareastrabajos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict yDJudTTxlwXbLh5aAxcQZB6qKBjOXEpAerqym2Sf4A1T1rjaZQIPq04QhJgt8qQ

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict XTo0a1IY5dSldHpsq9UJtGRe2bCIqKdcQlz6o8HycN5PqXyDkgFYzSVhioPknd9

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbasistenciasrefuerzos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbasistenciasrefuerzos (
    idasistencia integer NOT NULL,
    asistencia boolean DEFAULT false NOT NULL,
    idparticipante integer NOT NULL,
    idrefuerzoprogramado integer NOT NULL
);


ALTER TABLE reforzamiento.tbasistenciasrefuerzos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict XTo0a1IY5dSldHpsq9UJtGRe2bCIqKdcQlz6o8HycN5PqXyDkgFYzSVhioPknd9

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict yiLStdnPFGImtp6rhepTe8u7qMPpZg7KG25D556RhS3I0YkML1WaJ2i1kERhnpY

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbdetallesrefuerzosprogramadas; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbdetallesrefuerzosprogramadas (
    iddetallerefuerzoprogramado integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idsolicitudrefuerzo integer,
    idrefuerzoprogramado integer
);


ALTER TABLE reforzamiento.tbdetallesrefuerzosprogramadas OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict yiLStdnPFGImtp6rhepTe8u7qMPpZg7KG25D556RhS3I0YkML1WaJ2i1kERhnpY

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict AAhOnVanY6Vtu1y1a2ddcFkkzPU6UoyoLDWOLIkZZ1flP9CK1lNcc6vD6UW7u1R

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbdisponibilidaddocente; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbdisponibilidaddocente (
    iddisponibilidad integer NOT NULL,
    iddocente integer NOT NULL,
    idperiodo integer NOT NULL,
    diasemana smallint NOT NULL,
    idfranjahoraria integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    CONSTRAINT tbdisponibilidaddocente_diasemana_check CHECK (((diasemana >= 1) AND (diasemana <= 7)))
);


ALTER TABLE reforzamiento.tbdisponibilidaddocente OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict AAhOnVanY6Vtu1y1a2ddcFkkzPU6UoyoLDWOLIkZZ1flP9CK1lNcc6vD6UW7u1R

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict m5Qwp7xJVJIC4OqDMw7Sb4obzSTdOw8GLqKMygoJJrTgRI08B8Ig7F3USXX8mkD

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbestadosrefuerzosprogramados; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbestadosrefuerzosprogramados (
    idestadorefuerzoprogramado integer NOT NULL,
    estadorefuerzoprogramado character varying(15) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE reforzamiento.tbestadosrefuerzosprogramados OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict m5Qwp7xJVJIC4OqDMw7Sb4obzSTdOw8GLqKMygoJJrTgRI08B8Ig7F3USXX8mkD

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict eAyb6S9Pd8HUR4G12WSs3lfTXKF8m6bPWFUIB0JMycbB1Mkwq8Pi5p0EfJ3WePd

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbestadossolicitudesrefuerzos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbestadossolicitudesrefuerzos (
    idestadosolicitudrefuerzo integer NOT NULL,
    nombreestado character varying(15) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE reforzamiento.tbestadossolicitudesrefuerzos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict eAyb6S9Pd8HUR4G12WSs3lfTXKF8m6bPWFUIB0JMycbB1Mkwq8Pi5p0EfJ3WePd

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict vZoIIFToBV5h7cY25rXs21thb5rQb8ZmMNbkOuHipOEE5KKcgjYvJm3zRNXvHIL

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbgestorareastrabajos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbgestorareastrabajos (
    idgestorareatrabajo integer NOT NULL,
    planta character varying(50) NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idareaacademica integer,
    idusuario integer
);


ALTER TABLE reforzamiento.tbgestorareastrabajos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict vZoIIFToBV5h7cY25rXs21thb5rQb8ZmMNbkOuHipOEE5KKcgjYvJm3zRNXvHIL

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Dp5FFK84rQnwcsijFnDpzP5Ks1FfnrMDpn14GQ6uPN23WgwE6NQWxeTezaTnwVm

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbparticipantes; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbparticipantes (
    idparticipante integer NOT NULL,
    participacion boolean DEFAULT false NOT NULL,
    idsolicitudrefuerzo integer NOT NULL,
    idestudiante integer NOT NULL
);


ALTER TABLE reforzamiento.tbparticipantes OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Dp5FFK84rQnwcsijFnDpzP5Ks1FfnrMDpn14GQ6uPN23WgwE6NQWxeTezaTnwVm

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict fKJciskwbc8uhddJ7hyd7egmu1639Voi6n0fUnuSr68qTl8HAn8HMKXJqz2qKhE

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbrecursosrefuerzosprogramados; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbrecursosrefuerzosprogramados (
    idrecursorefuerzoprogramado integer NOT NULL,
    urlarchivorefuerzoprogramado text NOT NULL,
    idrefuerzoprogramado integer
);


ALTER TABLE reforzamiento.tbrecursosrefuerzosprogramados OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict fKJciskwbc8uhddJ7hyd7egmu1639Voi6n0fUnuSr68qTl8HAn8HMKXJqz2qKhE

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict bz2g6hcJjurbXdliYayDHnvEgKfMsfsnvkjHalGfW9IhwpHw24pvP5lfDwv4Rlp

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbrecursossolicitudesrefuerzos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbrecursossolicitudesrefuerzos (
    idrecursosolicitudrefuerzo integer NOT NULL,
    urlarchivosolicitudrefuerzo text NOT NULL,
    idsolicitudrefuerzo integer
);


ALTER TABLE reforzamiento.tbrecursossolicitudesrefuerzos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict bz2g6hcJjurbXdliYayDHnvEgKfMsfsnvkjHalGfW9IhwpHw24pvP5lfDwv4Rlp

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 9CvALCLIWReX2UaXtEC9g8dPwKIM7pPWGtu32QwcwQNIwBdS0ezqJYhOyyhQdEv

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbrefuerzospresenciales; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbrefuerzospresenciales (
    idrefuerzopresencial integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idrefuerzoprogramado integer NOT NULL,
    idareatrabajo integer,
    idtipoareatrabajo integer
);


ALTER TABLE reforzamiento.tbrefuerzospresenciales OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 9CvALCLIWReX2UaXtEC9g8dPwKIM7pPWGtu32QwcwQNIwBdS0ezqJYhOyyhQdEv

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 8PIhkycxPx6IAEguMSNVghR69E9KcOBrxGBjTQFbee6lpFiErFDZEYGNyNGYIbh

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbrefuerzosprogramados; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbrefuerzosprogramados (
    idrefuerzoprogramado integer NOT NULL,
    duracionestimado time without time zone NOT NULL,
    fechacreacion timestamp without time zone NOT NULL,
    motivo character varying(200),
    idmodalidad integer,
    idestadorefuerzoprogramado integer,
    idtiposesion integer,
    idfranjahoraria integer,
    fechaprogramadarefuerzo date NOT NULL
);


ALTER TABLE reforzamiento.tbrefuerzosprogramados OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 8PIhkycxPx6IAEguMSNVghR69E9KcOBrxGBjTQFbee6lpFiErFDZEYGNyNGYIbh

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 41lmaiZ4IYXmYi0qQKfXYEME0dptPYY4B2ynvb6AKZQGTTttarYUFMSbND9YJlC

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbrefuerzosrealizados; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbrefuerzosrealizados (
    idrefuerzorealizado integer NOT NULL,
    duracion time without time zone NOT NULL,
    observacion text NOT NULL,
    estado character(1) DEFAULT 'E'::bpchar NOT NULL,
    idrefuerzoprogramado integer NOT NULL,
    CONSTRAINT tbrefuerzosrealizados_estado_check CHECK ((estado = ANY (ARRAY['F'::bpchar, 'E'::bpchar, 'I'::bpchar])))
);


ALTER TABLE reforzamiento.tbrefuerzosrealizados OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 41lmaiZ4IYXmYi0qQKfXYEME0dptPYY4B2ynvb6AKZQGTTttarYUFMSbND9YJlC

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict DQO0432dpVUedEdlmw7cFFNwM0JGOn9A5uyca2amO90buP46w5YTXg8gM15KX1e

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbsolicitudesrefuerzos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbsolicitudesrefuerzos (
    idsolicitudrefuerzo integer NOT NULL,
    fechahoracreacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    motivo character varying(500) NOT NULL,
    idperiodo integer,
    idestadosolicitudrefuerzo integer,
    idtiposesion integer,
    idestudiante integer,
    idasignatura integer,
    iddocente integer,
    diasemana_preferida smallint,
    idfranjahoraria_preferida integer
);


ALTER TABLE reforzamiento.tbsolicitudesrefuerzos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict DQO0432dpVUedEdlmw7cFFNwM0JGOn9A5uyca2amO90buP46w5YTXg8gM15KX1e

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict aR6Bv1FPGNRbJPyYYzAM57QB4Gd6MtR7Ew4eYPsj5gWycJsfhmU4zmE4X9IbIF7

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbtiposareastrabajos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbtiposareastrabajos (
    idtipoareatrabajo integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    tipoareatrabajo text NOT NULL
);


ALTER TABLE reforzamiento.tbtiposareastrabajos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict aR6Bv1FPGNRbJPyYYzAM57QB4Gd6MtR7Ew4eYPsj5gWycJsfhmU4zmE4X9IbIF7

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ILOfHyw0EXcXKPwDnBrb2AS5zFMzEh9sx4sgnEsH5Axcyx4udMlUDaEELQnPjPo

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbtipossesiones; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbtipossesiones (
    idtiposesion integer NOT NULL,
    tiposesion character varying(12) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE reforzamiento.tbtipossesiones OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ILOfHyw0EXcXKPwDnBrb2AS5zFMzEh9sx4sgnEsH5Axcyx4udMlUDaEELQnPjPo

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Qg9PN14wZhPg2fwlLsIdcoO1gvaE7cDtrtplbYDTVaIEAcgQpHPVUDbUd2QxLma

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbaccesos; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbaccesos (
    idaccesso integer NOT NULL,
    contrasena text NOT NULL,
    estado character(1) DEFAULT 'A'::bpchar NOT NULL,
    nombreusuario character varying(50) NOT NULL,
    idusuario integer,
    CONSTRAINT tbaccesos_estado_check CHECK ((estado = ANY (ARRAY['A'::bpchar, 'I'::bpchar, 'C'::bpchar])))
);


ALTER TABLE seguridad.tbaccesos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Qg9PN14wZhPg2fwlLsIdcoO1gvaE7cDtrtplbYDTVaIEAcgQpHPVUDbUd2QxLma

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict JVseG9SaowKebh7Fipgw7IQhNwk61QHPnfleUkodZBy81pyObClDf6jfY5IahHE

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbauditoriaacceso; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbauditoriaacceso (
    idauditoriaacceso integer NOT NULL,
    idusuario integer,
    direccionip character varying(50) NOT NULL,
    navegador text NOT NULL,
    fechaacceso timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    accion character varying(50) NOT NULL,
    sesion text NOT NULL,
    so character varying(15) NOT NULL,
    fechacierre timestamp without time zone
);


ALTER TABLE seguridad.tbauditoriaacceso OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict JVseG9SaowKebh7Fipgw7IQhNwk61QHPnfleUkodZBy81pyObClDf6jfY5IahHE

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict kT1nDnzFLQnVVO3EuFPweKswlKXZQUNJ1DRobnyTgcJ5cRXkRnJ4CfqdrvCLTTy

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbauditoriadatos; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbauditoriadatos (
    idauditoria integer NOT NULL,
    idusuario integer NOT NULL,
    idauditoriaacceso integer NOT NULL,
    tablaafectada character varying(100) NOT NULL,
    fechahora timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    accion character varying(50) NOT NULL,
    datosnuevos jsonb,
    datosantiguos jsonb,
    idregistro integer NOT NULL
);


ALTER TABLE seguridad.tbauditoriadatos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict kT1nDnzFLQnVVO3EuFPweKswlKXZQUNJ1DRobnyTgcJ5cRXkRnJ4CfqdrvCLTTy

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Xge5FKhahFoOVqW3fadgVXOystgf9O8m3RbPtVoL5I1dsfx1bb2CJqoyE22XbUa

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbconfiguracionescorreos; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbconfiguracionescorreos (
    idconfiguracioncorreo integer NOT NULL,
    contrasenaaplicacion text NOT NULL,
    fechahoracreacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    correoemisor text NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idusuario integer,
    servidorsmtp character varying(150),
    puertosmtp integer,
    ssl boolean,
    nombreremitente character varying(100)
);


ALTER TABLE seguridad.tbconfiguracionescorreos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Xge5FKhahFoOVqW3fadgVXOystgf9O8m3RbPtVoL5I1dsfx1bb2CJqoyE22XbUa

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict WwjEADc12DzGfSUoSlidr2MahQU9LMGsIBdL5SVE3gMRMofzQOcBcGYlS6SUeiG

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbgestionroles; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbgestionroles (
    idgrol integer NOT NULL,
    fechahoracreacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    descripcion text NOT NULL,
    grol character varying(100) NOT NULL,
    rolservidor character varying(100) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE seguridad.tbgestionroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict WwjEADc12DzGfSUoSlidr2MahQU9LMGsIBdL5SVE3gMRMofzQOcBcGYlS6SUeiG

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict xwEEnbP8GWh7N6HptSzzpLvOTO4Y3HalTsUMipjTihpTnvJdnwxwE0Ck8UfxpTA

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbgestionrolesroles; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbgestionrolesroles (
    idgrolrol integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idrol integer,
    idgrol integer
);


ALTER TABLE seguridad.tbgestionrolesroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xwEEnbP8GWh7N6HptSzzpLvOTO4Y3HalTsUMipjTihpTnvJdnwxwE0Ck8UfxpTA

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict XjvwemeOmBsMhpem7NM0ciRyC3eALM2w3QMxuGbh7TYgKYXXoON5PxOFqTyWB3d

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbgestionusuarios; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbgestionusuarios (
    idgusuario integer NOT NULL,
    fechahoracreacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    contrasena text NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    usuario character varying(100) NOT NULL
);


ALTER TABLE seguridad.tbgestionusuarios OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict XjvwemeOmBsMhpem7NM0ciRyC3eALM2w3QMxuGbh7TYgKYXXoON5PxOFqTyWB3d

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict gGun7pPexomnoNTLmlCXK6PBenZ425uKWe1aKuJ7vjd4WCxCHa11q9wS1PDxC05

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbgestionusuariosroles; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbgestionusuariosroles (
    idgusuariorol integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idgrol integer,
    idgusuario integer
);


ALTER TABLE seguridad.tbgestionusuariosroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gGun7pPexomnoNTLmlCXK6PBenZ425uKWe1aKuJ7vjd4WCxCHa11q9wS1PDxC05

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict HdQajkMInWvmXYOaWcxWFO0u9a2BCqcTe8cvW83yMWcQXS47vQpyBThdJwHtbWR

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tblogoinstituciones; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tblogoinstituciones (
    idlogoinstitucion integer NOT NULL,
    idinstitucion integer NOT NULL,
    urllogo text NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE seguridad.tblogoinstituciones OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict HdQajkMInWvmXYOaWcxWFO0u9a2BCqcTe8cvW83yMWcQXS47vQpyBThdJwHtbWR

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict ZZYl3DWXYO4owOg5jIrkxhH2GCRF6a85IfkdoijehQ7XnYgjblglZchs8ZGk1F0

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbroles; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbroles (
    idrol integer NOT NULL,
    rol character varying(27) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE seguridad.tbroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZZYl3DWXYO4owOg5jIrkxhH2GCRF6a85IfkdoijehQ7XnYgjblglZchs8ZGk1F0

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict ssKpfe8WCR4a2SyF45b99Fu4mkRSqSnVqg77eEf2wphNviHej9qI35Yg9PUZcrO

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbusuariosgestionusuarios; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbusuariosgestionusuarios (
    idusuariogusuario integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idusuario integer,
    idgusuario integer
);


ALTER TABLE seguridad.tbusuariosgestionusuarios OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ssKpfe8WCR4a2SyF45b99Fu4mkRSqSnVqg77eEf2wphNviHej9qI35Yg9PUZcrO

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict WGvDRm6YudD5mcLaLsU87HMBLksSf0nL3qxW8ZzxEAW3Eikzv45Nw534r3CHiT2

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbusuariosroles; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbusuariosroles (
    idusuariorol integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idrol integer,
    idusuario integer
);


ALTER TABLE seguridad.tbusuariosroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict WGvDRm6YudD5mcLaLsU87HMBLksSf0nL3qxW8ZzxEAW3Eikzv45Nw534r3CHiT2

-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict w0mQmtfE4Q3Xve8kI6dzUGBeuXe7cENd80UYK6XsmScXhlNoCLSx6jOaPCknguJ

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tbhorarioclases idhorarioclases; Type: DEFAULT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases ALTER COLUMN idhorarioclases SET DEFAULT nextval('academico.tbhorarioclases_idhorarioclases_seq'::regclass);


--
-- PostgreSQL database dump complete
--

\unrestrict w0mQmtfE4Q3Xve8kI6dzUGBeuXe7cENd80UYK6XsmScXhlNoCLSx6jOaPCknguJ

-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict qHwmLbGCBNTdfEQ7taveBDLpcOugdicbnwqaHlPVLdgAaBUhmLNTK245fJvesfh

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tbconfigrespaldolocal idconfigrespaldolocal; Type: DEFAULT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbconfigrespaldolocal ALTER COLUMN idconfigrespaldolocal SET DEFAULT nextval('general.tbconfigrespaldolocal_idconfigrespaldolocal_seq'::regclass);


--
-- Name: tbprogramacionrespaldo idprogramacionrespaldo; Type: DEFAULT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbprogramacionrespaldo ALTER COLUMN idprogramacionrespaldo SET DEFAULT nextval('general.tbschedulesbackup_id_seq'::regclass);


--
-- PostgreSQL database dump complete
--

\unrestrict qHwmLbGCBNTdfEQ7taveBDLpcOugdicbnwqaHlPVLdgAaBUhmLNTK245fJvesfh

-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict WAXF3BcwpkmDW4a7xFOD2tcxLDF0NSvbGXAdCGYbdO2uiyEknWVnAKkgIhiECWd

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tbdisponibilidaddocente iddisponibilidad; Type: DEFAULT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente ALTER COLUMN iddisponibilidad SET DEFAULT nextval('reforzamiento.tbdisponibilidaddocente_iddisponibilidad_seq'::regclass);


--
-- PostgreSQL database dump complete
--

\unrestrict WAXF3BcwpkmDW4a7xFOD2tcxLDF0NSvbGXAdCGYbdO2uiyEknWVnAKkgIhiECWd

-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict jJGKeKl8XSjGCdcuJReGUclEfLwhoJHUAqfds0PzPr3a1aqLJQle2jnlXodeMF1

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tbauditoriaacceso idauditoriaacceso; Type: DEFAULT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriaacceso ALTER COLUMN idauditoriaacceso SET DEFAULT nextval('seguridad.tbauditoriaacceso_idauditoriaacceso_seq'::regclass);


--
-- Name: tbauditoriadatos idauditoria; Type: DEFAULT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriadatos ALTER COLUMN idauditoria SET DEFAULT nextval('seguridad.tbauditoriadatos_idauditoria_seq'::regclass);


--
-- PostgreSQL database dump complete
--

\unrestrict jJGKeKl8XSjGCdcuJReGUclEfLwhoJHUAqfds0PzPr3a1aqLJQle2jnlXodeMF1

