-- restricciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Yx1TXRrPWH2rhCAuoJzXfUsNlcGG7buyDo8i0OlbK3Z4oz2nIM0uVgiIuqMPZKU

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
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

--
-- Name: tbareasacademicas tbareasacademicas_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbareasacademicas
    ADD CONSTRAINT tbareasacademicas_pkey PRIMARY KEY (idareaacademica);


--
-- Name: tbasignaturacarreras tbasignaturacarreras_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbasignaturacarreras
    ADD CONSTRAINT tbasignaturacarreras_pkey PRIMARY KEY (idasignaturacarrera);


--
-- Name: tbasignaturas tbasignaturas_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbasignaturas
    ADD CONSTRAINT tbasignaturas_pkey PRIMARY KEY (idasignatura);


--
-- Name: tbcarreras tbcarreras_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcarreras
    ADD CONSTRAINT tbcarreras_pkey PRIMARY KEY (idcarrera);


--
-- Name: tbclases tbclases_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT tbclases_pkey PRIMARY KEY (idclase);


--
-- Name: tbcoordinaciones tbcoordinaciones_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcoordinaciones
    ADD CONSTRAINT tbcoordinaciones_pkey PRIMARY KEY (idcoordinacion);


--
-- Name: tbdetallematricula tbdetallematricula_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdetallematricula
    ADD CONSTRAINT tbdetallematricula_pkey PRIMARY KEY (iddetallematricula);


--
-- Name: tbdocentes tbdocentes_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdocentes
    ADD CONSTRAINT tbdocentes_pkey PRIMARY KEY (iddocente);


--
-- Name: tbestudiantes tbestudiantes_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbestudiantes
    ADD CONSTRAINT tbestudiantes_pkey PRIMARY KEY (idestudiante);


--
-- Name: tbfranjashorarias tbfranjashorarias_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbfranjashorarias
    ADD CONSTRAINT tbfranjashorarias_pkey PRIMARY KEY (idfranjahoraria);


--
-- Name: tbhorarioclases tbhorarioclases_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases
    ADD CONSTRAINT tbhorarioclases_pkey PRIMARY KEY (idhorarioclases);


--
-- Name: tbmatriculas tbmatriculas_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbmatriculas
    ADD CONSTRAINT tbmatriculas_pkey PRIMARY KEY (idmatricula);


--
-- Name: tbmodalidades tbmodalidades_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbmodalidades
    ADD CONSTRAINT tbmodalidades_pkey PRIMARY KEY (idmodalidad);


--
-- Name: tbparalelos tbparalelos_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbparalelos
    ADD CONSTRAINT tbparalelos_pkey PRIMARY KEY (idparalelo);


--
-- Name: tbperiodos tbperiodos_pkey; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbperiodos
    ADD CONSTRAINT tbperiodos_pkey PRIMARY KEY (idperiodo);


--
-- Name: tbclases uk_docente_clase_periodo; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT uk_docente_clase_periodo UNIQUE (iddocente, idasignatura, idparalelo, idperiodo);


--
-- Name: tbcoordinaciones ukcjcby87q66q3bo5mdc7loyqfm; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcoordinaciones
    ADD CONSTRAINT ukcjcby87q66q3bo5mdc7loyqfm UNIQUE (idusuario);


--
-- Name: tbdocentes uke39w925xqv1itwy9p39nyotf0; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdocentes
    ADD CONSTRAINT uke39w925xqv1itwy9p39nyotf0 UNIQUE (idusuario);


--
-- Name: tbestudiantes ukfgqtj16k46eait76nd058lj15; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbestudiantes
    ADD CONSTRAINT ukfgqtj16k46eait76nd058lj15 UNIQUE (idusuario);


--
-- Name: tbcarreras ukikryt7r80lh0a75hnwb4pmbhr; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcarreras
    ADD CONSTRAINT ukikryt7r80lh0a75hnwb4pmbhr UNIQUE (nombrecarrera);


--
-- Name: tbperiodos ukownexmo1j9ickqullno5305ov; Type: CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbperiodos
    ADD CONSTRAINT ukownexmo1j9ickqullno5305ov UNIQUE (periodo);


--
-- PostgreSQL database dump complete
--

\unrestrict Yx1TXRrPWH2rhCAuoJzXfUsNlcGG7buyDo8i0OlbK3Z4oz2nIM0uVgiIuqMPZKU

-- restricciones; esquema: general
--
-- PostgreSQL database dump
--

\restrict N44ld27wSBfw2g6hab1d0XM8lvyAhVpw2m9XxuqcOZoEtcfW9kGLbxZOdxW0f28

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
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

--
-- Name: tbcanalesnotificaciones tbcanalesnotificaciones_pkey; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbcanalesnotificaciones
    ADD CONSTRAINT tbcanalesnotificaciones_pkey PRIMARY KEY (idcanalnotificacion);


--
-- Name: tbconfigrespaldolocal tbconfigrespaldolocal_pkey; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbconfigrespaldolocal
    ADD CONSTRAINT tbconfigrespaldolocal_pkey PRIMARY KEY (idconfigrespaldolocal);


--
-- Name: tbgeneros tbgeneros_pkey; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbgeneros
    ADD CONSTRAINT tbgeneros_pkey PRIMARY KEY (idgenero);


--
-- Name: tbinstituciones tbinstituciones_pkey; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbinstituciones
    ADD CONSTRAINT tbinstituciones_pkey PRIMARY KEY (idinstitucion);


--
-- Name: tbnotificaciones tbnotificaciones_pkey; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbnotificaciones
    ADD CONSTRAINT tbnotificaciones_pkey PRIMARY KEY (idnotificacion);


--
-- Name: tbpreferencias tbpreferencias_pkey; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbpreferencias
    ADD CONSTRAINT tbpreferencias_pkey PRIMARY KEY (idpreferencia);


--
-- Name: tbprogramacionrespaldo tbschedulesbackup_pkey; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbprogramacionrespaldo
    ADD CONSTRAINT tbschedulesbackup_pkey PRIMARY KEY (idprogramacionrespaldo);


--
-- Name: tbusuarios tbusuarios_pkey; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbusuarios
    ADD CONSTRAINT tbusuarios_pkey PRIMARY KEY (idusuario);


--
-- Name: tbcanalesnotificaciones uk1gef32hxvn8apgcx12ivxiwhc; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbcanalesnotificaciones
    ADD CONSTRAINT uk1gef32hxvn8apgcx12ivxiwhc UNIQUE (nombrecanal);


--
-- Name: tbusuarios ukjtaco7gkks8jla561yigk67v9; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbusuarios
    ADD CONSTRAINT ukjtaco7gkks8jla561yigk67v9 UNIQUE (identificador);


--
-- Name: tbusuarios uks3qdnokacsn7wp1s0kagpx5vn; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbusuarios
    ADD CONSTRAINT uks3qdnokacsn7wp1s0kagpx5vn UNIQUE (correo);


--
-- Name: tbpreferencias uq_preferencia_usuario; Type: CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbpreferencias
    ADD CONSTRAINT uq_preferencia_usuario UNIQUE (idusuario);


--
-- PostgreSQL database dump complete
--

\unrestrict N44ld27wSBfw2g6hab1d0XM8lvyAhVpw2m9XxuqcOZoEtcfW9kGLbxZOdxW0f28

-- restricciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict fJD4Q6XwgQlxWGnRuucpLFK7IaxtRie032U6ub02Z1MH1nPub4ktFZCLDMcbEqs

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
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

--
-- Name: tbareastrabajos tbareastrabajos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbareastrabajos
    ADD CONSTRAINT tbareastrabajos_pkey PRIMARY KEY (idareatrabajo);


--
-- Name: tbasistenciasrefuerzos tbasistenciasrefuerzos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbasistenciasrefuerzos
    ADD CONSTRAINT tbasistenciasrefuerzos_pkey PRIMARY KEY (idasistencia);


--
-- Name: tbdetallesrefuerzosprogramadas tbdetallesrefuerzosprogramadas_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdetallesrefuerzosprogramadas
    ADD CONSTRAINT tbdetallesrefuerzosprogramadas_pkey PRIMARY KEY (iddetallerefuerzoprogramado);


--
-- Name: tbdisponibilidaddocente tbdisponibilidaddocente_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT tbdisponibilidaddocente_pkey PRIMARY KEY (iddisponibilidad);


--
-- Name: tbestadosrefuerzosprogramados tbestadosrefuerzosprogramados_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbestadosrefuerzosprogramados
    ADD CONSTRAINT tbestadosrefuerzosprogramados_pkey PRIMARY KEY (idestadorefuerzoprogramado);


--
-- Name: tbestadossolicitudesrefuerzos tbestadossolicitudesrefuerzos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbestadossolicitudesrefuerzos
    ADD CONSTRAINT tbestadossolicitudesrefuerzos_pkey PRIMARY KEY (idestadosolicitudrefuerzo);


--
-- Name: tbgestorareastrabajos tbgestorareastrabajos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbgestorareastrabajos
    ADD CONSTRAINT tbgestorareastrabajos_pkey PRIMARY KEY (idgestorareatrabajo);


--
-- Name: tbparticipantes tbparticipantes_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbparticipantes
    ADD CONSTRAINT tbparticipantes_pkey PRIMARY KEY (idparticipante);


--
-- Name: tbrecursosrefuerzosprogramados tbrecursosrefuerzosprogramados_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrecursosrefuerzosprogramados
    ADD CONSTRAINT tbrecursosrefuerzosprogramados_pkey PRIMARY KEY (idrecursorefuerzoprogramado);


--
-- Name: tbrecursossolicitudesrefuerzos tbrecursossolicitudesrefuerzos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrecursossolicitudesrefuerzos
    ADD CONSTRAINT tbrecursossolicitudesrefuerzos_pkey PRIMARY KEY (idrecursosolicitudrefuerzo);


--
-- Name: tbrefuerzospresenciales tbrefuerzospresenciales_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzospresenciales
    ADD CONSTRAINT tbrefuerzospresenciales_pkey PRIMARY KEY (idrefuerzopresencial);


--
-- Name: tbrefuerzosprogramados tbrefuerzosprogramados_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT tbrefuerzosprogramados_pkey PRIMARY KEY (idrefuerzoprogramado);


--
-- Name: tbrefuerzosrealizados tbrefuerzosrealizados_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosrealizados
    ADD CONSTRAINT tbrefuerzosrealizados_pkey PRIMARY KEY (idrefuerzorealizado);


--
-- Name: tbsolicitudesrefuerzos tbsolicitudesrefuerzos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT tbsolicitudesrefuerzos_pkey PRIMARY KEY (idsolicitudrefuerzo);


--
-- Name: tbtiposareastrabajos tbtiposareastrabajos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbtiposareastrabajos
    ADD CONSTRAINT tbtiposareastrabajos_pkey PRIMARY KEY (idtipoareatrabajo);


--
-- Name: tbtipossesiones tbtipossesiones_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbtipossesiones
    ADD CONSTRAINT tbtipossesiones_pkey PRIMARY KEY (idtiposesion);


--
-- Name: tbestadosrefuerzosprogramados ukmk0covoau0hb8j9hagejdqsij; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbestadosrefuerzosprogramados
    ADD CONSTRAINT ukmk0covoau0hb8j9hagejdqsij UNIQUE (estadorefuerzoprogramado);


--
-- Name: tbgestorareastrabajos ukni8mapv0qep1by1878kh0iuj8; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbgestorareastrabajos
    ADD CONSTRAINT ukni8mapv0qep1by1878kh0iuj8 UNIQUE (idusuario);


--
-- Name: tbtipossesiones uko0ph74lffh53re4t233ej54av; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbtipossesiones
    ADD CONSTRAINT uko0ph74lffh53re4t233ej54av UNIQUE (tiposesion);


--
-- Name: tbestadossolicitudesrefuerzos uksaey28fwdbpavohyuehqtqg7s; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbestadossolicitudesrefuerzos
    ADD CONSTRAINT uksaey28fwdbpavohyuehqtqg7s UNIQUE (nombreestado);


--
-- Name: tbdisponibilidaddocente uq_disp_slot; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT uq_disp_slot UNIQUE (iddocente, idperiodo, diasemana, idfranjahoraria);


--
-- PostgreSQL database dump complete
--

\unrestrict fJD4Q6XwgQlxWGnRuucpLFK7IaxtRie032U6ub02Z1MH1nPub4ktFZCLDMcbEqs

-- restricciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict ZErGuFYOpeM6qYu1g0bHGuir19DdPAdsLN7lDyyuETN5X1MsZJGQc4hgE5IRiqN

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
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

--
-- Name: tbaccesos tbaccesos_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbaccesos
    ADD CONSTRAINT tbaccesos_pkey PRIMARY KEY (idaccesso);


--
-- Name: tbauditoriaacceso tbauditoriaacceso_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriaacceso
    ADD CONSTRAINT tbauditoriaacceso_pkey PRIMARY KEY (idauditoriaacceso);


--
-- Name: tbauditoriadatos tbauditoriadatos_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriadatos
    ADD CONSTRAINT tbauditoriadatos_pkey PRIMARY KEY (idauditoria);


--
-- Name: tbconfiguracionescorreos tbconfiguracionescorreos_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbconfiguracionescorreos
    ADD CONSTRAINT tbconfiguracionescorreos_pkey PRIMARY KEY (idconfiguracioncorreo);


--
-- Name: tbgestionroles tbgestionroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionroles
    ADD CONSTRAINT tbgestionroles_pkey PRIMARY KEY (idgrol);


--
-- Name: tbgestionrolesroles tbgestionrolesroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionrolesroles
    ADD CONSTRAINT tbgestionrolesroles_pkey PRIMARY KEY (idgrolrol);


--
-- Name: tbgestionusuarios tbgestionusuarios_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuarios
    ADD CONSTRAINT tbgestionusuarios_pkey PRIMARY KEY (idgusuario);


--
-- Name: tbgestionusuariosroles tbgestionusuariosroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuariosroles
    ADD CONSTRAINT tbgestionusuariosroles_pkey PRIMARY KEY (idgusuariorol);


--
-- Name: tblogoinstituciones tblogoinstitucion_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tblogoinstituciones
    ADD CONSTRAINT tblogoinstitucion_pkey PRIMARY KEY (idlogoinstitucion);


--
-- Name: tbroles tbroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbroles
    ADD CONSTRAINT tbroles_pkey PRIMARY KEY (idrol);


--
-- Name: tbusuariosgestionusuarios tbusuariosgestionusuarios_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT tbusuariosgestionusuarios_pkey PRIMARY KEY (idusuariogusuario);


--
-- Name: tbusuariosroles tbusuariosroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosroles
    ADD CONSTRAINT tbusuariosroles_pkey PRIMARY KEY (idusuariorol);


--
-- Name: tbusuariosgestionusuarios uk57j9nq9utof2gxbjxg7yrybtg; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT uk57j9nq9utof2gxbjxg7yrybtg UNIQUE (idusuario);


--
-- Name: tbaccesos ukb5cd2594jombcg1isa946w8gg; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbaccesos
    ADD CONSTRAINT ukb5cd2594jombcg1isa946w8gg UNIQUE (idusuario);


--
-- Name: tbusuariosgestionusuarios ukksjiaq127rle1e087xolsrg2v; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT ukksjiaq127rle1e087xolsrg2v UNIQUE (idgusuario);


--
-- Name: tbgestionusuarios uknjqsroq2c5wc6j1hmu9afu61y; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuarios
    ADD CONSTRAINT uknjqsroq2c5wc6j1hmu9afu61y UNIQUE (usuario);


--
-- PostgreSQL database dump complete
--

\unrestrict ZErGuFYOpeM6qYu1g0bHGuir19DdPAdsLN7lDyyuETN5X1MsZJGQc4hgE5IRiqN

-- restricciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict sNdc5TCIry2RenzIVktF0buP2ZJzZxDC40TFlODYIaATe65QZzYZxA12JPuhiOf

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tbasignaturacarreras fk_asignatiracarrera_carrera; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbasignaturacarreras
    ADD CONSTRAINT fk_asignatiracarrera_carrera FOREIGN KEY (idcarrera) REFERENCES academico.tbcarreras(idcarrera);


--
-- Name: tbasignaturacarreras fk_asignaturacarrera_asignatura; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbasignaturacarreras
    ADD CONSTRAINT fk_asignaturacarrera_asignatura FOREIGN KEY (idasignatura) REFERENCES academico.tbasignaturas(idasignatura);


--
-- Name: tbcarreras fk_carrera_areacademica; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcarreras
    ADD CONSTRAINT fk_carrera_areacademica FOREIGN KEY (idareaacademica) REFERENCES academico.tbareasacademicas(idareaacademica);


--
-- Name: tbcarreras fk_carrera_modalidad; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcarreras
    ADD CONSTRAINT fk_carrera_modalidad FOREIGN KEY (idmodalidad) REFERENCES academico.tbmodalidades(idmodalidad);


--
-- Name: tbclases fk_clases_asignaturas; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT fk_clases_asignaturas FOREIGN KEY (idasignatura) REFERENCES academico.tbasignaturas(idasignatura);


--
-- Name: tbclases fk_clases_docentes; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT fk_clases_docentes FOREIGN KEY (iddocente) REFERENCES academico.tbdocentes(iddocente);


--
-- Name: tbclases fk_clases_periodos; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT fk_clases_periodos FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbcoordinaciones fk_coordinaciones_carreras; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcoordinaciones
    ADD CONSTRAINT fk_coordinaciones_carreras FOREIGN KEY (idcarrera) REFERENCES academico.tbcarreras(idcarrera);


--
-- Name: tbcoordinaciones fk_coordinaciones_usuarios; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcoordinaciones
    ADD CONSTRAINT fk_coordinaciones_usuarios FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbdetallematricula fk_detallematricula_asignaturas; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdetallematricula
    ADD CONSTRAINT fk_detallematricula_asignaturas FOREIGN KEY (idasignatura) REFERENCES academico.tbasignaturas(idasignatura);


--
-- Name: tbdetallematricula fk_detallematricula_matriculas; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdetallematricula
    ADD CONSTRAINT fk_detallematricula_matriculas FOREIGN KEY (idmatricula) REFERENCES academico.tbmatriculas(idmatricula);


--
-- Name: tbclases fk_detallematricula_paralelo; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT fk_detallematricula_paralelo FOREIGN KEY (idparalelo) REFERENCES academico.tbparalelos(idparalelo);


--
-- Name: tbdetallematricula fk_detallematricula_paralelo; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdetallematricula
    ADD CONSTRAINT fk_detallematricula_paralelo FOREIGN KEY (idparalelo) REFERENCES academico.tbparalelos(idparalelo);


--
-- Name: tbdocentes fk_docentes_usuarios; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdocentes
    ADD CONSTRAINT fk_docentes_usuarios FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbestudiantes fk_estudiantes_carreras; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbestudiantes
    ADD CONSTRAINT fk_estudiantes_carreras FOREIGN KEY (idcarrera) REFERENCES academico.tbcarreras(idcarrera);


--
-- Name: tbestudiantes fk_estudiantes_usuarios; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbestudiantes
    ADD CONSTRAINT fk_estudiantes_usuarios FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbhorarioclases fk_horarioclases_clases; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases
    ADD CONSTRAINT fk_horarioclases_clases FOREIGN KEY (idclases) REFERENCES academico.tbclases(idclase);


--
-- Name: tbhorarioclases fk_horarioclases_franjas; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases
    ADD CONSTRAINT fk_horarioclases_franjas FOREIGN KEY (idfranjahorario) REFERENCES academico.tbfranjashorarias(idfranjahoraria);


--
-- Name: tbhorarioclases fk_horarioclases_periodos; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases
    ADD CONSTRAINT fk_horarioclases_periodos FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbmatriculas fk_matriculas_estudiantes; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbmatriculas
    ADD CONSTRAINT fk_matriculas_estudiantes FOREIGN KEY (idestudiante) REFERENCES academico.tbestudiantes(idestudiante);


--
-- Name: tbmatriculas fk_matriculas_periodos; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbmatriculas
    ADD CONSTRAINT fk_matriculas_periodos FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbareasacademicas fk_tbareasacademicas_tbinstituciones; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbareasacademicas
    ADD CONSTRAINT fk_tbareasacademicas_tbinstituciones FOREIGN KEY (idinstitucion) REFERENCES general.tbinstituciones(idinstitucion);


--
-- PostgreSQL database dump complete
--

\unrestrict sNdc5TCIry2RenzIVktF0buP2ZJzZxDC40TFlODYIaATe65QZzYZxA12JPuhiOf

-- restricciones; esquema: general
--
-- PostgreSQL database dump
--

\restrict XTvXJQnBTWnVfgUpdMTDnZ8vFYyJh22V85BVY8xTfVRBGryHiDjmuJEpyA3MmlI

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tbnotificaciones fk_notificacion_refuerzoprogramado; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbnotificaciones
    ADD CONSTRAINT fk_notificacion_refuerzoprogramado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbnotificaciones fk_notificacion_usuario; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbnotificaciones
    ADD CONSTRAINT fk_notificacion_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbpreferencias fk_preferencias_canal; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbpreferencias
    ADD CONSTRAINT fk_preferencias_canal FOREIGN KEY (idcanalnotificacion) REFERENCES general.tbcanalesnotificaciones(idcanalnotificacion);


--
-- Name: tbpreferencias fk_preferencias_usuario; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbpreferencias
    ADD CONSTRAINT fk_preferencias_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbprogramacionrespaldo fk_programacionrespaldo_usuario; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbprogramacionrespaldo
    ADD CONSTRAINT fk_programacionrespaldo_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbusuarios fk_usuario_genero; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbusuarios
    ADD CONSTRAINT fk_usuario_genero FOREIGN KEY (idgenero) REFERENCES general.tbgeneros(idgenero);


--
-- Name: tbusuarios fk_usuario_institucion; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbusuarios
    ADD CONSTRAINT fk_usuario_institucion FOREIGN KEY (idinstitucion) REFERENCES general.tbinstituciones(idinstitucion);


--
-- PostgreSQL database dump complete
--

\unrestrict XTvXJQnBTWnVfgUpdMTDnZ8vFYyJh22V85BVY8xTfVRBGryHiDjmuJEpyA3MmlI

-- restricciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict jj2Zfszi6cCddULEO3ux5ztfgiCEhtz7rFaBqpc4DhWBC7xIrCXPnYdD6eBIQvx

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tbareastrabajos fk_areatrabajo_areaacademica; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbareastrabajos
    ADD CONSTRAINT fk_areatrabajo_areaacademica FOREIGN KEY (idareaacademica) REFERENCES academico.tbareasacademicas(idareaacademica);


--
-- Name: tbareastrabajos fk_areatrabajo_tipoareatrabajo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbareastrabajos
    ADD CONSTRAINT fk_areatrabajo_tipoareatrabajo FOREIGN KEY (idtipoareatrabajo) REFERENCES reforzamiento.tbtiposareastrabajos(idtipoareatrabajo);


--
-- Name: tbasistenciasrefuerzos fk_asistencia_participante; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbasistenciasrefuerzos
    ADD CONSTRAINT fk_asistencia_participante FOREIGN KEY (idparticipante) REFERENCES reforzamiento.tbparticipantes(idparticipante);


--
-- Name: tbasistenciasrefuerzos fk_asistencia_programado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbasistenciasrefuerzos
    ADD CONSTRAINT fk_asistencia_programado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado) NOT VALID;


--
-- Name: tbdetallesrefuerzosprogramadas fk_detallerefuerzoprogramado_refuerzoprogramado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdetallesrefuerzosprogramadas
    ADD CONSTRAINT fk_detallerefuerzoprogramado_refuerzoprogramado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbdetallesrefuerzosprogramadas fk_detallerefuerzoprogramado_solicitudrefuerzo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdetallesrefuerzosprogramadas
    ADD CONSTRAINT fk_detallerefuerzoprogramado_solicitudrefuerzo FOREIGN KEY (idsolicitudrefuerzo) REFERENCES reforzamiento.tbsolicitudesrefuerzos(idsolicitudrefuerzo);


--
-- Name: tbdisponibilidaddocente fk_disp_docente; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT fk_disp_docente FOREIGN KEY (iddocente) REFERENCES academico.tbdocentes(iddocente);


--
-- Name: tbdisponibilidaddocente fk_disp_franja; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT fk_disp_franja FOREIGN KEY (idfranjahoraria) REFERENCES academico.tbfranjashorarias(idfranjahoraria);


--
-- Name: tbdisponibilidaddocente fk_disp_periodo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT fk_disp_periodo FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbgestorareastrabajos fk_gestorareatrabajo_areaacademica; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbgestorareastrabajos
    ADD CONSTRAINT fk_gestorareatrabajo_areaacademica FOREIGN KEY (idareaacademica) REFERENCES academico.tbareasacademicas(idareaacademica);


--
-- Name: tbgestorareastrabajos fk_gestorareatrabajo_usuario; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbgestorareastrabajos
    ADD CONSTRAINT fk_gestorareatrabajo_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbparticipantes fk_participantes_estudiante; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbparticipantes
    ADD CONSTRAINT fk_participantes_estudiante FOREIGN KEY (idestudiante) REFERENCES academico.tbestudiantes(idestudiante);


--
-- Name: tbparticipantes fk_participantes_solicitud; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbparticipantes
    ADD CONSTRAINT fk_participantes_solicitud FOREIGN KEY (idsolicitudrefuerzo) REFERENCES reforzamiento.tbsolicitudesrefuerzos(idsolicitudrefuerzo);


--
-- Name: tbrefuerzospresenciales fk_presencial_areatrabajo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzospresenciales
    ADD CONSTRAINT fk_presencial_areatrabajo FOREIGN KEY (idareatrabajo) REFERENCES reforzamiento.tbareastrabajos(idareatrabajo);


--
-- Name: tbrefuerzospresenciales fk_presencial_programado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzospresenciales
    ADD CONSTRAINT fk_presencial_programado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbrefuerzospresenciales fk_presencial_tipoareatrabajo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzospresenciales
    ADD CONSTRAINT fk_presencial_tipoareatrabajo FOREIGN KEY (idtipoareatrabajo) REFERENCES reforzamiento.tbtiposareastrabajos(idtipoareatrabajo);


--
-- Name: tbrecursosrefuerzosprogramados fk_recursosolicitudrefuerzo_refuerzoprogramado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrecursosrefuerzosprogramados
    ADD CONSTRAINT fk_recursosolicitudrefuerzo_refuerzoprogramado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbrecursossolicitudesrefuerzos fk_recursosolicitudrefuerzo_solicitudrefuerzo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrecursossolicitudesrefuerzos
    ADD CONSTRAINT fk_recursosolicitudrefuerzo_solicitudrefuerzo FOREIGN KEY (idsolicitudrefuerzo) REFERENCES reforzamiento.tbsolicitudesrefuerzos(idsolicitudrefuerzo);


--
-- Name: tbrefuerzosprogramados fk_refuerzoprogramado_estadorefuerzoprogramado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT fk_refuerzoprogramado_estadorefuerzoprogramado FOREIGN KEY (idestadorefuerzoprogramado) REFERENCES reforzamiento.tbestadosrefuerzosprogramados(idestadorefuerzoprogramado);


--
-- Name: tbrefuerzosprogramados fk_refuerzoprogramado_franjahoraria; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT fk_refuerzoprogramado_franjahoraria FOREIGN KEY (idfranjahoraria) REFERENCES academico.tbfranjashorarias(idfranjahoraria);


--
-- Name: tbrefuerzosprogramados fk_refuerzoprogramado_modalidad; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT fk_refuerzoprogramado_modalidad FOREIGN KEY (idmodalidad) REFERENCES academico.tbmodalidades(idmodalidad);


--
-- Name: tbrefuerzosprogramados fk_refuerzoprogramado_tiposesion; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT fk_refuerzoprogramado_tiposesion FOREIGN KEY (idtiposesion) REFERENCES reforzamiento.tbtipossesiones(idtiposesion);


--
-- Name: tbrefuerzosrealizados fk_refuerzorealizado_refuerzoprogramado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosrealizados
    ADD CONSTRAINT fk_refuerzorealizado_refuerzoprogramado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbsolicitudesrefuerzos fk_sol_franja_preferida; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_sol_franja_preferida FOREIGN KEY (idfranjahoraria_preferida) REFERENCES academico.tbfranjashorarias(idfranjahoraria);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_asignatura; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_asignatura FOREIGN KEY (idasignatura) REFERENCES academico.tbasignaturas(idasignatura);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_docente; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_docente FOREIGN KEY (iddocente) REFERENCES academico.tbdocentes(iddocente);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_estadosolicitudrefuerzo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_estadosolicitudrefuerzo FOREIGN KEY (idestadosolicitudrefuerzo) REFERENCES reforzamiento.tbestadossolicitudesrefuerzos(idestadosolicitudrefuerzo);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_estudiante; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_estudiante FOREIGN KEY (idestudiante) REFERENCES academico.tbestudiantes(idestudiante);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_periodo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_periodo FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_tiposesion; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_tiposesion FOREIGN KEY (idtiposesion) REFERENCES reforzamiento.tbtipossesiones(idtiposesion);


--
-- PostgreSQL database dump complete
--

\unrestrict jj2Zfszi6cCddULEO3ux5ztfgiCEhtz7rFaBqpc4DhWBC7xIrCXPnYdD6eBIQvx

-- restricciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict HoZ1aMpEK8TgU77mZFCCQ75YBt6e4mzXkJ6Ksb6SAELdomm34W4Z8r6NQ5h96Mh

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tbaccesos fk_acceso_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbaccesos
    ADD CONSTRAINT fk_acceso_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbauditoriaacceso fk_auditacceso_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriaacceso
    ADD CONSTRAINT fk_auditacceso_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbauditoriadatos fk_auditdatos_auditacceso; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriadatos
    ADD CONSTRAINT fk_auditdatos_auditacceso FOREIGN KEY (idauditoriaacceso) REFERENCES seguridad.tbauditoriaacceso(idauditoriaacceso);


--
-- Name: tbauditoriadatos fk_auditdatos_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriadatos
    ADD CONSTRAINT fk_auditdatos_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbconfiguracionescorreos fk_configuracionemail_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbconfiguracionescorreos
    ADD CONSTRAINT fk_configuracionemail_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbgestionrolesroles fk_gestionrolrol_gestionrol; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionrolesroles
    ADD CONSTRAINT fk_gestionrolrol_gestionrol FOREIGN KEY (idgrol) REFERENCES seguridad.tbgestionroles(idgrol);


--
-- Name: tbgestionrolesroles fk_gestionrolrol_rol; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionrolesroles
    ADD CONSTRAINT fk_gestionrolrol_rol FOREIGN KEY (idrol) REFERENCES seguridad.tbroles(idrol);


--
-- Name: tbgestionusuariosroles fk_gestionusuariorol_gestionrol; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuariosroles
    ADD CONSTRAINT fk_gestionusuariorol_gestionrol FOREIGN KEY (idgrol) REFERENCES seguridad.tbgestionroles(idgrol);


--
-- Name: tbgestionusuariosroles fk_gestionusuariorol_gestionusuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuariosroles
    ADD CONSTRAINT fk_gestionusuariorol_gestionusuario FOREIGN KEY (idgusuario) REFERENCES seguridad.tbgestionusuarios(idgusuario);


--
-- Name: tblogoinstituciones fk_logoinstitucion_institucion; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tblogoinstituciones
    ADD CONSTRAINT fk_logoinstitucion_institucion FOREIGN KEY (idinstitucion) REFERENCES general.tbinstituciones(idinstitucion);


--
-- Name: tbusuariosgestionusuarios fk_usuariogestionusuario_gestionusuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT fk_usuariogestionusuario_gestionusuario FOREIGN KEY (idgusuario) REFERENCES seguridad.tbgestionusuarios(idgusuario);


--
-- Name: tbusuariosgestionusuarios fk_usuariogestionusuario_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT fk_usuariogestionusuario_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbusuariosroles fk_usuariorol_rol; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosroles
    ADD CONSTRAINT fk_usuariorol_rol FOREIGN KEY (idrol) REFERENCES seguridad.tbroles(idrol);


--
-- Name: tbusuariosroles fk_usuariorol_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosroles
    ADD CONSTRAINT fk_usuariorol_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- PostgreSQL database dump complete
--

\unrestrict HoZ1aMpEK8TgU77mZFCCQ75YBt6e4mzXkJ6Ksb6SAELdomm34W4Z8r6NQ5h96Mh

