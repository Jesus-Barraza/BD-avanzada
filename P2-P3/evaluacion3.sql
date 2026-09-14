--
-- PostgreSQL database dump
--

\restrict nmLEUWQ0hbn7nl5ppQBPmnZhMKDQMaqw98GHpTVxatkhcKhS4rLVq08BLacOIyA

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

--
-- Name: add_article(character varying, text, date, integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.add_article(IN v_titulo character varying, IN v_contenido text, IN v_fecha_publicacion date, IN v_autor integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
	INSERT INTO articulo(titulo, contenido, fecha_publicacion, autor)
	VALUES (v_titulo, v_contenido, v_fecha_publicacion, v_autor);
END;
$$;


ALTER PROCEDURE public.add_article(IN v_titulo character varying, IN v_contenido text, IN v_fecha_publicacion date, IN v_autor integer) OWNER TO postgres;

--
-- Name: delete_article(integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.delete_article(IN v_id_articulo integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
	DELETE FROM articulo
	WHERE id_articulo = v_id_articulo;
END;
$$;


ALTER PROCEDURE public.delete_article(IN v_id_articulo integer) OWNER TO postgres;

--
-- Name: modify_article(integer, character varying, text, date, integer); Type: PROCEDURE; Schema: public; Owner: postgres
--

CREATE PROCEDURE public.modify_article(IN v_id_articulo integer, IN v_titulo character varying, IN v_contenido text, IN v_fecha_publicacion date, IN v_autor integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
	UPDATE articulo
	SET titulo = v_titulo, contenido = v_contenido, fecha_publicacion = v_fecha_publicacion, autor = v_autor
	WHERE id_articulo = v_id_articulo;
END;
$$;


ALTER PROCEDURE public.modify_article(IN v_id_articulo integer, IN v_titulo character varying, IN v_contenido text, IN v_fecha_publicacion date, IN v_autor integer) OWNER TO postgres;

--
-- Name: view_articles(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.view_articles(v_id_autor integer) RETURNS TABLE(id_autor integer, nombre character varying, id_articulo integer, titulo character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
	RETURN QUERY
	SELECT autor.id_autor, autor.nombre, articulo.id_articulo, articulo.titulo
	FROM autor
	JOIN articulo ON articulo.autor=autor.id_autor
	WHERE autor.id_autor IN
	(Select articulo.autor from articulo WHERE articulo.autor = v_id_autor);
END;
$$;


ALTER FUNCTION public.view_articles(v_id_autor integer) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: articulo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.articulo (
    id_articulo integer NOT NULL,
    titulo character varying(50),
    contenido text,
    fecha_publicacion date,
    autor integer NOT NULL
);


ALTER TABLE public.articulo OWNER TO postgres;

--
-- Name: articulo_autor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.articulo_autor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.articulo_autor_seq OWNER TO postgres;

--
-- Name: articulo_autor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.articulo_autor_seq OWNED BY public.articulo.autor;


--
-- Name: articulo_id_articulo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.articulo_id_articulo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.articulo_id_articulo_seq OWNER TO postgres;

--
-- Name: articulo_id_articulo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.articulo_id_articulo_seq OWNED BY public.articulo.id_articulo;


--
-- Name: autor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.autor (
    id_autor integer NOT NULL,
    nombre character varying(100),
    email character varying(50),
    fecha_de_registro date DEFAULT CURRENT_DATE
);


ALTER TABLE public.autor OWNER TO postgres;

--
-- Name: autor_id_autor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.autor_id_autor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.autor_id_autor_seq OWNER TO postgres;

--
-- Name: autor_id_autor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.autor_id_autor_seq OWNED BY public.autor.id_autor;


--
-- Name: articulo id_articulo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulo ALTER COLUMN id_articulo SET DEFAULT nextval('public.articulo_id_articulo_seq'::regclass);


--
-- Name: articulo autor; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulo ALTER COLUMN autor SET DEFAULT nextval('public.articulo_autor_seq'::regclass);


--
-- Name: autor id_autor; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autor ALTER COLUMN id_autor SET DEFAULT nextval('public.autor_id_autor_seq'::regclass);


--
-- Data for Name: articulo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.articulo (id_articulo, titulo, contenido, fecha_publicacion, autor) FROM stdin;
1	La isla	Un grupo de supervivientes experimentados deciden embarcarse a una aventura llena de peligros en una isla remota, ¨Ser n capaces de sobrevivir?	2026-07-09	1
\.


--
-- Data for Name: autor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.autor (id_autor, nombre, email, fecha_de_registro) FROM stdin;
1	pepito	pepe@example.com	2026-07-09
\.


--
-- Name: articulo_autor_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.articulo_autor_seq', 1, false);


--
-- Name: articulo_id_articulo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.articulo_id_articulo_seq', 3, true);


--
-- Name: autor_id_autor_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.autor_id_autor_seq', 1, true);


--
-- Name: articulo articulo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulo
    ADD CONSTRAINT articulo_pkey PRIMARY KEY (id_articulo);


--
-- Name: autor autor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autor
    ADD CONSTRAINT autor_pkey PRIMARY KEY (id_autor);


--
-- Name: articulo articulo_autor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulo
    ADD CONSTRAINT articulo_autor_fkey FOREIGN KEY (autor) REFERENCES public.autor(id_autor);


--
-- PostgreSQL database dump complete
--

\unrestrict nmLEUWQ0hbn7nl5ppQBPmnZhMKDQMaqw98GHpTVxatkhcKhS4rLVq08BLacOIyA

