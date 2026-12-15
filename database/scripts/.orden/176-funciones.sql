-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict RSzDC0IRGeDmpBnJspO7li5M9P5v430wLbi3OMkjajIoqpqqqxoIkUPCPzwQ8cy

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: fn_generar_nombreusuario(text, text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_generar_nombreusuario(p_nombres text, p_apellidos text) RETURNS character varying
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_nombres_arr   text[];
    v_apellidos_arr text[];
    v_base          text;
    v_candidato     character varying(50);
    v_contador      integer := 0;
    v_existe        integer;
BEGIN
    -- Separar nombres y apellidos por espacio
    v_nombres_arr   := string_to_array(trim(p_nombres), ' ');
    v_apellidos_arr := string_to_array(trim(p_apellidos), ' ');

    -- Base: primera letra de primer nombre + primer apellido normalizado
    v_base := left(seguridad.fn_normalizar_texto(v_nombres_arr[1]), 1)
           || seguridad.fn_normalizar_texto(v_apellidos_arr[1]);

    -- Si hay segundo apellido, agrega su inicial
    IF array_length(v_apellidos_arr, 1) >= 2 THEN
        v_base := v_base || left(seguridad.fn_normalizar_texto(v_apellidos_arr[2]), 1);
    END IF;

    -- Verificar unicidad e iterar con contador si hay colisión
    LOOP
        IF v_contador = 0 THEN
            v_candidato := v_base;
        ELSE
            v_candidato := v_base || v_contador::text;
        END IF;

        SELECT count(*) INTO v_existe
        FROM seguridad.tbaccesos
        WHERE lower(nombreusuario) = lower(v_candidato);

        EXIT WHEN v_existe = 0;
        v_contador := v_contador + 1;
    END LOOP;

    RETURN v_candidato;
END;
$$;


ALTER FUNCTION seguridad.fn_generar_nombreusuario(p_nombres text, p_apellidos text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict RSzDC0IRGeDmpBnJspO7li5M9P5v430wLbi3OMkjajIoqpqqqxoIkUPCPzwQ8cy

