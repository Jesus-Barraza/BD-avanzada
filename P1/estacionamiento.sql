--
-- PostgreSQL database dump
--

\restrict aayq787Xqn5niUaJCMMZCaSgqoKPQ7eaedJW2w8jQAFcC44dMiXUWiw8TgNruoX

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
-- Name: estacionamientos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estacionamientos (
    c_estacionamiento integer NOT NULL,
    area character varying(50) NOT NULL,
    filas integer NOT NULL
);


ALTER TABLE public.estacionamientos OWNER TO postgres;

--
-- Name: estacionamientos_c_estacionamiento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estacionamientos_c_estacionamiento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estacionamientos_c_estacionamiento_seq OWNER TO postgres;

--
-- Name: estacionamientos_c_estacionamiento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estacionamientos_c_estacionamiento_seq OWNED BY public.estacionamientos.c_estacionamiento;


--
-- Name: estacionamientos_filas_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estacionamientos_filas_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estacionamientos_filas_seq OWNER TO postgres;

--
-- Name: estacionamientos_filas_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estacionamientos_filas_seq OWNED BY public.estacionamientos.filas;


--
-- Name: usuario_vehiculo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario_vehiculo (
    c_usuarioveh integer NOT NULL,
    fk_c_tarjeta integer NOT NULL,
    fk_c_vehiculo integer NOT NULL
);


ALTER TABLE public.usuario_vehiculo OWNER TO postgres;

--
-- Name: usuario_vehiculo_c_usuarioveh_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_vehiculo_c_usuarioveh_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_vehiculo_c_usuarioveh_seq OWNER TO postgres;

--
-- Name: usuario_vehiculo_c_usuarioveh_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_vehiculo_c_usuarioveh_seq OWNED BY public.usuario_vehiculo.c_usuarioveh;


--
-- Name: usuario_vehiculo_fk_c_tarjeta_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_vehiculo_fk_c_tarjeta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_vehiculo_fk_c_tarjeta_seq OWNER TO postgres;

--
-- Name: usuario_vehiculo_fk_c_tarjeta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_vehiculo_fk_c_tarjeta_seq OWNED BY public.usuario_vehiculo.fk_c_tarjeta;


--
-- Name: usuario_vehiculo_fk_c_vehiculo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_vehiculo_fk_c_vehiculo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_vehiculo_fk_c_vehiculo_seq OWNER TO postgres;

--
-- Name: usuario_vehiculo_fk_c_vehiculo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_vehiculo_fk_c_vehiculo_seq OWNED BY public.usuario_vehiculo.fk_c_vehiculo;


--
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    tarjeta integer NOT NULL,
    nombre character varying(50) NOT NULL,
    ubicacion integer NOT NULL,
    rol character varying(25) NOT NULL,
    telefono character varying(14) NOT NULL
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- Name: usuarios_tarjeta_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_tarjeta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_tarjeta_seq OWNER TO postgres;

--
-- Name: usuarios_tarjeta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_tarjeta_seq OWNED BY public.usuarios.tarjeta;


--
-- Name: usuarios_ubicacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_ubicacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_ubicacion_seq OWNER TO postgres;

--
-- Name: usuarios_ubicacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_ubicacion_seq OWNED BY public.usuarios.ubicacion;


--
-- Name: vehiculo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vehiculo (
    c_vehiculo integer NOT NULL,
    fk_estacionamiento integer NOT NULL,
    modelo character varying(5) NOT NULL,
    matricula character varying(15) NOT NULL,
    tipo character varying(25) NOT NULL
);


ALTER TABLE public.vehiculo OWNER TO postgres;

--
-- Name: vehiculo_c_vehiculo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vehiculo_c_vehiculo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vehiculo_c_vehiculo_seq OWNER TO postgres;

--
-- Name: vehiculo_c_vehiculo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vehiculo_c_vehiculo_seq OWNED BY public.vehiculo.c_vehiculo;


--
-- Name: vehiculo_fk_estacionamiento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vehiculo_fk_estacionamiento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vehiculo_fk_estacionamiento_seq OWNER TO postgres;

--
-- Name: vehiculo_fk_estacionamiento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vehiculo_fk_estacionamiento_seq OWNED BY public.vehiculo.fk_estacionamiento;


--
-- Name: estacionamientos c_estacionamiento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estacionamientos ALTER COLUMN c_estacionamiento SET DEFAULT nextval('public.estacionamientos_c_estacionamiento_seq'::regclass);


--
-- Name: estacionamientos filas; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estacionamientos ALTER COLUMN filas SET DEFAULT nextval('public.estacionamientos_filas_seq'::regclass);


--
-- Name: usuario_vehiculo c_usuarioveh; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_vehiculo ALTER COLUMN c_usuarioveh SET DEFAULT nextval('public.usuario_vehiculo_c_usuarioveh_seq'::regclass);


--
-- Name: usuario_vehiculo fk_c_tarjeta; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_vehiculo ALTER COLUMN fk_c_tarjeta SET DEFAULT nextval('public.usuario_vehiculo_fk_c_tarjeta_seq'::regclass);


--
-- Name: usuario_vehiculo fk_c_vehiculo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_vehiculo ALTER COLUMN fk_c_vehiculo SET DEFAULT nextval('public.usuario_vehiculo_fk_c_vehiculo_seq'::regclass);


--
-- Name: usuarios tarjeta; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN tarjeta SET DEFAULT nextval('public.usuarios_tarjeta_seq'::regclass);


--
-- Name: usuarios ubicacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN ubicacion SET DEFAULT nextval('public.usuarios_ubicacion_seq'::regclass);


--
-- Name: vehiculo c_vehiculo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehiculo ALTER COLUMN c_vehiculo SET DEFAULT nextval('public.vehiculo_c_vehiculo_seq'::regclass);


--
-- Name: vehiculo fk_estacionamiento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehiculo ALTER COLUMN fk_estacionamiento SET DEFAULT nextval('public.vehiculo_fk_estacionamiento_seq'::regclass);


--
-- Data for Name: estacionamientos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estacionamientos (c_estacionamiento, area, filas) FROM stdin;
\.


--
-- Data for Name: usuario_vehiculo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario_vehiculo (c_usuarioveh, fk_c_tarjeta, fk_c_vehiculo) FROM stdin;
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (tarjeta, nombre, ubicacion, rol, telefono) FROM stdin;
\.


--
-- Data for Name: vehiculo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vehiculo (c_vehiculo, fk_estacionamiento, modelo, matricula, tipo) FROM stdin;
\.


--
-- Name: estacionamientos_c_estacionamiento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estacionamientos_c_estacionamiento_seq', 1, false);


--
-- Name: estacionamientos_filas_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estacionamientos_filas_seq', 1, false);


--
-- Name: usuario_vehiculo_c_usuarioveh_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_vehiculo_c_usuarioveh_seq', 1, false);


--
-- Name: usuario_vehiculo_fk_c_tarjeta_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_vehiculo_fk_c_tarjeta_seq', 1, false);


--
-- Name: usuario_vehiculo_fk_c_vehiculo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_vehiculo_fk_c_vehiculo_seq', 1, false);


--
-- Name: usuarios_tarjeta_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_tarjeta_seq', 1, false);


--
-- Name: usuarios_ubicacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_ubicacion_seq', 1, false);


--
-- Name: vehiculo_c_vehiculo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vehiculo_c_vehiculo_seq', 1, false);


--
-- Name: vehiculo_fk_estacionamiento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vehiculo_fk_estacionamiento_seq', 1, false);


--
-- Name: estacionamientos estacionamientos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estacionamientos
    ADD CONSTRAINT estacionamientos_pkey PRIMARY KEY (c_estacionamiento);


--
-- Name: usuario_vehiculo usuario_vehiculo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_vehiculo
    ADD CONSTRAINT usuario_vehiculo_pkey PRIMARY KEY (c_usuarioveh);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (tarjeta);


--
-- Name: vehiculo vehiculo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehiculo
    ADD CONSTRAINT vehiculo_pkey PRIMARY KEY (c_vehiculo);


--
-- Name: usuario_vehiculo fk_c_tarjeta; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_vehiculo
    ADD CONSTRAINT fk_c_tarjeta FOREIGN KEY (fk_c_tarjeta) REFERENCES public.usuarios(tarjeta);


--
-- Name: usuario_vehiculo fk_c_vehiculo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario_vehiculo
    ADD CONSTRAINT fk_c_vehiculo FOREIGN KEY (fk_c_vehiculo) REFERENCES public.vehiculo(c_vehiculo);


--
-- Name: vehiculo fk_estacionamiento; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehiculo
    ADD CONSTRAINT fk_estacionamiento FOREIGN KEY (fk_estacionamiento) REFERENCES public.estacionamientos(c_estacionamiento);


--
-- PostgreSQL database dump complete
--

\unrestrict aayq787Xqn5niUaJCMMZCaSgqoKPQ7eaedJW2w8jQAFcC44dMiXUWiw8TgNruoX

