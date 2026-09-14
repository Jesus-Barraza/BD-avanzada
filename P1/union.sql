--
-- PostgreSQL database dump
--

\restrict rJWM79qyjwYsjgURbpIvGPkAzNmhvOF4f5MWda9joN1yazGDxzKSKQ9GKh2w5Mc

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
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id_cliente integer NOT NULL,
    nombre character varying(50),
    ciudad character varying(30)
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- Name: pedidos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pedidos (
    id_pedido integer NOT NULL,
    fk_cliente integer,
    producto character varying(50),
    monto numeric(8,2)
);


ALTER TABLE public.pedidos OWNER TO postgres;

--
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id_cliente, nombre, ciudad) FROM stdin;
1	Ana Garc¡a	Madrid
2	Juan P‚rez	Barcelona
3	Mar¡a L¢pez	Madrid
4	Pedro S nchez	Sevilla
\.


--
-- Data for Name: pedidos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pedidos (id_pedido, fk_cliente, producto, monto) FROM stdin;
101	1	Laptop	1200.00
102	1	Mouse	25.50
103	2	Teclado	75.00
104	4	Monitor	300.00
105	\N	Impresora	150.00
\.


--
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id_cliente);


--
-- Name: pedidos pedidos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT pedidos_pkey PRIMARY KEY (id_pedido);


--
-- Name: pedidos pedidos_fk_cliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT pedidos_fk_cliente_fkey FOREIGN KEY (fk_cliente) REFERENCES public.clientes(id_cliente);


--
-- PostgreSQL database dump complete
--

\unrestrict rJWM79qyjwYsjgURbpIvGPkAzNmhvOF4f5MWda9joN1yazGDxzKSKQ9GKh2w5Mc

