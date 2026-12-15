-- indices; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict z7dZmlI3kF0k1TUc40FJlLvaPtbRze4wPEVUjJpU54ukUAxctc2uNDnUgnFQNDd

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
-- Name: idx_tbasistencias_programado; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbasistencias_programado ON reforzamiento.tbasistenciasrefuerzos USING btree (idrefuerzoprogramado);


--
-- Name: idx_tbdetalles_programado; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbdetalles_programado ON reforzamiento.tbdetallesrefuerzosprogramadas USING btree (idrefuerzoprogramado);


--
-- Name: idx_tbdetalles_solicitud; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbdetalles_solicitud ON reforzamiento.tbdetallesrefuerzosprogramadas USING btree (idsolicitudrefuerzo);


--
-- Name: idx_tbparticipantes_estudiante; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbparticipantes_estudiante ON reforzamiento.tbparticipantes USING btree (idestudiante);


--
-- Name: idx_tbparticipantes_solicitud; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbparticipantes_solicitud ON reforzamiento.tbparticipantes USING btree (idsolicitudrefuerzo);


--
-- Name: idx_tbrecursosprog_programado; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbrecursosprog_programado ON reforzamiento.tbrecursosrefuerzosprogramados USING btree (idrefuerzoprogramado);


--
-- Name: idx_tbrecursossol_solicitud; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbrecursossol_solicitud ON reforzamiento.tbrecursossolicitudesrefuerzos USING btree (idsolicitudrefuerzo);


--
-- Name: idx_tbrefuerzospresenciales_programado; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbrefuerzospresenciales_programado ON reforzamiento.tbrefuerzospresenciales USING btree (idrefuerzoprogramado);


--
-- Name: idx_tbrefuerzosprogramados_estado; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbrefuerzosprogramados_estado ON reforzamiento.tbrefuerzosprogramados USING btree (idestadorefuerzoprogramado);


--
-- Name: idx_tbrefuerzosrealizados_programado; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbrefuerzosrealizados_programado ON reforzamiento.tbrefuerzosrealizados USING btree (idrefuerzoprogramado);


--
-- Name: idx_tbsolicitudes_asignatura; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbsolicitudes_asignatura ON reforzamiento.tbsolicitudesrefuerzos USING btree (idasignatura);


--
-- Name: idx_tbsolicitudes_creacion; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbsolicitudes_creacion ON reforzamiento.tbsolicitudesrefuerzos USING btree (fechahoracreacion);


--
-- Name: idx_tbsolicitudes_docente; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbsolicitudes_docente ON reforzamiento.tbsolicitudesrefuerzos USING btree (iddocente, idperiodo);


--
-- Name: idx_tbsolicitudes_estudiante; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbsolicitudes_estudiante ON reforzamiento.tbsolicitudesrefuerzos USING btree (idestudiante);


--
-- Name: idx_tbsolicitudes_periodo_estado; Type: INDEX; Schema: reforzamiento; Owner: sgra_backup
--

CREATE INDEX idx_tbsolicitudes_periodo_estado ON reforzamiento.tbsolicitudesrefuerzos USING btree (idperiodo, idestadosolicitudrefuerzo);


--
-- PostgreSQL database dump complete
--

\unrestrict z7dZmlI3kF0k1TUc40FJlLvaPtbRze4wPEVUjJpU54ukUAxctc2uNDnUgnFQNDd

