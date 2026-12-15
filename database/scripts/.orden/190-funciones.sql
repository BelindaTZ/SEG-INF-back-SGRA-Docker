-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict fEoNVzLiLBU8cHeys3vWZ0WjNKHBfQ66jfclWYCwnuPuMlCxGtAHh0FuxaFC0kU

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: fn_sl_datos_tablas_maestras(text, text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_datos_tablas_maestras(p_esquematabla text, p_filtro text) RETURNS TABLE(mid integer, mnombre text, mestado text)
    LANGUAGE plpgsql
    AS $$
declare 
	v_oid oid;
    v_col_id text;
    v_col_nombre text;
begin
	v_oid := p_esquematabla::regclass::oid;

    select a.attname into v_col_id
    from pg_index i
    join pg_attribute a on a.attrelid = i.indrelid and a.attnum = any(i.indkey)
    where i.indrelid = v_oid and i.indisprimary;

	select a.attname into v_col_nombre
    from pg_attribute a
    join pg_type t on a.atttypid = t.oid
    where a.attrelid = v_oid
      and a.attnum > 0 
      and not a.attisdropped
      and t.typname in ('varchar', 'text')
    order by a.attnum
    limit 1;
	
	return query 
    execute format('
        select 
            %I::integer, 
            %I::text, 
            case when estado = true then ''activo'' else ''inactivo'' end 
        from %s 
        where %I::text ilike %L
    ', 
    v_col_id,
    v_col_nombre,
    p_esquematabla,
    lower(v_col_nombre),
    '%' || lower(p_filtro) || '%');
end
$$;


ALTER FUNCTION seguridad.fn_sl_datos_tablas_maestras(p_esquematabla text, p_filtro text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict fEoNVzLiLBU8cHeys3vWZ0WjNKHBfQ66jfclWYCwnuPuMlCxGtAHh0FuxaFC0kU

