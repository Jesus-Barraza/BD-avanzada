--
-- PostgreSQL database dump
--

\restrict 5NFaNp4pn4oKGheNOlcUdVdba73R0a566TBSnDldW12aik9pjt6739XDnjqOBlz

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
-- Name: ejemplo(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ejemplo() RETURNS integer
    LANGUAGE plpgsql
    AS $$
BEGIN
  RETURN 34;
END;
$$;


ALTER FUNCTION public.ejemplo() OWNER TO postgres;

--
-- Name: vista_prod(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.vista_prod() RETURNS TABLE(id_producto integer, nombre text)
    LANGUAGE plpgsql
    AS $$
BEGIN
	RETURN QUERY SELECT * FROM productos;
END
$$;


ALTER FUNCTION public.vista_prod() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: productos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.productos (
    id_producto integer NOT NULL,
    nombre text
);


ALTER TABLE public.productos OWNER TO postgres;

--
-- Data for Name: productos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.productos (id_producto, nombre) FROM stdin;
1	Pepsi
\.


--
-- Name: productos productos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productos
    ADD CONSTRAINT productos_pkey PRIMARY KEY (id_producto);


--
-- PostgreSQL database dump complete
--

\unrestrict 5NFaNp4pn4oKGheNOlcUdVdba73R0a566TBSnDldW12aik9pjt6739XDnjqOBlz

