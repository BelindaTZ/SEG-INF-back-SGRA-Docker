-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ff6wIVjqaPZ0cEBZpgljWh0AfFdCEJtiZc91WnKQmDajlMeP5oIuukeFJWm3eKC

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: fn_get_coordinacion_chat_context(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_coordinacion_chat_context(p_periodo_id integer) RETURNS json
    LANGUAGE plpgsql
    AS $$                                                 
  DECLARE                                                                                                                                                                                               
      v_periodo_nombre        TEXT;                         
      v_kpis                  RECORD;                                                                                                                                                                   
      v_asistencia            RECORD;                                                                                                                                                                   
      v_mas_antigua           RECORD;                                                                                                                                                                   
      v_pendientes_viejas     BIGINT;                                                                                                                                                                   
      v_top_materias          JSON;                                                                                                                                                                     
      v_sin_confirmar         BIGINT;                                                                                                                                                                   
      v_espacios_disp         BIGINT;                                                                                                                                                                   
      v_espacios_total        BIGINT;                                                                                                                                                                   
      v_top_docentes          JSON;                                                                                                                                                                     
      v_sesiones_proximas     BIGINT;                       
      v_solicitudes_cubiertas BIGINT;                                                                                                                                                                   
      v_total_solicitudes     BIGINT;                                                                                                                                                                   
      v_promedio_dias_prog    NUMERIC;                                                                                                                                                                  
      v_estudiantes_recurrentes JSON;                                                                                                                                                                   
      v_tasa_realizacion        JSON;                                                                                                                                                                   
      v_motivos_frecuentes      JSON;                                                                                                                                                                   
      v_periodo_anterior_id     INTEGER;                                                                                                                                                                
      v_periodo_anterior_nombre TEXT;                                                                                                                                                                   
      -- Variables individuales en lugar de RECORD para el período anterior                                                                                                                             
      v_ant_total_solicitudes   BIGINT := 0;                                                                                                                                                            
      v_ant_pendientes          BIGINT := 0;                                                                                                                                                            
      v_ant_gestionadas         BIGINT := 0;                                                                                                                                                            
  BEGIN                                                                                                                                                                                                 
      SELECT periodo                                                                                                                                                                                    
      INTO v_periodo_nombre                                                                                                                                                                             
      FROM academico.tbperiodos                                                                                                                                                                         
      WHERE idperiodo = p_periodo_id;                                                                                                                                                                   
                                                                                                                                                                                                        
      SELECT total_solicitudes, pendientes, gestionadas                                                                                                                                                 
      INTO v_kpis                                                                                                                                                                                       
      FROM reforzamiento.vw_dashboard_kpis_solicitudes                                                                                                                                                  
      WHERE idperiodo = p_periodo_id;                                                                                                                                                                   
                                                                                                                                                                                                        
      SELECT porcentaje_asistencia, tasa_inasistencia,                                                                                                                                                  
             total_sesiones_registradas, total_asistencias, total_inasistencias                                                                                                                         
      INTO v_asistencia                                                                                                                                                                                 
      FROM reforzamiento.vw_dashboard_asistencia                                                                                                                                                        
      WHERE idperiodo = p_periodo_id;                                                                                                                                                                   
                                                                                                                                                                                                        
      SELECT                                                                                                                                                                                            
          EXTRACT(DAY FROM NOW() - sr.fechahoracreacion)::INTEGER AS dias,                                                                                                                              
          a.asignatura,                                                                                                                                                                                 
          u.nombres || ' ' || u.apellidos AS estudiante     
      INTO v_mas_antigua                                                                                                                                                                                
      FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
      JOIN academico.tbasignaturas a                                                                                                                                                                    
          ON a.idasignatura = sr.idasignatura                                                                                                                                                           
      JOIN academico.tbestudiantes e                                                                                                                                                                    
          ON e.idestudiante = sr.idestudiante                                                                                                                                                           
      JOIN general.tbusuarios u                                                                                                                                                                         
          ON u.idusuario = e.idusuario                                                                                                                                                                  
      JOIN reforzamiento.tbestadossolicitudesrefuerzos est                                                                                                                                              
          ON est.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo                                                                                                                               
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND LOWER(TRIM(est.nombreestado)) LIKE '%pendiente%'                                                                                                                                            
      ORDER BY sr.fechahoracreacion ASC                                                                                                                                                                 
      LIMIT 1;                                                                                                                                                                                          
                                                                                                                                                                                                        
      SELECT COUNT(*)                                                                                                                                                                                   
      INTO v_pendientes_viejas                              
      FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
      JOIN reforzamiento.tbestadossolicitudesrefuerzos est                                                                                                                                              
          ON est.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo                                                                                                                               
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND LOWER(TRIM(est.nombreestado)) LIKE '%pendiente%'                                                                                                                                            
        AND EXTRACT(DAY FROM NOW() - sr.fechahoracreacion) > 5;                                                                                                                                         
                                                                                                                                                                                                        
      SELECT COALESCE(JSON_AGG(t), '[]'::JSON)                                                                                                                                                          
      INTO v_top_materias                                                                                                                                                                               
      FROM (                                                                                                                                                                                            
          SELECT asignatura, total_materia, pendientes, gestionadas                                                                                                                                     
          FROM reforzamiento.vw_dashboard_solicitudes_materia                                                                                                                                           
          WHERE idperiodo = p_periodo_id                                                                                                                                                                
          ORDER BY total_materia DESC                                                                                                                                                                   
          LIMIT 3                                                                                                                                                                                       
      ) t;                                                                                                                                                                                              
                                                                                                                                                                                                        
      SELECT COUNT(*)                                                                                                                                                                                   
      INTO v_sin_confirmar                                                                                                                                                                              
      FROM reforzamiento.tbrefuerzosprogramados rp                                                                                                                                                      
      JOIN reforzamiento.tbestadosrefuerzosprogramados est                                                                                                                                              
          ON est.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado                                                                                                                             
      JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                             
          ON det.idrefuerzoprogramado = rp.idrefuerzoprogramado                                                                                                                                         
      JOIN reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
          ON sr.idsolicitudrefuerzo = det.idsolicitudrefuerzo                                                                                                                                           
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND LOWER(TRIM(est.estadorefuerzoprogramado)) LIKE '%programado%'                                                                                                                               
        AND det.estado = true;                                                                                                                                                                          
                                                                                                                                                                                                        
      SELECT                                                                                                                                                                                            
          COUNT(*) FILTER (WHERE disponibilidad = 'D'),                                                                                                                                                 
          COUNT(*)                                                                                                                                                                                      
      INTO v_espacios_disp, v_espacios_total                                                                                                                                                            
      FROM reforzamiento.tbareastrabajos;                                                                                                                                                               
                                                                                                                                                                                                        
      SELECT COALESCE(JSON_AGG(t ORDER BY t.pendientes DESC), '[]'::JSON)                                                                                                                               
      INTO v_top_docentes                                                                                                                                                                               
      FROM (                                                                                                                                                                                            
          SELECT                                            
              u.nombres || ' ' || u.apellidos                    AS docente,                                                                                                                            
              a.asignatura,                                                                                                                                                                             
              COUNT(*)                                            AS pendientes,                                                                                                                        
              COUNT(*) FILTER (                                                                                                                                                                         
                  WHERE EXTRACT(DAY FROM NOW() - sr.fechahoracreacion) > 5                                                                                                                              
              )                                                   AS pendientesMasDe5Dias                                                                                                               
          FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                  
          JOIN academico.tbdocentes d                                                                                                                                                                   
              ON d.iddocente = sr.iddocente                                                                                                                                                             
          JOIN general.tbusuarios u                                                                                                                                                                     
              ON u.idusuario = d.idusuario                                                                                                                                                              
          JOIN academico.tbasignaturas a                                                                                                                                                                
              ON a.idasignatura = sr.idasignatura                                                                                                                                                       
          JOIN reforzamiento.tbestadossolicitudesrefuerzos est                                                                                                                                          
              ON est.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo                                                                                                                           
          WHERE sr.idperiodo = p_periodo_id                                                                                                                                                             
            AND LOWER(TRIM(est.nombreestado)) LIKE '%pendiente%'                                                                                                                                        
          GROUP BY d.iddocente, u.nombres, u.apellidos, a.asignatura                                                                                                                                    
          ORDER BY pendientes DESC                                                                                                                                                                      
          LIMIT 3                                                                                                                                                                                       
      ) t;                                                                                                                                                                                              
                                                                                                                                                                                                        
      SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)                                                                                                                                                    
      INTO v_sesiones_proximas                              
      FROM reforzamiento.tbrefuerzosprogramados rp                                                                                                                                                      
      JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                             
          ON det.idrefuerzoprogramado = rp.idrefuerzoprogramado                                                                                                                                         
      JOIN reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
          ON sr.idsolicitudrefuerzo = det.idsolicitudrefuerzo                                                                                                                                           
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND det.estado = true                                                                                                                                                                           
        AND rp.fechaprogramadarefuerzo BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '7 days';                                                                                                       
                                                                                                                                                                                                        
      SELECT                                                                                                                                                                                            
          COUNT(DISTINCT det.idsolicitudrefuerzo),                                                                                                                                                      
          COUNT(DISTINCT sr.idsolicitudrefuerzo)                                                                                                                                                        
      INTO v_solicitudes_cubiertas, v_total_solicitudes                                                                                                                                                 
      FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
      LEFT JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                        
          ON det.idsolicitudrefuerzo = sr.idsolicitudrefuerzo AND det.estado = true                                                                                                                     
      WHERE sr.idperiodo = p_periodo_id;                                                                                                                                                                
                                                                                                                                                                                                        
      SELECT ROUND(AVG(                                                                                                                                                                                 
          EXTRACT(DAY FROM rp.fechaprogramadarefuerzo::TIMESTAMP - sr.fechahoracreacion)                                                                                                                
      ), 1)                                                                                                                                                                                             
      INTO v_promedio_dias_prog                                                                                                                                                                         
      FROM reforzamiento.tbrefuerzosprogramados rp                                                                                                                                                      
      JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                             
          ON det.idrefuerzoprogramado = rp.idrefuerzoprogramado                                                                                                                                         
      JOIN reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
          ON sr.idsolicitudrefuerzo = det.idsolicitudrefuerzo                                                                                                                                           
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND det.estado = true;                                                                                                                                                                          
                                                                                                                                                                                                        
      SELECT COALESCE(JSON_AGG(t ORDER BY t.solicitudes DESC), '[]'::JSON)                                                                                                                              
      INTO v_estudiantes_recurrentes                                                                                                                                                                    
      FROM (                                                                                                                                                                                            
          SELECT                                                                                                                                                                                        
              u.nombres || ' ' || u.apellidos  AS estudiante,                                                                                                                                           
              a.asignatura,                                                                                                                                                                             
              COUNT(*)                          AS solicitudes                                                                                                                                          
          FROM reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                  
          JOIN academico.tbestudiantes e  ON e.idestudiante = sr.idestudiante                                                                                                                           
          JOIN general.tbusuarios u       ON u.idusuario    = e.idusuario                                                                                                                               
          JOIN academico.tbasignaturas a  ON a.idasignatura = sr.idasignatura                                                                                                                           
          WHERE sr.idperiodo = p_periodo_id                                                                                                                                                             
          GROUP BY e.idestudiante, u.nombres, u.apellidos, a.idasignatura, a.asignatura                                                                                                                 
          HAVING COUNT(*) >= 2                                                                                                                                                                          
          ORDER BY solicitudes DESC                                                                                                                                                                     
          LIMIT 5                                                                                                                                                                                       
      ) t;                                                                                                                                                                                              
                                                                                                                                                                                                        
      SELECT JSON_BUILD_OBJECT(                                                                                                                                                                         
          'finalizadas',   COUNT(*) FILTER (WHERE rr.estado = 'F'),
          'enProceso',     COUNT(*) FILTER (WHERE rr.estado = 'E'),                                                                                                                                     
          'interrumpidas', COUNT(*) FILTER (WHERE rr.estado = 'I'),                                                                                                                                     
          'total',         COUNT(*)                                                                                                                                                                     
      )                                                                                                                                                                                                 
      INTO v_tasa_realizacion                                                                                                                                                                           
      FROM reforzamiento.tbrefuerzosrealizados rr                                                                                                                                                       
      JOIN reforzamiento.tbrefuerzosprogramados rp                                                                                                                                                      
          ON rp.idrefuerzoprogramado = rr.idrefuerzoprogramado                                                                                                                                          
      JOIN reforzamiento.tbdetallesrefuerzosprogramadas det                                                                                                                                             
          ON det.idrefuerzoprogramado = rp.idrefuerzoprogramado                                                                                                                                         
      JOIN reforzamiento.tbsolicitudesrefuerzos sr                                                                                                                                                      
          ON sr.idsolicitudrefuerzo = det.idsolicitudrefuerzo                                                                                                                                           
      WHERE sr.idperiodo = p_periodo_id                                                                                                                                                                 
        AND det.estado = true;                                                                                                                                                                          
                                                                                                                                                                                                        
      SELECT COALESCE(JSON_AGG(t ORDER BY t.frecuencia DESC), '[]'::JSON)                                                                                                                               
      INTO v_motivos_frecuentes                                                                                                                                                                         
      FROM (                                                                                                                                                                                            
          SELECT TRIM(motivo) AS motivo, COUNT(*) AS frecuencia                                                                                                                                         
          FROM reforzamiento.tbsolicitudesrefuerzos                                                                                                                                                     
          WHERE idperiodo = p_periodo_id                                                                                                                                                                
            AND motivo IS NOT NULL                                                                                                                                                                      
            AND TRIM(motivo) <> ''                                                                                                                                                                      
          GROUP BY TRIM(motivo)                                                                                                                                                                         
          ORDER BY frecuencia DESC                                                                                                                                                                      
          LIMIT 5                                                                                                                                                                                       
      ) t;                                                                                                                                                                                              
                                                                                                                                                                                                        
      SELECT idperiodo, periodo                                                                                                                                                                         
      INTO v_periodo_anterior_id, v_periodo_anterior_nombre 
      FROM academico.tbperiodos                                                                                                                                                                         
      WHERE idperiodo < p_periodo_id                                                                                                                                                                    
      ORDER BY idperiodo DESC                                                                                                                                                                           
      LIMIT 1;                                                                                                                                                                                          
                                                                                                                                                                                                        
      IF v_periodo_anterior_id IS NOT NULL THEN                                                                                                                                                         
          SELECT total_solicitudes, pendientes, gestionadas 
          INTO v_ant_total_solicitudes, v_ant_pendientes, v_ant_gestionadas                                                                                                                             
          FROM reforzamiento.vw_dashboard_kpis_solicitudes                                                                                                                                              
          WHERE idperiodo = v_periodo_anterior_id;                                                                                                                                                      
      END IF;                                                                                                                                                                                           
                                                                                                                                                                                                        
      RETURN JSON_BUILD_OBJECT(                                                                                                                                                                         
          'periodo', COALESCE(v_periodo_nombre, 'No disponible'),                                                                                                                                       
          'solicitudes', JSON_BUILD_OBJECT(                                                                                                                                                             
              'total',       COALESCE(v_kpis.total_solicitudes, 0),                                                                                                                                     
              'pendientes',  COALESCE(v_kpis.pendientes, 0),                                                                                                                                            
              'gestionadas', COALESCE(v_kpis.gestionadas, 0),                                                                                                                                           
              'enProceso',   GREATEST(                                                                                                                                                                  
                                 COALESCE(v_kpis.total_solicitudes, 0)                                                                                                                                  
                               - COALESCE(v_kpis.pendientes, 0)                                                                                                                                         
                               - COALESCE(v_kpis.gestionadas, 0),                                                                                                                                       
                             0),                                                                                                                                                                        
              'masAntigua', JSON_BUILD_OBJECT(                                                                                                                                                          
                  'diasSinGestion', COALESCE(v_mas_antigua.dias, 0),                                                                                                                                    
                  'materia',        COALESCE(v_mas_antigua.asignatura, 'N/A'),                                                                                                                          
                  'estudiante',     COALESCE(v_mas_antigua.estudiante, 'N/A')                                                                                                                           
              ),                                                                                                                                                                                        
              'pendientesMasDe5Dias', COALESCE(v_pendientes_viejas, 0)                                                                                                                                  
          ),                                                                                                                                                                                            
          'asistencia', JSON_BUILD_OBJECT(                                                                                                                                                              
              'porcentaje',         COALESCE(v_asistencia.porcentaje_asistencia, 0),                                                                                                                    
              'tasaInasistencia',   COALESCE(v_asistencia.tasa_inasistencia, 0),                                                                                                                        
              'totalSesiones',      COALESCE(v_asistencia.total_sesiones_registradas, 0),                                                                                                               
              'totalAsistencias',   COALESCE(v_asistencia.total_asistencias, 0),                                                                                                                        
              'totalInasistencias', COALESCE(v_asistencia.total_inasistencias, 0)                                                                                                                       
          ),                                                                                                                                                                                            
          'topMaterias',          COALESCE(v_top_materias, '[]'::JSON),                                                                                                                                 
          'sesionesSinConfirmar', COALESCE(v_sin_confirmar, 0),                                                                                                                                         
          'espaciosFisicos', JSON_BUILD_OBJECT(                                                                                                                                                         
              'disponibles', COALESCE(v_espacios_disp, 0),                                                                                                                                              
              'total',       COALESCE(v_espacios_total, 0)                                                                                                                                              
          ),                                                                                                                                                                                            
          'topDocentesPendientes', COALESCE(v_top_docentes, '[]'::JSON),                                                                                                                                
          'sesionesProximas7Dias', COALESCE(v_sesiones_proximas, 0),                                                                                                                                    
          'cobertura', JSON_BUILD_OBJECT(                                                                                                                                                               
              'solicitudesConSesion', COALESCE(v_solicitudes_cubiertas, 0),                                                                                                                             
              'totalSolicitudes',     COALESCE(v_total_solicitudes, 0),                                                                                                                                 
              'porcentaje', CASE                                                                                                                                                                        
                  WHEN COALESCE(v_total_solicitudes, 0) = 0 THEN 0                                                                                                                                      
                  ELSE ROUND(v_solicitudes_cubiertas::NUMERIC / v_total_solicitudes * 100, 1)                                                                                                           
              END                                                                                                                                                                                       
          ),                                                                                                                                                                                            
          'promedioDiasParaProgramar', COALESCE(v_promedio_dias_prog, 0),                                                                                                                               
          'estudiantesRecurrentes',   COALESCE(v_estudiantes_recurrentes, '[]'::JSON),                                                                                                                  
          'tasaRealizacion',          COALESCE(v_tasa_realizacion, JSON_BUILD_OBJECT(                                                                                                                   
                                          'finalizadas', 0, 'enProceso', 0, 'interrumpidas', 0, 'total', 0                                                                                              
                                      )),                                                                                                                                                               
          'motivosFrecuentes',        COALESCE(v_motivos_frecuentes, '[]'::JSON),                                                                                                                       
          'periodoAnterior', JSON_BUILD_OBJECT(                                                                                                                                                         
              'nombre',      COALESCE(v_periodo_anterior_nombre, 'N/A'),                                                                                                                                
              'total',       COALESCE(v_ant_total_solicitudes, 0),                                                                                                                                      
              'pendientes',  COALESCE(v_ant_pendientes, 0),                                                                                                                                             
              'gestionadas', COALESCE(v_ant_gestionadas, 0)                                                                                                                                             
          )                                                                                                                                                                                             
      );                                                                                                                                                                                                
  END;                                                                                                                                                                                                  
  $$;


ALTER FUNCTION reforzamiento.fn_get_coordinacion_chat_context(p_periodo_id integer) OWNER TO sgra_backup;

--
-- Name: fn_get_docente_chat_context(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_docente_chat_context(p_user_id integer) RETURNS json
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_docente_id   INT;
    v_periodo_id   INT;
    v_docente_name TEXT;
BEGIN
    -- Resolver el docente desde el usuario autenticado
    SELECT d.iddocente,
           u.nombres || ' ' || u.apellidos
    INTO   v_docente_id, v_docente_name
    FROM   academico.tbdocentes d
    JOIN   general.tbusuarios u ON u.idusuario = d.idusuario
    WHERE  d.idusuario = p_user_id
      AND  d.estado = true;

    IF v_docente_id IS NULL THEN
        RETURN '{}'::JSON;
    END IF;

    -- Período académico activo
    v_periodo_id := academico.fn_sl_id_periodo_activo();

    IF v_periodo_id IS NULL THEN
        RETURN JSON_BUILD_OBJECT(
            'docente', v_docente_name,
            'periodo', 'Sin período activo'
        );
    END IF;

    RETURN JSON_BUILD_OBJECT(

        -- ── Identidad ──────────────────────────────────────────────────────────
        'docente', v_docente_name,

        'periodo', (
            SELECT p.periodo
            FROM   academico.tbperiodos p
            WHERE  p.idperiodo = v_periodo_id
        ),

        -- ── Materias que imparte en el período ─────────────────────────────────
        'materias', (
            SELECT COALESCE(
                JSON_AGG(DISTINCT a.asignatura ORDER BY a.asignatura),
                '[]'::JSON
            )
            FROM  academico.tbclases c
            JOIN  academico.tbasignaturas a ON a.idasignatura = c.idasignatura
            WHERE c.iddocente  = v_docente_id
              AND c.idperiodo  = v_periodo_id
              AND c.estado     = true
        ),

        -- ── Solicitudes de refuerzo asignadas al docente ────────────────────────
        'solicitudes', (
            SELECT JSON_BUILD_OBJECT(
                'total',       COUNT(*),
                'pendientes',  COUNT(*) FILTER (
                                   WHERE LOWER(es.nombreestado) IN ('pendiente', 'en revisión', 'revision', 'en revision')
                               ),
                'aceptadas',   COUNT(*) FILTER (
                                   WHERE LOWER(es.nombreestado) IN ('aceptada', 'aceptado', 'en sesión', 'en sesion')
                               ),
                'finalizadas', COUNT(*) FILTER (
                                   WHERE LOWER(es.nombreestado) IN ('finalizada', 'finalizado', 'completada', 'completado')
                               ),
                'canceladas',  COUNT(*) FILTER (
                                   WHERE LOWER(es.nombreestado) IN ('cancelada', 'cancelado', 'rechazada', 'rechazado')
                               ),

                -- Solicitud pendiente más antigua (alerta de gestión tardía)
                'masPendiente', (
                    SELECT JSON_BUILD_OBJECT(
                        'materia',         a2.asignatura,
                        'diasSinGestion',  EXTRACT(DAY FROM (NOW() - s2.fechahoracreacion))::INT,
                        'motivo',          s2.motivo
                    )
                    FROM   reforzamiento.tbsolicitudesrefuerzos s2
                    JOIN   reforzamiento.tbestadossolicitudesrefuerzos es2
                             ON es2.idestadosolicitudrefuerzo = s2.idestadosolicitudrefuerzo
                    JOIN   academico.tbasignaturas a2 ON a2.idasignatura = s2.idasignatura
                    WHERE  s2.iddocente  = v_docente_id
                      AND  s2.idperiodo  = v_periodo_id
                      AND  LOWER(es2.nombreestado) IN ('pendiente', 'en revisión', 'revision', 'en revision')
                    ORDER  BY s2.fechahoracreacion ASC
                    LIMIT  1
                )
            )
            FROM   reforzamiento.tbsolicitudesrefuerzos s
            JOIN   reforzamiento.tbestadossolicitudesrefuerzos es
                     ON es.idestadosolicitudrefuerzo = s.idestadosolicitudrefuerzo
            WHERE  s.iddocente = v_docente_id
              AND  s.idperiodo = v_periodo_id
        ),

        -- ── Sesiones hoy ────────────────────────────────────────────────────────
        'sesionesHoy', (
            SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)::INT
            FROM   reforzamiento.tbrefuerzosprogramados rp
            JOIN   reforzamiento.tbestadosrefuerzosprogramados erp
                     ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            WHERE  rp.fechaprogramadarefuerzo = CURRENT_DATE
              AND  LOWER(erp.estadorefuerzoprogramado) NOT IN ('cancelado', 'cancelada')
              AND  EXISTS (
                       SELECT 1
                       FROM   reforzamiento.tbdetallesrefuerzosprogramadas d
                       JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                                ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                       WHERE  d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                         AND  sr.iddocente = v_docente_id
                         AND  d.estado = true
                   )
        ),

        -- ── Sesiones próximas 7 días ────────────────────────────────────────────
        'sesionesProximas7Dias', (
            SELECT COALESCE(
                JSON_AGG(
                    JSON_BUILD_OBJECT(
                        'fecha',           rp.fechaprogramadarefuerzo,
                        'horaInicio',      fh.horainicio,
                        'modalidad',       m.modalidad,
                        'estado',          erp.estadorefuerzoprogramado,
                        'cantEstudiantes', (
                            SELECT COUNT(DISTINCT p.idestudiante)
                            FROM   reforzamiento.tbdetallesrefuerzosprogramadas d2
                            JOIN   reforzamiento.tbparticipantes p
                                     ON p.idsolicitudrefuerzo = d2.idsolicitudrefuerzo
                            WHERE  d2.idrefuerzoprogramado = rp.idrefuerzoprogramado
                              AND  d2.estado = true
                        ),
                        'materias', (
                            SELECT COALESCE(
                                JSON_AGG(DISTINCT a.asignatura),
                                '[]'::JSON
                            )
                            FROM   reforzamiento.tbdetallesrefuerzosprogramadas d3
                            JOIN   reforzamiento.tbsolicitudesrefuerzos sr3
                                     ON sr3.idsolicitudrefuerzo = d3.idsolicitudrefuerzo
                            JOIN   academico.tbasignaturas a ON a.idasignatura = sr3.idasignatura
                            WHERE  d3.idrefuerzoprogramado = rp.idrefuerzoprogramado
                              AND  d3.estado = true
                        )
                    )
                    ORDER BY rp.fechaprogramadarefuerzo, fh.horainicio
                ),
                '[]'::JSON
            )
            FROM   reforzamiento.tbrefuerzosprogramados rp
            JOIN   reforzamiento.tbestadosrefuerzosprogramados erp
                     ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            JOIN   academico.tbfranjashorarias fh ON fh.idfranjahoraria = rp.idfranjahoraria
            JOIN   academico.tbmodalidades m ON m.idmodalidad = rp.idmodalidad
            WHERE  rp.fechaprogramadarefuerzo BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '7 days'
              AND  LOWER(erp.estadorefuerzoprogramado) NOT IN ('cancelado', 'cancelada')
              AND  EXISTS (
                       SELECT 1
                       FROM   reforzamiento.tbdetallesrefuerzosprogramadas d
                       JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                                ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                       WHERE  d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                         AND  sr.iddocente = v_docente_id
                         AND  d.estado = true
                   )
        ),

        -- ── Sesiones pasadas sin resultado registrado ───────────────────────────
        'sesionesConRegistroPendiente', (
            SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)::INT
            FROM   reforzamiento.tbrefuerzosprogramados rp
            JOIN   reforzamiento.tbestadosrefuerzosprogramados erp
                     ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            WHERE  rp.fechaprogramadarefuerzo < CURRENT_DATE
              AND  LOWER(erp.estadorefuerzoprogramado) NOT IN ('cancelado', 'cancelada')
              AND  NOT EXISTS (
                       SELECT 1
                       FROM   reforzamiento.tbrefuerzosrealizados rr
                       WHERE  rr.idrefuerzoprogramado = rp.idrefuerzoprogramado
                   )
              AND  EXISTS (
                       SELECT 1
                       FROM   reforzamiento.tbdetallesrefuerzosprogramadas d
                       JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                                ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                       WHERE  d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                         AND  sr.iddocente = v_docente_id
                         AND  d.estado = true
                   )
        ),

        -- ── Métricas del período ────────────────────────────────────────────────
        'metricas', JSON_BUILD_OBJECT(

            -- Total de sesiones finalizadas/realizadas
            'totalSesionesRealizadas', (
                SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)
                FROM   reforzamiento.tbrefuerzosprogramados rp
                JOIN   reforzamiento.tbestadosrefuerzosprogramados erp
                         ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d
                         ON d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                         ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                WHERE  sr.iddocente  = v_docente_id
                  AND  sr.idperiodo  = v_periodo_id
                  AND  d.estado      = true
                  AND  LOWER(erp.estadorefuerzoprogramado) IN ('finalizado', 'finalizada', 'realizado', 'realizada')
            ),

            -- Tasa de asistencia promedio en las sesiones del docente (%)
            'tasaAsistencia', (
                SELECT CASE
                    WHEN COUNT(ar.idasistencia) = 0 THEN NULL
                    ELSE ROUND(
                        100.0 * COUNT(*) FILTER (WHERE ar.asistencia = true)
                             / NULLIF(COUNT(ar.idasistencia), 0),
                        1
                    )
                END
                FROM   reforzamiento.tbasistenciasrefuerzos ar
                JOIN   reforzamiento.tbrefuerzosprogramados rp
                         ON rp.idrefuerzoprogramado = ar.idrefuerzoprogramado
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d
                         ON d.idrefuerzoprogramado = rp.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                         ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                WHERE  sr.iddocente = v_docente_id
                  AND  sr.idperiodo = v_periodo_id
                  AND  d.estado     = true
            ),

            -- Duración promedio de las sesiones realizadas (minutos)
            'promedioDuracionSesionMinutos', (
                SELECT ROUND(AVG(EXTRACT(EPOCH FROM rr.duracion) / 60), 0)::INT
                FROM   reforzamiento.tbrefuerzosrealizados rr
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d
                         ON d.idrefuerzoprogramado = rr.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                         ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                WHERE  sr.iddocente = v_docente_id
                  AND  sr.idperiodo = v_periodo_id
                  AND  d.estado     = true
            ),

            -- Sesiones incompletas/interrumpidas (estado = 'I')
            'sesionesInterrumpidas', (
                SELECT COUNT(DISTINCT rr.idrefuerzorealizado)
                FROM   reforzamiento.tbrefuerzosrealizados rr
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d
                         ON d.idrefuerzoprogramado = rr.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr
                         ON sr.idsolicitudrefuerzo = d.idsolicitudrefuerzo
                WHERE  sr.iddocente = v_docente_id
                  AND  sr.idperiodo = v_periodo_id
                  AND  d.estado     = true
                  AND  rr.estado    = 'I'
            ),

            -- Materia con más solicitudes asignadas al docente este período
            'materiaMasDemandada', (
                SELECT JSON_BUILD_OBJECT(
                    'materia',          a.asignatura,
                    'totalSolicitudes', COUNT(*)
                )
                FROM   reforzamiento.tbsolicitudesrefuerzos s
                JOIN   academico.tbasignaturas a ON a.idasignatura = s.idasignatura
                WHERE  s.iddocente = v_docente_id
                  AND  s.idperiodo = v_periodo_id
                GROUP  BY a.asignatura
                ORDER  BY COUNT(*) DESC
                LIMIT  1
            )
        ),

        -- ── Estudiantes recurrentes (2+ solicitudes al mismo docente) ───────────
        'estudiantesRecurrentes', (
            SELECT COALESCE(
                JSON_AGG(
                    JSON_BUILD_OBJECT(
                        'estudiante',      u.nombres || ' ' || u.apellidos,
                        'materia',         a.asignatura,
                        'totalSolicitudes', rec.cnt
                    )
                    ORDER BY rec.cnt DESC
                ),
                '[]'::JSON
            )
            FROM (
                SELECT sr.idestudiante,
                       sr.idasignatura,
                       COUNT(*) AS cnt
                FROM   reforzamiento.tbsolicitudesrefuerzos sr
                WHERE  sr.iddocente = v_docente_id
                  AND  sr.idperiodo = v_periodo_id
                GROUP  BY sr.idestudiante, sr.idasignatura
                HAVING COUNT(*) >= 2
            ) rec
            JOIN academico.tbestudiantes est ON est.idestudiante = rec.idestudiante
            JOIN general.tbusuarios u         ON u.idusuario      = est.idusuario
            JOIN academico.tbasignaturas a    ON a.idasignatura   = rec.idasignatura
        ),

        -- ── Historial reciente (últimas 5 sesiones con resultado registrado) ────
        'historialReciente', (
            SELECT COALESCE(
                JSON_AGG(
                    JSON_BUILD_OBJECT(
                        'fecha',       rp.fechaprogramadarefuerzo,
                        'materia',     a.asignatura,
                        'observacion', rr.observacion,
                        'duracion',    rr.duracion,
                        'estadoSesion', CASE rr.estado
                                            WHEN 'F' THEN 'Finalizada'
                                            WHEN 'E' THEN 'En proceso'
                                            WHEN 'I' THEN 'Interrumpida'
                                            ELSE rr.estado
                                        END
                    )
                    ORDER BY rp.fechaprogramadarefuerzo DESC
                ),
                '[]'::JSON
            )
            FROM (
                -- Las 5 sesiones realizadas más recientes del docente
                SELECT DISTINCT rp2.idrefuerzoprogramado, rp2.fechaprogramadarefuerzo
                FROM   reforzamiento.tbrefuerzosprogramados rp2
                JOIN   reforzamiento.tbdetallesrefuerzosprogramadas d2
                         ON d2.idrefuerzoprogramado = rp2.idrefuerzoprogramado
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr2
                         ON sr2.idsolicitudrefuerzo = d2.idsolicitudrefuerzo
                WHERE  sr2.iddocente = v_docente_id
                  AND  sr2.idperiodo = v_periodo_id
                  AND  d2.estado     = true
                  AND  EXISTS (
                           SELECT 1
                           FROM reforzamiento.tbrefuerzosrealizados rr2
                           WHERE rr2.idrefuerzoprogramado = rp2.idrefuerzoprogramado
                       )
                ORDER  BY rp2.fechaprogramadarefuerzo DESC
                LIMIT  5
            ) recientes
            JOIN reforzamiento.tbrefuerzosprogramados rp
                   ON rp.idrefuerzoprogramado = recientes.idrefuerzoprogramado
            JOIN reforzamiento.tbrefuerzosrealizados rr
                   ON rr.idrefuerzoprogramado = rp.idrefuerzoprogramado
            -- Toma la materia de la primera solicitud de cada sesión
            JOIN LATERAL (
                SELECT DISTINCT ON (d3.idrefuerzoprogramado) a3.asignatura
                FROM   reforzamiento.tbdetallesrefuerzosprogramadas d3
                JOIN   reforzamiento.tbsolicitudesrefuerzos sr3
                         ON sr3.idsolicitudrefuerzo = d3.idsolicitudrefuerzo
                JOIN   academico.tbasignaturas a3 ON a3.idasignatura = sr3.idasignatura
                WHERE  d3.idrefuerzoprogramado = rp.idrefuerzoprogramado
                  AND  d3.estado = true
                LIMIT  1
            ) materia_lateral(asignatura) ON true
            JOIN academico.tbasignaturas a ON a.asignatura = materia_lateral.asignatura
        )

    ); -- fin JSON_BUILD_OBJECT principal
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_docente_chat_context(p_user_id integer) OWNER TO sgra_backup;

--
-- Name: fn_get_estudiante_chat_context(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_estudiante_chat_context(p_user_id integer) RETURNS json
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
    v_result     JSON;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN '{}'::json; END IF;

    v_period_id := academico.fn_sl_id_periodo_activo();
    IF v_period_id IS NULL THEN RETURN '{}'::json; END IF;

    SELECT json_build_object(

        'periodo', (
            SELECT p.periodo FROM academico.tbperiodos p WHERE p.idperiodo = v_period_id
        ),

        'resumen', (
            SELECT json_build_object(
                'total',        COUNT(*),
                'pendientes',   COUNT(*) FILTER (WHERE esr.nombreestado = 'Pendiente'),
                'enRevision',   COUNT(*) FILTER (WHERE esr.nombreestado = 'En revisión'),
                'aceptadas',    COUNT(*) FILTER (WHERE esr.nombreestado = 'Aceptada'),
                'finalizadas',  COUNT(*) FILTER (WHERE esr.nombreestado = 'Finalizada'),
                'canceladas',   COUNT(*) FILTER (WHERE esr.nombreestado = 'Cancelada')
            )
            FROM reforzamiento.tbsolicitudesrefuerzos sr
            JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
            WHERE sr.idestudiante = v_student_id
              AND sr.idperiodo = v_period_id
        ),

        'solicitudesActivas', (
            SELECT COALESCE(json_agg(json_build_object(
                'id',           sr.idsolicitudrefuerzo,
                'asignatura',   a.asignatura,
                'motivo',       sr.motivo,
                'estado',       esr.nombreestado,
                'tipo',         ts.tiposesion,
                'docente',      CONCAT(u.nombres, ' ', u.apellidos),
                'fechaCreacion',TO_CHAR(sr.fechahoracreacion, 'DD/MM/YYYY HH24:MI'),
                'diasEspera',   EXTRACT(DAY FROM NOW() - sr.fechahoracreacion)::INTEGER
            ) ORDER BY sr.fechahoracreacion DESC), '[]'::json)
            FROM reforzamiento.tbsolicitudesrefuerzos sr
            JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
            JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sr.idtiposesion
            JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
            JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
            JOIN general.tbusuarios u ON u.idusuario = d.idusuario
            WHERE sr.idestudiante = v_student_id
              AND sr.idperiodo = v_period_id
              AND esr.nombreestado NOT IN ('Finalizada', 'Cancelada', 'Rechazada')
        ),

        'sesionesProximas', (
            SELECT COALESCE(json_agg(json_build_object(
                'idSesion',     rp.idrefuerzoprogramado,
                'fecha',        TO_CHAR(rp.fechaprogramadarefuerzo, 'DD/MM/YYYY'),
                'horaInicio',   TO_CHAR(fh.horainicio, 'HH24:MI'),
                'horaFin',      TO_CHAR(fh.horariofin, 'HH24:MI'),
                'modalidad',    m.modalidad,
                'asignatura',   a.asignatura,
                'docente',      CONCAT(u.nombres, ' ', u.apellidos),
                'estado',       erp.estadorefuerzoprogramado
            ) ORDER BY rp.fechaprogramadarefuerzo ASC), '[]'::json)
            FROM reforzamiento.tbrefuerzosprogramados rp
            JOIN reforzamiento.tbestadosrefuerzosprogramados erp
                ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            JOIN academico.tbmodalidades m ON m.idmodalidad = rp.idmodalidad
            JOIN academico.tbfranjashorarias fh ON fh.idfranjahoraria = rp.idfranjahoraria
            JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp
                ON drp.idrefuerzoprogramado = rp.idrefuerzoprogramado AND drp.estado = true
            JOIN reforzamiento.tbsolicitudesrefuerzos sr
                ON sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo
            JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
            JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
            JOIN general.tbusuarios u ON u.idusuario = d.idusuario
            WHERE sr.idestudiante = v_student_id
              AND rp.fechaprogramadarefuerzo BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '7 days'
        ),

        'historialReciente', (
            SELECT COALESCE(json_agg(json_build_object(
                'id',           sub.idsolicitudrefuerzo,
                'asignatura',   a.asignatura,
                'motivo',       sub.motivo,
                'estado',       esr.nombreestado,
                'tipo',         ts.tiposesion,
                'fechaCreacion',TO_CHAR(sub.fechahoracreacion, 'DD/MM/YYYY')
            ) ORDER BY sub.fechahoracreacion DESC), '[]'::json)
            FROM (
                SELECT sr.* FROM reforzamiento.tbsolicitudesrefuerzos sr
                JOIN reforzamiento.tbestadossolicitudesrefuerzos e2
                    ON e2.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
                WHERE sr.idestudiante = v_student_id
                  AND e2.nombreestado IN ('Finalizada', 'Cancelada', 'Rechazada')
                ORDER BY sr.fechahoracreacion DESC
                LIMIT 3
            ) sub
            JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                ON esr.idestadosolicitudrefuerzo = sub.idestadosolicitudrefuerzo
            JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sub.idtiposesion
            JOIN academico.tbasignaturas a ON a.idasignatura = sub.idasignatura
        )

    ) INTO v_result;

    RETURN COALESCE(v_result, '{}'::json);
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_estudiante_chat_context(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ff6wIVjqaPZ0cEBZpgljWh0AfFdCEJtiZc91WnKQmDajlMeP5oIuukeFJWm3eKC

