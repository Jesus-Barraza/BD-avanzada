--
-- PostgreSQL database dump
--

\restrict Ba9M3vlqqC4OXD9jMhF6oicup9UxJZOfybV1ZVPlpMPfx7yrhdWTFh8BZ4WehCZ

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
-- Name: autos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.autos (
    matricula integer NOT NULL,
    marca character varying(20)[],
    modelo character varying(20)[],
    color text,
    anno integer,
    cliente integer NOT NULL
);


ALTER TABLE public.autos OWNER TO postgres;

--
-- Name: TABLE autos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.autos IS 'tabla de autos';


--
-- Name: autos_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.autos_cliente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.autos_cliente_seq OWNER TO postgres;

--
-- Name: autos_cliente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.autos_cliente_seq OWNED BY public.autos.cliente;


--
-- Name: autos_matricula_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.autos_matricula_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.autos_matricula_seq OWNER TO postgres;

--
-- Name: autos_matricula_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.autos_matricula_seq OWNED BY public.autos.matricula;


--
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id_cliente integer NOT NULL,
    nombre text,
    correo text,
    telefono text
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- Name: clientes_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clientes_id_cliente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clientes_id_cliente_seq OWNER TO postgres;

--
-- Name: clientes_id_cliente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clientes_id_cliente_seq OWNED BY public.clientes.id_cliente;


--
-- Name: revisiones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.revisiones (
    id integer NOT NULL,
    auto integer NOT NULL,
    descripcion text,
    encargado text,
    total integer
);


ALTER TABLE public.revisiones OWNER TO postgres;

--
-- Name: revisiones_auto_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.revisiones_auto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.revisiones_auto_seq OWNER TO postgres;

--
-- Name: revisiones_auto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.revisiones_auto_seq OWNED BY public.revisiones.auto;


--
-- Name: revisiones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.revisiones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.revisiones_id_seq OWNER TO postgres;

--
-- Name: revisiones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.revisiones_id_seq OWNED BY public.revisiones.id;


--
-- Name: autos matricula; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autos ALTER COLUMN matricula SET DEFAULT nextval('public.autos_matricula_seq'::regclass);


--
-- Name: autos cliente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autos ALTER COLUMN cliente SET DEFAULT nextval('public.autos_cliente_seq'::regclass);


--
-- Name: clientes id_cliente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes ALTER COLUMN id_cliente SET DEFAULT nextval('public.clientes_id_cliente_seq'::regclass);


--
-- Name: revisiones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revisiones ALTER COLUMN id SET DEFAULT nextval('public.revisiones_id_seq'::regclass);


--
-- Name: revisiones auto; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revisiones ALTER COLUMN auto SET DEFAULT nextval('public.revisiones_auto_seq'::regclass);


--
-- Data for Name: autos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.autos (matricula, marca, modelo, color, anno, cliente) FROM stdin;
\.


--
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id_cliente, nombre, correo, telefono) FROM stdin;
\.


--
-- Data for Name: revisiones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.revisiones (id, auto, descripcion, encargado, total) FROM stdin;
\.


--
-- Name: autos_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.autos_cliente_seq', 1, false);


--
-- Name: autos_matricula_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.autos_matricula_seq', 1, false);


--
-- Name: clientes_id_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_id_cliente_seq', 1, false);


--
-- Name: revisiones_auto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.revisiones_auto_seq', 1, false);


--
-- Name: revisiones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.revisiones_id_seq', 1, false);


--
-- Name: autos autos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autos
    ADD CONSTRAINT autos_pkey PRIMARY KEY (matricula);


--
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id_cliente);


--
-- Name: revisiones revisiones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revisiones
    ADD CONSTRAINT revisiones_pkey PRIMARY KEY (id);


--
-- Name: fki_fk_auto; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_auto ON public.revisiones USING btree (auto);


--
-- Name: fki_fk_cliente; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX fki_fk_cliente ON public.autos USING btree (cliente);


--
-- Name: revisiones fk_auto; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revisiones
    ADD CONSTRAINT fk_auto FOREIGN KEY (auto) REFERENCES public.autos(matricula) NOT VALID;


--
-- Name: autos fk_cliente; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autos
    ADD CONSTRAINT fk_cliente FOREIGN KEY (cliente) REFERENCES public.clientes(id_cliente) NOT VALID;


--
-- PostgreSQL database dump complete
--

\unrestrict Ba9M3vlqqC4OXD9jMhF6oicup9UxJZOfybV1ZVPlpMPfx7yrhdWTFh8BZ4WehCZ

