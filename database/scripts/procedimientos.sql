-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict WVRmAMjQF0UYodsouObM0wE8C2wJnmqgPBjFJmNAbz2hfqumLygvXRo75zzXtOA

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_carga_detalle_matricula(jsonb); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Variable para iterar el JSON
    rec jsonb;

    -- Variables extraídas del DTO
    v_identificador character varying;
    v_sexo character varying;
    v_asignatura character varying;
    v_semestre integer;
    v_paralelo character varying;

    -- Variables de la lógica
    v_idperiodo integer;
    v_idestudiante integer;
    v_idusuario integer;
    v_idmatricula integer;
    v_idasignatura integer;
    v_idparalelo integer;
    v_existe_detalle integer;
    v_id_limpio character varying(20);
    v_idgenero integer;
    v_contador integer := 0;
BEGIN
    p_exito := false;
    p_mensaje := '';

    -- 1. Obtener el Periodo Activo automáticamente (solo una vez por lote)
    v_idperiodo := academico.fn_sl_id_periodo_activo();
    IF v_idperiodo IS NULL THEN
        p_mensaje := 'Error: No hay un periodo activo configurado en el sistema.';
        p_exito := false; 
        RETURN;
    END IF;

    -- 2. Iterar sobre el array JSON de objetos EnrollmentDetailLoadDTO
    FOR rec IN SELECT * FROM jsonb_array_elements(p_json_data)
    LOOP
        -- Extraer los valores mapeados exactamente al DTO
        v_identificador := rec->>'identificador';
        v_sexo := rec->>'sexo';
        v_asignatura := rec->>'asignatura';
        v_semestre := (rec->>'semestre')::integer; -- Casteo explícito a entero
        v_paralelo := rec->>'paralelo';

        -- Limpieza de cédula
        v_id_limpio := TRIM(COALESCE(v_identificador, ''));

        IF v_id_limpio = '' THEN
            p_mensaje := 'Error: Identificador requerido en el registro ' || (v_contador + 1);
            p_exito := false;
            RETURN;
        END IF;

        -- 3. Buscar Usuario y Estudiante
        v_idestudiante := NULL; -- Limpiar variable en cada iteración
        v_idusuario := NULL;

        SELECT u.idusuario, e.idestudiante INTO v_idusuario, v_idestudiante 
        FROM academico.tbestudiantes e
        JOIN general.tbusuarios u ON e.idusuario = u.idusuario
        WHERE u.identificador = v_id_limpio AND e.estado = true;

        IF v_idestudiante IS NULL THEN
            p_mensaje := 'Error: El estudiante con identificador ' || v_id_limpio || ' no existe en la fila ' || (v_contador + 1) || '. Cargue el Excel de Estudiantes primero.'; 
            p_exito := false; 
            RETURN;
        END IF;

        --  3.1. ACTUALIZAR EL GÉNERO DEL USUARIO 
        IF upper(trim(COALESCE(v_sexo, ''))) LIKE 'F%' THEN
            v_idgenero := 1; 
        ELSIF upper(trim(COALESCE(v_sexo, ''))) LIKE 'M%' THEN
            v_idgenero := 2; 
        ELSE
            v_idgenero := 3; 
        END IF;

        UPDATE general.tbusuarios SET idgenero = v_idgenero WHERE idusuario = v_idusuario;

        -- 4. Cabecera de Matrícula: Buscar o Crear
        v_idmatricula := NULL; -- Limpiar
        
        SELECT idmatricula INTO v_idmatricula 
        FROM academico.tbmatriculas 
        WHERE idestudiante = v_idestudiante AND idperiodo = v_idperiodo;

        IF v_idmatricula IS NULL THEN
            INSERT INTO academico.tbmatriculas (fechainscripcion, estado, idperiodo, idestudiante)
            VALUES (CURRENT_DATE, true, v_idperiodo, v_idestudiante)
            RETURNING idmatricula INTO v_idmatricula;
        END IF;

        -- 5. Asignatura: Buscar o Crear al vuelo
        v_idasignatura := NULL; -- Limpiar
        
        SELECT idasignatura INTO v_idasignatura 
        FROM academico.tbasignaturas 
        WHERE lower(trim(asignatura)) = lower(trim(v_asignatura));

        IF v_idasignatura IS NULL THEN
            INSERT INTO academico.tbasignaturas (asignatura, semestre, estado)
            VALUES (upper(trim(v_asignatura)), COALESCE(v_semestre, 1), true) 
            RETURNING idasignatura INTO v_idasignatura;
        ELSE
            UPDATE academico.tbasignaturas 
            SET semestre = COALESCE(v_semestre, 1) 
            WHERE idasignatura = v_idasignatura;
        END IF;

        -- 6. Paralelo: Buscar o Crear al vuelo
        v_idparalelo := NULL; -- Limpiar

        SELECT idparalelo INTO v_idparalelo 
        FROM academico.tbparalelos 
        WHERE upper(trim(paralelo)) = upper(trim(v_paralelo));

        IF v_idparalelo IS NULL THEN
            INSERT INTO academico.tbparalelos (paralelo, estado) 
            VALUES (upper(trim(v_paralelo)), true) 
            RETURNING idparalelo INTO v_idparalelo;
        END IF;

        -- 7. Guardar Detalle de la Materia
        v_existe_detalle := 0;

        SELECT count(*) INTO v_existe_detalle FROM academico.tbdetallematricula 
        WHERE idmatricula = v_idmatricula AND idasignatura = v_idasignatura;

        IF v_existe_detalle = 0 THEN
            INSERT INTO academico.tbdetallematricula (estado, idparalelo, idmatricula, idasignatura)
            VALUES (true, v_idparalelo, v_idmatricula, v_idasignatura);
        ELSE
            UPDATE academico.tbdetallematricula 
            SET idparalelo = v_idparalelo, estado = true
            WHERE idmatricula = v_idmatricula AND idasignatura = v_idasignatura;
        END IF;

        v_contador := v_contador + 1;
    END LOOP;

    p_mensaje := 'Materia(s) procesada(s) exitosamente. Total registros: ' || v_contador;
    p_exito := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error BD en el registro ' || (v_contador + 1) || ': ' || SQLERRM; 
    p_exito := false;
END;
$$;


ALTER PROCEDURE academico.sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict WVRmAMjQF0UYodsouObM0wE8C2wJnmqgPBjFJmNAbz2hfqumLygvXRo75zzXtOA

-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict A2kcAN4qnMMU3viXkbma1SQ7CcFMQBe6sDaGaOajyKQREW9YGDHsuoLzvuDdb2c

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_carga_docente(jsonb, character varying, boolean); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_in_carga_docente(IN p_json_data jsonb, INOUT p_mensaje character varying, INOUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    rec jsonb;

    -- DTO
    v_nombres     varchar;
    v_apellidos   varchar;
    v_asignatura  varchar;
    v_paralelo    varchar;
    v_correo      varchar;

    -- Negocio
    v_idusuario    integer;
    v_iddocente    integer;
    v_idasignatura integer;
    v_idparalelo   integer;
    v_idperiodo    integer;

    -- Auxiliares
    v_correo_final varchar;
    v_contador     integer := 0;

    -- Manejo de errores
    v_err_msg     text;
    v_err_context text;
BEGIN
    p_exito := false;

    ------------------------------------------------------------------
    -- 1. VALIDACIÓN GLOBAL: PERIODO ACTIVO
    ------------------------------------------------------------------
    v_idperiodo := academico.fn_sl_id_periodo_activo();

    IF v_idperiodo IS NULL THEN
        p_mensaje := 'Error: No existe un periodo académico activo.';
        RETURN;
    END IF;

    ------------------------------------------------------------------
    -- 2. PROCESAMIENTO JSON
    ------------------------------------------------------------------
    FOR rec IN SELECT * FROM jsonb_array_elements(p_json_data)
    LOOP
        ------------------------------------------------------------------
        -- 2.1 EXTRACCIÓN Y LIMPIEZA
        ------------------------------------------------------------------
        v_nombres    := upper(trim(rec->>'nombres'));
        v_apellidos  := upper(trim(coalesce(rec->>'apellidos','')));
        v_asignatura := upper(trim(rec->>'asignaturaTexto'));
        v_paralelo   := upper(trim(rec->>'paraleloTexto'));
        v_correo     := lower(trim(rec->>'correo'));

        IF v_nombres IS NULL OR v_nombres = '' THEN
            RAISE EXCEPTION 'Nombre del docente requerido en fila %', v_contador + 1;
        END IF;

        ------------------------------------------------------------------
        -- 2.2 IDENTIFICACIÓN DEL USUARIO (MULTICRITERIO)
        ------------------------------------------------------------------
        -- Intentamos buscar por correo primero (es más preciso)
        SELECT idusuario INTO v_idusuario 
        FROM general.tbusuarios 
        WHERE correo = v_correo 
        LIMIT 1;

        -- Si no aparece por correo, buscamos por nombre completo
        IF v_idusuario IS NULL THEN
            SELECT idusuario INTO v_idusuario
            FROM general.tbusuarios
            WHERE upper(trim(nombres)) = v_nombres
              AND upper(trim(coalesce(apellidos,''))) = v_apellidos
            LIMIT 1;
        END IF;

        ------------------------------------------------------------------
        -- 2.3 CREACIÓN DE USUARIO (SOLO SI NO EXISTE)
        ------------------------------------------------------------------
        IF v_idusuario IS NULL THEN
            v_correo_final := v_correo;

            -- Si el correo es nulo o ya existe en otro usuario, generamos uno único
            IF v_correo_final IS NULL OR v_correo_final = '' OR EXISTS (SELECT 1 FROM general.tbusuarios WHERE correo = v_correo_final) THEN
                v_correo_final := 'doc' || floor(random()*1000000)::text || '@pendiente.edu.ec';
            END IF;

            INSERT INTO general.tbusuarios (
                identificador, nombres, apellidos, correo, telefono, idgenero, idinstitucion
            )
            VALUES (
                'DOC' || lpad(floor(random()*10000000)::text, 7, '0'),
                v_nombres, v_apellidos, v_correo_final, '0000000000', 1, 1
            )
            RETURNING idusuario INTO v_idusuario;
        END IF;

        ------------------------------------------------------------------
        -- 2.4 ASIGNATURA (UPSERT)
        ------------------------------------------------------------------
        SELECT idasignatura INTO v_idasignatura
        FROM academico.tbasignaturas
        WHERE upper(trim(asignatura)) = v_asignatura;

        IF v_idasignatura IS NULL THEN
            INSERT INTO academico.tbasignaturas (asignatura, semestre, estado)
            VALUES (v_asignatura, 1, true)
            RETURNING idasignatura INTO v_idasignatura;
        END IF;

        ------------------------------------------------------------------
        -- 2.5 PARALELO (UPSERT)
        ------------------------------------------------------------------
        SELECT idparalelo INTO v_idparalelo
        FROM academico.tbparalelos
        WHERE upper(trim(paralelo)) = v_paralelo;

        IF v_idparalelo IS NULL THEN
            INSERT INTO academico.tbparalelos (paralelo, estado)
            VALUES (v_paralelo, true)
            RETURNING idparalelo INTO v_idparalelo;
        END IF;

        ------------------------------------------------------------------
        -- 2.6 DOCENTE (VINCULACIÓN A ACADÉMICO)
        ------------------------------------------------------------------
        SELECT iddocente INTO v_iddocente
        FROM academico.tbdocentes
        WHERE idusuario = v_idusuario;

        IF v_iddocente IS NULL THEN
            INSERT INTO academico.tbdocentes (idusuario, estado)
            VALUES (v_idusuario, true)
            RETURNING iddocente INTO v_iddocente;
        END IF;

        ------------------------------------------------------------------
        -- 2.7 CLASE (VINCULACIÓN FINAL - SOPORTA VARIAS MATERIAS)
        ------------------------------------------------------------------
        -- El ON CONFLICT evita duplicar la misma materia/paralelo para el mismo docente
        INSERT INTO academico.tbclases (
            iddocente, idasignatura, idparalelo, idperiodo, estado
        )
        VALUES (
            v_iddocente, v_idasignatura, v_idparalelo, v_idperiodo, true
        )
        ON CONFLICT (iddocente, idasignatura, idparalelo, idperiodo)
        DO UPDATE SET estado = true;

        v_contador := v_contador + 1;
    END LOOP;

    p_mensaje := 'Proceso completado. Se procesaron ' || v_contador || ' registros.';
    p_exito := true;

EXCEPTION WHEN OTHERS THEN
    GET STACKED DIAGNOSTICS
        v_err_msg     = MESSAGE_TEXT,
        v_err_context = PG_EXCEPTION_CONTEXT;

    p_mensaje := 'Error en fila ' || (v_contador + 1) || ': ' || v_err_msg;
    p_exito := false;
END;
$$;


ALTER PROCEDURE academico.sp_in_carga_docente(IN p_json_data jsonb, INOUT p_mensaje character varying, INOUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict A2kcAN4qnMMU3viXkbma1SQ7CcFMQBe6sDaGaOajyKQREW9YGDHsuoLzvuDdb2c

-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict mg1PhotSr0m6dYtjcLJ7SybxH0GcLzqwHGhzJ9BV11nJe8mV4zXnDOetmg2eHjo

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_carga_estudiante(jsonb, integer); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_in_carga_estudiante(IN p_json_data jsonb, IN p_idusuario_coordinador integer, OUT p_mensaje character varying, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_idcarrera     integer;
    v_idrol_est     integer;
    v_contador      integer;
BEGIN
    p_exito := false;

    -- 1. Obtener la carrera del coordinador
    SELECT idcarrera INTO v_idcarrera
    FROM academico.tbcoordinaciones
    WHERE idusuario = p_idusuario_coordinador AND estado = true
    LIMIT 1;

    IF v_idcarrera IS NULL THEN
        p_mensaje := 'Error: El usuario coordinador no tiene una carrera activa asignada.';
        RETURN;
    END IF;

    -- 2. Obtener el ID del rol estudiante
    SELECT idrol INTO v_idrol_est 
    FROM seguridad.tbroles 
    WHERE upper(rol) LIKE '%ESTUDIANTE%' 
    LIMIT 1;

    IF v_idrol_est IS NULL THEN
        p_mensaje := 'Error: No se encontró el rol de estudiante en el sistema.';
        RETURN;
    END IF;

    -- 3. Crear tabla temporal con datos limpios
    CREATE TEMP TABLE tmp_estudiantes_carga ON COMMIT DROP AS
    SELECT 
        TRIM(identificacion) AS identificador,
        UPPER(TRIM(nombres)) AS nombres,
        UPPER(TRIM(COALESCE(apellidos, ''))) AS apellidos,
        LOWER(TRIM(correo)) AS correo,
        SUBSTRING(TRIM(split_part(COALESCE(telefono, ''), ',', 1)), 1, 10) AS telefono
    FROM jsonb_to_recordset(p_json_data) 
    AS x(identificacion text, nombres text, apellidos text, correo text, telefono text);

    -- CAPTURAR EL CONTADOR AQUÍ (Total de registros a procesar)
    SELECT count(*) INTO v_contador FROM tmp_estudiantes_carga;

    -- 4. UPSERT Masivo en general.tbusuarios
    INSERT INTO general.tbusuarios (identificador, nombres, apellidos, correo, telefono, idgenero, idinstitucion)
    SELECT 
        identificador, nombres, apellidos, 
        NULLIF(correo, ''), 
        COALESCE(NULLIF(telefono, ''), '0000000000'), 
        1, 1
    FROM tmp_estudiantes_carga
    ON CONFLICT (identificador) DO UPDATE SET
        nombres = EXCLUDED.nombres,
        apellidos = EXCLUDED.apellidos,
        correo = COALESCE(NULLIF(EXCLUDED.correo, ''), general.tbusuarios.correo),
        telefono = COALESCE(NULLIF(EXCLUDED.telefono, ''), general.tbusuarios.telefono);

    -- 5. Inserción masiva en academico.tbestudiantes
    INSERT INTO academico.tbestudiantes (estado, idcarrera, idusuario)
    SELECT true, v_idcarrera, u.idusuario
    FROM general.tbusuarios u
    JOIN tmp_estudiantes_carga t ON u.identificador = t.identificador
    WHERE NOT EXISTS (
        SELECT 1 FROM academico.tbestudiantes e WHERE e.idusuario = u.idusuario
    );

    -- 6. Asignación masiva de Roles
    INSERT INTO seguridad.tbusuariosroles (idusuario, idrol, estado)
    SELECT u.idusuario, v_idrol_est, true
    FROM general.tbusuarios u
    JOIN tmp_estudiantes_carga t ON u.identificador = t.identificador
    WHERE NOT EXISTS (
        SELECT 1 FROM seguridad.tbusuariosroles ur 
        WHERE ur.idusuario = u.idusuario AND ur.idrol = v_idrol_est
    );

    -- El contador ya tiene el valor del paso 3
    p_mensaje := 'Proceso completado. Registros procesados: ' || v_contador;
    p_exito := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error en carga masiva: ' || SQLERRM;
    p_exito := false;
END;
$$;


ALTER PROCEDURE academico.sp_in_carga_estudiante(IN p_json_data jsonb, IN p_idusuario_coordinador integer, OUT p_mensaje character varying, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict mg1PhotSr0m6dYtjcLJ7SybxH0GcLzqwHGhzJ9BV11nJe8mV4zXnDOetmg2eHjo

-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict lR5b2hTf3EHZHh2futN8OmOoBFCMKciPph0GYmwsenqqOnCCp4NMN7bHYR8RRnH

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_periodoacademico(character varying, text, text); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_in_periodoacademico(IN p_periodo character varying, IN p_fechainicio text, IN p_fechafin text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia integer;
	p_estado boolean := false;
begin

    select count(*) into v_existencia 
	from academico.tbperiodos 
	where upper(periodo) = upper(trim(p_periodo));

    if (v_existencia > 0) then
        p_mensaje := 'Ya existe un periodo académico con el nombre ingresado';
        p_exito := false;
        return;
    end if;

	if (p_fechainicio::date > p_fechafin::date or p_fechainicio::date = p_fechafin::date) then
		p_mensaje := 'La fecha de inicio debe ser menor a la fecha fin del periodo';
		p_exito := false;
		return;
	end if;

	if (p_fechainicio::date <= CURRENT_TIMESTAMP::date and CURRENT_TIMESTAMP::date > p_fechainicio::date) then
		update academico.tbperiodos
		set estado = false;
		p_estado := true;
	end if;

    insert into academico.tbperiodos (periodo,fechainicio, fechafin, estado)
	values (trim(p_periodo), trim(p_fechainicio)::date, trim(p_fechafin)::date, p_estado);

    p_mensaje := 'Periodo académico creado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al crear el periodo académico: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE academico.sp_in_periodoacademico(IN p_periodo character varying, IN p_fechainicio text, IN p_fechafin text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict lR5b2hTf3EHZHh2futN8OmOoBFCMKciPph0GYmwsenqqOnCCp4NMN7bHYR8RRnH

-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ZH8negOWSKawduAHSNDLBHaaug3k3TRLuKZTkZvn7tqny1h8EJZ6xLucIWh3LXK

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_periodoacademico(integer, character varying, text, text, boolean); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_up_periodoacademico(IN p_idperiodo integer, IN p_periodo character varying, IN p_fecha_inicio text, IN p_fecha_fin text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia_periodo   integer;
    v_existencia_idperiodo integer;
begin

    select count(*)
    into v_existencia_idperiodo
    from academico.tbperiodos
    where idperiodo = p_idperiodo;

    if (v_existencia_idperiodo = 0) then
        p_mensaje := 'El periodo académico seleccionado no existe.';
        p_exito := false;
        return;
    end if;

    select count(*)
    into v_existencia_periodo
    from academico.tbperiodos
    where trim(upper(periodo)) = trim(upper(p_periodo)) and idperiodo != p_idperiodo;

    if (v_existencia_periodo > 0) then
        p_mensaje := 'El periodo académico ingresado ya existe.';
        p_exito := false;
        return;
    end if;

    if (p_fecha_fin::date <= p_fecha_inicio::date) then
        p_mensaje := 'La fecha de inicio debe ser menor a la fecha fin del periodo';
        p_exito := false;
        return;
    end if;

	if(p_estado) then
		update academico.tbperiodos
		set estado      = false;
	end if;

    update academico.tbperiodos
    set periodo     = trim(p_periodo),
        fechainicio = p_fecha_inicio::date,
        fechafin    = p_fecha_fin::date,
        estado      = p_estado
    where idperiodo = p_idperiodo;

    p_mensaje := 'Periodo académico actualizado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al actualizar el periodo académico: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE academico.sp_up_periodoacademico(IN p_idperiodo integer, IN p_periodo character varying, IN p_fecha_inicio text, IN p_fecha_fin text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZH8negOWSKawduAHSNDLBHaaug3k3TRLuKZTkZvn7tqny1h8EJZ6xLucIWh3LXK

-- procedimientos; esquema: general
--
-- PostgreSQL database dump
--

\restrict SB6jD2C8m273uXOp6xG8BIp1DcdcVpvKaN0cgFeyGFzks4Tn8OHhOFqxxp11BUi

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_bk_limpiar_schemas_bak(); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_bk_limpiar_schemas_bak()
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN
        SELECT nspname
        FROM   pg_namespace
        WHERE  nspname LIKE '%_bak'
    LOOP
        EXECUTE 'DROP SCHEMA IF EXISTS ' || quote_ident(r.nspname) || ' CASCADE';
    END LOOP;
END;
$$;


ALTER PROCEDURE general.sp_bk_limpiar_schemas_bak() OWNER TO sgra_backup;

--
-- Name: sp_bk_renombrar_schemas(); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_bk_renombrar_schemas()
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN
        SELECT nspname
        FROM   pg_namespace
        WHERE  nspname NOT LIKE 'pg_%'
          AND  nspname NOT IN ('information_schema', 'public')
          AND  nspname NOT LIKE '%_bak'
    LOOP
        EXECUTE 'ALTER SCHEMA ' || quote_ident(r.nspname)
             || ' RENAME TO '   || quote_ident(r.nspname || '_bak');
    END LOOP;
END;
$$;


ALTER PROCEDURE general.sp_bk_renombrar_schemas() OWNER TO sgra_backup;

--
-- Name: sp_bk_rollback_schemas(); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_bk_rollback_schemas()
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    -- Elimina schemas parciales del restore fallido
    FOR r IN
        SELECT nspname
        FROM   pg_namespace
        WHERE  nspname NOT LIKE 'pg_%'
          AND  nspname NOT IN ('information_schema', 'public')
          AND  nspname NOT LIKE '%_bak'
    LOOP
        EXECUTE 'DROP SCHEMA IF EXISTS ' || quote_ident(r.nspname) || ' CASCADE';
    END LOOP;

    -- Renombra _bak de vuelta a los nombres originales
    FOR r IN
        SELECT nspname
        FROM   pg_namespace
        WHERE  nspname LIKE '%_bak'
    LOOP
        EXECUTE 'ALTER SCHEMA ' || quote_ident(r.nspname)
             || ' RENAME TO '   || quote_ident(replace(r.nspname, '_bak', ''));
    END LOOP;
END;
$$;


ALTER PROCEDURE general.sp_bk_rollback_schemas() OWNER TO sgra_backup;

--
-- Name: sp_sv_configrespaldolocal(text, integer, text); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_sv_configrespaldolocal(IN p_ruta text, IN p_idusuario integer, IN p_master_key text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM general.tbconfigrespaldolocal WHERE idconfigrespaldolocal = 1) THEN
        UPDATE general.tbconfigrespaldolocal
        SET    ruta                = public.pgp_sym_encrypt(p_ruta, p_master_key),
               idusuario           = p_idusuario,
               fecha_configuracion = NOW()
        WHERE  idconfigrespaldolocal = 1;
    ELSE
        INSERT INTO general.tbconfigrespaldolocal
               (idconfigrespaldolocal, ruta, idusuario, fecha_configuracion)
        VALUES (1, public.pgp_sym_encrypt(p_ruta, p_master_key), p_idusuario, NOW());
    END IF;
END;
$$;


ALTER PROCEDURE general.sp_sv_configrespaldolocal(IN p_ruta text, IN p_idusuario integer, IN p_master_key text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict SB6jD2C8m273uXOp6xG8BIp1DcdcVpvKaN0cgFeyGFzks4Tn8OHhOFqxxp11BUi

-- procedimientos; esquema: general
--
-- PostgreSQL database dump
--

\restrict xkyqo7dq291IoxnZ7YedFo6l0At7IcxFD91TOhC9RBS1Ig5ZmbFnubR8lMj0CUQ

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_guardar_preferencia_unica(integer, integer, integer); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    INSERT INTO general.tbpreferencias (idusuario, idcanalnotificacion, anticipacionrecordatorio)
    VALUES (p_user_id, p_channel_id, p_reminder_anticipation)
    ON CONFLICT (idusuario) DO UPDATE SET
        idcanalnotificacion = EXCLUDED.idcanalnotificacion,
        anticipacionrecordatorio = EXCLUDED.anticipacionrecordatorio;
END;
$$;


ALTER PROCEDURE general.sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xkyqo7dq291IoxnZ7YedFo6l0At7IcxFD91TOhC9RBS1Ig5ZmbFnubR8lMj0CUQ

-- procedimientos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZbJ8c1ocEqgBOHzFBaeOf4HjJXGxygIzPocKgTjkiqA3VZJmg3tEglvnaLpmeGX

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_asignar_areatrabajo(integer, integer); Type: PROCEDURE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE PROCEDURE reforzamiento.sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia_presencial integer := 0;
	v_existencia_areatrabajo integer := 0;
	v_idrefuerzoprogramado integer := 0;
begin

    select count(*) into v_existencia_presencial 
	from reforzamiento.tbrefuerzospresenciales
	where idrefuerzopresencial = p_idrefuerzopresencial;

    if (v_existencia_presencial = 0) then
        p_mensaje := 'La solicitud seleccionada no existe.';
        p_exito := false;
        return;
    end if;

	select count(*) into v_existencia_areatrabajo 
	from reforzamiento.tbareastrabajos
	where idareatrabajo = p_idareatrabajo;

	if (v_existencia_areatrabajo = 0 ) then 
		p_mensaje := 'El area de trabajo seleccionada no existe.';
        p_exito := false;
        return;
	end if;

	select idrefuerzoprogramado into v_idrefuerzoprogramado 
	from reforzamiento.tbrefuerzospresenciales
	where idrefuerzopresencial = p_idrefuerzopresencial;
	
	update reforzamiento.tbrefuerzospresenciales
	set idareatrabajo = p_idareatrabajo	
	where idrefuerzopresencial = p_idrefuerzopresencial;

	update reforzamiento.tbrefuerzosprogramados
	set idestadorefuerzoprogramado = 5
	where idrefuerzoprogramado = v_idrefuerzoprogramado;

    p_mensaje := 'Area académica asignada exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al asignarle el area académica a la solicitud de refuerzo presencial: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE reforzamiento.sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZbJ8c1ocEqgBOHzFBaeOf4HjJXGxygIzPocKgTjkiqA3VZJmg3tEglvnaLpmeGX

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Lt8FY58SaSohlFUfK1kfp0W6CORjvXXjghUE8QnjQ6fvF7JsAhsDqHPkjh2CSzn

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_auditoriaacceso(integer, character varying, text, character varying, character varying, character varying); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_auditoriaacceso(IN p_idusuario integer, IN p_direccionip character varying, IN p_navegador text, IN p_accion character varying, IN p_so character varying, IN p_session character varying, OUT p_idauditoriaacceso integer)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
begin

	p_direccionip := split_part(inet_client_addr()::text,'/',1);

    insert into seguridad.tbauditoriaacceso (idusuario, direccionip, navegador, fechaacceso, accion, sesion, so)
    values (p_idusuario, p_direccionip, p_navegador, current_timestamp, p_accion,
            public.armor(public.pgp_sym_encrypt(trim(p_session)::text, '0147852369'::text)), p_so)
    returning idauditoriaacceso into p_idauditoriaacceso;

exception
    when others then
        p_idauditoriaacceso := 0;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_auditoriaacceso(IN p_idusuario integer, IN p_direccionip character varying, IN p_navegador text, IN p_accion character varying, IN p_so character varying, IN p_session character varying, OUT p_idauditoriaacceso integer) OWNER TO sgra_backup;

--
-- Name: sp_in_configuracioncorreo(integer, text, text, character varying, integer, boolean, character varying); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_configuracioncorreo(IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
    v_existencia integer;
begin

    select count(*) into v_existencia 
    from seguridad.tbconfiguracionescorreos 
    where upper(trim(correoemisor)) = upper(trim(p_correo));

    if (v_existencia > 0) then
        p_mensaje := 'El correo ingresado ya se encuentra registrado.';
        p_exito := false;
        return;
    end if;

    update seguridad.tbconfiguracionescorreos
    set estado = false
    where estado = true;

    insert into seguridad.tbconfiguracionescorreos (
        idusuario, 
        correoemisor, 
        contrasenaaplicacion, 
		servidorsmtp,
		puertosmtp,
		ssl,
		nombreremitente,
        estado, 
        fechahoracreacion
    )
    values (
        p_idusuario, 
        trim(p_correo), 
        public.armor(public.pgp_sym_encrypt(trim(p_contrasena)::text, '0147852369'::text)), 
		p_servidorsmtp,
		p_puertosmtp,
		p_ssl,
		p_nombreremitente,
        true, 
        CURRENT_TIMESTAMP
    );

    p_mensaje := 'Configuración de correo creada exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al crear la configuración de correo: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_configuracioncorreo(IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Lt8FY58SaSohlFUfK1kfp0W6CORjvXXjghUE8QnjQ6fvF7JsAhsDqHPkjh2CSzn

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 5N9bkTcsn62YuuGH5s480DqrFtqXvGFVujb8zhp0MuS9bKa6wklwP9m0XbG8IVd

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_creargrol(character varying, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_creargrol(IN p_grol character varying, IN p_descripcion text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia integer;
	v_rolservidor text;
begin

    select count(*) into v_existencia 
	from seguridad.tbgestionroles 
	where upper(grol) = upper(trim(p_grol));

    if (v_existencia > 0) then
        p_mensaje := 'Ya existe un rol con el nombre ingresado.';
        p_exito := false;
        return;
    end if;

	v_rolservidor := concat('role_',lower(trim(p_grol)));

    execute format('create role %I with nologin', trim(v_rolservidor));

    insert into seguridad.tbgestionroles (grol,rolservidor, descripcion, estado, fechahoracreacion)
	values (trim(p_grol), v_rolservidor, trim(p_descripcion), true, CURRENT_TIMESTAMP);

    p_mensaje := 'Rol creado exitosamente';
    p_exito := true;

    --commit;

exception
    when others then
        p_mensaje := concat('Error inesperado al crear el rol: ', SQLERRM);
        p_exito := false;
        --rollback;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_creargrol(IN p_grol character varying, IN p_descripcion text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 5N9bkTcsn62YuuGH5s480DqrFtqXvGFVujb8zhp0MuS9bKa6wklwP9m0XbG8IVd

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 7hjgguZZuOkefVWWjd0l4fMnOZfzA5MupQlzVGs1rDZueayxadC3x8AEIRMBnUi

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_creargusuario(character varying, text, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_creargusuario(IN p_gusuario character varying, IN p_gcontrasena text, IN p_roles text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia integer;
	v_nuevo_idgusuario integer;
	v_roles_servidor text;
	v_gusuario_normalizado text;
begin

    select count(*) into v_existencia from seguridad.tbgestionusuarios where upper(usuario) = upper(trim(p_gusuario));

    if (v_existencia > 0) then
        p_mensaje := 'Ya existe un usuario con el nombre ingresado.';
        p_exito := false;
        return;
    end if;
	
	if p_roles is null or trim(p_roles) = '' then
		p_mensaje := 'Se tiene que asignar minimo un rol al usuario';
        p_exito := false;
		return;
	end if;

	v_gusuario_normalizado := seguridad.fn_normalizar_texto(p_gusuario);

    execute format('Create user %I with password %L login', concat('l_', trim(v_gusuario_normalizado)), trim(p_gcontrasena));

    insert into seguridad.tbgestionusuarios(usuario, contrasena, estado)
    values (
        trim(v_gusuario_normalizado), 
        public.armor(public.pgp_sym_encrypt(trim(p_gcontrasena)::text, '0147852369'::text)), 
        true
    ) returning idgusuario into v_nuevo_idgusuario;

    insert into seguridad.tbgestionusuariosroles (idgusuario, idgrol)
    select v_nuevo_idgusuario, unnest(string_to_array(p_roles, ',')::integer[]);

	select string_agg(quote_ident(rolservidor),',') into v_roles_servidor 
		from seguridad.tbgestionroles where idgrol = any (
		string_to_array(p_roles, ',')::integer[]
	);

	execute format('Grant %s to %I',v_roles_servidor ,concat('l_', trim(v_gusuario_normalizado)));

    p_mensaje := 'Usuario creado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error al crear el usuario servidor: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_creargusuario(IN p_gusuario character varying, IN p_gcontrasena text, IN p_roles text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7hjgguZZuOkefVWWjd0l4fMnOZfzA5MupQlzVGs1rDZueayxadC3x8AEIRMBnUi

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict rigZnTKL7TxTwEi8RsGq5g4bENVR8g1lPUS278kzq2hIvROsQPWqkG8YSSGsGJb

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_credenciales_nuevo_usuario(integer, integer); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $_$
DECLARE
    v_nombres       character varying(100);
    v_apellidos     character varying(100);
    v_identificador character varying(13);
    v_correo        character varying(200);
    v_ya_tiene_acceso integer;
    v_idrol_efectivo  integer;
    v_contrasena_hash text;
BEGIN

    -- 1. Verificar que el usuario existe
    SELECT nombres, apellidos, identificador, correo
    INTO v_nombres, v_apellidos, v_identificador, v_correo
    FROM general.tbusuarios
    WHERE idusuario = p_idusuario;

    IF NOT FOUND THEN
        p_mensaje := 'Error: No existe un usuario con idusuario = ' || p_idusuario || '.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 2. Verificar que no tenga ya credenciales activas
    SELECT count(*) INTO v_ya_tiene_acceso
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario;

    IF v_ya_tiene_acceso > 0 THEN
        -- Retornar el username existente sin error, por idempotencia
        SELECT nombreusuario INTO p_nombreusuario
        FROM seguridad.tbaccesos
        WHERE idusuario = p_idusuario
        LIMIT 1;

        p_mensaje := 'Aviso: El usuario ya tiene credenciales registradas. Username: ' || p_nombreusuario;
        p_exito   := true;
        RETURN;
    END IF;

    -- 3. Determinar idrol efectivo
    IF p_idrol IS NOT NULL THEN
        v_idrol_efectivo := p_idrol;
    ELSE
        SELECT idrol INTO v_idrol_efectivo
        FROM seguridad.tbusuariosroles
        WHERE idusuario = p_idusuario AND estado = true
        LIMIT 1;
    END IF;

    IF v_idrol_efectivo IS NULL THEN
        p_mensaje := 'Error: No se especificó rol y el usuario no tiene rol asignado en tbusuariosroles.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 4. Asignar rol en tbusuariosroles si no existe
    IF NOT EXISTS (
        SELECT 1 FROM seguridad.tbusuariosroles
        WHERE idusuario = p_idusuario AND idrol = v_idrol_efectivo
    ) THEN
        INSERT INTO seguridad.tbusuariosroles (estado, idrol, idusuario)
        VALUES (true, v_idrol_efectivo, p_idusuario);
    END IF;

    -- 5. Generar nombre de usuario único
    p_nombreusuario := seguridad.fn_generar_nombreusuario(v_nombres::text, v_apellidos::text);

    -- 6. Hashear cédula con bcrypt (contraseña temporal)
    --    pgcrypto gen_salt('bf', 12) → $2a$12$... compatible con Node.js bcrypt.compare()
    v_contrasena_hash := public.crypt(v_identificador, public.gen_salt('bf', 12));

    -- 7. Insertar credenciales en tbaccesos con estado 'C' (Cambiar contraseña)
    INSERT INTO seguridad.tbaccesos (contrasena, estado, nombreusuario, idusuario)
    VALUES (v_contrasena_hash, 'C', p_nombreusuario, p_idusuario);

    p_mensaje := 'Credenciales creadas exitosamente. Usuario: ' || p_nombreusuario
              || ' | Contraseña temporal: cédula del usuario (' || v_identificador || ')'
              || ' | Correo destino: ' || v_correo;
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado al crear credenciales: ' || SQLERRM;
    p_exito   := false;
END;
$_$;


ALTER PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict rigZnTKL7TxTwEi8RsGq5g4bENVR8g1lPUS278kzq2hIvROsQPWqkG8YSSGsGJb

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict OxEE8PktNJNrY1uSXfWGcC2AUd3Ah2EXEJ1rLsGlS4BS7qsXUCkfx82jRIDP4sf

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_credenciales_nuevo_usuario(integer, character varying); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_nombres         character varying(100);
    v_apellidos       character varying(100);
    v_identificador   character varying(13);
    v_correo          character varying(200);
    v_ya_tiene_acceso integer;
    v_idrol_efectivo  integer;
    v_contrasena_hash text;
BEGIN

    -- 1. Verificar que el usuario existe
    SELECT nombres, apellidos, identificador, correo
    INTO v_nombres, v_apellidos, v_identificador, v_correo
    FROM general.tbusuarios
    WHERE idusuario = p_idusuario;

    IF NOT FOUND THEN
        p_mensaje := 'Error: No existe un usuario con idusuario = ' || p_idusuario || '.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 2. Verificar que no tenga ya credenciales registradas
    SELECT count(*) INTO v_ya_tiene_acceso
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario;

    IF v_ya_tiene_acceso > 0 THEN
        SELECT nombreusuario INTO p_nombreusuario
        FROM seguridad.tbaccesos
        WHERE idusuario = p_idusuario
        LIMIT 1;

        p_mensaje := 'Aviso: El usuario ya tiene credenciales registradas. Username: ' || p_nombreusuario;
        p_exito   := true;
        RETURN;
    END IF;

    -- 3. Determinar idrol efectivo
    IF p_nombre_rol IS NOT NULL AND trim(p_nombre_rol) <> '' THEN
        -- Buscar por nombre para no depender del ID
        SELECT idrol INTO v_idrol_efectivo
        FROM seguridad.tbroles
        WHERE lower(trim(rol)) = lower(trim(p_nombre_rol))
          AND estado = true
        LIMIT 1;

        IF v_idrol_efectivo IS NULL THEN
            p_mensaje := 'Error: No existe el rol "' || p_nombre_rol || '" en tbroles.';
            p_exito   := false;
            RETURN;
        END IF;
    ELSE
        -- Si no se pasa nombre de rol, buscar el que ya tiene asignado
        SELECT idrol INTO v_idrol_efectivo
        FROM seguridad.tbusuariosroles
        WHERE idusuario = p_idusuario AND estado = true
        LIMIT 1;
    END IF;

    IF v_idrol_efectivo IS NULL THEN
        p_mensaje := 'Error: No se especificó rol y el usuario no tiene rol asignado en tbusuariosroles.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 4. Asignar rol en tbusuariosroles si no existe
    IF NOT EXISTS (
        SELECT 1 FROM seguridad.tbusuariosroles
        WHERE idusuario = p_idusuario AND idrol = v_idrol_efectivo
    ) THEN
        INSERT INTO seguridad.tbusuariosroles (estado, idrol, idusuario)
        VALUES (true, v_idrol_efectivo, p_idusuario);
    END IF;

    -- 5. Generar nombre de usuario único
    p_nombreusuario := seguridad.fn_generar_nombreusuario(v_nombres::text, v_apellidos::text);

    -- 6. Hashear cédula con bcrypt (contraseña temporal)
    v_contrasena_hash := public.crypt(v_identificador, public.gen_salt('bf', 12));

    -- 7. Insertar credenciales en tbaccesos con estado 'C'
    INSERT INTO seguridad.tbaccesos (contrasena, estado, nombreusuario, idusuario)
    VALUES (v_contrasena_hash, 'C', p_nombreusuario, p_idusuario);

    p_mensaje := 'Credenciales creadas exitosamente. Usuario: ' || p_nombreusuario
              || ' | Contraseña temporal: cédula del usuario (' || v_identificador || ')'
              || ' | Correo destino: ' || v_correo;
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado al crear credenciales: ' || SQLERRM;
    p_exito   := false;
END;
$$;


ALTER PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict OxEE8PktNJNrY1uSXfWGcC2AUd3Ah2EXEJ1rLsGlS4BS7qsXUCkfx82jRIDP4sf

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict dBdamZalZEpd7hzTdTMIFaECHAt4pAqxgQQ2WGthY8RKTb1VOQAHFQv8G2eoLi0

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_logoinstitucion(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
	v_idinstitucion integer;
	v_urllogo text;
    v_existencia integer;
	v_json jsonb;
begin

	v_json := p_jsondatos::jsonb;
	v_idinstitucion := v_json ->> 'lidinstitucion';
	v_urllogo := v_json ->> 'lurllogo';

    select count(*) into v_existencia 
    from general.tbinstituciones
    where idinstitucion = v_idinstitucion;

    if (v_existencia = 0) then
        p_mensaje := 'La institucion seleccionada no existe';
        p_exito := false;
        return;
    end if;

    insert into seguridad.tblogoinstituciones (
		idinstitucion, urllogo, estado
    )
    values (
        v_idinstitucion,  
        public.armor(public.pgp_sym_encrypt(trim(v_urllogo), '0147852369'))::text, 
        true 
    );

    p_mensaje := 'Logo para la institución guardado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al guardar el logo para la institucion: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict dBdamZalZEpd7hzTdTMIFaECHAt4pAqxgQQ2WGthY8RKTb1VOQAHFQv8G2eoLi0

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict hgMHL3PgsLusrUteDzp5Z0nm12e6KpyR4xoU2UOLimVoHX1l5ZdDcQLQNBQzBoC

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_in_tablas_maestras(text, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_tablas_maestras(IN p_esquematabla text, IN p_valor text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
    v_oid oid;
    v_col_nombre text;
	v_existe integer;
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
        p_mensaje := 'No se encontró una columna de texto en la tabla para insertar el valor.';
        p_exito := false;
        return;
    end if;

	execute format('select count(*) from %s where lower(%I) = lower(trim(%L))', p_esquematabla, v_col_nombre, p_valor) INTO v_existe;

	if v_existe > 0 then
		p_mensaje := concat('El dato ',p_valor,' ya existe');
        p_exito := false;
        return;
    end if;

    execute format('insert into %s (%I, estado) values (%L, true)', 
                    p_esquematabla, 
                    v_col_nombre, 
                    trim(p_valor));
					
    p_mensaje := 'Registro insertado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al insertar en tabla maestra: ', sqlerrm);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_tablas_maestras(IN p_esquematabla text, IN p_valor text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- Name: sp_in_up_asignacionroles(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_up_asignacionroles(IN p_json_asignaciones text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_json jsonb;
Begin
    v_json := p_json_asignaciones::jsonb;

	update seguridad.tbgestionrolesroles
    set estado = false
    where idrol in (
        select (item ->> 'roleAppGId')::integer
        from jsonb_array_elements(v_json) as item
    );

    update seguridad.tbgestionrolesroles grr
    set estado = true
    from (select (item ->> 'roleAppGId')::integer                            idrol,
                 jsonb_array_elements_text(item -> 'serverRoleIds')::integer idgrol
          from jsonb_array_elements(v_json) as item) tj
    where grr.idrol = tj.idrol
      and grr.idgrol = tj.idgrol;

    insert into seguridad.tbgestionrolesroles(idrol, idgrol, estado)
    select tj.idrol, tj.idgrol, true
    from (select (item ->> 'roleAppGId')::integer                            idrol,
                 jsonb_array_elements_text(item -> 'serverRoleIds')::integer idgrol
          from jsonb_array_elements(v_json) as item) tj
    where not EXISTS (select 1
                      from seguridad.tbgestionrolesroles grr
                      where grr.idrol = tj.idrol
                        and grr.idgrol = tj.idgrol);

    p_mensaje := 'Asignación de roles actualizada correctamente';
    p_exito := true;

Exception
    when others then
        p_mensaje := concat('Error al actualizar la asignación de roles: ', sqlerrm);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_up_asignacionroles(IN p_json_asignaciones text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- Name: sp_in_up_roles_permisos(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_in_up_roles_permisos(IN p_permisos text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
	v_idgrol integer;
    v_rolservidor character varying;
	v_longitud integer;
	i integer;
	v_permisos_json jsonb;
	v_jsonarray jsonb;
	v_esquematabla text;
	v_permisoselect boolean;
	v_permisoinsert boolean;
	v_permisoupdate boolean;
	v_permisodelete boolean;
begin

	v_permisos_json	= p_permisos::jsonb;
	
	v_idgrol := (v_permisos_json ->> 'roleId')::integer;
	
	select rolservidor into v_rolservidor from seguridad.tbgestionroles where idgrol = v_idgrol;

	if v_rolservidor is null then
		p_mensaje := 'El rol seleccionado no existe';
		p_exito := false;
		return;
	end if;

	v_permisos_json := v_permisos_json -> 'permissions';
	
	v_longitud := jsonb_array_length(v_permisos_json);

	for i in 0..(v_longitud-1) loop
		v_jsonarray := v_permisos_json -> i;

		v_esquematabla := v_jsonarray ->> 'pesquematabla';
		v_permisoselect := (v_jsonarray ->> 'ppselect')::boolean;
		v_permisoinsert := (v_jsonarray ->> 'ppinsert')::boolean;
		v_permisoupdate := (v_jsonarray ->> 'ppupdate')::boolean;
		v_permisodelete := (v_jsonarray ->> 'ppdelete')::boolean;

		if v_permisoselect then
			execute format('grant select on table %s to %I', v_esquematabla, v_rolservidor);
		else
			execute format('revoke select on table %s from %I', v_esquematabla, v_rolservidor);
		end if;

		if v_permisoinsert then
			execute format('grant insert on table %s to %I', v_esquematabla, v_rolservidor);
		else
			execute format('revoke insert on table %s from %I', v_esquematabla, v_rolservidor);
		end if;

		if v_permisoupdate then
			execute format('grant update on table %s to %I', v_esquematabla, v_rolservidor);
		else
			execute format('revoke update on table %s from %I', v_esquematabla, v_rolservidor);
		end if;

		if v_permisodelete then
			execute format('grant delete on table %s to %I', v_esquematabla, v_rolservidor);
		else
			execute format('revoke delete on table %s from %I', v_esquematabla, v_rolservidor);
		end if;
	end loop;

	p_mensaje := 'Permisos actualizados correctamente';
	p_exito := true;
	
exception
	when others then
		p_mensaje := concat('Error al actualizar los permisos: ', sqlerrm);
		p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_in_up_roles_permisos(IN p_permisos text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- Name: sp_up_auditoriaacceso(integer, character varying); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare 
	v_idextistente integer;
begin

	select count(*) into v_idextistente from seguridad.tbauditoriaacceso
	where idauditoriaacceso = p_idauditoriaacceso;

	if v_idextistente = 0 then
		return;
	end if;

	update seguridad.tbauditoriaacceso
	set fechacierre = current_timestamp,
	accion = p_accion
	where idauditoriaacceso = p_idauditoriaacceso;

exception
    when others then
		raise warning 'Error al intentar registrar auditoría de cierre de sesion: %', sqlerrm;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict hgMHL3PgsLusrUteDzp5Z0nm12e6KpyR4xoU2UOLimVoHX1l5ZdDcQLQNBQzBoC

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict WTvQFSHPG2DPMNsYEHqgQGhjpDNb61hZ3xwGoQ90lj6JlXdHXh8XkI3z46yjzCQ

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_cambiar_contrasena(integer, text, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_cambiar_contrasena(IN p_idusuario integer, IN p_contrasena_actual text, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $_$
DECLARE
    v_idaccesso        integer;
    v_contrasena_bd    text;
    v_hash_normalizado text;
BEGIN

    IF p_nueva_contrasena IS NULL OR trim(p_nueva_contrasena) = '' THEN
        p_mensaje := 'Error: La nueva contraseña no puede estar vacía.';
        p_exito   := false;
        RETURN;
    END IF;

    SELECT idaccesso, contrasena
    INTO v_idaccesso, v_contrasena_bd
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario
    LIMIT 1;

    IF NOT FOUND THEN
        p_mensaje := 'Error: El usuario no tiene credenciales registradas.';
        p_exito   := false;
        RETURN;
    END IF;

    -- Normalizar prefijo $2b$ → $2a$ para compatibilidad con pgcrypto
    v_hash_normalizado := replace(v_contrasena_bd, '$2b$', '$2a$');

    -- Verificar que la contraseña actual sea correcta
    IF public.crypt(p_contrasena_actual, v_hash_normalizado) <> v_hash_normalizado THEN
        p_mensaje := 'Error: La contraseña actual es incorrecta.';
        p_exito   := false;
        RETURN;
    END IF;

    -- Verificar que la nueva no sea igual a la actual
    IF public.crypt(p_nueva_contrasena, v_hash_normalizado) = v_hash_normalizado THEN
        p_mensaje := 'Error: La nueva contraseña no puede ser igual a la actual.';
        p_exito   := false;
        RETURN;
    END IF;

    UPDATE seguridad.tbaccesos
    SET contrasena = public.crypt(p_nueva_contrasena, public.gen_salt('bf', 12))
    WHERE idaccesso = v_idaccesso;

    p_mensaje := 'Contraseña actualizada exitosamente.';
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado: ' || SQLERRM;
    p_exito   := false;
END;
$_$;


ALTER PROCEDURE seguridad.sp_up_cambiar_contrasena(IN p_idusuario integer, IN p_contrasena_actual text, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict WTvQFSHPG2DPMNsYEHqgQGhjpDNb61hZ3xwGoQ90lj6JlXdHXh8XkI3z46yjzCQ

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict gzpyYiBIUHJnTiizbwxeic0aWOrW599WQHr6xpOmVdO0EQy6kFaZ3XdCZxubUFj

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_configuracioncorreo(integer, integer, text, text, character varying, integer, boolean, character varying, boolean); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_configuracioncorreo(IN p_idconfiguracioncorreo integer, IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
declare
    v_existenciacorreo integer;
	v_existenciaidcorreo integer;
begin

	select count(*) into v_existenciaidcorreo
	from seguridad.tbconfiguracionescorreos
	where idconfiguracioncorreo = p_idconfiguracioncorreo;

	if (v_existenciaidcorreo = 0) then
        p_mensaje := 'El id del correo del correo seleccionado no existe.';
        p_exito := false;
        return;
    end if;

    select count(*) into v_existenciacorreo 
    from seguridad.tbconfiguracionescorreos 
    where upper(trim(correoemisor)) = upper(trim(p_correo)) 
	and idconfiguracioncorreo != p_idconfiguracioncorreo;

    if (v_existenciacorreo > 0) then
        p_mensaje := 'El correo ingresado ya se encuentra registrado.';
        p_exito := false;
        return;
    end if;

	if (p_estado) then
	    update seguridad.tbconfiguracionescorreos
	    set estado = false;
	end if;

	update seguridad.tbconfiguracionescorreos 
	set idusuario = p_idusuario,
	correoemisor = trim(p_correo),
	contrasenaaplicacion = public.armor(public.pgp_sym_encrypt(trim(p_contrasena), '0147852369'))::text, 
	servidorsmtp = p_servidorsmtp,
	puertosmtp = p_puertosmtp,
	ssl = p_ssl,
	nombreremitente = p_nombreremitente,
    estado = p_estado
	where idconfiguracioncorreo = p_idconfiguracioncorreo;

    p_mensaje := 'Configuración de correo actualizada exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al actualizar la configuración del correo: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_configuracioncorreo(IN p_idconfiguracioncorreo integer, IN p_idusuario integer, IN p_correo text, IN p_contrasena text, IN p_servidorsmtp character varying, IN p_puertosmtp integer, IN p_ssl boolean, IN p_nombreremitente character varying, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gzpyYiBIUHJnTiizbwxeic0aWOrW599WQHr6xpOmVdO0EQy6kFaZ3XdCZxubUFj

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 3Z1So6YL4VmrY5nOhAvUan3dB3g6DrRYapzVTc60V69xTpN0bUtQIaxi3rvFayx

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_grol(integer, character varying, text, boolean); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_grol(IN p_idgrol integer, IN p_grol character varying, IN p_descripcion text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia integer;
	v_existencia_idgrol integer;
    v_rol_antiguo character varying;
    v_rolservidor_antiguo text;
    v_rolservidor_nuevo text;
begin
	select count(*) into v_existencia_idgrol
	from seguridad.tbgestionroles 
	where idgrol = p_idgrol;

	if v_existencia_idgrol = 0 then
        p_mensaje := 'El rol a modificar no existe';
        p_exito := false;
        return;
    end if;

    select count(*) into v_existencia 
    from seguridad.tbgestionroles 
    where upper(grol) = upper(trim(p_grol))
      and idgrol != p_idgrol;

    if (v_existencia > 0) then
        p_mensaje := 'Ya existe otro rol con el nombre ingresado';
        p_exito := false;
        return;
    end if;

	select grol, rolservidor INTO v_rol_antiguo, v_rolservidor_antiguo
    from seguridad.tbgestionroles 
    where idgrol = p_idgrol;

    v_rolservidor_nuevo := concat('role_', lower(trim(p_grol)));

    if upper(v_rol_antiguo) != upper(trim(p_grol)) then
        execute format('alter role %I rename to %I', 
                       trim(v_rolservidor_antiguo), 
                       trim(v_rolservidor_nuevo));
    end if;

    update seguridad.tbgestionroles
    set grol = trim(p_grol),
        rolservidor = v_rolservidor_nuevo,
        descripcion = trim(p_descripcion),
		estado = p_estado
    where idgrol = p_idgrol;

    p_mensaje := 'Rol modificado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al modificar el rol: ', sqlerrm);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_grol(IN p_idgrol integer, IN p_grol character varying, IN p_descripcion text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 3Z1So6YL4VmrY5nOhAvUan3dB3g6DrRYapzVTc60V69xTpN0bUtQIaxi3rvFayx

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict zkKrfVPro2dUFjEVRI4LA9Y6WhVpgZfxtnMgBgzyoZUjJKikYcLkS6kiaIFCCLX

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_gusuario(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_gusuario(IN p_json_usuario text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_json jsonb;
    v_idgusuario integer;
    v_gusuario character varying;
    v_gcontrasena text;
    v_estado boolean;
    v_roles jsonb;
    v_existencia_idgusuario integer;
    v_existencia integer;
    v_usuario_antiguo character varying;
    v_roles_antiguos text;
    v_roles_servidor text;
BEGIN
    v_json := p_json_usuario::jsonb;
    
    v_idgusuario := (v_json ->> 'userGId')::integer;
    v_gusuario := trim(v_json ->> 'user');
    v_gcontrasena := trim(v_json ->> 'password');
    v_estado := (v_json ->> 'state')::boolean;
    v_roles := v_json -> 'roles';

    SELECT count(*) INTO v_existencia_idgusuario FROM seguridad.tbgestionusuarios WHERE idgusuario = v_idgusuario;
    IF v_existencia_idgusuario < 1 THEN
        p_mensaje := 'El usuario a modificar no existe';
        p_exito := false;
        RETURN;
    END IF;

    SELECT count(*) INTO v_existencia FROM seguridad.tbgestionusuarios WHERE upper(usuario) = upper(v_gusuario) AND idgusuario != v_idgusuario;
    IF v_existencia > 0 THEN
        p_mensaje := 'Ya existe otro usuario con el nombre ingresado';
        p_exito := false;
        RETURN;
    END IF;

    IF v_roles IS NULL OR jsonb_array_length(v_roles) = 0 THEN
        p_mensaje := 'Se tiene que asignar mínimo un rol al usuario';
        p_exito := false;
        RETURN;
    END IF;

    SELECT usuario INTO v_usuario_antiguo FROM seguridad.tbgestionusuarios WHERE idgusuario = v_idgusuario;

    IF upper(v_usuario_antiguo) != upper(v_gusuario) THEN
        EXECUTE format('ALTER USER %I RENAME TO %I', concat('l_', trim(v_usuario_antiguo)), concat('l_', v_gusuario));
    END IF;

    IF v_gcontrasena IS NOT NULL AND v_gcontrasena != '' THEN
        EXECUTE format('ALTER USER %I WITH PASSWORD %L', concat('l_', v_gusuario), v_gcontrasena);
    END IF;

    SELECT string_agg(quote_ident(r.rolservidor), ',') INTO v_roles_antiguos
    FROM seguridad.tbgestionroles r
    INNER JOIN seguridad.tbgestionusuariosroles ur ON r.idgrol = ur.idgrol
    WHERE ur.idgusuario = v_idgusuario;

    IF v_roles_antiguos IS NOT NULL THEN
        EXECUTE format('REVOKE %s FROM %I', v_roles_antiguos, concat('l_', v_gusuario));
    END IF;

    UPDATE seguridad.tbgestionusuarios
    SET usuario = v_gusuario,
        estado = v_estado,
        contrasena = CASE 
                        WHEN v_gcontrasena IS NOT NULL AND v_gcontrasena != '' 
                        THEN public.armor(public.pgp_sym_encrypt(v_gcontrasena::text, '0147852369'::text))
                        ELSE contrasena 
                     END
    WHERE idgusuario = v_idgusuario;

    DELETE FROM seguridad.tbgestionusuariosroles WHERE idgusuario = v_idgusuario;

    INSERT INTO seguridad.tbgestionusuariosroles (idgusuario, idgrol)
    SELECT v_idgusuario, jsonb_array_elements_text(v_roles)::integer;

    SELECT string_agg(quote_ident(rolservidor), ',') INTO v_roles_servidor 
    FROM seguridad.tbgestionroles 
    WHERE idgrol IN (SELECT jsonb_array_elements_text(v_roles)::integer);

    IF v_roles_servidor IS NOT NULL THEN
        EXECUTE format('GRANT %s TO %I', v_roles_servidor, concat('l_', v_gusuario));
    END IF;

    p_mensaje := 'Usuario modificado exitosamente';
    p_exito := true;

EXCEPTION
    WHEN OTHERS THEN
        p_mensaje := concat('Error inesperado al modificar el usuario: ', sqlerrm);
        p_exito := false;
END;
$$;


ALTER PROCEDURE seguridad.sp_up_gusuario(IN p_json_usuario text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict zkKrfVPro2dUFjEVRI4LA9Y6WhVpgZfxtnMgBgzyoZUjJKikYcLkS6kiaIFCCLX

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Me4xGTsR6yuJVx8JJTGdeJiEVrW7KZO4wQVLhxp1zbz3WTSjpet8nOp5BUv6nvt

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_logoinstitucion(text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
	v_idinstitucion integer;
	v_urllogo text;
	v_estado boolean;
    v_existencia integer;
	v_json jsonb;
begin

	v_json := p_jsondatos::jsonb;
	v_idinstitucion := v_json ->> 'lidinstitucion';
	v_urllogo := v_json ->> 'lurllogo';
	v_estado := v_json ->> 'lestado';

    select count(*) into v_existencia 
    from general.tbinstituciones
    where idinstitucion = v_idinstitucion;

    if (v_existencia = 0) then
        p_mensaje := 'La institucion seleccionada no existe';
        p_exito := false;
        return;
    end if;

    update seguridad.tblogoinstituciones 
	set urllogo = public.armor(public.pgp_sym_encrypt(trim(v_urllogo), '0147852369'))::text,
	estado = true
	where idinstitucion = v_idinstitucion;

    p_mensaje := 'Logo actualizado para la institución guardado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al actualizar el logo para la institucion: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE seguridad.sp_up_logoinstitucion(IN p_jsondatos text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Me4xGTsR6yuJVx8JJTGdeJiEVrW7KZO4wQVLhxp1zbz3WTSjpet8nOp5BUv6nvt

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict tMOpjtdmVS9wOgHLHu6BMjYHzWKgYr4h4mcwbWC649CEXyJsmBKdaiJvezcTPVQ

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_primer_cambio_contrasena(integer, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_idaccesso      integer;
    v_nombreusuario  character varying(50);
    v_estado_actual  character(1);
    v_idrol          integer;
    v_idgroles_csv   text;
    v_contrasena_hash text;
    v_msg_sp         text;
    v_exito_sp       boolean;
    v_idgusuario     integer;
BEGIN

    -- 1. Validar contraseña no vacía
    IF p_nueva_contrasena IS NULL OR trim(p_nueva_contrasena) = '' THEN
        p_mensaje := 'Error: La nueva contraseña no puede estar vacía.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 2. Obtener el registro de acceso y verificar estado
    SELECT idaccesso, nombreusuario, estado
    INTO v_idaccesso, v_nombreusuario, v_estado_actual
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario
    LIMIT 1;

    IF NOT FOUND THEN
        p_mensaje := 'Error: El usuario no tiene credenciales registradas en el sistema.';
        p_exito   := false;
        RETURN;
    END IF;

    IF v_estado_actual <> 'C' THEN
        p_mensaje := 'Error: Este usuario no está en estado "Cambiar contraseña". Estado actual: ' || v_estado_actual;
        p_exito   := false;
        RETURN;
    END IF;

    -- 3. Obtener el idrol APP del usuario
    SELECT idrol INTO v_idrol
    FROM seguridad.tbusuariosroles
    WHERE idusuario = p_idusuario AND estado = true
    LIMIT 1;

    IF v_idrol IS NULL THEN
        p_mensaje := 'Error: El usuario no tiene rol asignado. Contacte al administrador.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 4. Obtener los idgrol del SERVIDOR correspondientes al rol APP del usuario
    --    Mapeo: tbroles.idrol → tbgestionrolesroles → tbgestionroles.idgrol
    --    (puede ser más de uno, p.ej. Administrador tiene idgrol 4 y 6)
    SELECT string_agg(grr.idgrol::text, ',')
    INTO v_idgroles_csv
    FROM seguridad.tbgestionrolesroles grr
    WHERE grr.idrol = v_idrol
      AND grr.estado = true;

    IF v_idgroles_csv IS NULL THEN
        p_mensaje := 'Error: No hay roles de servidor configurados para este rol de usuario. '
                  || 'Contacte al administrador del sistema.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 5. Hashear la nueva contraseña para tbaccesos (bcrypt via pgcrypto)
    v_contrasena_hash := public.crypt(p_nueva_contrasena, public.gen_salt('bf', 12));

    -- 6a. Actualizar tbaccesos: nueva contraseña y estado 'A' (Activo)
    UPDATE seguridad.tbaccesos
    SET contrasena = v_contrasena_hash,
        estado     = 'A'
    WHERE idaccesso = v_idaccesso;

    -- 6b. Crear el usuario a nivel PostgreSQL SERVER
    --     sp_in_creargusuario recibe:
    --       p_gusuario    → nombreusuario (sin el prefijo 'l_', el SP lo agrega internamente)
    --       p_gcontrasena → contraseña en TEXTO PLANO (el SP la encripta con PGP y hace CREATE USER)
    --       p_roles       → CSV de idgrol del servidor
    CALL seguridad.sp_in_creargusuario(
        v_nombreusuario::character varying,
        p_nueva_contrasena,
        v_idgroles_csv,
        v_msg_sp,
        v_exito_sp
    );

    IF NOT v_exito_sp THEN
        -- Revertir el UPDATE de tbaccesos ante fallo del SERVER
        UPDATE seguridad.tbaccesos
        SET contrasena = (
            SELECT contrasena FROM seguridad.tbaccesos WHERE idaccesso = v_idaccesso
        ),
        estado = 'C'
        WHERE idaccesso = v_idaccesso;

        p_mensaje := 'Error al crear usuario en el servidor: ' || v_msg_sp
                  || ' | Los cambios en tbaccesos fueron revertidos.';
        p_exito   := false;
        RETURN;
    END IF;

    -- 7. Obtener el idgusuario recién creado en tbgestionusuarios
    SELECT idgusuario INTO v_idgusuario
    FROM seguridad.tbgestionusuarios
    WHERE upper(usuario) = upper(v_nombreusuario)
    LIMIT 1;

    IF v_idgusuario IS NULL THEN
        p_mensaje := 'Advertencia: Usuario servidor creado pero no se pudo recuperar su idgusuario '
                  || 'para el vínculo en tbusuariosgestionusuarios.';
        p_exito   := true; -- El usuario SÍ fue creado, es una advertencia menor
        RETURN;
    END IF;

    -- 8. Vincular usuario APP con usuario SERVIDOR en la tabla puente
    INSERT INTO seguridad.tbusuariosgestionusuarios (estado, idusuario, idgusuario)
    VALUES (true, p_idusuario, v_idgusuario);

    p_mensaje := 'Contraseña actualizada y usuario de servidor creado exitosamente. '
              || 'Login PostgreSQL habilitado como: l_' || v_nombreusuario;
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado en el proceso de cambio de contraseña: ' || SQLERRM;
    p_exito   := false;
END;
$$;


ALTER PROCEDURE seguridad.sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict tMOpjtdmVS9wOgHLHu6BMjYHzWKgYr4h4mcwbWC649CEXyJsmBKdaiJvezcTPVQ

-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 9l0pWExLoFQ1Xg38CCmP5T4BcGI0EJd8Vm5xGlr6WDrxoQU5nr2mBSW0ApaoFfU

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: sp_up_recuperar_contrasena(integer, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_recuperar_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_idaccesso     integer;
    v_estado_actual character(1);
BEGIN

    IF p_nueva_contrasena IS NULL OR trim(p_nueva_contrasena) = '' THEN
        p_mensaje := 'Error: La nueva contraseña no puede estar vacía.';
        p_exito   := false;
        RETURN;
    END IF;

    SELECT idaccesso, estado
    INTO v_idaccesso, v_estado_actual
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario
    LIMIT 1;

    IF NOT FOUND THEN
        p_mensaje := 'Error: El usuario no tiene credenciales registradas.';
        p_exito   := false;
        RETURN;
    END IF;

    IF v_estado_actual = 'I' THEN
        p_mensaje := 'Error: La cuenta está inactiva. Contacte al administrador.';
        p_exito   := false;
        RETURN;
    END IF;

	IF v_estado_actual = 'C' THEN
    p_mensaje := 'Error: Tu cuenta aún no ha sido activada. Revisa tu correo con las credenciales temporales e inicia sesión por primera vez.';
    p_exito   := false;
    RETURN;
	END IF;

    UPDATE seguridad.tbaccesos
    SET contrasena = public.crypt(p_nueva_contrasena, public.gen_salt('bf', 12)),
        estado     = 'A'
    WHERE idaccesso = v_idaccesso;

    p_mensaje := 'Contraseña actualizada exitosamente.';
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado: ' || SQLERRM;
    p_exito   := false;
END;
$$;


ALTER PROCEDURE seguridad.sp_up_recuperar_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 9l0pWExLoFQ1Xg38CCmP5T4BcGI0EJd8Vm5xGlr6WDrxoQU5nr2mBSW0ApaoFfU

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

