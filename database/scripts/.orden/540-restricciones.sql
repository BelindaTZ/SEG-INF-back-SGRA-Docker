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

