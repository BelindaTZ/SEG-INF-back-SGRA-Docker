-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict y2f4zciIBhQ5OccVQQNQmpXe5HHXGnLt24RCDynYUl24uG3ZVTfcIjNdPDW82et

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_tablas_maestras(text, integer, text, boolean); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_tablas_maestras(IN p_esquematabla text, IN p_id integer, IN p_valor text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
    v_oid oid;
    v_col_nombre text;
    v_col_pk text;
    v_existe integer;
    v_existe_id integer;
begin
    v_oid := p_esquematabla::regclass::oid;

    select a.attname into v_col_nombre
    from pg_attribute a
    join pg_type t on a.atttypid = t.oid
    where a.attrelid = v_oid
      and a.attnum > 0 
      and not a.attisdropped
      and t.typname in ('varchar', 'text')
    order by a.attnum
    limit 1;

    if v_col_nombre is null then
        p_mensaje := 'No se encontró una columna de texto en la tabla para actualizar.';
        p_exito := false;
        return;
    end if;

    select a.attname into v_col_pk
    from pg_index i
    join pg_attribute a on a.attrelid = i.indrelid and a.attnum = any(i.indkey)
    where i.indrelid = v_oid and i.indisprimary
    limit 1;

    if v_col_pk is null then
        p_mensaje := 'No se encontró una llave primaria en la tabla para hacer el update.';
        p_exito := false;
        return;
    end if;

    execute format('Select count(*) from %s where %I = %L', p_esquematabla, v_col_pk, p_id) into v_existe_id;
    
    if v_existe_id < 1 then
        p_mensaje := 'El registro que intenta modificar no existe.';
        p_exito := false;
        return;
    end if;

    execute format('Select count(*) from %s where lower(%I) = lower(trim(%L)) and %I != %L', 
                   p_esquematabla, v_col_nombre, p_valor, v_col_pk, p_id) into v_existe;

    if v_existe > 0 then
        p_mensaje := concat('El dato ', p_valor, ' ya existe en otro registro');
        p_exito := false;
        return;
    end if;

    execute format('Update %s set %I = trim(%L), estado = %L where %I = %L', 
                    p_esquematabla, 
                    v_col_nombre, p_valor, 
                    p_estado, 
                    v_col_pk, p_id);
                    
    p_mensaje := 'Registro actualizado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al actualizar en tabla maestra: ', sqlerrm);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_tablas_maestras(IN p_esquematabla text, IN p_id integer, IN p_valor text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict y2f4zciIBhQ5OccVQQNQmpXe5HHXGnLt24RCDynYUl24uG3ZVTfcIjNdPDW82et

