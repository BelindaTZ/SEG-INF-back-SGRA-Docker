-- datos; esquema: -
--
-- PostgreSQL database dump
--

\restrict 5jOoPYXxUph2wgv7IJo4YEbcmLvzuhx3FK3mo4I0j9kLutEeejFnblCdj0qscF4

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
-- Data for Name: tbareasacademicas; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbareasacademicas (idareaacademica, abreviatura, ubicacion, nombre, estado, idinstitucion) FROM stdin;
1	FCCDD     	Campus Central	Facultad de Ciencias de la Computación y Diseño Digital	t	1
\.


--
-- Data for Name: tbasignaturacarreras; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbasignaturacarreras (idasignaturacarrera, estado, idcarrera, idasignatura) FROM stdin;
\.


--
-- Data for Name: tbasignaturas; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbasignaturas (idasignatura, semestre, estado, asignatura) FROM stdin;
8	1	t	INGLES VI
1	5	t	ADMINISTRACIÓN DE BASES DE DATOS
2	5	t	APLICACIONES WEB
3	5	t	DISEÑO Y ARQUITECTURA DE SOFTWARE
4	5	t	INGLES V
5	5	t	MODELOS MATEMÁTICOS Y SIMULACIÓN
6	5	t	VERIFICACIÓN Y VALIDACIÓN DE SOFTWARE
7	4	t	INVESTIGACIÓN DE OPERACIONES
\.


--
-- Data for Name: tbcarreras; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbcarreras (idcarrera, nombrecarrera, semestres, estado, idareaacademica, idmodalidad) FROM stdin;
1	Ingeniería en Software	10	t	1	1
\.


--
-- Data for Name: tbclases; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbclases (idclase, estado, idparalelo, idperiodo, idasignatura, iddocente) FROM stdin;
1	t	2	1	5	1
2	t	2	1	1	1
3	t	1	1	1	1
4	t	2	1	4	1
5	t	1	1	4	1
6	t	2	1	8	1
7	t	2	1	3	1
8	t	1	1	3	1
9	t	2	1	2	1
10	t	1	1	2	1
11	t	1	1	5	1
12	t	2	1	6	1
13	t	1	1	6	1
\.


--
-- Data for Name: tbcoordinaciones; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbcoordinaciones (idcoordinacion, estado, idcarrera, idusuario) FROM stdin;
1	t	1	2
\.


--
-- Data for Name: tbdetallematricula; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbdetallematricula (iddetallematricula, estado, idparalelo, idmatricula, idasignatura) FROM stdin;
1	t	1	1	1
2	t	1	1	2
3	t	1	1	3
4	t	1	1	4
5	t	1	1	5
6	t	1	1	6
7	t	2	2	1
8	t	2	2	2
9	t	2	2	3
10	t	2	2	4
11	t	2	2	5
12	t	2	2	6
13	t	2	3	7
14	t	2	3	1
15	t	2	3	2
16	t	2	3	3
17	t	2	3	4
18	t	2	3	6
19	t	1	4	1
20	t	1	4	2
21	t	1	4	3
22	t	1	4	5
23	t	1	4	6
24	t	1	5	1
25	t	1	5	2
26	t	1	5	3
27	t	1	5	4
28	t	1	5	5
29	t	1	5	6
30	t	2	6	1
31	t	2	6	2
32	t	2	6	3
33	t	2	6	4
34	t	2	6	5
35	t	2	6	6
36	t	2	7	1
37	t	2	7	2
38	t	2	7	4
39	t	2	7	5
40	t	2	7	6
41	t	2	8	1
42	t	2	8	2
43	t	2	8	3
44	t	2	8	4
45	t	2	8	6
46	t	2	9	1
47	t	2	9	2
48	t	2	9	3
49	t	2	9	4
50	t	2	9	5
51	t	2	9	6
52	t	1	10	1
53	t	1	10	2
54	t	1	10	3
55	t	1	10	4
56	t	1	10	5
57	t	1	10	6
58	t	1	11	1
59	t	1	11	2
60	t	1	11	3
61	t	1	11	4
62	t	1	11	5
63	t	1	11	6
\.


--
-- Data for Name: tbdocentes; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbdocentes (iddocente, estado, idusuario) FROM stdin;
1	t	37
\.


--
-- Data for Name: tbestudiantes; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbestudiantes (idestudiante, estado, idcarrera, idusuario) FROM stdin;
1	t	1	15
2	t	1	16
3	t	1	17
4	t	1	18
5	t	1	19
6	t	1	20
7	t	1	21
8	t	1	22
9	t	1	23
10	t	1	24
11	t	1	25
\.


--
-- Data for Name: tbfranjashorarias; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbfranjashorarias (idfranjahoraria, horariofin, horainicio, estado) FROM stdin;
1	12:20:00	10:20:00	t
2	15:27:00	13:27:00	t
3	11:28:00	10:28:00	t
4	12:30:00	11:30:00	t
\.


--
-- Data for Name: tbhorarioclases; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbhorarioclases (idhorarioclases, idfranjahorario, idclases, idperiodo, dia, estado) FROM stdin;
\.


--
-- Data for Name: tbmatriculas; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbmatriculas (idmatricula, fechainscripcion, estado, idperiodo, idestudiante) FROM stdin;
1	2026-03-21	t	1	1
2	2026-03-21	t	1	2
3	2026-03-21	t	1	3
4	2026-03-21	t	1	4
5	2026-03-21	t	1	5
6	2026-03-21	t	1	6
7	2026-03-21	t	1	7
8	2026-03-21	t	1	8
9	2026-03-21	t	1	9
10	2026-03-21	t	1	10
11	2026-03-21	t	1	11
\.


--
-- Data for Name: tbmodalidades; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbmodalidades (idmodalidad, modalidad, estado) FROM stdin;
1	Presencial	t
2	Virtual	t
\.


--
-- Data for Name: tbparalelos; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbparalelos (idparalelo, estado, paralelo) FROM stdin;
1	t	B    
2	t	A    
\.


--
-- Data for Name: tbperiodos; Type: TABLE DATA; Schema: academico; Owner: sgra_backup
--

COPY academico.tbperiodos (idperiodo, fechafin, periodo, fechainicio, estado) FROM stdin;
1	2026-06-30	SPA 2026	2026-03-20	f
2	2027-01-31	PPA-2027	2026-11-16	t
\.


--
-- Data for Name: tbcanalesnotificaciones; Type: TABLE DATA; Schema: general; Owner: sgra_backup
--

COPY general.tbcanalesnotificaciones (idcanalnotificacion, nombrecanal, estado) FROM stdin;
1	Gmail	t
\.


--
-- Data for Name: tbconfigrespaldolocal; Type: TABLE DATA; Schema: general; Owner: sgra_backup
--

COPY general.tbconfigrespaldolocal (idconfigrespaldolocal, ruta, idusuario, fecha_configuracion) FROM stdin;
1	\\xc30d04070302476980198c2ec36d64d24201c9d086162602f1230c954408315cee55b57e716c3d0791f85d977f6c6bbcb01b861fcba6f02179dbdac950b4e485396d82af86c1af3479f23d01d78580423e6bd5	1	2026-03-21 21:13:47.040657
\.


--
-- Data for Name: tbgeneros; Type: TABLE DATA; Schema: general; Owner: sgra_backup
--

COPY general.tbgeneros (idgenero, nombregenero, estado) FROM stdin;
1	Masculino	t
2	Femenino	t
3	Otro	t
4	Therian	t
\.


--
-- Data for Name: tbinstituciones; Type: TABLE DATA; Schema: general; Owner: sgra_backup
--

COPY general.tbinstituciones (idinstitucion, nombreinstitucion, estado) FROM stdin;
1	Universidad Técnica Estatal de Quevedo	t
2	Universidad Tecnica de Loja	t
\.


--
-- Data for Name: tbnotificaciones; Type: TABLE DATA; Schema: general; Owner: sgra_backup
--

COPY general.tbnotificaciones (idnotificacion, fechaenvio, mensaje, titulo, idusuario, idrefuerzoprogramado) FROM stdin;
\.


--
-- Data for Name: tbpreferencias; Type: TABLE DATA; Schema: general; Owner: sgra_backup
--

COPY general.tbpreferencias (idpreferencia, anticipacionrecordatorio, idcanalnotificacion, idusuario) FROM stdin;
1	15	1	24
2	15	1	37
\.


--
-- Data for Name: tbprogramacionrespaldo; Type: TABLE DATA; Schema: general; Owner: sgra_backup
--

COPY general.tbprogramacionrespaldo (idprogramacionrespaldo, habilitado, frecuencia, dia_semana, dia_mes, hora, minuto, fecha_ultima_ejecucion, resultado_ultima_ejecucion, fecha_creacion, idusuario, meses) FROM stdin;
1	t	DIARIO	MON	1	21	14	\N	\N	2026-03-21 21:14:03.632619	1	*
2	t	DIARIO	MON	1	21	17	2026-03-21 21:17:44.3836	OK: sgra_20260321_211700_485.zip	2026-03-21 21:16:05.358415	1	*
\.


--
-- Data for Name: tbusuarios; Type: TABLE DATA; Schema: general; Owner: sgra_backup
--

COPY general.tbusuarios (idusuario, correo, nombres, identificador, apellidos, telefono, idgenero, idinstitucion) FROM stdin;
1	blombeidae@uteq.edu.ec	Bryan Humberto	1206687145	Lombeida Escaleras	0000000000	1	1
2	mmunozv6@uteq.edu.ec	Melanie Michelle	1207562172	Muñoz Vera	0000000001	2	1
3	pperezg@uteq.edu.ec	Pedro	0900000001	Pérez García	0000000002	1	1
37	kcoronelg2@uteq.edu.ec	KHRIZ ALEXANDER	DOC1788535	CORONEL GOMEZ	0000000000	1	1
15	nbonea@uteq.edu.ec	NIURCA SCARLETH	0605414374	BONE ARROYO	0998975399	1	1
16	kespanav@uteq.edu.ec	KENNY ISAIAS	1208867794	ESPAÑA VERA	0998975399	2	1
17	dgarcias2@uteq.edu.ec	DIEGO FERNANDO	1207531995	GARCIA SALTOS	0998975399	2	1
18	rgarcias6@uteq.edu.ec	ROGER STEVEN	1250300512	GARCIA SANGOQUIZA	0998975399	2	1
19	cmaciasv4@uteq.edu.ec	CESAR ABRAHAN	1250503305	MACIAS VASQUEZ	0998975399	2	1
20	cmanotoaa@uteq.edu.ec	CARLOS ALEXANDER	1206161513	MANOTOA ALAVA	0998975399	2	1
21	lpacap@uteq.edu.ec	LUIS ALBERTO	1251252225	PACA PILATAZA	0998975399	2	1
22	lquinteror@uteq.edu.ec	LUIS DAVID	1250689971	QUINTERO RICO	0998975399	2	1
23	dsanchezv@uteq.edu.ec	DARWIN JOEL	1250997713	SANCHEZ VERA	0998975399	2	1
24	btoaquizaz@uteq.edu.ec	BELINDA BETZABETH	1207120328	TOAQUIZA ZAMBRANO	0998975399	1	1
25	lzambranop6@uteq.edu.ec	LUIS MARIO	0651080749	ZAMBRANO PARRAGA	0998975399	2	1
\.


--
-- Data for Name: tbareastrabajos; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbareastrabajos (idareatrabajo, numeroarea, disponibilidad, capacidad, planta, areatrabajo, idareaacademica, idtipoareatrabajo) FROM stdin;
1	123AL	D	30	1	Aula 123	1	1
2	124AL	D	30	1	Aula 124	1	1
3	125AL	D	30	1	Aula 125	1	1
4	126AL	D	30	1	Aula 126	1	1
5	13LAB	D	25	2	Laboratorio 123	1	2
6	14LAB	D	25	2	Laboratorio 124	1	2
7	15LAB	D	25	2	Laboratorio 125	1	2
\.


--
-- Data for Name: tbasistenciasrefuerzos; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbasistenciasrefuerzos (idasistencia, asistencia, idparticipante, idrefuerzoprogramado) FROM stdin;
2	f	1	2
1	t	3	1
\.


--
-- Data for Name: tbdetallesrefuerzosprogramadas; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbdetallesrefuerzosprogramadas (iddetallerefuerzoprogramado, estado, idsolicitudrefuerzo, idrefuerzoprogramado) FROM stdin;
1	t	2	1
2	t	1	2
\.


--
-- Data for Name: tbdisponibilidaddocente; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbdisponibilidaddocente (iddisponibilidad, iddocente, idperiodo, diasemana, idfranjahoraria, estado) FROM stdin;
\.


--
-- Data for Name: tbestadosrefuerzosprogramados; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbestadosrefuerzosprogramados (idestadorefuerzoprogramado, estadorefuerzoprogramado, estado) FROM stdin;
1	Espera espacio	t
2	Reprogramado	t
3	Realizado	t
4	Cancelado	t
5	Programado	t
\.


--
-- Data for Name: tbestadossolicitudesrefuerzos; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbestadossolicitudesrefuerzos (idestadosolicitudrefuerzo, nombreestado, estado) FROM stdin;
1	Pendiente	t
2	Aceptada	t
3	Rechazada	t
4	Cancelada	t
5	Completada	t
\.


--
-- Data for Name: tbgestorareastrabajos; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbgestorareastrabajos (idgestorareatrabajo, planta, estado, idareaacademica, idusuario) FROM stdin;
1	Planta Baja	t	1	3
\.


--
-- Data for Name: tbparticipantes; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbparticipantes (idparticipante, participacion, idsolicitudrefuerzo, idestudiante) FROM stdin;
1	t	1	10
2	f	1	11
3	t	2	10
4	t	3	10
\.


--
-- Data for Name: tbrecursosrefuerzosprogramados; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbrecursosrefuerzosprogramados (idrecursorefuerzoprogramado, urlarchivorefuerzoprogramado, idrefuerzoprogramado) FROM stdin;
1	https://sgrastorage2026.blob.core.windows.net/archivos-sgra/formulario-mm1.pdf	1
\.


--
-- Data for Name: tbrecursossolicitudesrefuerzos; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbrecursossolicitudesrefuerzos (idrecursosolicitudrefuerzo, urlarchivosolicitudrefuerzo, idsolicitudrefuerzo) FROM stdin;
1	https://sgrastorage2026.blob.core.windows.net/archivos-sgra/161175188%20%281%29.jpg	1
\.


--
-- Data for Name: tbrefuerzospresenciales; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbrefuerzospresenciales (idrefuerzopresencial, estado, idrefuerzoprogramado, idareatrabajo, idtipoareatrabajo) FROM stdin;
1	t	2	\N	1
\.


--
-- Data for Name: tbrefuerzosprogramados; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbrefuerzosprogramados (idrefuerzoprogramado, duracionestimado, fechacreacion, motivo, idmodalidad, idestadorefuerzoprogramado, idtiposesion, idfranjahoraria, fechaprogramadarefuerzo) FROM stdin;
1	02:00:00	2026-03-21 21:27:13.572146	\N	2	3	1	2	2026-03-22
2	01:00:00	2026-03-21 21:27:56.668441	\N	1	1	2	4	2026-11-22
\.


--
-- Data for Name: tbrefuerzosrealizados; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbrefuerzosrealizados (idrefuerzorealizado, duracion, observacion, estado, idrefuerzoprogramado) FROM stdin;
1	01:30:00	Ok	F	1
\.


--
-- Data for Name: tbsolicitudesrefuerzos; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbsolicitudesrefuerzos (idsolicitudrefuerzo, fechahoracreacion, motivo, idperiodo, idestadosolicitudrefuerzo, idtiposesion, idestudiante, idasignatura, iddocente, diasemana_preferida, idfranjahoraria_preferida) FROM stdin;
1	2026-03-21 21:22:12.125195	Necesitamos ayuda en la materia de base de datos, específicamente en el tema de la concurrencia. Nuestro grupo está teniendo dificultades para entender y aplicar este concepto. La tutoría nos permitiría aclarar dudas y mejorar nuestra comprensión.	1	2	2	10	2	1	\N	\N
2	2026-03-21 21:23:18.252094	Necesito un refuerzo urgente	1	5	1	10	1	1	\N	\N
3	2026-03-21 21:28:20.793862	Realizar un refuerzo	1	3	1	10	6	1	\N	\N
\.


--
-- Data for Name: tbtiposareastrabajos; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbtiposareastrabajos (idtipoareatrabajo, estado, tipoareatrabajo) FROM stdin;
1	t	Aula
2	t	Laboratorio
\.


--
-- Data for Name: tbtipossesiones; Type: TABLE DATA; Schema: reforzamiento; Owner: sgra_backup
--

COPY reforzamiento.tbtipossesiones (idtiposesion, tiposesion, estado) FROM stdin;
1	Individual	t
2	Grupal	t
\.


--
-- Data for Name: tbaccesos; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbaccesos (idaccesso, contrasena, estado, nombreusuario, idusuario) FROM stdin;
2	$2a$12$rWn4GqclV6Acbfy.zLv0T.FBRyQuBFYprnwEj1uHBM0ObaeFVq1Na	A	mmunozv6	2
3	$2a$12$Nm9fHALjhN5lMfRMBO5zYuCpMPA2MH9Fyo53lt9qp.zpbEy5MxTva	A	pperezg	3
4	$2a$12$10VgoXvNhz0LaSjsxdbLI.yBWK.Y3kNjep1PJUHDVhV1ObjOmoiKm	C	nbonea	15
5	$2a$12$OAFOG29pTcBcJAPnnKElOebdYZnEk7IETNHXJ4hOcq4Fxj2tstY0e	C	kespanav	16
6	$2a$12$3EU6HJ.azXt.Tj/FDalapeM.uzOniHz4n0Js.xksV9BKVgQGsfKmu	C	dgarcias	17
8	$2a$12$A46GKZg55fLH8S38BfxezugWr82c/tgkvjXUU77tSw9e7QrMpXlQa	C	cmaciasv	19
10	$2a$12$GsM0e9TehR1aAG6RJ26diucfURV6C3FtXwaW83NrCG2N9fkxEl9ri	C	cmanotoaa	20
12	$2a$12$/zVajJuuJ0WyDNZp3mR8NeXxIiVe9HnoznlosrSRnAgerlzOG69b.	C	lpacap	21
13	$2a$12$ZnzAM.CnXHAM062rdDes7eNj7hSz2EssYangQPiQONpa5hZH/.AeS	C	lquinteror	22
15	$2a$12$ZuKonbjtb3OiXYavQRuSjOPsZ7u8BTXejfg89X/qzehHQ7OrQd0X2	C	dsanchezv	23
7	$2a$12$xIfnYIvZpf33sDUcNTDVC.S7IxPglxSY/KaSnmJ82PZTsfrj7J82a	C	rgarcias	18
17	$2a$12$e6/3TFUsp3rPXWUVYWrw6uq7Pnb4EQ/Uvh8bbyhyhytr4QCncR9LO	C	lzambranop	25
18	$2a$12$g41vM/9DnGiHw020FupolO3OYIqSoZtiMa0.25lxHs2K6ma/mFFjO	A	kcoronelg	37
1	$2a$12$wJdVi8C.jqUX0IVnZZ5G7.hbanmzhW8AIORI.JImvSFLU2Sarzxg2	A	blombeidae	1
16	$2a$12$sS/mS.tIdRWNpRXV7VR/UuJUUXhA9zbD6I5kKjXweWf5RLAZd00IW	A	btoaquizaz	24
\.


--
-- Data for Name: tbauditoriaacceso; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbauditoriaacceso (idauditoriaacceso, idusuario, direccionip, navegador, fechaacceso, accion, sesion, so, fechacierre) FROM stdin;
3	1	181.199.103.100	Chrome/146.0.0.0	2026-03-21 19:25:21.438351	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCnRVAp6H04Dhw0lEBL5oBLvefSmNSFj0AG4bjgy5ecBQ1jgCb9uoyzZRAipzEE6FeXBB9\nqPuKOgjyCFus5LizdtHOW+pUdeuPxp2Kgee9POknWbQycFJLYP5J8O0=\n=safp\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 19:25:35.635419
4	1	181.199.103.100	Chrome/146.0.0.0	2026-03-21 20:46:09.533232	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCkWyLAIeh/SR+0lEBtPY47kz39HoJzb8OzOH1WzEDkcEFMBGz2aMMp+AbtagWksFlBtDj\ni8G5JnXRWtgrPewRrpc2jJP8Ktndmc4g1Cx0HqTi9JKwezqmbd9io6M=\n=ekUl\n-----END PGP MESSAGE-----\n	Windows	\N
5	2	181.199.63.25	Chrome/146.0.0.0	2026-03-21 20:50:19.516329	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC5z1F2GZ61+Nh0lEBgaCeoLNYJvLrUJTeVyhrQj+ALGo8z1GSmOXgeXrKgAkMqO+szwe2\ncBHJQ3/HOO8USDoTrPlKHCKSzHcySCy/WvzzIHWKq+WyXdZdDhHRYfw=\n=cu5+\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 20:59:04.603328
7	24	181.199.63.25	Chrome/146.0.0.0	2026-03-21 20:59:11.388657	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC38Oo6baYfSd/0lEBBFFQOukQTxFYWTQ3fHWyMih5YUu6zK4pIGUnV05yFWubLLrVIzM/\n1WVN/ydiOuwomktrGF0J0TVBGkwumTQ6nyMwwSklj1Tqmu29XZqcppw=\n=7id/\n-----END PGP MESSAGE-----\n	Windows	\N
6	2	45.163.207.3	Edge/146.0.0.0	2026-03-21 20:50:57.218501	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC0zL3U5so3bxt0lEB90JnULpHb1ElDmxaBciSlpuJrJwLCUCB7Lm2Nl3M2Sw08FsM3Q7o\ni2c4ElxfRZaMI79BitBPfHa1jnLFWHTaYzNqEIB0owhQoM+66zViVAM=\n=Ti77\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 20:59:22.12049
8	37	190.107.235.169	Chrome/146.0.0.0	2026-03-21 20:59:35.594955	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCb1YO77g7u1R70lEB6Oav07HiNYEEvDkO+5TIHZrYWbuVpKAqbOxLQZ7cKoKfsvP6UlSQ\nBh0SAdzgXhVHl4D7B3kkqbS+ZsjRGNysT1mnzNst2H1RbHDCRqxVT0Q=\n=8fPz\n-----END PGP MESSAGE-----\n	Windows	\N
10	37	190.107.235.169	Chrome/146.0.0.0	2026-03-21 21:00:40.184318	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCOxkEKH0MJsRq0lEBgXLWrf78v4a24bV1S9KSu6GcKEYT6hUolb6ASYSzXq0ZEGk3I7uV\nKrU9eGWNmJ/6bAPupiHodmI7JmxqaiwMCiFnkd3kxLnz6NBMztm2zXg=\n=77qJ\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:00:44.10644
12	2	45.163.207.3	Edge/146.0.0.0	2026-03-21 21:09:32.56792	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCBBtMv04fx2Rw0lEBhXur68As2iypYIGUuxHLHYrOQPZsPledgV2n1R696KMu7mkTNm+X\nsSR8SydZTEItEETM1iOjApS0IrVNy39VKRpng+Hk7AayH7pGeAZBlGw=\n=JTce\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:10:03.03282
9	24	181.199.63.25	Chrome/146.0.0.0	2026-03-21 20:59:39.724786	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMChfCyGEhvJ7h60lEBkiLcDxhdYww7DwxDMIKgQxI9vqWB+BljqIhmJRV7vv/QBmgTGcVQ\nWB0aeo6trSQ5rusMu+jbBjiztT7DI7yi89/Lr75jHVOz8AQJ8IupeIU=\n=fNJ1\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:10:37.907942
13	2	181.199.103.100	Edge/146.0.0.0	2026-03-21 21:10:43.357086	Cierre de sesion forzado	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCg/xfZDJKot9v0lEB2knXBPGRa9RoJ6EvPI3B0+7WMoQFxEbSk0IaCkLAV/TjLNdw5Ggy\n5XQ6cCcphL0h30ZrpwH/VYbvOw9SBaJTu9+MdXYL6WA/xKnDtTZukZ0=\n=yrYd\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:11:23.106076
15	25	181.198.13.106	Chrome/146.0.0.0	2026-03-21 21:19:03.304944	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCkE0YSXcOcshx0lEB+teLPdfON3EZxuD8AWmzFq/TII9ULTKl5fUn1xCuguqOME/K3zqA\nl2nQw9yh2MQQZOxnJnDG0RXOd5eVelKPlabcq0YfHsbZ3Ee7h0DLwPY=\n=O5Yl\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:19:40.557234
14	1	181.199.63.25	Chrome/146.0.0.0	2026-03-21 21:13:38.431095	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCdXn/umyvZ3Nv0lEBzzqCTDLytg8z1+qWpl2PiDjCfdk8dw+NjMU+KjWSxV2qdff4pDhm\nntmkylSG5S52B05PITUMDhBVyNR3hG4NKYCQNwuRNKMhfYewByP1jEg=\n=YTYR\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:19:47.238221
16	25	181.199.63.25	Chrome/146.0.0.0	2026-03-21 21:19:54.583631	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCG8PQ2ws73Fx/0lEB0VywxBfJk3FCPRQnYOMg7VEyfDOVj9F5W1Ea8ce3yIT/Cvt1DLJg\nBWUXZokXzI18JV/7D5aOF9hPNZFTIVRmFzPYpe39o/aVRnJKpXNpe04=\n=nPqN\n-----END PGP MESSAGE-----\n	Windows	\N
18	18	45.163.207.3	Edge/146.0.0.0	2026-03-21 21:22:57.980698	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCynkxhJXoxUh50lEBCZZvnKb8N+rEESMWrzvt9ySaVDQb3V5cGuq0lCShyvBdx5ZvP00z\nWPsIlrTIo9KXN055WQf3aRzh+Unm/2ha3SGxknh39tP10BOB/EzYkew=\n=xHHS\n-----END PGP MESSAGE-----\n	Windows	\N
17	24	181.198.13.106	Chrome/146.0.0.0	2026-03-21 21:20:13.964358	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCfhtpEe6GKaxn0lEBfKC3r9tsfGGo8mMNU457Hf5pWHkawNwBbCriliy8xysqml2dMJws\nR7fAbmxU+pCXfFYSCR/eexHhS8Z0L2ClcDGeLNxTvLQz8YRwLYHC99s=\n=haJ/\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:25:35.078608
11	37	190.107.235.169	Chrome/146.0.0.0	2026-03-21 21:09:28.796	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC4VMXNSL6hKB20lEBpfcuZ+8D/cjPN79TgV9XyVRJFkj3KJQSDoE3gFOCEdSModUtn7Jo\nta5E8BycSiFH0O+shPRqvqUULeWCRH9/TKS6s56/mKPh5c65XMlyup8=\n=vjdu\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:25:43.185585
19	37	190.107.235.169	Chrome/146.0.0.0	2026-03-21 21:25:47.559689	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCmPEPTdvOEMt50lEBZ+aeKOzXY0Hmy51Yvpv+OYQ1NUvdVSaL9BVv6Ny5r5dxNzJed6Bp\n/DWmzHItjW0NIgJD4ky9ZDGS36rIVEtO1l31JKUz1LNgVERJrM/genU=\n=Qcc+\n-----END PGP MESSAGE-----\n	Windows	\N
20	24	181.198.13.106	Chrome/146.0.0.0	2026-03-21 21:27:58.318319	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCL58kvlap1et20lEBYioJs1IJShTb+dze7+2tO9FXsagxNCKfnA9HXcp690eM4sV/N6SI\n63iaHrNO3O0KvhrbKi4PAuUA5zKjQxSJZxwgHcDpQC/bvINnn3oKSwc=\n=+udn\n-----END PGP MESSAGE-----\n	Windows	\N
21	37	190.107.235.169	Chrome/146.0.0.0	2026-03-21 21:29:49.231405	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCbItnIYxV2DNx0lEBlVxjtmctNxIjAXuIXDmLqTo8v9GAl1BiKS0y17tL9v0xH2s84yMh\nghR7gH05olU5Z7D2phb6HZ1td090tpqHfLoKDRYgCUE4H5stplnfIJ0=\n=gJ7Z\n-----END PGP MESSAGE-----\n	Windows	\N
22	3	181.199.103.100	Chrome/146.0.0.0	2026-03-21 21:34:24.172866	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCYrfElZtTDhtq0lEBAVR0SR7vBMjzVL/uf/GDCt72GYVApdR47vbKq7jJ39GEszXGQ8cy\nn0zs0dxScyTWgX4nXsGNbAtOxngIC76M68uuWY7rxqVfE2ZerO1ihCI=\n=kpXD\n-----END PGP MESSAGE-----\n	Windows	2026-03-21 21:38:29.069741
23	24	157.100.112.50	Chrome/151.0.0.0	2026-08-17 19:03:31.728376	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCDySTeG7j2Np+0lEBfhn9geQdMLnbKRdY8RDj77vpVn2AhDiDGGwNaQdCznmP18UlF9bK\nXtxgpJ98+Y0TyHqrkjITOeGESkch8GsFryUPRQfRFP0KBewJXMlEHBE=\n=6QAZ\n-----END PGP MESSAGE-----\n	Windows	\N
24	24	157.100.104.204	Chrome/157.0.0.0	2026-11-16 21:44:32.730375	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC/4XHVYyW8F150lEBWljiW8bjF7d6Am1YJYKyfH/jJOzA78TmNCmYab67TtDg1QwJDpHB\n6J42INRzfD0dOiWxJkQJFooTqbA6zb2swnOBFaatbktffmFdPvnuVb8=\n=S5oX\n-----END PGP MESSAGE-----\n	Windows	2026-11-16 21:59:30.2867
25	37	157.100.104.204	Chrome/157.0.0.0	2026-11-16 22:15:19.584131	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC97vxveJ8ATdy0lEBr2IzMiWXE7Zb2khLrYBahqGU/DT12qFk9aXteH60OMGeANmo47eZ\nR4f45aGHtF9bSvzrd1aLWl0rZ7fNugWnRKukfyY3XpNXJvx1ICfQguM=\n=ioRz\n-----END PGP MESSAGE-----\n	Windows	\N
26	1	181.199.61.36	Chrome/158.0.0.0	2026-11-21 11:13:57.486962	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCZXHlvR7sEQNx0lEB7aHfPzi2RE2U3JliPnVz7J1DHMTEaq9irfXCFyFCanlyf9Vo1CdK\n61wYxbc7U8QsI9sh8PquCPB7JYfYuDAO27VC2mNmrD/c+R0Ip2CJVfg=\n=0ku1\n-----END PGP MESSAGE-----\n	Linux	2026-11-21 11:23:56.319969
27	37	181.199.61.36	Chrome/158.0.0.0	2026-11-21 11:24:07.608461	Cierre de sesion	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCMGRCdeKPqzxo0lEBWfeoYvkeCk1CYKFTrXSBYJKb8U/Ai12IITMzIdzL3FHbs/oag5G8\n8pOkIn5aUXkFWxleUDlDc6aOIZ4mtOKkbGCXTBginJwl1yPk3KpbqxY=\n=W1uQ\n-----END PGP MESSAGE-----\n	Linux	2026-11-21 11:29:42.778761
28	24	181.199.61.36	Chrome/158.0.0.0	2026-11-21 11:43:12.327087	Acceso	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCaJTL/kkhN+Rt0lEBOmy3Xhl0gJDSd30/YyfpgcuzOtxP1jb/mLMWFm6z6Px6LlZfoFnM\n0Ggv5eEjML0TdP/jGroWfkfLcEKZQsBCimbxxff8qLYGtdzn+7IeEc4=\n=nVHt\n-----END PGP MESSAGE-----\n	Linux	\N
\.


--
-- Data for Name: tbauditoriadatos; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbauditoriadatos (idauditoria, idusuario, idauditoriaacceso, tablaafectada, fechahora, accion, datosnuevos, datosantiguos, idregistro) FROM stdin;
1	1	4	seguridad.tbconfiguracionescorreos	2026-03-21 20:49:59.999773	UPDATE	{"ssl": true, "estado": false, "idusuario": 1, "puertosmtp": 587, "correoemisor": "humescaleras@gmail.com", "servidorsmtp": "smtp.gmail.com", "nombreremitente": "Refuerzos académicos"}	{"ssl": true, "estado": true, "idusuario": 1, "puertosmtp": 587, "correoemisor": "humescaleras@gmail.com", "servidorsmtp": "smtp.gmail.com", "nombreremitente": "Refuerzos académicos"}	2
2	1	4	seguridad.tbconfiguracionescorreos	2026-03-21 20:49:59.999773	INSERT	{"ssl": true, "estado": true, "idusuario": 1, "puertosmtp": 587, "correoemisor": "brylombeida@gmail.com", "servidorsmtp": "smtp.gmail.com", "nombreremitente": "Refuerzos academicos"}	\N	3
3	1	4	academico.tbperiodos	2026-03-21 20:50:13.314359	INSERT	{"estado": true, "periodo": "SPA 2026", "fechafin": "2026-06-30", "fechainicio": "2026-03-20"}	\N	1
4	1	4	general.tbinstituciones	2026-03-21 20:51:22.006293	INSERT	{"estado": true, "nombreinstitucion": "Universidad Tecnica de Loja"}	\N	2
5	1	4	general.tbgeneros	2026-03-21 20:51:35.873797	INSERT	{"estado": true, "nombregenero": "Therian"}	\N	4
6	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 1, "fechainscripcion": "2026-03-21"}	\N	1
7	2	6	academico.tbasignaturas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "semestre": 5, "asignatura": "ADMINISTRACIÓN DE BASES DE DATOS"}	\N	1
8	2	6	academico.tbparalelos	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "paralelo": "B    "}	\N	1
9	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 1, "idasignatura": 1}	\N	1
10	2	6	academico.tbasignaturas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "semestre": 5, "asignatura": "APLICACIONES WEB"}	\N	2
11	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 1, "idasignatura": 2}	\N	2
12	2	6	academico.tbasignaturas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "semestre": 5, "asignatura": "DISEÑO Y ARQUITECTURA DE SOFTWARE"}	\N	3
13	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 1, "idasignatura": 3}	\N	3
14	2	6	academico.tbasignaturas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "semestre": 5, "asignatura": "INGLES V"}	\N	4
15	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 1, "idasignatura": 4}	\N	4
16	2	6	academico.tbasignaturas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "semestre": 5, "asignatura": "MODELOS MATEMÁTICOS Y SIMULACIÓN"}	\N	5
17	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 1, "idasignatura": 5}	\N	5
18	2	6	academico.tbasignaturas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "semestre": 5, "asignatura": "VERIFICACIÓN Y VALIDACIÓN DE SOFTWARE"}	\N	6
19	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 1, "idasignatura": 6}	\N	6
20	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "kespanav@uteq.edu.ec", "nombres": "KENNY ISAIAS", "idgenero": 2, "telefono": "0998975399", "apellidos": "ESPAÑA VERA", "identificador": "1208867794", "idinstitucion": 1}	{"correo": "kespanav@uteq.edu.ec", "nombres": "KENNY ISAIAS", "idgenero": 1, "telefono": "0998975399", "apellidos": "ESPAÑA VERA", "identificador": "1208867794", "idinstitucion": 1}	16
21	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 2, "fechainscripcion": "2026-03-21"}	\N	2
22	2	6	academico.tbparalelos	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "paralelo": "A    "}	\N	2
23	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 2, "idasignatura": 1}	\N	7
24	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 2, "idasignatura": 2}	\N	8
25	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 2, "idasignatura": 3}	\N	9
26	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 2, "idasignatura": 4}	\N	10
27	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 2, "idasignatura": 5}	\N	11
28	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 2, "idasignatura": 6}	\N	12
29	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "dgarcias2@uteq.edu.ec", "nombres": "DIEGO FERNANDO", "idgenero": 2, "telefono": "0998975399", "apellidos": "GARCIA SALTOS", "identificador": "1207531995", "idinstitucion": 1}	{"correo": "dgarcias2@uteq.edu.ec", "nombres": "DIEGO FERNANDO", "idgenero": 1, "telefono": "0998975399", "apellidos": "GARCIA SALTOS", "identificador": "1207531995", "idinstitucion": 1}	17
30	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 3, "fechainscripcion": "2026-03-21"}	\N	3
31	2	6	academico.tbasignaturas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "semestre": 4, "asignatura": "INVESTIGACIÓN DE OPERACIONES"}	\N	7
32	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 3, "idasignatura": 7}	\N	13
33	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 3, "idasignatura": 1}	\N	14
34	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 3, "idasignatura": 2}	\N	15
35	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 3, "idasignatura": 3}	\N	16
36	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 3, "idasignatura": 4}	\N	17
37	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 3, "idasignatura": 6}	\N	18
38	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "rgarcias6@uteq.edu.ec", "nombres": "ROGER STEVEN", "idgenero": 2, "telefono": "0998975399", "apellidos": "GARCIA SANGOQUIZA", "identificador": "1250300512", "idinstitucion": 1}	{"correo": "rgarcias6@uteq.edu.ec", "nombres": "ROGER STEVEN", "idgenero": 1, "telefono": "0998975399", "apellidos": "GARCIA SANGOQUIZA", "identificador": "1250300512", "idinstitucion": 1}	18
39	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 4, "fechainscripcion": "2026-03-21"}	\N	4
40	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 4, "idasignatura": 1}	\N	19
41	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 4, "idasignatura": 2}	\N	20
42	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 4, "idasignatura": 3}	\N	21
43	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 4, "idasignatura": 5}	\N	22
44	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 4, "idasignatura": 6}	\N	23
45	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "cmaciasv4@uteq.edu.ec", "nombres": "CESAR ABRAHAN", "idgenero": 2, "telefono": "0998975399", "apellidos": "MACIAS VASQUEZ", "identificador": "1250503305", "idinstitucion": 1}	{"correo": "cmaciasv4@uteq.edu.ec", "nombres": "CESAR ABRAHAN", "idgenero": 1, "telefono": "0998975399", "apellidos": "MACIAS VASQUEZ", "identificador": "1250503305", "idinstitucion": 1}	19
46	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 5, "fechainscripcion": "2026-03-21"}	\N	5
47	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 5, "idasignatura": 1}	\N	24
48	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 5, "idasignatura": 2}	\N	25
49	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 5, "idasignatura": 3}	\N	26
50	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 5, "idasignatura": 4}	\N	27
51	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 5, "idasignatura": 5}	\N	28
52	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 5, "idasignatura": 6}	\N	29
53	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "cmanotoaa@uteq.edu.ec", "nombres": "CARLOS ALEXANDER", "idgenero": 2, "telefono": "0998975399", "apellidos": "MANOTOA ALAVA", "identificador": "1206161513", "idinstitucion": 1}	{"correo": "cmanotoaa@uteq.edu.ec", "nombres": "CARLOS ALEXANDER", "idgenero": 1, "telefono": "0998975399", "apellidos": "MANOTOA ALAVA", "identificador": "1206161513", "idinstitucion": 1}	20
54	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 6, "fechainscripcion": "2026-03-21"}	\N	6
55	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 6, "idasignatura": 1}	\N	30
56	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 6, "idasignatura": 2}	\N	31
57	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 6, "idasignatura": 3}	\N	32
58	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 6, "idasignatura": 4}	\N	33
59	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 6, "idasignatura": 5}	\N	34
60	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 6, "idasignatura": 6}	\N	35
61	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "lpacap@uteq.edu.ec", "nombres": "LUIS ALBERTO", "idgenero": 2, "telefono": "0998975399", "apellidos": "PACA PILATAZA", "identificador": "1251252225", "idinstitucion": 1}	{"correo": "lpacap@uteq.edu.ec", "nombres": "LUIS ALBERTO", "idgenero": 1, "telefono": "0998975399", "apellidos": "PACA PILATAZA", "identificador": "1251252225", "idinstitucion": 1}	21
62	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 7, "fechainscripcion": "2026-03-21"}	\N	7
63	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 7, "idasignatura": 1}	\N	36
64	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 7, "idasignatura": 2}	\N	37
65	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 7, "idasignatura": 4}	\N	38
66	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 7, "idasignatura": 5}	\N	39
67	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 7, "idasignatura": 6}	\N	40
68	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "lquinteror@uteq.edu.ec", "nombres": "LUIS DAVID", "idgenero": 2, "telefono": "0998975399", "apellidos": "QUINTERO RICO", "identificador": "1250689971", "idinstitucion": 1}	{"correo": "lquinteror@uteq.edu.ec", "nombres": "LUIS DAVID", "idgenero": 1, "telefono": "0998975399", "apellidos": "QUINTERO RICO", "identificador": "1250689971", "idinstitucion": 1}	22
69	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 8, "fechainscripcion": "2026-03-21"}	\N	8
70	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 8, "idasignatura": 1}	\N	41
71	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 8, "idasignatura": 2}	\N	42
72	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 8, "idasignatura": 3}	\N	43
73	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 8, "idasignatura": 4}	\N	44
74	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 8, "idasignatura": 6}	\N	45
75	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "dsanchezv@uteq.edu.ec", "nombres": "DARWIN JOEL", "idgenero": 2, "telefono": "0998975399", "apellidos": "SANCHEZ VERA", "identificador": "1250997713", "idinstitucion": 1}	{"correo": "dsanchezv@uteq.edu.ec", "nombres": "DARWIN JOEL", "idgenero": 1, "telefono": "0998975399", "apellidos": "SANCHEZ VERA", "identificador": "1250997713", "idinstitucion": 1}	23
76	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 9, "fechainscripcion": "2026-03-21"}	\N	9
77	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 9, "idasignatura": 1}	\N	46
78	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 9, "idasignatura": 2}	\N	47
79	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 9, "idasignatura": 3}	\N	48
80	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 9, "idasignatura": 4}	\N	49
81	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 9, "idasignatura": 5}	\N	50
82	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 2, "idmatricula": 9, "idasignatura": 6}	\N	51
83	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 10, "fechainscripcion": "2026-03-21"}	\N	10
84	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 10, "idasignatura": 1}	\N	52
85	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 10, "idasignatura": 2}	\N	53
86	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 10, "idasignatura": 3}	\N	54
87	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 10, "idasignatura": 4}	\N	55
88	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 10, "idasignatura": 5}	\N	56
89	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 10, "idasignatura": 6}	\N	57
90	2	6	general.tbusuarios	2026-03-21 20:54:38.754998	UPDATE	{"correo": "lzambranop6@uteq.edu.ec", "nombres": "LUIS MARIO", "idgenero": 2, "telefono": "0998975399", "apellidos": "ZAMBRANO PARRAGA", "identificador": "0651080749", "idinstitucion": 1}	{"correo": "lzambranop6@uteq.edu.ec", "nombres": "LUIS MARIO", "idgenero": 1, "telefono": "0998975399", "apellidos": "ZAMBRANO PARRAGA", "identificador": "0651080749", "idinstitucion": 1}	25
91	2	6	academico.tbmatriculas	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idperiodo": 1, "idestudiante": 11, "fechainscripcion": "2026-03-21"}	\N	11
92	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 11, "idasignatura": 1}	\N	58
93	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 11, "idasignatura": 2}	\N	59
94	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 11, "idasignatura": 3}	\N	60
95	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 11, "idasignatura": 4}	\N	61
96	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 11, "idasignatura": 5}	\N	62
97	2	6	academico.tbdetallematricula	2026-03-21 20:54:38.754998	INSERT	{"estado": true, "idparalelo": 1, "idmatricula": 11, "idasignatura": 6}	\N	63
98	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 2, "idasignatura": 5}	\N	1
99	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 2, "idasignatura": 1}	\N	2
100	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 1, "idasignatura": 1}	\N	3
101	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 2, "idasignatura": 4}	\N	4
102	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 1, "idasignatura": 4}	\N	5
103	2	6	academico.tbasignaturas	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "semestre": 1, "asignatura": "INGLES VI"}	\N	8
104	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 2, "idasignatura": 8}	\N	6
105	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 2, "idasignatura": 3}	\N	7
106	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 1, "idasignatura": 3}	\N	8
107	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 2, "idasignatura": 2}	\N	9
108	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 1, "idasignatura": 2}	\N	10
109	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 1, "idasignatura": 5}	\N	11
110	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 2, "idasignatura": 6}	\N	12
111	2	6	academico.tbclases	2026-03-21 20:54:56.53051	INSERT	{"estado": true, "iddocente": 1, "idperiodo": 1, "idparalelo": 1, "idasignatura": 6}	\N	13
112	24	17	reforzamiento.tbsolicitudesrefuerzos	2026-03-21 21:22:12.125195	INSERT	{"motivo": "Necesitamos ayuda en la materia de base de datos, específicamente en el tema de la concurrencia. Nuestro grupo está teniendo dificultades para entender y aplicar este concepto. La tutoría nos permitiría aclarar dudas y mejorar nuestra comprensión.", "iddocente": 1, "idperiodo": 1, "idasignatura": 2, "idestudiante": 10, "idtiposesion": 2, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 1, "idfranjahoraria_preferida": null}	\N	1
113	24	17	reforzamiento.tbparticipantes	2026-03-21 21:22:12.125195	UPDATE	{"participacion": true}	{"participacion": false}	1
114	24	17	reforzamiento.tbsolicitudesrefuerzos	2026-03-21 21:23:18.252094	INSERT	{"motivo": "Necesito un refuerzo urgente", "iddocente": 1, "idperiodo": 1, "idasignatura": 1, "idestudiante": 10, "idtiposesion": 1, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 1, "idfranjahoraria_preferida": null}	\N	2
115	24	17	reforzamiento.tbparticipantes	2026-03-21 21:23:18.252094	UPDATE	{"participacion": true}	{"participacion": false}	3
116	37	19	reforzamiento.tbsolicitudesrefuerzos	2026-03-21 21:27:13.572146	UPDATE	{"motivo": "Necesito un refuerzo urgente", "iddocente": 1, "idperiodo": 1, "idasignatura": 1, "idestudiante": 10, "idtiposesion": 1, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 2, "idfranjahoraria_preferida": null}	{"motivo": "Necesito un refuerzo urgente", "iddocente": 1, "idperiodo": 1, "idasignatura": 1, "idestudiante": 10, "idtiposesion": 1, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 1, "idfranjahoraria_preferida": null}	2
117	37	19	reforzamiento.tbrefuerzosprogramados	2026-03-21 21:27:13.572146	INSERT	{"motivo": null, "idmodalidad": 2, "idtiposesion": 1, "idfranjahoraria": 1, "duracionestimado": "02:00:00", "fechaprogramadarefuerzo": "2026-03-22", "idestadorefuerzoprogramado": 5}	\N	1
118	37	19	reforzamiento.tbdetallesrefuerzosprogramadas	2026-03-21 21:27:13.572146	INSERT	{"estado": true, "idsolicitudrefuerzo": 2, "idrefuerzoprogramado": 1}	\N	1
119	37	19	reforzamiento.tbasistenciasrefuerzos	2026-03-21 21:27:13.572146	INSERT	{"asistencia": false}	\N	1
120	37	19	reforzamiento.tbrefuerzosprogramados	2026-03-21 21:27:34.456227	UPDATE	{"motivo": null, "idmodalidad": 2, "idtiposesion": 1, "idfranjahoraria": 2, "duracionestimado": "02:00:00", "fechaprogramadarefuerzo": "2026-03-22", "idestadorefuerzoprogramado": 5}	{"motivo": null, "idmodalidad": 2, "idtiposesion": 1, "idfranjahoraria": 1, "duracionestimado": "02:00:00", "fechaprogramadarefuerzo": "2026-03-22", "idestadorefuerzoprogramado": 5}	1
121	37	19	reforzamiento.tbsolicitudesrefuerzos	2026-03-21 21:27:56.668441	UPDATE	{"motivo": "Necesitamos ayuda en la materia de base de datos, específicamente en el tema de la concurrencia. Nuestro grupo está teniendo dificultades para entender y aplicar este concepto. La tutoría nos permitiría aclarar dudas y mejorar nuestra comprensión.", "iddocente": 1, "idperiodo": 1, "idasignatura": 2, "idestudiante": 10, "idtiposesion": 2, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 2, "idfranjahoraria_preferida": null}	{"motivo": "Necesitamos ayuda en la materia de base de datos, específicamente en el tema de la concurrencia. Nuestro grupo está teniendo dificultades para entender y aplicar este concepto. La tutoría nos permitiría aclarar dudas y mejorar nuestra comprensión.", "iddocente": 1, "idperiodo": 1, "idasignatura": 2, "idestudiante": 10, "idtiposesion": 2, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 1, "idfranjahoraria_preferida": null}	1
122	37	19	reforzamiento.tbrefuerzosprogramados	2026-03-21 21:27:56.668441	INSERT	{"motivo": null, "idmodalidad": 1, "idtiposesion": 2, "idfranjahoraria": 3, "duracionestimado": "01:00:00", "fechaprogramadarefuerzo": "2026-03-23", "idestadorefuerzoprogramado": 1}	\N	2
123	37	19	reforzamiento.tbdetallesrefuerzosprogramadas	2026-03-21 21:27:56.668441	INSERT	{"estado": true, "idsolicitudrefuerzo": 1, "idrefuerzoprogramado": 2}	\N	2
124	37	19	reforzamiento.tbasistenciasrefuerzos	2026-03-21 21:27:56.668441	INSERT	{"asistencia": false}	\N	2
125	37	19	reforzamiento.tbrefuerzospresenciales	2026-03-21 21:27:56.668441	INSERT	{"estado": true, "idareatrabajo": null, "idtipoareatrabajo": 1, "idrefuerzoprogramado": 2}	\N	1
126	24	20	reforzamiento.tbsolicitudesrefuerzos	2026-03-21 21:28:20.793862	INSERT	{"motivo": "Realizar un refuerzo", "iddocente": 1, "idperiodo": 1, "idasignatura": 6, "idestudiante": 10, "idtiposesion": 1, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 1, "idfranjahoraria_preferida": null}	\N	3
127	24	20	reforzamiento.tbparticipantes	2026-03-21 21:28:20.793862	UPDATE	{"participacion": true}	{"participacion": false}	4
128	37	21	reforzamiento.tbasistenciasrefuerzos	2026-03-21 21:33:17.381179	UPDATE	{"asistencia": true}	{"asistencia": false}	1
129	37	21	reforzamiento.tbrefuerzosrealizados	2026-03-21 21:33:34.210717	INSERT	{"estado": "F", "duracion": "01:30:00", "observacion": "Ok", "idrefuerzoprogramado": 1}	\N	1
130	37	21	reforzamiento.tbrefuerzosprogramados	2026-03-21 21:33:34.210717	UPDATE	{"motivo": null, "idmodalidad": 2, "idtiposesion": 1, "idfranjahoraria": 2, "duracionestimado": "02:00:00", "fechaprogramadarefuerzo": "2026-03-22", "idestadorefuerzoprogramado": 3}	{"motivo": null, "idmodalidad": 2, "idtiposesion": 1, "idfranjahoraria": 2, "duracionestimado": "02:00:00", "fechaprogramadarefuerzo": "2026-03-22", "idestadorefuerzoprogramado": 5}	1
131	37	21	reforzamiento.tbsolicitudesrefuerzos	2026-03-21 21:33:34.210717	UPDATE	{"motivo": "Necesito un refuerzo urgente", "iddocente": 1, "idperiodo": 1, "idasignatura": 1, "idestudiante": 10, "idtiposesion": 1, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 5, "idfranjahoraria_preferida": null}	{"motivo": "Necesito un refuerzo urgente", "iddocente": 1, "idperiodo": 1, "idasignatura": 1, "idestudiante": 10, "idtiposesion": 1, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 2, "idfranjahoraria_preferida": null}	2
132	37	21	reforzamiento.tbsolicitudesrefuerzos	2026-03-21 21:34:30.964486	UPDATE	{"motivo": "Realizar un refuerzo", "iddocente": 1, "idperiodo": 1, "idasignatura": 6, "idestudiante": 10, "idtiposesion": 1, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 3, "idfranjahoraria_preferida": null}	{"motivo": "Realizar un refuerzo", "iddocente": 1, "idperiodo": 1, "idasignatura": 6, "idestudiante": 10, "idtiposesion": 1, "diasemana_preferida": null, "idestadosolicitudrefuerzo": 1, "idfranjahoraria_preferida": null}	3
133	3	22	reforzamiento.tbrefuerzospresenciales	2026-03-21 21:35:08.010749	UPDATE	{"estado": true, "idareatrabajo": 2, "idtipoareatrabajo": 1, "idrefuerzoprogramado": 2}	{"estado": true, "idareatrabajo": null, "idtipoareatrabajo": 1, "idrefuerzoprogramado": 2}	1
134	3	22	reforzamiento.tbrefuerzosprogramados	2026-03-21 21:35:08.010749	UPDATE	{"motivo": null, "idmodalidad": 1, "idtiposesion": 2, "idfranjahoraria": 3, "duracionestimado": "01:00:00", "fechaprogramadarefuerzo": "2026-03-23", "idestadorefuerzoprogramado": 5}	{"motivo": null, "idmodalidad": 1, "idtiposesion": 2, "idfranjahoraria": 3, "duracionestimado": "01:00:00", "fechaprogramadarefuerzo": "2026-03-23", "idestadorefuerzoprogramado": 1}	2
136	1	26	academico.tbperiodos	2026-11-21 11:14:29.587476	UPDATE	{"estado": false, "periodo": "SPA 2026", "fechafin": "2026-06-30", "fechainicio": "2026-03-20"}	{"estado": true, "periodo": "SPA 2026", "fechafin": "2026-06-30", "fechainicio": "2026-03-20"}	1
137	1	26	academico.tbperiodos	2026-11-21 11:14:58.743499	INSERT	{"estado": true, "periodo": "PPA-2027", "fechafin": "2027-01-31", "fechainicio": "2026-11-16"}	\N	2
138	37	27	reforzamiento.tbrefuerzosprogramados	2026-11-21 11:29:23.822139	UPDATE	{"motivo": null, "idmodalidad": 1, "idtiposesion": 2, "idfranjahoraria": 4, "duracionestimado": "01:00:00", "fechaprogramadarefuerzo": "2026-11-22", "idestadorefuerzoprogramado": 5}	{"motivo": null, "idmodalidad": 1, "idtiposesion": 2, "idfranjahoraria": 3, "duracionestimado": "01:00:00", "fechaprogramadarefuerzo": "2026-03-23", "idestadorefuerzoprogramado": 5}	2
139	37	27	reforzamiento.tbrefuerzospresenciales	2026-11-21 11:29:23.822139	UPDATE	{"estado": true, "idareatrabajo": null, "idtipoareatrabajo": 1, "idrefuerzoprogramado": 2}	{"estado": true, "idareatrabajo": 2, "idtipoareatrabajo": 1, "idrefuerzoprogramado": 2}	1
140	37	27	reforzamiento.tbrefuerzosprogramados	2026-11-21 11:29:23.822139	UPDATE	{"motivo": null, "idmodalidad": 1, "idtiposesion": 2, "idfranjahoraria": 4, "duracionestimado": "01:00:00", "fechaprogramadarefuerzo": "2026-11-22", "idestadorefuerzoprogramado": 1}	{"motivo": null, "idmodalidad": 1, "idtiposesion": 2, "idfranjahoraria": 4, "duracionestimado": "01:00:00", "fechaprogramadarefuerzo": "2026-11-22", "idestadorefuerzoprogramado": 5}	2
\.


--
-- Data for Name: tbconfiguracionescorreos; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbconfiguracionescorreos (idconfiguracioncorreo, contrasenaaplicacion, fechahoracreacion, correoemisor, estado, idusuario, servidorsmtp, puertosmtp, ssl, nombreremitente) FROM stdin;
2	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCWPrbddLk6Qtg0kQByb6o1jAJ7XFiwQvR5v0tzczsnsPtPwmpMFFIi+WLn+bjsXInRVGk\ntgo8SVxl9UzOgQjHs4lvFBu7Lm29Gjx/VvnWsg==\n=6UFr\n-----END PGP MESSAGE-----\n	2026-03-05 18:04:40	humescaleras@gmail.com	f	1	smtp.gmail.com	587	t	Refuerzos académicos
3	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCTxpGo7ZfRWth0kQBT1QCxwD7y/WZ1Z6zKOvfZ7jDzpxZ44T9XO/dP4f4rI4sdgZX8+DV\n3rHV3uNJh3RWFdVXXNTzsFLWsOQznXLuT/64vg==\n=e3mk\n-----END PGP MESSAGE-----\n	2026-03-21 20:49:59.999773	brylombeida@gmail.com	t	1	smtp.gmail.com	587	t	Refuerzos académicos
\.


--
-- Data for Name: tbgestionroles; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbgestionroles (idgrol, fechahoracreacion, descripcion, grol, rolservidor, estado) FROM stdin;
2	2026-03-05 04:27:30	Coordinación académica de carrera	coordinador	role_coordinador	t
4	2026-03-05 04:27:30	Administración general del sistema académico	administrador	role_administrador	t
7	2026-03-05 04:51:09	Gestión de espacios físicos por jurisdicción	gestor_espacios_fisicos	role_gestor_espacios_fisicos	t
8	2026-03-05 22:53:08	Acceso a módulos académicos como docente	docente	role_docente	t
9	2026-03-05 22:53:33	Acceso al módulo de reforzamiento como estudiante	estudiante	role_estudiante	t
\.


--
-- Data for Name: tbgestionrolesroles; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbgestionrolesroles (idgrolrol, estado, idrol, idgrol) FROM stdin;
1	t	2	2
2	t	1	4
3	t	5	7
4	t	6	8
5	t	7	9
6	f	7	7
\.


--
-- Data for Name: tbgestionusuarios; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbgestionusuarios (idgusuario, fechahoracreacion, contrasena, estado, usuario) FROM stdin;
1	2026-03-05 04:27:53	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCBFoK9sWFQoV80jYBCRvEGAzieD+44QhFNZ9/nl9sWBTtKx0ndtyqFI07Bhx/RCxTfTZm\nlaoY+Qwz7EBGtIX96PQ=\n=oczK\n-----END PGP MESSAGE-----\n	t	bryan_lombeida
2	2026-03-05 04:27:53	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC4G7IxMjuhE980jYBFkJtnjHx8p4FVSSFLFQrIVM7FOXHgqSj6ep7KUkwROptMTOvyi2p\nHpyq6dC4UOLC1wxx/Nc=\n=BB8K\n-----END PGP MESSAGE-----\n	t	melanie_munoz
3	2026-03-05 04:51:26	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCtWIqnRfpwYFl0jYBcS07nkXTsO2nlEQd1SBzA5QBDUYB2kmN49XZ7PW1n6trzsuPFee2\n54IV9va9TVzQ3tPSo18=\n=ESMA\n-----END PGP MESSAGE-----\n	t	pedro_gestor
4	2026-03-21 20:55:44.262087	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC68h9v9Q+/Ctj0jcBNzPwn4yTobOawbWNn9OYWKoSyAQk7GBNKg5oamcLGXfylsaltIc9\nwzPpKM/EpA0lUyetnTt4\n=r8mP\n-----END PGP MESSAGE-----\n	t	juanpiguave
5	2026-03-21 20:59:21.249175	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCVhRhGgv5tGFg0jkB1ILF9r8Ne1r8P4vdr+UmkkPpoMSGYVFIxhFeHAqUgYaoBmdbZfJ4\nToN5SwHgb2rxlOZcp1nIRUA=\n=ViBB\n-----END PGP MESSAGE-----\n	t	btoaquizaz
6	2026-03-21 20:59:53.305733	-----BEGIN PGP MESSAGE-----\n\nww0EBwMCBdi7Hu2pIYh/0jkB9+lPDQV+q/SdwHU/csAWW7jzpfJdjpUCRYKBcbeyLoimU1L/ekRG\n+t22gpK1h4kopl4m5UoOS7o=\n=6HRP\n-----END PGP MESSAGE-----\n	t	kcoronelg
\.


--
-- Data for Name: tbgestionusuariosroles; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbgestionusuariosroles (idgusuariorol, estado, idgrol, idgusuario) FROM stdin;
1	t	4	1
2	t	2	2
3	t	7	3
4	t	2	4
5	t	9	5
6	t	8	6
\.


--
-- Data for Name: tblogoinstituciones; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tblogoinstituciones (idlogoinstitucion, idinstitucion, urllogo, estado) FROM stdin;
1	1	-----BEGIN PGP MESSAGE-----\n\nww0EBwMC/DCEaO6sHO100nkBDA5V9zRJnH/SNylDdmYr2T2JxDGvalGp1mHxqqFp2onfQ3d1sBmu\nEc1pEmqiu/2CWqJFK0z/xbP5VQ6fXGfWbn4N07zyb0qEFiJWfURYMOTg5KANUDTLYwpSrvqowKFB\nsMUn4If4F1x3vfkLjVu1MthcvszYC6k8\n=TlpS\n-----END PGP MESSAGE-----\n	t
\.


--
-- Data for Name: tbroles; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbroles (idrol, rol, estado) FROM stdin;
1	Administrador	t
2	Coordinador	t
5	Gestor de Espacios Fisicos	t
6	Docente	t
7	Estudiante	t
\.


--
-- Data for Name: tbusuariosgestionusuarios; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbusuariosgestionusuarios (idusuariogusuario, estado, idusuario, idgusuario) FROM stdin;
1	t	1	1
2	t	2	2
3	t	3	3
4	t	24	5
5	t	37	6
\.


--
-- Data for Name: tbusuariosroles; Type: TABLE DATA; Schema: seguridad; Owner: sgra_backup
--

COPY seguridad.tbusuariosroles (idusuariorol, estado, idrol, idusuario) FROM stdin;
1	t	1	1
2	t	2	2
3	t	5	3
4	t	7	20
5	t	7	25
6	t	7	17
7	t	7	18
8	t	7	15
9	t	7	21
10	t	7	19
11	t	7	24
12	t	7	16
13	t	7	23
14	t	7	22
15	t	6	37
\.


--
-- Name: tbareasacademicas_idareaacademica_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbareasacademicas_idareaacademica_seq', 1, false);


--
-- Name: tbasignaturacarreras_idasignaturacarrera_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbasignaturacarreras_idasignaturacarrera_seq', 1, false);


--
-- Name: tbasignaturas_idasignatura_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbasignaturas_idasignatura_seq', 8, true);


--
-- Name: tbcarreras_idcarrera_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbcarreras_idcarrera_seq', 1, true);


--
-- Name: tbclases_idclase_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbclases_idclase_seq', 13, true);


--
-- Name: tbcoordinaciones_idcoordinacion_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbcoordinaciones_idcoordinacion_seq', 1, true);


--
-- Name: tbdetallematricula_iddetallematricula_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbdetallematricula_iddetallematricula_seq', 63, true);


--
-- Name: tbdocentes_iddocente_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbdocentes_iddocente_seq', 1, true);


--
-- Name: tbestudiantes_idestudiante_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbestudiantes_idestudiante_seq', 11, true);


--
-- Name: tbfranjashorarias_idfranjahoraria_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbfranjashorarias_idfranjahoraria_seq', 4, true);


--
-- Name: tbhorarioclases_idhorarioclases_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbhorarioclases_idhorarioclases_seq', 1, false);


--
-- Name: tbmatriculas_idmatricula_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbmatriculas_idmatricula_seq', 11, true);


--
-- Name: tbmodalidades_idmodalidad_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbmodalidades_idmodalidad_seq', 2, true);


--
-- Name: tbparalelos_idparalelo_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbparalelos_idparalelo_seq', 2, true);


--
-- Name: tbperiodos_idperiodo_seq; Type: SEQUENCE SET; Schema: academico; Owner: sgra_backup
--

SELECT pg_catalog.setval('academico.tbperiodos_idperiodo_seq', 2, true);


--
-- Name: tbcanalesnotificaciones_idcanalnotificacion_seq; Type: SEQUENCE SET; Schema: general; Owner: sgra_backup
--

SELECT pg_catalog.setval('general.tbcanalesnotificaciones_idcanalnotificacion_seq', 1, true);


--
-- Name: tbconfigrespaldolocal_idconfigrespaldolocal_seq; Type: SEQUENCE SET; Schema: general; Owner: sgra_backup
--

SELECT pg_catalog.setval('general.tbconfigrespaldolocal_idconfigrespaldolocal_seq', 1, false);


--
-- Name: tbgeneros_idgenero_seq; Type: SEQUENCE SET; Schema: general; Owner: sgra_backup
--

SELECT pg_catalog.setval('general.tbgeneros_idgenero_seq', 4, true);


--
-- Name: tbinstituciones_idinstitucion_seq; Type: SEQUENCE SET; Schema: general; Owner: sgra_backup
--

SELECT pg_catalog.setval('general.tbinstituciones_idinstitucion_seq', 2, true);


--
-- Name: tbnotificaciones_idnotificacion_seq; Type: SEQUENCE SET; Schema: general; Owner: sgra_backup
--

SELECT pg_catalog.setval('general.tbnotificaciones_idnotificacion_seq', 1, false);


--
-- Name: tbpreferencias_idpreferencia_seq; Type: SEQUENCE SET; Schema: general; Owner: sgra_backup
--

SELECT pg_catalog.setval('general.tbpreferencias_idpreferencia_seq', 2, true);


--
-- Name: tbschedulesbackup_id_seq; Type: SEQUENCE SET; Schema: general; Owner: sgra_backup
--

SELECT pg_catalog.setval('general.tbschedulesbackup_id_seq', 2, true);


--
-- Name: tbusuarios_idusuario_seq; Type: SEQUENCE SET; Schema: general; Owner: sgra_backup
--

SELECT pg_catalog.setval('general.tbusuarios_idusuario_seq', 37, true);


--
-- Name: tbareastrabajos_idareatrabajo_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbareastrabajos_idareatrabajo_seq', 7, true);


--
-- Name: tbasistenciasrefuerzos_idasistencia_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbasistenciasrefuerzos_idasistencia_seq', 2, true);


--
-- Name: tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq', 2, true);


--
-- Name: tbdisponibilidaddocente_iddisponibilidad_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbdisponibilidaddocente_iddisponibilidad_seq', 1, false);


--
-- Name: tbestadosrefuerzosprogramados_idestadorefuerzoprogramado_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbestadosrefuerzosprogramados_idestadorefuerzoprogramado_seq', 5, true);


--
-- Name: tbestadossolicitudesrefuerzos_idestadosolicitudrefuerzo_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbestadossolicitudesrefuerzos_idestadosolicitudrefuerzo_seq', 5, true);


--
-- Name: tbgestorareastrabajos_idgestorareatrabajo_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbgestorareastrabajos_idgestorareatrabajo_seq', 2, true);


--
-- Name: tbparticipantes_idparticipante_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbparticipantes_idparticipante_seq', 4, true);


--
-- Name: tbrecursosrefuerzosprogramados_idrecursorefuerzoprogramado_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbrecursosrefuerzosprogramados_idrecursorefuerzoprogramado_seq', 1, true);


--
-- Name: tbrecursossolicitudesrefuerzos_idrecursosolicitudrefuerzo_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbrecursossolicitudesrefuerzos_idrecursosolicitudrefuerzo_seq', 1, true);


--
-- Name: tbrefuerzospresenciales_idrefuerzopresencial_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbrefuerzospresenciales_idrefuerzopresencial_seq', 1, true);


--
-- Name: tbrefuerzosprogramados_idrefuerzoprogramado_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbrefuerzosprogramados_idrefuerzoprogramado_seq', 2, true);


--
-- Name: tbrefuerzosrealizados_idrefuerzorealizado_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbrefuerzosrealizados_idrefuerzorealizado_seq', 1, true);


--
-- Name: tbsolicitudesrefuerzos_idsolicitudrefuerzo_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbsolicitudesrefuerzos_idsolicitudrefuerzo_seq', 3, true);


--
-- Name: tbtiposareastrabajos_idtipoareatrabajo_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbtiposareastrabajos_idtipoareatrabajo_seq', 2, true);


--
-- Name: tbtipossesiones_idtiposesion_seq; Type: SEQUENCE SET; Schema: reforzamiento; Owner: sgra_backup
--

SELECT pg_catalog.setval('reforzamiento.tbtipossesiones_idtiposesion_seq', 2, true);


--
-- Name: tbaccesos_idaccesso_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbaccesos_idaccesso_seq', 18, true);


--
-- Name: tbauditoriaacceso_idauditoriaacceso_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbauditoriaacceso_idauditoriaacceso_seq', 28, true);


--
-- Name: tbauditoriadatos_idauditoria_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbauditoriadatos_idauditoria_seq', 140, true);


--
-- Name: tbconfiguracionescorreos_idconfiguracioncorreo_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbconfiguracionescorreos_idconfiguracioncorreo_seq', 3, true);


--
-- Name: tbgestionroles_idgrol_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbgestionroles_idgrol_seq', 9, true);


--
-- Name: tbgestionrolesroles_idgrolrol_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbgestionrolesroles_idgrolrol_seq', 6, true);


--
-- Name: tbgestionusuarios_idgusuario_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbgestionusuarios_idgusuario_seq', 6, true);


--
-- Name: tbgestionusuariosroles_idgusuariorol_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbgestionusuariosroles_idgusuariorol_seq', 6, true);


--
-- Name: tblogoinstitucion_idlogoinstitucion_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tblogoinstitucion_idlogoinstitucion_seq', 1, true);


--
-- Name: tbroles_idrol_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbroles_idrol_seq', 7, true);


--
-- Name: tbusuariosgestionusuarios_idusuariogusuario_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbusuariosgestionusuarios_idusuariogusuario_seq', 5, true);


--
-- Name: tbusuariosroles_idusuariorol_seq; Type: SEQUENCE SET; Schema: seguridad; Owner: sgra_backup
--

SELECT pg_catalog.setval('seguridad.tbusuariosroles_idusuariorol_seq', 15, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 5jOoPYXxUph2wgv7IJo4YEbcmLvzuhx3FK3mo4I0j9kLutEeejFnblCdj0qscF4

