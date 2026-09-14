--
-- PostgreSQL database dump
--

\restrict pqOLIndT1eZXKb9hPerZnGs6uS3qtdQZKddEL7JMB1UCaFNVzNymY6HDYeYm1MW

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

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

SET default_table_access_method = heap;

--
-- Name: alumnos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alumnos (
    matricula integer NOT NULL,
    nombre_al character varying(50) NOT NULL,
    correo_al character varying(30),
    tel_al character varying(15)
);


ALTER TABLE public.alumnos OWNER TO postgres;

--
-- Name: alumnos_matricula_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alumnos_matricula_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alumnos_matricula_seq OWNER TO postgres;

--
-- Name: alumnos_matricula_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alumnos_matricula_seq OWNED BY public.alumnos.matricula;


--
-- Name: asesores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.asesores (
    cod_trabajo integer NOT NULL,
    nombre character varying(50) NOT NULL,
    correo character varying(30),
    telefono character varying(15)
);


ALTER TABLE public.asesores OWNER TO postgres;

--
-- Name: asesores_cod_trabajo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.asesores_cod_trabajo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asesores_cod_trabajo_seq OWNER TO postgres;

--
-- Name: asesores_cod_trabajo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.asesores_cod_trabajo_seq OWNED BY public.asesores.cod_trabajo;


--
-- Name: cursos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cursos (
    id_curso integer NOT NULL,
    fk_asesor integer NOT NULL,
    nombre_cur character varying(25) NOT NULL,
    descript character varying(200) NOT NULL,
    cupos integer NOT NULL
);


ALTER TABLE public.cursos OWNER TO postgres;

--
-- Name: cursos_cupos_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cursos_cupos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cursos_cupos_seq OWNER TO postgres;

--
-- Name: cursos_cupos_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cursos_cupos_seq OWNED BY public.cursos.cupos;


--
-- Name: cursos_fk_asesor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cursos_fk_asesor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cursos_fk_asesor_seq OWNER TO postgres;

--
-- Name: cursos_fk_asesor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cursos_fk_asesor_seq OWNED BY public.cursos.fk_asesor;


--
-- Name: cursos_id_curso_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cursos_id_curso_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cursos_id_curso_seq OWNER TO postgres;

--
-- Name: cursos_id_curso_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cursos_id_curso_seq OWNED BY public.cursos.id_curso;


--
-- Name: inscripciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inscripciones (
    id_insc integer NOT NULL,
    fk_alumno integer NOT NULL,
    fk_cursos integer NOT NULL,
    fecha_insc date NOT NULL,
    calif integer NOT NULL
);


ALTER TABLE public.inscripciones OWNER TO postgres;

--
-- Name: inscripciones_calif_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inscripciones_calif_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inscripciones_calif_seq OWNER TO postgres;

--
-- Name: inscripciones_calif_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inscripciones_calif_seq OWNED BY public.inscripciones.calif;


--
-- Name: inscripciones_fk_alumno_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inscripciones_fk_alumno_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inscripciones_fk_alumno_seq OWNER TO postgres;

--
-- Name: inscripciones_fk_alumno_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inscripciones_fk_alumno_seq OWNED BY public.inscripciones.fk_alumno;


--
-- Name: inscripciones_fk_cursos_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inscripciones_fk_cursos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inscripciones_fk_cursos_seq OWNER TO postgres;

--
-- Name: inscripciones_fk_cursos_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inscripciones_fk_cursos_seq OWNED BY public.inscripciones.fk_cursos;


--
-- Name: inscripciones_id_insc_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inscripciones_id_insc_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inscripciones_id_insc_seq OWNER TO postgres;

--
-- Name: inscripciones_id_insc_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inscripciones_id_insc_seq OWNED BY public.inscripciones.id_insc;


--
-- Name: solicitudes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.solicitudes (
    id_sol integer NOT NULL,
    fk_alumno integer NOT NULL,
    fk_asesoria integer NOT NULL,
    fecha_sol date NOT NULL,
    status character varying(10) NOT NULL
);


ALTER TABLE public.solicitudes OWNER TO postgres;

--
-- Name: solicitudes_fk_alumno_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.solicitudes_fk_alumno_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.solicitudes_fk_alumno_seq OWNER TO postgres;

--
-- Name: solicitudes_fk_alumno_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.solicitudes_fk_alumno_seq OWNED BY public.solicitudes.fk_alumno;


--
-- Name: solicitudes_fk_asesoria_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.solicitudes_fk_asesoria_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.solicitudes_fk_asesoria_seq OWNER TO postgres;

--
-- Name: solicitudes_fk_asesoria_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.solicitudes_fk_asesoria_seq OWNED BY public.solicitudes.fk_asesoria;


--
-- Name: solicitudes_id_sol_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.solicitudes_id_sol_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.solicitudes_id_sol_seq OWNER TO postgres;

--
-- Name: solicitudes_id_sol_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.solicitudes_id_sol_seq OWNED BY public.solicitudes.id_sol;


--
-- Name: alumnos matricula; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumnos ALTER COLUMN matricula SET DEFAULT nextval('public.alumnos_matricula_seq'::regclass);


--
-- Name: asesores cod_trabajo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asesores ALTER COLUMN cod_trabajo SET DEFAULT nextval('public.asesores_cod_trabajo_seq'::regclass);


--
-- Name: cursos id_curso; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cursos ALTER COLUMN id_curso SET DEFAULT nextval('public.cursos_id_curso_seq'::regclass);


--
-- Name: cursos fk_asesor; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cursos ALTER COLUMN fk_asesor SET DEFAULT nextval('public.cursos_fk_asesor_seq'::regclass);


--
-- Name: cursos cupos; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cursos ALTER COLUMN cupos SET DEFAULT nextval('public.cursos_cupos_seq'::regclass);


--
-- Name: inscripciones id_insc; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones ALTER COLUMN id_insc SET DEFAULT nextval('public.inscripciones_id_insc_seq'::regclass);


--
-- Name: inscripciones fk_alumno; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones ALTER COLUMN fk_alumno SET DEFAULT nextval('public.inscripciones_fk_alumno_seq'::regclass);


--
-- Name: inscripciones fk_cursos; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones ALTER COLUMN fk_cursos SET DEFAULT nextval('public.inscripciones_fk_cursos_seq'::regclass);


--
-- Name: inscripciones calif; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones ALTER COLUMN calif SET DEFAULT nextval('public.inscripciones_calif_seq'::regclass);


--
-- Name: solicitudes id_sol; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes ALTER COLUMN id_sol SET DEFAULT nextval('public.solicitudes_id_sol_seq'::regclass);


--
-- Name: solicitudes fk_alumno; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes ALTER COLUMN fk_alumno SET DEFAULT nextval('public.solicitudes_fk_alumno_seq'::regclass);


--
-- Name: solicitudes fk_asesoria; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes ALTER COLUMN fk_asesoria SET DEFAULT nextval('public.solicitudes_fk_asesoria_seq'::regclass);


--
-- Data for Name: alumnos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alumnos (matricula, nombre_al, correo_al, tel_al) FROM stdin;
\.


--
-- Data for Name: asesores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.asesores (cod_trabajo, nombre, correo, telefono) FROM stdin;
\.


--
-- Data for Name: cursos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cursos (id_curso, fk_asesor, nombre_cur, descript, cupos) FROM stdin;
\.


--
-- Data for Name: inscripciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inscripciones (id_insc, fk_alumno, fk_cursos, fecha_insc, calif) FROM stdin;
\.


--
-- Data for Name: solicitudes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.solicitudes (id_sol, fk_alumno, fk_asesoria, fecha_sol, status) FROM stdin;
\.


--
-- Name: alumnos_matricula_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alumnos_matricula_seq', 1, false);


--
-- Name: asesores_cod_trabajo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.asesores_cod_trabajo_seq', 1, false);


--
-- Name: cursos_cupos_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cursos_cupos_seq', 1, false);


--
-- Name: cursos_fk_asesor_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cursos_fk_asesor_seq', 1, false);


--
-- Name: cursos_id_curso_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cursos_id_curso_seq', 1, false);


--
-- Name: inscripciones_calif_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inscripciones_calif_seq', 1, false);


--
-- Name: inscripciones_fk_alumno_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inscripciones_fk_alumno_seq', 1, false);


--
-- Name: inscripciones_fk_cursos_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inscripciones_fk_cursos_seq', 1, false);


--
-- Name: inscripciones_id_insc_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inscripciones_id_insc_seq', 1, false);


--
-- Name: solicitudes_fk_alumno_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.solicitudes_fk_alumno_seq', 1, false);


--
-- Name: solicitudes_fk_asesoria_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.solicitudes_fk_asesoria_seq', 1, false);


--
-- Name: solicitudes_id_sol_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.solicitudes_id_sol_seq', 1, false);


--
-- Name: alumnos alumnos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumnos
    ADD CONSTRAINT alumnos_pkey PRIMARY KEY (matricula);


--
-- Name: asesores asesores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asesores
    ADD CONSTRAINT asesores_pkey PRIMARY KEY (cod_trabajo);


--
-- Name: cursos cursos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cursos
    ADD CONSTRAINT cursos_pkey PRIMARY KEY (id_curso);


--
-- Name: inscripciones inscripciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_pkey PRIMARY KEY (id_insc);


--
-- Name: solicitudes solicitudes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes
    ADD CONSTRAINT solicitudes_pkey PRIMARY KEY (id_sol);


--
-- Name: inscripciones alumno_inscrito; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT alumno_inscrito FOREIGN KEY (fk_alumno) REFERENCES public.alumnos(matricula);


--
-- Name: solicitudes alumno_solicitante; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes
    ADD CONSTRAINT alumno_solicitante FOREIGN KEY (fk_alumno) REFERENCES public.alumnos(matricula);


--
-- Name: solicitudes asesor_cursante; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes
    ADD CONSTRAINT asesor_cursante FOREIGN KEY (fk_asesoria) REFERENCES public.asesores(cod_trabajo);


--
-- Name: cursos asesoria_virtual; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cursos
    ADD CONSTRAINT asesoria_virtual FOREIGN KEY (fk_asesor) REFERENCES public.asesores(cod_trabajo);


--
-- Name: inscripciones curso_inscribir; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT curso_inscribir FOREIGN KEY (fk_cursos) REFERENCES public.cursos(id_curso);


--
-- PostgreSQL database dump complete
--

\unrestrict pqOLIndT1eZXKb9hPerZnGs6uS3qtdQZKddEL7JMB1UCaFNVzNymY6HDYeYm1MW

