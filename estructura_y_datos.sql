--
-- PostgreSQL database dump
--

\restrict TauetK7qOt5P4brDmNHM8lM334yxve4LYNfwvHWe8yjIwTI0ntQrLasJ36rzKji

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-05-31 19:39:33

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
-- TOC entry 222 (class 1259 OID 16396)
-- Name: metricas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.metricas (
    id_metrica integer NOT NULL,
    id_proyecto integer,
    clics integer,
    conversiones integer,
    costo_por_clic numeric(10,2),
    fecha_registro date
);


ALTER TABLE public.metricas OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16395)
-- Name: metricas_id_metrica_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.metricas_id_metrica_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.metricas_id_metrica_seq OWNER TO postgres;

--
-- TOC entry 5024 (class 0 OID 0)
-- Dependencies: 221
-- Name: metricas_id_metrica_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.metricas_id_metrica_seq OWNED BY public.metricas.id_metrica;


--
-- TOC entry 220 (class 1259 OID 16388)
-- Name: proyectos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.proyectos (
    id_proyecto integer NOT NULL,
    nombre_campana character varying(100),
    presupuesto_total numeric(10,2),
    fecha_inicio date
);


ALTER TABLE public.proyectos OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16387)
-- Name: proyectos_id_proyecto_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.proyectos_id_proyecto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.proyectos_id_proyecto_seq OWNER TO postgres;

--
-- TOC entry 5025 (class 0 OID 0)
-- Dependencies: 219
-- Name: proyectos_id_proyecto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.proyectos_id_proyecto_seq OWNED BY public.proyectos.id_proyecto;


--
-- TOC entry 4862 (class 2604 OID 16399)
-- Name: metricas id_metrica; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metricas ALTER COLUMN id_metrica SET DEFAULT nextval('public.metricas_id_metrica_seq'::regclass);


--
-- TOC entry 4861 (class 2604 OID 16391)
-- Name: proyectos id_proyecto; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyectos ALTER COLUMN id_proyecto SET DEFAULT nextval('public.proyectos_id_proyecto_seq'::regclass);


--
-- TOC entry 5018 (class 0 OID 16396)
-- Dependencies: 222
-- Data for Name: metricas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.metricas (id_metrica, id_proyecto, clics, conversiones, costo_por_clic, fecha_registro) FROM stdin;
1	1	450	32	0.25	2026-05-15
2	1	600	48	0.22	2026-05-20
\.


--
-- TOC entry 5016 (class 0 OID 16388)
-- Dependencies: 220
-- Data for Name: proyectos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.proyectos (id_proyecto, nombre_campana, presupuesto_total, fecha_inicio) FROM stdin;
1	Campaña Lanzamiento Hamburguesas	1500.00	2026-05-01
\.


--
-- TOC entry 5026 (class 0 OID 0)
-- Dependencies: 221
-- Name: metricas_id_metrica_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.metricas_id_metrica_seq', 2, true);


--
-- TOC entry 5027 (class 0 OID 0)
-- Dependencies: 219
-- Name: proyectos_id_proyecto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.proyectos_id_proyecto_seq', 1, true);


--
-- TOC entry 4866 (class 2606 OID 16402)
-- Name: metricas metricas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metricas
    ADD CONSTRAINT metricas_pkey PRIMARY KEY (id_metrica);


--
-- TOC entry 4864 (class 2606 OID 16394)
-- Name: proyectos proyectos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyectos
    ADD CONSTRAINT proyectos_pkey PRIMARY KEY (id_proyecto);


--
-- TOC entry 4867 (class 2606 OID 16403)
-- Name: metricas metricas_id_proyecto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metricas
    ADD CONSTRAINT metricas_id_proyecto_fkey FOREIGN KEY (id_proyecto) REFERENCES public.proyectos(id_proyecto);


-- Completed on 2026-05-31 19:39:33

--
-- PostgreSQL database dump complete
--

\unrestrict TauetK7qOt5P4brDmNHM8lM334yxve4LYNfwvHWe8yjIwTI0ntQrLasJ36rzKji

