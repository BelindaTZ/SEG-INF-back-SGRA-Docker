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

