-- indices; esquema: academico
--
-- PostgreSQL database dump
--

\restrict CHy1JCxkUKUf5zNh8jsoQdBjVwcWb2AbT0CU6aCLjhEKvCMJq4vtdBWhLIzDMfa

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
-- Name: idx_tbasignaturacarreras_asignatura; Type: INDEX; Schema: academico; Owner: sgra_backup
--

CREATE INDEX idx_tbasignaturacarreras_asignatura ON academico.tbasignaturacarreras USING btree (idasignatura);


--
-- Name: idx_tbasignaturacarreras_carrera; Type: INDEX; Schema: academico; Owner: sgra_backup
--

CREATE INDEX idx_tbasignaturacarreras_carrera ON academico.tbasignaturacarreras USING btree (idcarrera);


--
-- Name: idx_tbclases_asignatura_paralelo_periodo; Type: INDEX; Schema: academico; Owner: sgra_backup
--

CREATE INDEX idx_tbclases_asignatura_paralelo_periodo ON academico.tbclases USING btree (idasignatura, idparalelo, idperiodo);


--
-- Name: idx_tbclases_docente_periodo; Type: INDEX; Schema: academico; Owner: sgra_backup
--

CREATE INDEX idx_tbclases_docente_periodo ON academico.tbclases USING btree (iddocente, idperiodo);


--
-- Name: idx_tbdetallematricula_asignatura; Type: INDEX; Schema: academico; Owner: sgra_backup
--

CREATE INDEX idx_tbdetallematricula_asignatura ON academico.tbdetallematricula USING btree (idasignatura);


--
-- Name: idx_tbdetallematricula_matricula; Type: INDEX; Schema: academico; Owner: sgra_backup
--

CREATE INDEX idx_tbdetallematricula_matricula ON academico.tbdetallematricula USING btree (idmatricula);


--
-- Name: idx_tbmatriculas_estudiante_periodo; Type: INDEX; Schema: academico; Owner: sgra_backup
--

CREATE INDEX idx_tbmatriculas_estudiante_periodo ON academico.tbmatriculas USING btree (idestudiante, idperiodo);


--
-- PostgreSQL database dump complete
--

\unrestrict CHy1JCxkUKUf5zNh8jsoQdBjVwcWb2AbT0CU6aCLjhEKvCMJq4vtdBWhLIzDMfa

