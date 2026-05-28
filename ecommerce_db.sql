--
-- PostgreSQL database dump
--

\restrict aEJRW5RXM2b24RGQenXaC3iOcaWdxRqRRlqNT2gIspVxKeRpkehobdDhSBKUf2j

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-05-29 05:05:45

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
-- TOC entry 6 (class 2615 OID 16484)
-- Name: test; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA test;


ALTER SCHEMA test OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 16425)
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    customer_id integer NOT NULL,
    c_name text NOT NULL,
    c_email text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16424)
-- Name: customers_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customers_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customers_customer_id_seq OWNER TO postgres;

--
-- TOC entry 4949 (class 0 OID 0)
-- Dependencies: 220
-- Name: customers_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customers_customer_id_seq OWNED BY public.customers.customer_id;


--
-- TOC entry 227 (class 1259 OID 16467)
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    order_item_id integer NOT NULL,
    order_id integer,
    product_id integer,
    quantity integer,
    price numeric(10,2)
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16466)
-- Name: order_items_order_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_order_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_order_item_id_seq OWNER TO postgres;

--
-- TOC entry 4950 (class 0 OID 0)
-- Dependencies: 226
-- Name: order_items_order_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_order_item_id_seq OWNED BY public.order_items.order_item_id;


--
-- TOC entry 225 (class 1259 OID 16451)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    customer_id integer,
    order_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    status text
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16450)
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_order_id_seq OWNER TO postgres;

--
-- TOC entry 4951 (class 0 OID 0)
-- Dependencies: 224
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;


--
-- TOC entry 223 (class 1259 OID 16438)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    p_id integer NOT NULL,
    p_name text NOT NULL,
    p_category text NOT NULL,
    p_price numeric(10,2),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16437)
-- Name: products_p_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_p_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_p_id_seq OWNER TO postgres;

--
-- TOC entry 4952 (class 0 OID 0)
-- Dependencies: 222
-- Name: products_p_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_p_id_seq OWNED BY public.products.p_id;


--
-- TOC entry 4771 (class 2604 OID 16428)
-- Name: customers customer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers ALTER COLUMN customer_id SET DEFAULT nextval('public.customers_customer_id_seq'::regclass);


--
-- TOC entry 4777 (class 2604 OID 16470)
-- Name: order_items order_item_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN order_item_id SET DEFAULT nextval('public.order_items_order_item_id_seq'::regclass);


--
-- TOC entry 4775 (class 2604 OID 16454)
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- TOC entry 4773 (class 2604 OID 16441)
-- Name: products p_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN p_id SET DEFAULT nextval('public.products_p_id_seq'::regclass);


--
-- TOC entry 4937 (class 0 OID 16425)
-- Dependencies: 221
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (customer_id, c_name, c_email, created_at) FROM stdin;
1	Ali Hassan	ali@email.com	2026-05-29 03:48:31.035397
2	Siti Aisyah	siti@email.com	2026-05-29 03:48:31.035397
3	John Tan	john@email.com	2026-05-29 03:48:31.035397
4	Nurul Amin	nurul@email.com	2026-05-29 03:48:31.035397
5	Aina Rahman	aina@email.com	2026-05-29 04:21:19.894145
6	Daniel Lee	daniel@email.com	2026-05-29 04:21:19.894145
7	Farid Hassan	farid@email.com	2026-05-29 04:21:19.894145
8	Nur Amalina	amalina@email.com	2026-05-29 04:21:19.894145
\.


--
-- TOC entry 4943 (class 0 OID 16467)
-- Dependencies: 227
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (order_item_id, order_id, product_id, quantity, price) FROM stdin;
1	1	1	1	2999.00
2	1	2	2	2599.00
3	2	3	1	1099.00
4	2	1	1	2999.00
5	3	2	1	3999.00
6	4	4	2	899.00
7	5	5	1	599.00
8	5	2	1	3999.00
\.


--
-- TOC entry 4941 (class 0 OID 16451)
-- Dependencies: 225
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, customer_id, order_date, status) FROM stdin;
1	1	2026-05-29 04:17:55.036726	completed
2	2	2026-05-29 04:21:38.186263	completed
3	3	2026-05-29 04:21:38.186263	pending
4	4	2026-05-29 04:21:38.186263	completed
5	1	2026-05-29 04:21:38.186263	completed
\.


--
-- TOC entry 4939 (class 0 OID 16438)
-- Dependencies: 223
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (p_id, p_name, p_category, p_price, created_at) FROM stdin;
1	iPhone 13	Electronics	2999.00	2026-05-29 03:58:52.552518
2	Samsung Galaxy S22	Electronics	2599.00	2026-05-29 03:58:52.552518
3	Dell XPS 13 Laptop	Computers	4999.00	2026-05-29 03:58:52.552518
4	HP Wireless Mouse	Accessories	79.90	2026-05-29 03:58:52.552518
5	Mechanical Keyboard	Accessories	199.00	2026-05-29 03:58:52.552518
6	Sony WH-1000XM5 Headphones	Audio	1499.00	2026-05-29 03:58:52.552518
7	Apple Watch Series 8	Wearables	1899.00	2026-05-29 03:58:52.552518
8	Logitech Webcam C920	Accessories	299.00	2026-05-29 03:58:52.552518
9	ASUS Gaming Monitor	Computers	1299.00	2026-05-29 03:58:52.552518
10	USB-C Charger 65W	Accessories	89.00	2026-05-29 03:58:52.552518
11	iPhone 13	Electronics	2999.00	2026-05-29 03:59:02.314634
12	Samsung Galaxy S22	Electronics	2599.00	2026-05-29 03:59:02.314634
13	Dell XPS 13 Laptop	Computers	4999.00	2026-05-29 03:59:02.314634
14	HP Wireless Mouse	Accessories	79.90	2026-05-29 03:59:02.314634
15	Mechanical Keyboard	Accessories	199.00	2026-05-29 03:59:02.314634
16	Sony WH-1000XM5 Headphones	Audio	1499.00	2026-05-29 03:59:02.314634
17	Apple Watch Series 8	Wearables	1899.00	2026-05-29 03:59:02.314634
18	Logitech Webcam C920	Accessories	299.00	2026-05-29 03:59:02.314634
19	ASUS Gaming Monitor	Computers	1299.00	2026-05-29 03:59:02.314634
20	USB-C Charger 65W	Accessories	89.00	2026-05-29 03:59:02.314634
21	iPad Air	Electronics	2499.00	2026-05-29 04:21:30.847775
22	Lenovo ThinkPad	Computers	3999.00	2026-05-29 04:21:30.847775
23	AirPods Pro	Audio	1099.00	2026-05-29 04:21:30.847775
24	Gaming Chair	Furniture	899.00	2026-05-29 04:21:30.847775
25	Office Desk	Furniture	599.00	2026-05-29 04:21:30.847775
\.


--
-- TOC entry 4953 (class 0 OID 0)
-- Dependencies: 220
-- Name: customers_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customers_customer_id_seq', 8, true);


--
-- TOC entry 4954 (class 0 OID 0)
-- Dependencies: 226
-- Name: order_items_order_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_order_item_id_seq', 8, true);


--
-- TOC entry 4955 (class 0 OID 0)
-- Dependencies: 224
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 5, true);


--
-- TOC entry 4956 (class 0 OID 0)
-- Dependencies: 222
-- Name: products_p_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_p_id_seq', 25, true);


--
-- TOC entry 4779 (class 2606 OID 16436)
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);


--
-- TOC entry 4785 (class 2606 OID 16473)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id);


--
-- TOC entry 4783 (class 2606 OID 16460)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- TOC entry 4781 (class 2606 OID 16449)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (p_id);


--
-- TOC entry 4787 (class 2606 OID 16474)
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- TOC entry 4788 (class 2606 OID 16479)
-- Name: order_items order_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(p_id);


--
-- TOC entry 4786 (class 2606 OID 16461)
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id);


-- Completed on 2026-05-29 05:05:45

--
-- PostgreSQL database dump complete
--

\unrestrict aEJRW5RXM2b24RGQenXaC3iOcaWdxRqRRlqNT2gIspVxKeRpkehobdDhSBKUf2j

