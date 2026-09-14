--
-- PostgreSQL database dump
--

\restrict sOZP6P6cwdhjvzmjRjd7vhFh37hzsgQeOEbrMKiYJ6ZXJ5UhhzzLguUvgP1bHC3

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
-- Name: copia_inventario(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.copia_inventario() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN 
	INSERT INTO inventario_copia (id_articulo, nombre, cantidad) VALUES (NEW.id_articulo, NEW.nombre, NEW.cantidad);
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.copia_inventario() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: inventario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventario (
    id_articulo integer,
    nombre text,
    cantidad integer
);


ALTER TABLE public.inventario OWNER TO postgres;

--
-- Name: inventario_copia; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventario_copia (
    id_articulo integer,
    nombre text,
    cantidad integer,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.inventario_copia OWNER TO postgres;

--
-- Data for Name: inventario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventario (id_articulo, nombre, cantidad) FROM stdin;
1	Computadora	3
\.


--
-- Data for Name: inventario_copia; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventario_copia (id_articulo, nombre, cantidad, fecha) FROM stdin;
1	Computadora	3	2026-07-03 08:33:11.76906
\.


--
-- Name: inventario inventario_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER inventario_trigger AFTER INSERT ON public.inventario FOR EACH ROW EXECUTE FUNCTION public.copia_inventario();


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT ALL ON SCHEMA public TO "DBA";
GRANT USAGE ON SCHEMA public TO "Administrativo";


--
-- Name: TABLE inventario; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.inventario TO "Administrativo";


--
-- PostgreSQL database dump complete
--

\unrestrict sOZP6P6cwdhjvzmjRjd7vhFh37hzsgQeOEbrMKiYJ6ZXJ5UhhzzLguUvgP1bHC3

