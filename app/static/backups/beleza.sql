--
-- PostgreSQL database dump
--

-- Dumped from database version 17.2
-- Dumped by pg_dump version 17.2

-- Started on 2025-01-04 13:57:46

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
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- TOC entry 4884 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


--
-- TOC entry 866 (class 1247 OID 16498)
-- Name: TipoMovimentacaoEnum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."TipoMovimentacaoEnum" AS ENUM (
    'Entrada',
    'Saida',
    'Quebra',
    'Transferencia'
);


ALTER TYPE public."TipoMovimentacaoEnum" OWNER TO postgres;

--
-- TOC entry 851 (class 1247 OID 16430)
-- Name: statusstockenum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.statusstockenum AS ENUM (
    'Ativo',
    'Inativo'
);


ALTER TYPE public.statusstockenum OWNER TO postgres;

--
-- TOC entry 854 (class 1247 OID 16436)
-- Name: tipomovimentacaoenum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.tipomovimentacaoenum AS ENUM (
    'entrada',
    'saida',
    'quebra',
    'transferencia'
);


ALTER TYPE public.tipomovimentacaoenum OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 16467)
-- Name: locais; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.locais (
    locais_id integer NOT NULL,
    nome character varying(100) NOT NULL,
    descricao character varying(255)
);


ALTER TABLE public.locais OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16466)
-- Name: locais_locais_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.locais_locais_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.locais_locais_id_seq OWNER TO postgres;

--
-- TOC entry 4885 (class 0 OID 0)
-- Dependencies: 219
-- Name: locais_locais_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.locais_locais_id_seq OWNED BY public.locais.locais_id;


--
-- TOC entry 222 (class 1259 OID 16476)
-- Name: movimentacoes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.movimentacoes (
    movimentacoes_id integer NOT NULL,
    tipo public.tipomovimentacaoenum NOT NULL,
    produto_id integer NOT NULL,
    local_origem_id integer,
    local_destino_id integer,
    quantidade integer NOT NULL,
    observacoes character varying(255),
    data_movimentacao timestamp without time zone NOT NULL,
    data_registo timestamp without time zone NOT NULL
);


ALTER TABLE public.movimentacoes OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16475)
-- Name: movimentacoes_movimentacoes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.movimentacoes_movimentacoes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.movimentacoes_movimentacoes_id_seq OWNER TO postgres;

--
-- TOC entry 4886 (class 0 OID 0)
-- Dependencies: 221
-- Name: movimentacoes_movimentacoes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.movimentacoes_movimentacoes_id_seq OWNED BY public.movimentacoes.movimentacoes_id;


--
-- TOC entry 218 (class 1259 OID 16460)
-- Name: produtos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.produtos (
    produto_id integer NOT NULL,
    nome character varying(100) NOT NULL,
    descricao character varying(255),
    categoria character varying(100),
    stock_maximo integer,
    stock_atual integer,
    stock_encomenda integer,
    stock_minimo integer,
    ultimo_preco_compra double precision,
    preco_medio_compra double precision,
    iva double precision,
    status_stock public.statusstockenum NOT NULL,
    data_adicao timestamp without time zone NOT NULL
);


ALTER TABLE public.produtos OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16459)
-- Name: produtos_produto_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.produtos_produto_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.produtos_produto_id_seq OWNER TO postgres;

--
-- TOC entry 4887 (class 0 OID 0)
-- Dependencies: 217
-- Name: produtos_produto_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.produtos_produto_id_seq OWNED BY public.produtos.produto_id;


--
-- TOC entry 4715 (class 2604 OID 16470)
-- Name: locais locais_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.locais ALTER COLUMN locais_id SET DEFAULT nextval('public.locais_locais_id_seq'::regclass);


--
-- TOC entry 4716 (class 2604 OID 16479)
-- Name: movimentacoes movimentacoes_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movimentacoes ALTER COLUMN movimentacoes_id SET DEFAULT nextval('public.movimentacoes_movimentacoes_id_seq'::regclass);


--
-- TOC entry 4714 (class 2604 OID 16463)
-- Name: produtos produto_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produtos ALTER COLUMN produto_id SET DEFAULT nextval('public.produtos_produto_id_seq'::regclass);


--
-- TOC entry 4876 (class 0 OID 16467)
-- Dependencies: 220
-- Data for Name: locais; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.locais (locais_id, nome, descricao) FROM stdin;
1	Armazém (Portimão)	Av. Miguel Bombarda, 66
2	Loja (Albufeira)	R. 5 de Outubro, 24
\.


--
-- TOC entry 4878 (class 0 OID 16476)
-- Dependencies: 222
-- Data for Name: movimentacoes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.movimentacoes (movimentacoes_id, tipo, produto_id, local_origem_id, local_destino_id, quantidade, observacoes, data_movimentacao, data_registo) FROM stdin;
1	entrada	5	1	\N	5	Entrada de produto no estoque	2024-01-01 10:00:00	2024-01-01 09:00:00
2	saida	6	2	\N	3	Saída de produto para venda	2024-02-15 12:00:00	2024-02-15 09:00:00
3	entrada	7	1	\N	10	Entrada de produtos para reposição	2024-03-05 10:30:00	2024-03-05 09:00:00
4	saida	8	2	\N	7	Saída para distribuição	2024-04-10 11:00:00	2024-04-10 09:00:00
5	entrada	9	1	\N	4	Entrada de produtos	2024-05-12 09:15:00	2024-05-12 09:00:00
6	saida	10	2	\N	2	Saída para cliente	2024-06-20 14:00:00	2024-06-20 09:00:00
7	entrada	11	1	\N	3	Reposição de estoque de produto	2024-07-11 08:00:00	2024-07-11 09:00:00
8	saida	12	2	\N	1	Saída para venda	2024-08-25 10:00:00	2024-08-25 09:00:00
9	entrada	13	1	\N	5	Entrada de novos produtos armazem	2024-09-03 15:30:00	2024-09-03 09:00:00
10	saida	14	2	\N	6	Saída de produtos para venda	2024-10-18 16:00:00	2024-10-18 09:00:00
11	entrada	15	2	\N	8	Entrada de produtos em promoção	2024-11-07 10:00:00	2024-11-07 09:00:00
12	saida	16	2	\N	4	Saída para queima de estoque	2024-12-02 09:30:00	2024-12-02 09:00:00
13	transferencia	17	1	2	10	Transferência de estoque para loja	2024-01-10 13:00:00	2024-01-10 09:00:00
14	saida	18	2	\N	5	Saída para cliente hoteleiro	2024-02-07 12:15:00	2024-02-07 09:00:00
15	entrada	19	1	\N	6	Entrada de produtos para novo lote	2024-03-14 09:00:00	2024-03-14 09:00:00
16	transferencia	20	1	2	7	Transferência entre armazém e loja	2024-04-22 14:30:00	2024-04-22 09:00:00
17	entrada	21	1	\N	2	Entrada de amostras de produtos	2024-05-19 10:30:00	2024-05-19 09:00:00
18	saida	22	1	\N	3	Saída para teste	2024-06-12 15:00:00	2024-06-12 09:00:00
19	entrada	23	2	\N	9	Reposição de estoque de vendas rápidas	2024-07-04 12:00:00	2024-07-04 09:00:00
20	saida	24	2	\N	4	Saída de produtos para nova promoção	2024-08-06 10:15:00	2024-08-06 09:00:00
21	quebra	25	1	\N	1	Produto danificado e descartado	2024-09-01 11:30:00	2024-09-01 09:00:00
22	saida	26	2	\N	8	Vendas saldos	2024-10-25 09:45:00	2024-10-25 09:00:00
23	entrada	27	1	\N	7	Entrada para reposição de estoques sazonais	2024-11-13 08:15:00	2024-11-13 09:00:00
24	saida	28	2	\N	6	Saída de produtos para revenda	2024-12-14 14:30:00	2024-12-14 09:00:00
25	entrada	29	1	\N	5	Entrada de novos fornecedores	2024-01-03 13:30:00	2024-01-03 09:00:00
26	saida	30	2	\N	3	Saída para ajuste de estoque	2024-02-08 10:00:00	2024-02-08 09:00:00
27	transferencia	31	1	2	8	Entrada de novos modelos	2024-03-02 10:00:00	2024-03-02 09:00:00
28	saida	32	2	\N	2	Saída de produtos danificados	2024-04-17 12:00:00	2024-04-17 09:00:00
29	entrada	33	2	\N	9	Reposição de estoque de vendas rápidas	2024-05-25 13:00:00	2024-05-25 09:00:00
30	transferencia	34	1	2	7	Transferência de estoque	2024-06-30 09:30:00	2024-06-30 09:00:00
31	entrada	35	2	\N	6	Entrada de remessa urgente	2024-07-09 10:00:00	2024-07-09 09:00:00
32	quebra	36	2	\N	4	Produto danificado e retirado de estoque	2024-08-02 11:45:00	2024-08-02 09:00:00
33	saida	37	1	\N	3	Saída para inventário	2024-09-13 12:30:00	2024-09-13 09:00:00
34	entrada	38	2	\N	10	Entrada de novos lotes para promoção	2024-10-22 13:00:00	2024-10-22 09:00:00
35	saida	39	2	\N	5	Saída de produtos para vendas	2024-11-11 11:00:00	2024-11-11 09:00:00
36	transferencia	40	1	2	9	Transferência para loja	2024-12-20 10:30:00	2024-12-20 09:00:00
37	entrada	2	1	1	2		2025-01-03 00:00:00	2025-01-03 00:00:00
38	entrada	7	1	1	30	Reposição	2024-09-03 00:00:00	2024-09-24 00:00:00
39	entrada	2	1	1	2	teste	2024-11-10 00:00:00	2024-11-11 00:00:00
40	quebra	10	1	1	5	Quebra	2024-11-21 00:00:00	2024-11-22 00:00:00
41	entrada	2	1	1	2		2025-01-03 00:00:00	2025-01-03 00:00:00
42	quebra	41	1	1	2	Vendas	2024-05-08 00:00:00	2024-08-07 00:00:00
43	saida	15	2	1	5	Vendas Natal	2024-12-23 00:00:00	2024-12-23 00:00:00
\.


--
-- TOC entry 4874 (class 0 OID 16460)
-- Dependencies: 218
-- Data for Name: produtos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.produtos (produto_id, nome, descricao, categoria, stock_maximo, stock_atual, stock_encomenda, stock_minimo, ultimo_preco_compra, preco_medio_compra, iva, status_stock, data_adicao) FROM stdin;
2	Shampoo de Jaborandi	Shampoo natural de jaborandi	Shampoos	120	46	20	10	4.5	4	23	Inativo	2023-11-10 00:00:00
5	Shampoo de Babosa	Shampoo natural com babosa	Shampoos	180	25	15	10	5	4.5	23	Inativo	2023-08-30 00:00:00
15	Creme para Mãos de Camomila	Creme hidratante para mãos com camomila	Cremes	150	85	50	15	7	6	23	Ativo	2024-10-05 00:00:00
4	Balm Labial de Laranja	Balm labial natural com aroma de laranja	Balms	50	15	5	3	2.5	2	23	Inativo	2023-09-20 00:00:00
22	Balm Labial de Goiaba	Balm labial com essência de goiaba	Balms	60	35	15	5	3.5	3	23	Ativo	2024-05-10 00:00:00
3	Creme de Cacau e Manteiga de Karité	Creme hidratante com cacau e manteiga de karité	Cremes	150	30	10	5	6	5.5	23	Inativo	2023-10-15 00:00:00
9	Creme Hidratante de Aloe Vera	Creme hidratante com aloe vera	Cremes	150	90	60	10	6	5	23	Ativo	2024-04-12 00:00:00
12	Creme Facial Anti-idade	Creme facial anti-idade com ingredientes naturais	Cremes	200	130	100	30	15	12	23	Ativo	2024-07-20 00:00:00
16	Creme Hidratante de Abacate	Creme hidratante com óleo de abacate	Cremes	100	55	30	15	4.5	3.5	23	Ativo	2024-11-10 00:00:00
13	Shampoo de Coco	Shampoo natural de coco	Shampoos	180	100	70	20	5	4.5	23	Ativo	2024-08-25 00:00:00
18	Shampoo de Jojoba	Shampoo natural com óleo de jojoba	Shampoos	180	100	70	20	6	5.2	23	Ativo	2024-01-20 00:00:00
25	Shampoo de Baobá	Shampoo natural com óleo de baobá	Shampoos	180	120	70	25	7.5	6.2	23	Ativo	2024-08-01 00:00:00
29	Shampoo de Babosa	Shampoo natural com babosa	Shampoos	200	130	70	20	5.5	4.8	23	Ativo	2024-12-15 00:00:00
33	Shampoo de Abacate	Shampoo natural com óleo de abacate	Shampoos	150	80	50	20	6.5	5.7	23	Ativo	2025-04-15 00:00:00
37	Shampoo de Alecrim	Shampoo natural de alecrim	Shampoos	180	90	60	25	6	5.3	23	Ativo	2025-08-01 00:00:00
8	Óleo Essencial de Lavanda	Óleo essencial de lavanda	Óleos	120	70	50	15	10	8.5	23	Ativo	2024-03-01 00:00:00
14	Óleo Essencial de Tea Tree	Óleo essencial de tea tree	Óleos	140	85	60	20	12	10	23	Ativo	2024-09-10 00:00:00
19	Óleo de Ricino para Cabelos	Óleo de ricino para fortalecimento capilar	Óleos	150	80	50	10	8	6.8	23	Ativo	2024-02-05 00:00:00
26	Óleo Essencial de Capim-Limão	Óleo essencial de capim-limão	Óleos	120	65	40	10	11	9.5	23	Ativo	2024-09-05 00:00:00
30	Óleo de Amêndoas	Óleo de amêndoas para a pele	Óleos	140	85	50	10	10	8	23	Ativo	2025-01-01 00:00:00
34	Óleo Essencial de Bergamota	Óleo essencial de bergamota	Óleos	130	70	40	15	11.5	9.8	23	Ativo	2025-05-20 00:00:00
38	Óleo de Rícino	Óleo de rícino para fortalecimento capilar	Óleos	150	80	40	10	8	6.5	23	Ativo	2025-09-05 00:00:00
6	Sabonete de Maracujá	Sabonete natural de maracujá	Sabonetes	100	50	30	10	2.5	2	23	Ativo	2024-01-10 00:00:00
11	Sabonete de Rosa Mosqueta	Sabonete natural com óleo de rosa mosqueta	Sabonetes	80	40	20	10	3.5	3	23	Ativo	2024-06-10 00:00:00
17	Sabonete de Açai	Sabonete natural com essência de açai	Sabonetes	90	50	20	5	3.2	2.7	23	Ativo	2024-12-01 00:00:00
21	Sabonete de Eucalipto	Sabonete com essência de eucalipto	Sabonetes	70	40	20	5	3	2.4	23	Ativo	2024-04-15 00:00:00
24	Sabonete de Laranja	Sabonete com essência natural de laranja	Sabonetes	100	50	30	15	3.5	3	23	Ativo	2024-07-15 00:00:00
28	Sabonete de Melaleuca	Sabonete com essência de melaleuca	Sabonetes	90	60	25	10	3.2	2.8	23	Ativo	2024-11-05 00:00:00
32	Sabonete de Pitanga	Sabonete com essência de pitanga	Sabonetes	110	55	35	10	3.8	3.3	23	Ativo	2025-03-05 00:00:00
36	Sabonete de Cacau	Sabonete com essência de cacau	Sabonetes	100	60	40	15	3	2.6	23	Ativo	2025-07-10 00:00:00
1	Sabonete de Alecrim	Sabonete natural com alecrim	Sabonetes	100	30	10	5	3	2.5	23	Ativo	2025-01-04 00:00:00
7	Shampoo de Erva Doce	Shampoo natural de erva doce	Shampoos	200	180	80	20	4	3.5	23	Ativo	2024-02-15 00:00:00
10	Balm Labial de Menta	Balm labial natural de menta	Balms	50	25	20	5	3	2.5	23	Ativo	2024-05-05 00:00:00
20	Creme para Pés de Menta	Creme hidratante para pés com menta	Cremes	120	70	40	10	5.5	4.8	23	Ativo	2024-03-10 00:00:00
23	Creme Anti-idade de Chá Verde	Creme anti-idade com chá verde	Cremes	150	90	60	10	9	7.5	23	Ativo	2024-06-20 00:00:00
27	Creme Hidratante de Manga	Creme hidratante com manteiga de manga	Cremes	150	90	50	15	5.5	4.7	23	Ativo	2024-10-20 00:00:00
31	Creme Corporal de Uva	Creme corporal com extrato de uva	Cremes	180	100	60	15	7	6.2	23	Ativo	2025-02-10 00:00:00
35	Creme Facial de Argila Verde	Creme facial com argila verde	Cremes	150	95	55	15	9.5	8	23	Ativo	2025-06-25 00:00:00
39	Creme Hidratante de Lichia	Creme hidratante com extrato de lichia	Cremes	160	100	60	15	5	4.3	23	Ativo	2025-10-10 00:00:00
40	Creme Facial de Maracujá	Creme hidratante facial com extrato de maracujá	Cremes	150	75	40	20	12.5	11.75	23	Ativo	2024-12-23 00:00:00
42	Óleo de Rosa Mosqueta	Óleo natural de rosa mosqueta, rico em vitamina C.	Óleos	150	8	5	10	40	38	23	Ativo	2025-01-01 00:00:00
43	Shampoo de Abacate	Shampoo suave com abacate orgânico.	Shampoos	200	200	0	50	18	17.5	23	Ativo	2025-01-01 00:00:00
44	Balm Labial Natural de Morango	Bálsamo labial com cera de abelha e morango.	Balms	100	120	0	20	10	9.5	23	Ativo	2025-01-01 00:00:00
41	Creme Hidratante de Lavanda	Creme hidratante com manteiga de karité e óleos essenciais de lavanda.	Cremes	100	8	0	10	25.5	24	23	Ativo	2025-01-01 00:00:00
\.


--
-- TOC entry 4888 (class 0 OID 0)
-- Dependencies: 219
-- Name: locais_locais_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.locais_locais_id_seq', 2, true);


--
-- TOC entry 4889 (class 0 OID 0)
-- Dependencies: 221
-- Name: movimentacoes_movimentacoes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.movimentacoes_movimentacoes_id_seq', 43, true);


--
-- TOC entry 4890 (class 0 OID 0)
-- Dependencies: 217
-- Name: produtos_produto_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.produtos_produto_id_seq', 44, true);


--
-- TOC entry 4720 (class 2606 OID 16474)
-- Name: locais locais_nome_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.locais
    ADD CONSTRAINT locais_nome_key UNIQUE (nome);


--
-- TOC entry 4722 (class 2606 OID 16472)
-- Name: locais locais_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.locais
    ADD CONSTRAINT locais_pkey PRIMARY KEY (locais_id);


--
-- TOC entry 4724 (class 2606 OID 16481)
-- Name: movimentacoes movimentacoes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_pkey PRIMARY KEY (movimentacoes_id);


--
-- TOC entry 4718 (class 2606 OID 16465)
-- Name: produtos produtos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produtos
    ADD CONSTRAINT produtos_pkey PRIMARY KEY (produto_id);


--
-- TOC entry 4725 (class 2606 OID 16492)
-- Name: movimentacoes movimentacoes_local_destino_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_local_destino_id_fkey FOREIGN KEY (local_destino_id) REFERENCES public.locais(locais_id);


--
-- TOC entry 4726 (class 2606 OID 16487)
-- Name: movimentacoes movimentacoes_local_origem_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_local_origem_id_fkey FOREIGN KEY (local_origem_id) REFERENCES public.locais(locais_id);


--
-- TOC entry 4727 (class 2606 OID 16482)
-- Name: movimentacoes movimentacoes_produto_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_produto_id_fkey FOREIGN KEY (produto_id) REFERENCES public.produtos(produto_id);


-- Completed on 2025-01-04 13:57:46

--
-- PostgreSQL database dump complete
--

