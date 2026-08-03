--
-- PostgreSQL database dump
--

\restrict hBbW9iGHIZy7kPYYb9QhROTmwZM3Nioo7c0Iuq2tOc6kk8Ycn64d4c4mOajgjus

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- Name: cart_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cart_items (
    id bigint NOT NULL,
    cart_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer DEFAULT 1 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.cart_items OWNER TO postgres;

--
-- Name: cart_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cart_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cart_items_id_seq OWNER TO postgres;

--
-- Name: cart_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cart_items_id_seq OWNED BY public.cart_items.id;


--
-- Name: carts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carts (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.carts OWNER TO postgres;

--
-- Name: carts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.carts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.carts_id_seq OWNER TO postgres;

--
-- Name: carts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.carts_id_seq OWNED BY public.carts.id;


--
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO postgres;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO postgres;

--
-- Name: jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO postgres;

--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO postgres;

--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id bigint NOT NULL,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    price numeric(10,2) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_id_seq OWNER TO postgres;

--
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    total_amount numeric(10,2) DEFAULT '0'::numeric NOT NULL,
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    payment_status character varying(20) DEFAULT 'pending'::character varying
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    id bigint NOT NULL,
    order_id bigint NOT NULL,
    user_id bigint NOT NULL,
    payment_method character varying(255) NOT NULL,
    transaction_reference character varying(255) NOT NULL,
    amount numeric(10,2) NOT NULL,
    proof_image character varying(255),
    status character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    verified_by bigint,
    verified_at timestamp(0) without time zone,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    payment_date timestamp without time zone,
    CONSTRAINT payments_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'approved'::character varying, 'rejected'::character varying])::text[])))
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payments_id_seq OWNER TO postgres;

--
-- Name: payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;


--
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name text NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO postgres;

--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO postgres;

--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id bigint NOT NULL,
    category_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    stock integer DEFAULT 0 NOT NULL,
    image character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    seller_id bigint
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    user_id bigint NOT NULL,
    rating smallint NOT NULL,
    comment text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- Name: reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reviews_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reviews_id_seq OWNER TO postgres;

--
-- Name: reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reviews_id_seq OWNED BY public.reviews.id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    role character varying(255) DEFAULT 'customer'::character varying NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    phone character varying(255),
    address character varying(255),
    city character varying(255),
    region character varying(255),
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['admin'::character varying, 'customer'::character varying, 'seller'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: cart_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_items ALTER COLUMN id SET DEFAULT nextval('public.cart_items_id_seq'::regclass);


--
-- Name: carts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts ALTER COLUMN id SET DEFAULT nextval('public.carts_id_seq'::regclass);


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: payments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);


--
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: reviews id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews ALTER COLUMN id SET DEFAULT nextval('public.reviews_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache (key, value, expiration) FROM stdin;
\.


--
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- Data for Name: cart_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cart_items (id, cart_id, product_id, quantity, created_at, updated_at) FROM stdin;
21	7	11	1	2026-07-27 04:02:21	2026-07-27 04:02:21
\.


--
-- Data for Name: carts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carts (id, user_id, created_at, updated_at) FROM stdin;
1	1	2026-07-15 04:57:33	2026-07-15 04:57:33
2	2	2026-07-15 11:48:30	2026-07-15 11:48:30
3	3	2026-07-15 12:36:13	2026-07-15 12:36:13
4	4	2026-07-20 13:09:05	2026-07-20 13:09:05
5	5	2026-07-21 05:34:36	2026-07-21 05:34:36
6	6	2026-07-22 17:13:49	2026-07-22 17:13:49
7	7	2026-07-27 04:02:21	2026-07-27 04:02:21
8	8	2026-07-27 04:19:49	2026-07-27 04:19:49
9	9	2026-07-27 04:34:31	2026-07-27 04:34:31
10	10	2026-07-27 04:50:59	2026-07-27 04:50:59
11	11	2026-07-27 07:09:09	2026-07-27 07:09:09
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, name, description, created_at, updated_at) FROM stdin;
2	Detergents	Washing powder products	2026-07-18 22:07:45	2026-07-18 22:07:45
3	Bar Soap Products	All bar soap products	2026-07-18 22:08:32	2026-07-28 15:01:41
4	Cosmetics	Beauty and personal care products	2026-07-28 15:03:10	2026-07-28 15:03:10
6	Natural soap	cleaning	2026-07-29 08:54:15	2026-07-29 08:54:15
1	Multipurpose soap	cleaning and washing	2026-07-15 05:00:57	2026-07-29 09:05:40
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2026_07_14_154058_create_categories_table	1
5	2026_07_14_154331_create_products_table	1
6	2026_07_14_183000_create_personal_access_tokens_table	1
7	2026_07_15_044516_create_carts_table	2
8	2026_07_15_044548_create_cart_items_table	2
9	2026_07_15_052008_create_orders_table	3
10	2026_07_15_052021_create_order_items_table	3
11	2026_07_22_165338_add_phone_to_users_table	4
12	2026_07_27_032231_add_address_fields_to_users_table	5
13	2026_07_28_040812_add_seller_id_to_products_table	6
14	2026_07_29_105415_create_payments_table	7
15	2026_07_31_045355_create_reviews_table	8
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (id, order_id, product_id, quantity, price, created_at, updated_at) FROM stdin;
12	14	11	2	5000.00	2026-07-21 06:11:22	2026-07-21 06:11:22
13	15	11	1	5000.00	2026-07-22 17:14:00	2026-07-22 17:14:00
14	16	11	1	5000.00	2026-07-27 04:20:00	2026-07-27 04:20:00
15	17	13	1	3500.00	2026-07-27 04:34:43	2026-07-27 04:34:43
16	18	11	1	5000.00	2026-07-27 04:51:22	2026-07-27 04:51:22
17	19	13	1	3500.00	2026-07-27 07:09:19	2026-07-27 07:09:19
18	20	11	1	5000.00	2026-07-28 13:38:38	2026-07-28 13:38:38
19	21	48	1	2500.00	2026-07-28 13:39:02	2026-07-28 13:39:02
20	22	13	1	3500.00	2026-07-29 12:32:44	2026-07-29 12:32:44
22	24	48	1	2500.00	2026-07-29 13:01:55	2026-07-29 13:01:55
23	24	15	1	3500.00	2026-07-29 13:01:55	2026-07-29 13:01:55
24	25	13	2	3500.00	2026-07-29 14:11:00	2026-07-29 14:11:00
25	25	11	2	5000.00	2026-07-29 14:11:00	2026-07-29 14:11:00
26	26	11	1	5000.00	2026-07-31 07:45:23	2026-07-31 07:45:23
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, user_id, total_amount, status, created_at, updated_at, payment_status) FROM stdin;
5	2	1400000.00	pending	2026-07-15 13:57:22	2026-07-15 13:57:22	pending
8	4	700000.00	pending	2026-07-21 04:28:13	2026-07-21 04:28:13	pending
9	4	700000.00	pending	2026-07-21 04:29:05	2026-07-21 04:29:05	pending
10	4	700000.00	pending	2026-07-21 04:41:33	2026-07-21 04:41:33	pending
11	5	700000.00	pending	2026-07-21 05:34:57	2026-07-21 05:34:57	pending
12	5	700000.00	pending	2026-07-21 05:40:52	2026-07-21 05:40:52	pending
6	2	700000.00	confirmed	2026-07-21 04:13:24	2026-07-22 14:42:19	pending
1	1	700000.00	confirmed	2026-07-15 05:36:01	2026-07-22 15:17:38	pending
3	3	700000.00	shipped	2026-07-15 12:37:28	2026-07-22 15:17:52	pending
2	2	2100000.00	shipped	2026-07-15 12:19:09	2026-07-22 15:18:03	pending
13	5	350000.00	shipped	2026-07-21 05:58:09	2026-07-27 07:10:37	pending
21	5	2500.00	shipped	2026-07-28 13:39:02	2026-07-29 15:13:06	pending
19	11	3500.00	confirmed	2026-07-27 07:09:19	2026-07-29 15:13:24	pending
18	10	5000.00	confirmed	2026-07-27 04:51:22	2026-07-29 15:14:09	pending
24	4	6000.00	delivered	2026-07-29 13:01:55	2026-07-29 16:30:39	pending
16	8	5000.00	delivered	2026-07-27 04:20:00	2026-07-29 16:31:12	pending
22	4	3500.00	delivered	2026-07-29 12:32:44	2026-07-29 16:31:49	pending
14	5	10000.00	delivered	2026-07-21 06:11:22	2026-07-31 09:05:28	pending
26	5	5000.00	shipped	2026-07-31 07:45:23	2026-07-31 09:06:08	pending
20	5	5000.00	shipped	2026-07-28 13:38:38	2026-07-31 12:47:06	pending
25	5	17000.00	shipped	2026-07-29 14:11:00	2026-07-31 15:59:22	pending
17	9	3500.00	confirmed	2026-07-27 04:34:43	2026-07-31 17:12:50	pending
15	6	5000.00	confirmed	2026-07-22 17:14:00	2026-07-31 17:13:02	pending
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (id, order_id, user_id, payment_method, transaction_reference, amount, proof_image, status, verified_by, verified_at, notes, created_at, updated_at, payment_date) FROM stdin;
1	21	4	M-Pesa	ABC123456	2500.00	payments/YJUYh1NXp87Y8jgOhAwkaq8bukfXGT80Rds3NzKg.jpg	rejected	2	2026-07-29 11:42:46	Transaction reference not found.	2026-07-29 11:20:06	2026-07-29 11:42:46	\N
4	26	5	Airtel Money	ABD123456	5000.00	\N	pending	\N	\N	\N	2026-07-31 07:46:44	2026-07-31 07:46:44	\N
2	14	5	M-Pesa	grhrhrh	10000.00	payments/hdz1rdjrsrLQeWBfuVeJSelbaq1a11WMHUE8H3qJ.jpg	approved	2	2026-07-31 07:58:41	\N	2026-07-29 13:18:42	2026-07-31 07:58:41	\N
3	20	5	M-Pesa	AB11233	5000.00	\N	approved	2	2026-07-31 08:04:34	\N	2026-07-29 15:25:06	2026-07-31 08:04:34	\N
5	11	5	CRDB Bank	AV123	700000.00	\N	pending	\N	\N	\N	2026-07-31 16:45:05	2026-07-31 16:45:05	\N
\.


--
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
2	App\\Models\\User	1	flutter_app	c3b48a65f53f6d1876eafa71dc502f6687b2271c712adacd52db0c3b66bb2cdf	["*"]	\N	\N	2026-07-14 19:27:56	2026-07-14 19:27:56
8	App\\Models\\User	4	flutter_app	9a450ea76253c09975c9d9db254ab064d2f901ac095cf72222e9ffddb334d6b5	["*"]	2026-07-31 12:33:59	\N	2026-07-15 06:06:35	2026-07-31 12:33:59
1	App\\Models\\User	1	flutter_app	9f5e2085a6050af67517e53565e6b493ab8011ff2550d2f26b9fa1826de560f3	["*"]	2026-07-15 05:36:01	\N	2026-07-14 19:24:56	2026-07-15 05:36:01
7	App\\Models\\User	3	flutter_app	60698bf06ee69f2128076717a8bd631b151e9c51829288c56d8d0faf1251b43f	["*"]	\N	\N	2026-07-15 06:05:59	2026-07-15 06:05:59
10	App\\Models\\User	3	flutter_app	c58dbad584b874867ca98e551bbf3f2e76c3e5879b3026b46da2fa8705b9d45b	["*"]	2026-07-31 12:39:34	\N	2026-07-15 07:28:48	2026-07-31 12:39:34
9	App\\Models\\User	2	flutter_app	913f648c78e1a8b6b56fee1e8b07f759946035899904d9988dedb933e8c12583	["*"]	\N	\N	2026-07-15 06:25:34	2026-07-15 06:25:34
4	App\\Models\\User	3	flutter_app	a779199dbc569f443afba22b6f22f14a7fdacb42317d6d8e25f86125a01bfd10	["*"]	2026-07-15 06:40:48	\N	2026-07-15 06:02:19	2026-07-15 06:40:48
6	App\\Models\\User	2	flutter_app	a5f1f9a05aaf21af10e4dfc7f55ce1cecde5410705def7f273218b18046d1269	["*"]	2026-07-31 17:01:27	\N	2026-07-15 06:04:20	2026-07-31 17:01:27
3	App\\Models\\User	2	flutter_app	5bf48e01b3a706a77dc748392a943a67e16c45ee872719b76fb213a29b4e4ffc	["*"]	2026-07-15 06:58:08	\N	2026-07-15 06:01:19	2026-07-15 06:58:08
11	App\\Models\\User	3	flutter_app	dc2e631ae42efa10dbb48a190426e5b17c2f724da262de07159d21a304c20c5c	["*"]	2026-07-28 14:09:07	\N	2026-07-15 08:13:28	2026-07-28 14:09:07
13	App\\Models\\User	2	flutter_app	2f4fcea24ffd2c0c4114b762ff3bcf8a5e2a49b3a37052bb5896cb4b881f85c1	["*"]	\N	\N	2026-07-18 14:31:42	2026-07-18 14:31:42
12	App\\Models\\User	2	flutter_app	37764eb34032c0c5c122d3a7046635145739ab78fb71cd6672d7ba5537ab9cc9	["*"]	2026-07-15 12:27:41	\N	2026-07-15 08:24:31	2026-07-15 12:27:41
14	App\\Models\\User	2	flutter_app	6fa51310f3c50cc3b254103cfa2f39930a42c17988ea522d7c410eb98d3ef7b1	["*"]	\N	\N	2026-07-18 15:32:22	2026-07-18 15:32:22
5	App\\Models\\User	4	flutter_app	3173601e10f399088d75424f36ff2b8ae4c282a8932ddf735201cfaf25444b71	["*"]	2026-07-15 12:28:48	\N	2026-07-15 06:02:58	2026-07-15 12:28:48
15	App\\Models\\User	2	flutter_app	b56784cb4ae1ded1b218e5fdb6275c4a9ae9453cf546fe8ffc672dd2a1b4e3a9	["*"]	\N	\N	2026-07-18 15:32:22	2026-07-18 15:32:22
16	App\\Models\\User	2	flutter_app	7541e275ad2b09e70c263ffb68348bade0ddd412294a9483898c91c4cf48c0cd	["*"]	\N	\N	2026-07-18 15:32:23	2026-07-18 15:32:23
17	App\\Models\\User	2	flutter_app	4b16f8fdcfc03307443c753735794c6971fbcbcb27abf68b637cf173d2a7ed85	["*"]	\N	\N	2026-07-18 17:24:15	2026-07-18 17:24:15
18	App\\Models\\User	2	flutter_app	73e9625f7f6251fdd2d020faeafe3e966435f39ccf45d1877c2f6ee0f8869b60	["*"]	\N	\N	2026-07-18 17:24:17	2026-07-18 17:24:17
19	App\\Models\\User	2	flutter_app	58addd40303a004954acb2e76d5a91062ec63a7b1333a5dc52fe65bb6f90a6de	["*"]	\N	\N	2026-07-18 17:24:26	2026-07-18 17:24:26
20	App\\Models\\User	2	flutter_app	0bed5ac10e7e5d86cf032096086bd3d94328844227f74d468e1ebae9a0a6eacf	["*"]	\N	\N	2026-07-18 17:31:18	2026-07-18 17:31:18
21	App\\Models\\User	2	flutter_app	f6ce9a0970cb38787d875c8318b0cfb096e6c9425cf32bf98ac4590abcf5368a	["*"]	\N	\N	2026-07-18 17:32:39	2026-07-18 17:32:39
22	App\\Models\\User	2	flutter_app	f23af1bc3548d350d73eb8b064474a649cb542f03928853c13db1a0907e6e988	["*"]	\N	\N	2026-07-18 17:32:45	2026-07-18 17:32:45
23	App\\Models\\User	2	flutter_app	2998bd7700cca1ac151a3db71ae5a41b221742371db0cbf707b4b4b2a6d5159b	["*"]	\N	\N	2026-07-18 17:32:48	2026-07-18 17:32:48
24	App\\Models\\User	2	flutter_app	8803a218d3de735fbf4e4f0d717193d574653e4a6ae41de74596cbf765c4a364	["*"]	\N	\N	2026-07-18 19:02:38	2026-07-18 19:02:38
25	App\\Models\\User	2	flutter_app	869a7cb7fe6f61ca15c52c4f66521aed6a31dab42c47bd4c924d5fdbbc1589ed	["*"]	\N	\N	2026-07-18 19:23:57	2026-07-18 19:23:57
26	App\\Models\\User	2	flutter_app	45d9eca172a59f49138ac107960561e34197583dc368706e0270b2de47089808	["*"]	\N	\N	2026-07-18 19:25:11	2026-07-18 19:25:11
27	App\\Models\\User	4	flutter_app	d0fb5e80c32a458f5fc093d7abed9eb93f2cc5c1eebcf42470b38b6741c66631	["*"]	\N	\N	2026-07-18 19:25:33	2026-07-18 19:25:33
28	App\\Models\\User	3	flutter_app	9f8166a8ee9ff4a52bfb752a691b176896b4d5ba1a3b2d830dac5fb8616bd91c	["*"]	\N	\N	2026-07-18 19:26:00	2026-07-18 19:26:00
29	App\\Models\\User	3	flutter_app	f3c3783ee87a7c89d41672bdcc2f258346c4a7b30daa9ae234bdfa7d26abe14c	["*"]	\N	\N	2026-07-18 19:34:40	2026-07-18 19:34:40
30	App\\Models\\User	4	flutter_app	7bbdd9ba27275ae67d40a6fa1750e9e1bfea8d86419942cd382efcf4c200a9e3	["*"]	\N	\N	2026-07-18 19:35:51	2026-07-18 19:35:51
31	App\\Models\\User	2	flutter_app	c9507d8766bbfaeb1f74140de1d5dd670597c94ccff1a392e76f54895786f15d	["*"]	\N	\N	2026-07-18 19:36:09	2026-07-18 19:36:09
32	App\\Models\\User	4	flutter_app	684079a429def3ae1fd1515cf23e5321369565a346b0680bd616e91c875610a1	["*"]	\N	\N	2026-07-18 19:54:55	2026-07-18 19:54:55
33	App\\Models\\User	4	flutter_app	fe194ec401341217677660d9d047b48ab5c9fa42ab3fa5342f8f218a06ae1cc3	["*"]	\N	\N	2026-07-18 20:11:31	2026-07-18 20:11:31
34	App\\Models\\User	4	flutter_app	63d1456e1323adb7d85dc30bf9ae699bb4794c46b8fef82763b19aafd73138d1	["*"]	\N	\N	2026-07-18 20:21:16	2026-07-18 20:21:16
35	App\\Models\\User	4	flutter_app	8ec34e853166babd42b1ad9130b226f22b57bf5046ae5ee2a616f70f8b12c696	["*"]	\N	\N	2026-07-20 05:45:57	2026-07-20 05:45:57
36	App\\Models\\User	4	flutter_app	9272faca0b9229e7f4bbce3b1c75e384b25ad97eca69f2cf328d913f70bcc590	["*"]	\N	\N	2026-07-20 05:46:21	2026-07-20 05:46:21
37	App\\Models\\User	4	flutter_app	f27ca27e77e0bb9c1aa898e87b9da20e2a1872bcc432f88dd6a2ea313b73c85a	["*"]	\N	\N	2026-07-20 06:03:37	2026-07-20 06:03:37
38	App\\Models\\User	4	flutter_app	a05e59b1588927b524f9b877c97ac2bf41ad9b62e37872484ec7f9a48c0c0ee4	["*"]	\N	\N	2026-07-20 06:10:07	2026-07-20 06:10:07
39	App\\Models\\User	4	flutter_app	c5070c43dbb246780d40a0e157b0d6cbb5ab457eeb5dd789c84b0855e81032f2	["*"]	\N	\N	2026-07-20 06:24:17	2026-07-20 06:24:17
40	App\\Models\\User	4	flutter_app	e780c380719a9e0f7f952aaf8fb3e5825ab3236dd05233087fa24010a8c07c3f	["*"]	\N	\N	2026-07-20 06:24:56	2026-07-20 06:24:56
41	App\\Models\\User	4	flutter_app	7646bbe32620ea44ea6ab629fe73656fd64588bff594859f75b9c457ba591b55	["*"]	\N	\N	2026-07-20 06:27:50	2026-07-20 06:27:50
42	App\\Models\\User	4	flutter_app	ee14fd84cafafb5fba3f4d4b5ced1c0322a614ebab52c8ac315b1a2f41bc0de9	["*"]	\N	\N	2026-07-20 06:33:20	2026-07-20 06:33:20
43	App\\Models\\User	4	flutter_app	cc370356ea766471a5b65baccb4f76fb0ebdbb2fca1d9a8187982793c72becbe	["*"]	\N	\N	2026-07-20 06:40:44	2026-07-20 06:40:44
44	App\\Models\\User	2	flutter_app	51e49c174d0babb81c782ad37ac460d4d82a98cad877bc92cb3ed024c0aded5e	["*"]	\N	\N	2026-07-20 06:42:47	2026-07-20 06:42:47
45	App\\Models\\User	4	flutter_app	c73a67a145802ab74ffd6dd16df71a36deb0d10e80815268a6cd6aeec65507f0	["*"]	\N	\N	2026-07-20 06:43:34	2026-07-20 06:43:34
46	App\\Models\\User	4	flutter_app	220837c53b187d68ca8e6276ccadb7518e6d8601843ab49466949431c77b8114	["*"]	\N	\N	2026-07-20 06:56:11	2026-07-20 06:56:11
47	App\\Models\\User	4	flutter_app	def86cf3755d920f32f76f2c75a62d7f6144190731a17ed1484f7bd087ca2be4	["*"]	\N	\N	2026-07-20 06:56:13	2026-07-20 06:56:13
48	App\\Models\\User	4	flutter_app	ec2dc5be0d01fd0c2cb4761f00dc8c32053684245396ff1f939c402c84bcbf55	["*"]	\N	\N	2026-07-20 06:57:18	2026-07-20 06:57:18
49	App\\Models\\User	4	flutter_app	9d8d8c93e665db0ee5d52f3be3749df1b3596c2494095b3f8e9eac8b725197ac	["*"]	\N	\N	2026-07-20 07:15:17	2026-07-20 07:15:17
52	App\\Models\\User	4	flutter_app	047e58e5508f3dc4fffaaaf7a9008ece894e57852d4dc7bfc9660e9d3d7af639	["*"]	2026-07-20 14:14:15	\N	2026-07-20 14:14:15	2026-07-20 14:14:15
53	App\\Models\\User	4	flutter_app	902a32198655e79a0ae1ece26dc7c30d549d27326836cd673cc12633a5818618	["*"]	2026-07-20 14:21:15	\N	2026-07-20 14:21:14	2026-07-20 14:21:15
57	App\\Models\\User	4	flutter_app	59bf26f5af3f86044ff8c809fb35e2482eaddd4924d0cec29a08b4107c880a40	["*"]	2026-07-20 15:31:25	\N	2026-07-20 15:30:30	2026-07-20 15:31:25
50	App\\Models\\User	4	flutter_app	024db020e62133ed4b668ceaa38991fc470d8993695fd7d2021ad55528bb28a9	["*"]	2026-07-20 13:37:31	\N	2026-07-20 10:49:53	2026-07-20 13:37:31
54	App\\Models\\User	4	flutter_app	eb1085b7a85cdf3eba3d4fcc42debd4715ca0fadc1f0274f4bba3d5514ab67ef	["*"]	2026-07-20 15:13:27	\N	2026-07-20 15:13:17	2026-07-20 15:13:27
55	App\\Models\\User	4	flutter_app	986bf0dc74b22ba1b0bfc0428ef9b85104f3c134647dbac9ee0690ef9ff4742c	["*"]	2026-07-20 15:29:29	\N	2026-07-20 15:27:04	2026-07-20 15:29:29
51	App\\Models\\User	4	flutter_app	eaddcc6d75469e77d433342e0eb9c42ffce848177a335fcf2e45aaf9ddaa427f	["*"]	2026-07-20 14:12:18	\N	2026-07-20 14:11:59	2026-07-20 14:12:18
60	App\\Models\\User	4	flutter_app	dc6a0e95ca8958c4ccb07bc064df58d77f12653957fc9edcf6a8ff3a1eb0bc25	["*"]	2026-07-20 16:19:24	\N	2026-07-20 16:19:24	2026-07-20 16:19:24
59	App\\Models\\User	4	flutter_app	ef7d5f3d5c575f2b1f6c6927446438afea14c0d036b1ce45afa9cc2d7bf0d055	["*"]	2026-07-20 16:19:13	\N	2026-07-20 15:33:56	2026-07-20 16:19:13
58	App\\Models\\User	4	flutter_app	745edf70e0d8fe0368ee611793e62da3cc9d1f461ca1f8d006e61e1d0ef5467c	["*"]	2026-07-20 15:33:40	\N	2026-07-20 15:32:39	2026-07-20 15:33:40
56	App\\Models\\User	4	flutter_app	0ca068cb8b347de9e40aa70d3d439d0199f71bd8ae088b54e0a0d49c4674e11a	["*"]	2026-07-20 15:30:07	\N	2026-07-20 15:29:41	2026-07-20 15:30:07
61	App\\Models\\User	4	flutter_app	947ba1ac83260055d514c0d28de2aa74cbcaa916d47c051e455fe9e2404c5e51	["*"]	2026-07-20 16:19:52	\N	2026-07-20 16:19:36	2026-07-20 16:19:52
63	App\\Models\\User	4	flutter_app	6b4e6c71792a0b8a2eb7d29a986e48109662bd338803e9a2bcda6d30f0a3551c	["*"]	2026-07-20 16:21:14	\N	2026-07-20 16:21:13	2026-07-20 16:21:14
62	App\\Models\\User	4	flutter_app	8915af3751d15e64a0b2093f45b7a8025f7935dd7cc8475d8caf54a213bc586d	["*"]	2026-07-20 16:20:51	\N	2026-07-20 16:20:36	2026-07-20 16:20:51
64	App\\Models\\User	4	flutter_app	285423a5c979294ae12b5bd27b76a1f319c0a60292d6bbaa8c22fae6f2d66523	["*"]	2026-07-20 16:25:18	\N	2026-07-20 16:25:05	2026-07-20 16:25:18
65	App\\Models\\User	2	flutter_app	52670967bc8b348745b7f82ba7a5c840b5451d33349c66a6f5f69e389ae4e40a	["*"]	2026-07-21 04:27:21	\N	2026-07-20 16:25:40	2026-07-21 04:27:21
146	App\\Models\\User	3	flutter_app	6893a812a90be06990f8b0834c161c8d1557289d320ff4bda3590ea1791d677c	["*"]	2026-07-27 04:20:45	\N	2026-07-27 04:20:19	2026-07-27 04:20:45
98	App\\Models\\User	4	flutter_app	dea67cc15d337dfae2bfe60f9146a053d094bc28143b586e637130583211b192	["*"]	2026-07-21 05:19:31	\N	2026-07-21 05:19:27	2026-07-21 05:19:31
138	App\\Models\\User	3	flutter_app	eff434bfcf5c38b853c1a9bfeec941b073e37d8ee5f6635bb512b6e8c9ac7976	["*"]	2026-07-22 16:44:51	\N	2026-07-22 16:44:23	2026-07-22 16:44:51
139	App\\Models\\User	3	flutter_app	0521d8d5b3c9f9e6af6df174bf7f6c349924246bc7e4095a676858763b1505b7	["*"]	2026-07-22 16:47:13	\N	2026-07-22 16:46:25	2026-07-22 16:47:13
100	App\\Models\\User	5	flutter_app	89b7d54462453773c98b34f7df9527036a8b40ee8562bcc10ae1a85fa24bd29f	["*"]	2026-07-21 06:12:21	\N	2026-07-21 06:12:08	2026-07-21 06:12:21
134	App\\Models\\User	4	flutter_app	41d738dc388f46054b504a56b166231eeac3836f2bf55e3ce89d4ced9957bd57	["*"]	\N	\N	2026-07-22 04:29:22	2026-07-22 04:29:22
135	App\\Models\\User	4	flutter_app	2981cf50525792ee0903e7c05ae3408669a598f46276c9d5594a70ebce7dcd5b	["*"]	\N	\N	2026-07-22 04:29:23	2026-07-22 04:29:23
133	App\\Models\\User	4	flutter_app	1b46ae8879ffede57ecd4e6fc6480d2882d67ede573dc27353d26d875f242b50	["*"]	2026-07-22 04:29:24	\N	2026-07-22 04:29:20	2026-07-22 04:29:24
194	App\\Models\\User	1	flutter_app	174dc8576655b826ffa3d23ad187445a261cebdca3d8bb6a090cc01008f5390d	["*"]	2026-07-28 04:57:48	\N	2026-07-28 04:57:01	2026-07-28 04:57:48
152	App\\Models\\User	3	flutter_app	a9724ca01f576bfa92e323b80adf6d97116afd7dda464055ed486dddc972e928	["*"]	2026-07-27 04:58:02	\N	2026-07-27 04:51:36	2026-07-27 04:58:02
141	App\\Models\\User	3	flutter_app	3c8045d84bca8a20462490c3bceb45870c82082b4c18b0a3e5d390e6b632b804	["*"]	2026-07-22 18:35:53	\N	2026-07-22 17:14:22	2026-07-22 18:35:53
136	App\\Models\\User	4	flutter_app	f3ee3916af67c006618737cc5301894026a434da509765bbc526b2fe24fd6a62	["*"]	2026-07-22 04:37:51	\N	2026-07-22 04:29:23	2026-07-22 04:37:51
140	App\\Models\\User	6	flutter_app	ae376dcebd6d27a3dac9e05d35f28d43edfa200ca0fb1f0eaa74147a7acbd8ff	["*"]	2026-07-22 17:14:02	\N	2026-07-22 17:13:29	2026-07-22 17:14:02
193	App\\Models\\User	1	flutter_app	b7e0073a1e3149147e8db95b7893ef0b7f24d1dec7f98016bb9bd894f4ed2d7f	["*"]	2026-07-28 04:56:02	\N	2026-07-28 04:54:49	2026-07-28 04:56:02
147	App\\Models\\User	9	flutter_app	757d782095bc8f932331b94fa91ac0897b0a70214846b3d90e454b2b2031d5dc	["*"]	2026-07-27 04:34:44	\N	2026-07-27 04:33:39	2026-07-27 04:34:44
142	App\\Models\\User	3	flutter_app	038e61375a0d49c547a68d849798afc86e348e2c38e5eff0cff3dcceaed5a0b2	["*"]	2026-07-27 04:00:22	\N	2026-07-27 03:19:13	2026-07-27 04:00:22
148	App\\Models\\User	4	flutter_app	c9e90d276090745510045b6e333261e41da841b6223de85ecf697cfef339e9a3	["*"]	2026-07-27 04:35:59	\N	2026-07-27 04:35:58	2026-07-27 04:35:59
143	App\\Models\\User	7	flutter_app	1c4ae3f3ed8501ba72a50e3bd0579a8fdde76fcd7385daf9bbc7af10f88db36b	["*"]	2026-07-27 04:02:28	\N	2026-07-27 04:02:09	2026-07-27 04:02:28
144	App\\Models\\User	4	flutter_app	03e60077f08c7da88ee88ab166186a9e2f211b24860c6eb71b30eb8c143ee386	["*"]	2026-07-27 04:03:09	\N	2026-07-27 04:03:08	2026-07-27 04:03:09
149	App\\Models\\User	10	flutter_app	00ade34d25b8f52e2f59878d53b2e1504bda0bb62adf46fba86675d886611cf5	["*"]	2026-07-27 04:50:12	\N	2026-07-27 04:50:10	2026-07-27 04:50:12
97	App\\Models\\User	4	flutter_app	2e85127621433161f0b46e40e44682e1fa1a9fa86dc7c8c1dada4392ed2a131d	["*"]	2026-07-21 05:07:52	\N	2026-07-21 04:27:46	2026-07-21 05:07:52
99	App\\Models\\User	5	flutter_app	8581a133aa978d8106804e85ebffbc827581b6d947be7f4e76878641d6419743	["*"]	2026-07-21 06:11:47	\N	2026-07-21 05:34:21	2026-07-21 06:11:47
153	App\\Models\\User	10	flutter_app	9b6600564a693448960fa29e19477ffe7a75c3d132c492c5d2864b12a5992c0b	["*"]	2026-07-27 05:00:17	\N	2026-07-27 05:00:14	2026-07-27 05:00:17
137	App\\Models\\User	3	flutter_app	510218dcbd42c752f37943abc4d379fab73c7b59b07a8ab02f8fde45f3116c28	["*"]	2026-07-22 16:43:32	\N	2026-07-22 04:38:09	2026-07-22 16:43:32
150	App\\Models\\User	10	flutter_app	1ba2ad1af1a503fc7917fc2818dfe64490e29710f2ccca5ec0bf59c629e6ec07	["*"]	2026-07-27 04:51:05	\N	2026-07-27 04:50:32	2026-07-27 04:51:05
145	App\\Models\\User	8	flutter_app	88d5777bb1ca0d46f128e4617715fc3af1c958d62b8dbfaea10d49ba50af7f28	["*"]	2026-07-27 04:20:01	\N	2026-07-27 04:19:34	2026-07-27 04:20:01
158	App\\Models\\User	11	flutter_app	29677145b0d9e24ad8bb6ca4b307c3d961eed7467695c39adaeb21bbacd6b5f6	["*"]	2026-07-28 04:05:28	\N	2026-07-27 07:35:22	2026-07-28 04:05:28
197	App\\Models\\User	12	flutter_app	3c2f8f38803c725f6e1337a40491aedf260dcfa637405ec5a983b369de5fba3d	["*"]	2026-07-28 05:02:39	\N	2026-07-28 05:02:33	2026-07-28 05:02:39
151	App\\Models\\User	10	flutter_app	b1616affd8a7bd47b7f1be94cb9e8a2439324c2b860d77a23e5e9d4a4d4f2ace	["*"]	2026-07-27 04:51:23	\N	2026-07-27 04:51:18	2026-07-27 04:51:23
191	App\\Models\\User	3	flutter_app	8fa538791b627ee5df3bb26180f8638b66f512296dc40e78551375dcaeb519a0	["*"]	2026-07-28 04:06:08	\N	2026-07-28 04:05:50	2026-07-28 04:06:08
157	App\\Models\\User	3	flutter_app	8c4f62ab7b83ec388cb959b40aec4b2f2713267fc452ceb18fba2f54174fe295	["*"]	2026-07-27 07:35:03	\N	2026-07-27 07:10:20	2026-07-27 07:35:03
154	App\\Models\\User	11	flutter_app	9975d59c461219dc1a6ef2780f549501bb06c1f5cb23c45caf6c81d4ef600db6	["*"]	2026-07-27 06:34:33	\N	2026-07-27 05:17:57	2026-07-27 06:34:33
155	App\\Models\\User	11	flutter_app	c3946949d5a1aac37087085ea5c19e948ac50f6ac82322139ce1e33bdce3f90e	["*"]	2026-07-27 07:07:59	\N	2026-07-27 06:34:49	2026-07-27 07:07:59
156	App\\Models\\User	11	flutter_app	35b95465c5ed03cef6c62c01e2a9e8e6906367915ead87b2d0c2b393369dea99	["*"]	2026-07-27 07:09:30	\N	2026-07-27 07:08:16	2026-07-27 07:09:30
196	App\\Models\\User	12	flutter_app	4d96366b13aae02f89a6cb1c7fba07059a70a946a0b42404dde1622ded68bbb6	["*"]	2026-07-28 05:01:47	\N	2026-07-28 05:01:42	2026-07-28 05:01:47
192	App\\Models\\User	3	flutter_app	77581164ee0efe0ced55a89f8448d3e1cdd102085ad5af207ff80377541b7071	["*"]	2026-07-28 04:35:19	\N	2026-07-28 04:35:18	2026-07-28 04:35:19
195	App\\Models\\User	3	flutter_app	45c37a371bc866eff1d32a33d377c800a1b5ca9a09f10cb70423648e13c9ac13	["*"]	2026-07-28 04:59:33	\N	2026-07-28 04:58:01	2026-07-28 04:59:33
200	App\\Models\\User	4	flutter_app	5d869cab5e769155e21274b9a24577a5eabbce41bbae540601aa612fff9d4353	["*"]	2026-07-28 06:59:22	\N	2026-07-28 06:59:21	2026-07-28 06:59:22
198	App\\Models\\User	12	flutter_app	bd37b837d5c569885398ff32de02c3fceefa8a63a8473cc961f6127271afb5b8	["*"]	2026-07-28 06:57:36	\N	2026-07-28 06:55:42	2026-07-28 06:57:36
199	App\\Models\\User	3	flutter_app	8aa9cbef07f77348c305798fbeccf65f7c0fca53b05b616b33e8c0d2ec160589	["*"]	\N	\N	2026-07-28 06:58:28	2026-07-28 06:58:28
201	App\\Models\\User	12	flutter_app	8b2f27d8092f32acf1402c417ba548f896624f2295d5b2343da2045005f11991	["*"]	\N	\N	2026-07-28 06:59:52	2026-07-28 06:59:52
202	App\\Models\\User	3	flutter_app	c4b64564d30ff0334d2511aaae858faffe58f53af20ea1d07611e274cdd690c0	["*"]	\N	\N	2026-07-28 07:07:40	2026-07-28 07:07:40
203	App\\Models\\User	3	flutter_app	a36ea46508339fe58bade324a0473b836bc860ea19aee09542b7f2a75fc05d70	["*"]	\N	\N	2026-07-28 07:07:41	2026-07-28 07:07:41
204	App\\Models\\User	3	flutter_app	63834899ce66ba3b87a9e63dc3069c8a5052a20cc17bdf52ada430858844bb91	["*"]	\N	\N	2026-07-28 07:07:42	2026-07-28 07:07:42
205	App\\Models\\User	3	flutter_app	6efc5732c22dab4300f7dabaebf363079b866c58552d36a68eb3388289d6da84	["*"]	\N	\N	2026-07-28 07:09:27	2026-07-28 07:09:27
232	App\\Models\\User	2	flutter_app	4620409b5e778c0c22963c07a9f5d974cf9f1f8df2193a3d922eb8e266b6d149	["*"]	2026-07-29 08:01:13	\N	2026-07-29 06:47:42	2026-07-29 08:01:13
224	App\\Models\\User	12	flutter_app	f8bf8fa4fb333f815214d9390452b87887b2a7f7c270bf33408a2f9d0455975f	["*"]	2026-07-28 14:20:38	\N	2026-07-28 14:15:43	2026-07-28 14:20:38
218	App\\Models\\User	3	flutter_app	13ef1d3ea7604326161235532de82d745030243945fbaae39c223362e670e04e	["*"]	2026-07-28 13:33:37	\N	2026-07-28 13:33:08	2026-07-28 13:33:37
206	App\\Models\\User	4	flutter_app	707c60a9ed090b131d1393ecbce254e4fea4d00344059b1fb59d015524e12a0a	["*"]	2026-07-28 07:12:10	\N	2026-07-28 07:11:59	2026-07-28 07:12:10
207	App\\Models\\User	2	flutter_app	d0374a3901a03ce2a76eea0ac10e925507f62aa280dfb4d964c1fe4ceaf39943	["*"]	2026-07-28 07:12:47	\N	2026-07-28 07:12:23	2026-07-28 07:12:47
208	App\\Models\\User	3	flutter_app	81684c498547567e0517f3f11b5ef8e3b70f1791adc136546882f403ee746da4	["*"]	\N	\N	2026-07-28 07:13:09	2026-07-28 07:13:09
209	App\\Models\\User	3	flutter_app	b3ba62a218c16e964d65a2a6c3b50f233a787a96ae023c46bfe1c0352a1a105d	["*"]	2026-07-28 07:17:48	\N	2026-07-28 07:17:37	2026-07-28 07:17:48
211	App\\Models\\User	3	flutter_app	5089b3ecb909704b3ca9ab66670b65c39f8539994d447540ea14d78475864c2f	["*"]	\N	\N	2026-07-28 11:56:05	2026-07-28 11:56:05
210	App\\Models\\User	3	flutter_app	b2dd62b5a0887434edda6fcdd0ec9296c79fa54d3fe1b8252ac0a0e297639d86	["*"]	2026-07-28 11:56:06	\N	2026-07-28 11:56:03	2026-07-28 11:56:06
225	App\\Models\\User	2	flutter_app	54c6c8487ae201ba6e1559010386dada43b4eaac15b66a3d032155f7b518e8c2	["*"]	2026-07-28 14:23:50	\N	2026-07-28 14:23:36	2026-07-28 14:23:50
212	App\\Models\\User	3	flutter_app	5a62a9ad64e79ff6ca602648add3787549c7d747190dc45db24fd88110c1b69a	["*"]	2026-07-28 12:32:02	\N	2026-07-28 12:09:09	2026-07-28 12:32:02
222	App\\Models\\User	12	flutter_app	72299f951348889459c74c6fa5b1d876e453ed310323e067c6c8ff53ef667492	["*"]	2026-07-28 14:02:15	\N	2026-07-28 14:00:30	2026-07-28 14:02:15
219	App\\Models\\User	12	flutter_app	cd485b4c93fce6836ba80085effc915f398b82e0e9277653481b7b2b424f6211	["*"]	2026-07-28 13:37:33	\N	2026-07-28 13:33:49	2026-07-28 13:37:33
213	App\\Models\\User	12	flutter_app	d02d39677033b5e3f53813923ad2be2fa2d442e11636b5ee4c917e1aa72ce15c	["*"]	2026-07-28 12:38:05	\N	2026-07-28 12:32:29	2026-07-28 12:38:05
214	App\\Models\\User	12	flutter_app	db14ed7c9091ae78b6efc8959b3500c2845461ed3038c95960286dbf83cbb2e1	["*"]	2026-07-28 13:06:10	\N	2026-07-28 12:38:49	2026-07-28 13:06:10
215	App\\Models\\User	12	flutter_app	42d27b2eca6e605e3448cd60ea5b32122d1a02b55b523a4b3aed3564e8476447	["*"]	2026-07-28 13:06:51	\N	2026-07-28 13:06:51	2026-07-28 13:06:51
216	App\\Models\\User	12	flutter_app	3b43921625e0a602d6120e89ea18a75da8076b1308d8d11eabc60fd18adffab1	["*"]	2026-07-28 13:09:16	\N	2026-07-28 13:09:15	2026-07-28 13:09:16
226	App\\Models\\User	10	flutter_app	01798040296830dc969b8a93e91356900e78452f2037e17848be65b3aac6f1c6	["*"]	2026-07-28 14:46:19	\N	2026-07-28 14:44:41	2026-07-28 14:46:19
217	App\\Models\\User	12	flutter_app	aad7ceac09746f8138d2ae0873697c5ace11c6acb10ed12e73c3959eb0a04811	["*"]	2026-07-28 13:32:26	\N	2026-07-28 13:14:29	2026-07-28 13:32:26
240	App\\Models\\User	3	flutter_app	4b3f4ff489ad41964a25b0ef39e3db426d479d4c5071c1d1497f4c9f17716486	["*"]	2026-07-29 15:12:18	\N	2026-07-29 15:11:26	2026-07-29 15:12:18
229	App\\Models\\User	2	flutter_app	0d33045a960db5ac361f97baf64ad95530bffe3724070e742a33b312a90985b4	["*"]	2026-07-29 05:12:09	\N	2026-07-29 05:09:28	2026-07-29 05:12:09
227	App\\Models\\User	2	flutter_app	fabcba283c83c129b0fb07e4d06a78eddcda9262479e265dccda1eb7ac52cf73	["*"]	2026-07-28 16:23:47	\N	2026-07-28 16:20:31	2026-07-28 16:23:47
223	App\\Models\\User	12	flutter_app	db1974793670498a096d44cc9974538b1b9b5edbc14cecf85b756d029b834c61	["*"]	2026-07-28 14:15:26	\N	2026-07-28 14:07:09	2026-07-28 14:15:26
220	App\\Models\\User	5	flutter_app	22ab67d512debbc7704ebeb73827d1599708eca676d9c41d5674ad6aff3f9344	["*"]	2026-07-28 13:39:03	\N	2026-07-28 13:38:32	2026-07-28 13:39:03
228	App\\Models\\User	2	flutter_app	6f608c46cbd37a5c9a989a194a0a6cf560d4339ca735c75c2fc5b6052bbd03a6	["*"]	2026-07-29 05:09:08	\N	2026-07-28 16:32:02	2026-07-29 05:09:08
221	App\\Models\\User	12	flutter_app	0e4dd36f1b47c570295c0a4772427a61b2bb993a9a2470175442472521a8a3aa	["*"]	2026-07-28 13:39:25	\N	2026-07-28 13:39:17	2026-07-28 13:39:25
231	App\\Models\\User	2	flutter_app	d8aeb65a2e8c621bda4fa76ce397fba68cef60ac05eb9f24943e747773e30020	["*"]	2026-07-29 06:47:03	\N	2026-07-29 06:21:27	2026-07-29 06:47:03
238	App\\Models\\User	3	flutter_app	e81c25042e888ba3d5924277b8dcfeeee05bb52e6aafd43427bfed3b7b7abf86	["*"]	2026-07-29 13:41:48	\N	2026-07-29 13:41:08	2026-07-29 13:41:48
234	App\\Models\\User	6	flutter_app	034830c4d8e40bc8d12d2380344a3470e6e7c59e3ac9a3b0b2137545e2a2c759	["*"]	2026-07-29 09:35:43	\N	2026-07-29 09:35:39	2026-07-29 09:35:43
235	App\\Models\\User	2	flutter_app	7c51abff4cde3161c1820bd00bb3d37273feffd86f6d8202a74047d6836ac65d	["*"]	2026-07-29 09:53:37	\N	2026-07-29 09:36:01	2026-07-29 09:53:37
230	App\\Models\\User	2	flutter_app	fdb7fa43743c2e3d436c6efb0089cd9c9ef92c65b65921b4c8aeea83909d2ffa	["*"]	2026-07-29 06:21:08	\N	2026-07-29 05:25:40	2026-07-29 06:21:08
237	App\\Models\\User	5	flutter_app	058408ab8b71b7e94a67d161a93a064803a7b6ab141a0cd3f7b5b305e580436e	["*"]	2026-07-29 13:40:55	\N	2026-07-29 13:14:04	2026-07-29 13:40:55
233	App\\Models\\User	2	flutter_app	88a71c5054edc82f2302f7d733a8553eb74d8a9b45b766b4b37b0ff02c8ff888	["*"]	2026-07-29 09:35:17	\N	2026-07-29 08:01:29	2026-07-29 09:35:17
236	App\\Models\\User	4	flutter_app	659e8a5509cc9e02865a99d105eb7f914b4fbeed2e3b61e1099995c99df89f67	["*"]	2026-07-29 13:12:37	\N	2026-07-29 12:31:26	2026-07-29 13:12:37
241	App\\Models\\User	2	flutter_app	ef08a524db9a1ccb1ae4fbe6b1036c1c418caaf9cf1f69a4d9a576a512a4b0ec	["*"]	2026-07-29 15:22:56	\N	2026-07-29 15:12:31	2026-07-29 15:22:56
239	App\\Models\\User	5	flutter_app	2189f54353ae15db9eb741bd4ce1d75d9d162cc5e9a6d26c6d543c457d596654	["*"]	2026-07-29 14:43:38	\N	2026-07-29 13:41:59	2026-07-29 14:43:38
243	App\\Models\\User	2	flutter_app	1cb0011a49c9cab18c065c31befbd5d66dd33813aac2d1cff7c8e96742871078	["*"]	2026-07-29 15:26:24	\N	2026-07-29 15:25:36	2026-07-29 15:26:24
242	App\\Models\\User	5	flutter_app	7aad6f2a6f4d81ea2b5ba9ca508f2610b05483bf88febe1fb98e99eecd076592	["*"]	2026-07-29 15:25:19	\N	2026-07-29 15:24:28	2026-07-29 15:25:19
244	App\\Models\\User	5	flutter_app	2d17443a83544f6c8ab627a36cc3952e0da3517172ac35c474015952126b10c9	["*"]	2026-07-29 15:42:46	\N	2026-07-29 15:27:55	2026-07-29 15:42:46
245	App\\Models\\User	3	flutter_app	163ff48230e2a6a3c032197a2c3bfc350931e90d88d14260dffe59040d7317d8	["*"]	2026-07-29 16:06:43	\N	2026-07-29 16:05:39	2026-07-29 16:06:43
246	App\\Models\\User	3	flutter_app	e190083c2f10625e8fe51783510454886b6ad35a43152b526650c7a9a501ac0a	["*"]	2026-07-29 16:07:02	\N	2026-07-29 16:07:02	2026-07-29 16:07:02
247	App\\Models\\User	3	flutter_app	9118ca1187f24112e191d5b9ba48578b5ebca98dd9665af4a3412ddbf46d15a0	["*"]	2026-07-29 16:17:00	\N	2026-07-29 16:12:45	2026-07-29 16:17:00
261	App\\Models\\User	2	flutter_app	a48d6411bef4cdd0960a8bc15f7f3e5ba387b3cf8f7a596bd6b79163ed95833f	["*"]	2026-07-31 09:04:17	\N	2026-07-31 09:04:05	2026-07-31 09:04:17
248	App\\Models\\User	3	flutter_app	88d0fcb9ab88785e62f1b60da2e88452662307d767040647062d0f1ceaa746ab	["*"]	2026-07-29 16:28:01	\N	2026-07-29 16:17:25	2026-07-29 16:28:01
249	App\\Models\\User	2	flutter_app	a2a3da7a8edc1ef8d383ad3f8510a2af9433f584f27fc03fd199581df989ae42	["*"]	2026-07-29 16:29:43	\N	2026-07-29 16:29:42	2026-07-29 16:29:43
255	App\\Models\\User	2	flutter_app	8e1937ca144599aa2c730d2551b3db5b4f9ca98ec8f125887626bf2d9e27befa	["*"]	2026-07-31 06:21:28	\N	2026-07-31 04:37:07	2026-07-31 06:21:28
267	App\\Models\\User	2	flutter_app	799ebdbef3f15e4970c29bc5799032f04c3c5588cd0e8f023353b1f5843dbfd7	["*"]	2026-07-31 12:47:06	\N	2026-07-31 12:46:48	2026-07-31 12:47:06
262	App\\Models\\User	3	flutter_app	9a9f83c29b3a66e0cbc6e469382aafa53f231e928abf5d7416ba62ceb4f54827	["*"]	2026-07-31 09:05:28	\N	2026-07-31 09:04:38	2026-07-31 09:05:28
257	App\\Models\\User	5	flutter_app	223c275b37be0d62b63370964f9306a6f8495717668bed199cfdf482066245d1	["*"]	2026-07-31 07:45:24	\N	2026-07-31 07:00:31	2026-07-31 07:45:24
268	App\\Models\\User	5	flutter_app	784892ee487dcc74e684b57b0f10d8166eda2670ab4bd4723257fbcc92fe4796	["*"]	2026-07-31 12:47:35	\N	2026-07-31 12:47:30	2026-07-31 12:47:35
258	App\\Models\\User	2	flutter_app	d4874c85ee0e04c089c6d891602d027a590da496de99b9b7916f2d9a785bc5c4	["*"]	2026-07-31 07:45:47	\N	2026-07-31 07:45:41	2026-07-31 07:45:47
263	App\\Models\\User	2	flutter_app	f52b16b0b5c353ebf6973d3a027c761f26d27d839490e11e9dcd890253f93a7f	["*"]	2026-07-31 09:06:08	\N	2026-07-31 09:05:52	2026-07-31 09:06:08
270	App\\Models\\User	2	flutter_app	49a29ccc32ee343af4abeaf99217e41d26158b44c88a34040a9f002bc599882e	["*"]	\N	\N	2026-07-31 15:04:10	2026-07-31 15:04:10
250	App\\Models\\User	3	flutter_app	1569dc3b16d918bce342b623ea9f8e44b5eb8f317c40e40d4bbbac287b146dbc	["*"]	2026-07-30 10:45:35	\N	2026-07-29 16:30:14	2026-07-30 10:45:35
251	App\\Models\\User	5	flutter_app	a48630aa9b5883f0e0282601ecaae64b8809fcf0a7b44544f9a8f59fe3edfb4a	["*"]	2026-07-30 10:47:02	\N	2026-07-30 10:47:01	2026-07-30 10:47:02
252	App\\Models\\User	2	flutter_app	107520584b8e0169713dcded2a21297a7ed597bc65ede9f59db1362772b7188b	["*"]	2026-07-31 04:37:08	\N	2026-07-31 04:37:04	2026-07-31 04:37:08
253	App\\Models\\User	2	flutter_app	5a88e6bb7f75bbdf2587f40f27082198bd2648732229b6c264547d9502acc186	["*"]	2026-07-31 04:37:09	\N	2026-07-31 04:37:06	2026-07-31 04:37:09
254	App\\Models\\User	2	flutter_app	78445d099eb0e2b9c1a1e476077960b2bb02bc2079b73a88e1cbef57ec54e11c	["*"]	2026-07-31 04:37:09	\N	2026-07-31 04:37:06	2026-07-31 04:37:09
259	App\\Models\\User	5	flutter_app	b27063b18a2f5b6a9fe34dbbe46066b5f4ff7c382905010909864ef97925ab54	["*"]	2026-07-31 08:43:54	\N	2026-07-31 07:46:13	2026-07-31 08:43:54
264	App\\Models\\User	3	flutter_app	ddc8bd3c6f80853ce350a171eac83d0d4c1b11040e37dd6985b4eea3dd79c8ad	["*"]	2026-07-31 12:44:29	\N	2026-07-31 09:06:21	2026-07-31 12:44:29
269	App\\Models\\User	2	flutter_app	a720eff31f679a3964ef360f3fa2e03603c50fdc085f3255ee1b7aba30dcd29d	["*"]	2026-07-31 15:04:12	\N	2026-07-31 15:04:09	2026-07-31 15:04:12
256	App\\Models\\User	4	flutter_app	3f9130773356ef77ebef3dcba234e958444892efe8521328b1ac88bb4f21e7f2	["*"]	2026-07-31 07:00:19	\N	2026-07-31 06:21:45	2026-07-31 07:00:19
265	App\\Models\\User	5	flutter_app	fb9c0ba52a93941e85dc609c4635f91d2f788cef3338c4cd328c35f622361aa6	["*"]	2026-07-31 12:45:28	\N	2026-07-31 12:45:15	2026-07-31 12:45:28
260	App\\Models\\User	3	flutter_app	b5338d0ca86645a09025231d5254c20d18c82b4049b5d285fdbb995449b6e65f	["*"]	2026-07-31 09:02:57	\N	2026-07-31 08:50:40	2026-07-31 09:02:57
266	App\\Models\\User	3	flutter_app	f18d6fbe155513dc470c9bf00ede854e9bc48ff2bc8d50ba7e2e87fc1b9ebedf	["*"]	2026-07-31 12:46:27	\N	2026-07-31 12:46:24	2026-07-31 12:46:27
272	App\\Models\\User	5	flutter_app	1378773037fe82a7d3a485e58f0777475e78bea89629c8ba473582f742cdc7a6	["*"]	2026-07-31 16:45:06	\N	2026-07-31 16:44:24	2026-07-31 16:45:06
273	App\\Models\\User	2	flutter_app	ab3abcc433ed02613a225e449aac5dfeec035213e0aa4d1821a0c605b74d6901	["*"]	2026-07-31 17:32:38	\N	2026-07-31 16:45:32	2026-07-31 17:32:38
271	App\\Models\\User	2	flutter_app	3cd7eb393197dbb61ffad8417048a41bf6e2e4c125be4d69f5f6a8668adee256	["*"]	2026-07-31 16:25:30	\N	2026-07-31 15:04:11	2026-07-31 16:25:30
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, category_id, name, description, price, stock, image, created_at, updated_at, seller_id) FROM stdin;
48	3	Dish wash	washing	2500.00	0	\N	2026-07-28 13:37:25	2026-07-29 13:01:55	12
15	3	Bar soap	washing and cleaning	3500.00	9	\N	2026-07-27 07:35:03	2026-07-29 13:01:55	3
14	2	Washing powder	for intense cleaning	1000.00	7	\N	2026-07-27 07:34:17	2026-07-29 13:41:47	3
13	1	Bar soap	washing and cleaning soap	3500.00	5	products/fRG1ea5nyjCTO8KEb0YanSHuLOFHZFB1u82yEuzv.jpg	2026-07-22 06:50:22	2026-07-29 14:11:00	3
11	1	Liquid Soap	500ml quality liquid soap	5000.00	4	products/FH316o3HRrNy6ikRgd7QV0ir1V9hOSl5LAAFjxxG.jpg	2026-07-21 06:05:30	2026-07-31 07:45:23	3
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (id, product_id, user_id, rating, comment, created_at, updated_at) FROM stdin;
3	15	4	4	very good product	2026-07-31 06:41:52	2026-07-31 06:41:52
4	11	4	4	good	2026-07-31 06:45:06	2026-07-31 06:56:10
5	11	5	5	very good	2026-07-31 07:00:49	2026-07-31 07:00:49
6	13	5	2	not good	2026-07-31 07:01:22	2026-07-31 07:01:22
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, email_verified_at, password, role, remember_token, created_at, updated_at, phone, address, city, region) FROM stdin;
5	Riziki Ally	rizikially@gmail.com	\N	$2y$12$3BsfxwFBDitSf/jwhJrNg.r2YymnKhZf6QpSImJSDWmt7Q1ZTmwKW	customer	\N	2026-07-21 05:34:21	2026-07-21 05:34:21	\N	\N	\N	\N
2	Admin	admin@cleanshop.com	\N	$2y$12$tB4EqBR8WrEdlsvLxU0UluzHI3YP.7C8D8AqBqVZbPNigAds2yqOq	admin	\N	2026-07-15 06:01:19	2026-07-15 06:01:19	0712345678	\N	\N	\N
4	Customer	customer@cleanshop.com	\N	$2y$12$dk5lr7i1exoJ6NahDJcme.oGT4ozEGaEwD.wMu2bdA.9xOttDir02	customer	\N	2026-07-15 06:02:58	2026-07-15 06:02:58	0757000000	\N	\N	\N
3	Seller	seller@cleanshop.com	\N	$2y$12$9voOob3nmopmBKcFC/Cr/eQi1poQIhsZG43XW3nhm2n0/D3GZPH7K	seller	\N	2026-07-15 06:02:19	2026-07-15 06:02:19	0718765543	\N	\N	\N
6	Rehema Omari	rehemaomari@gmail.com	\N	$2y$12$jAdOHxcm04JEegXnMzwcA.cnjhzgTXvLpipnBZJl2ij4jxrcky06K	customer	\N	2026-07-22 17:13:29	2026-07-22 17:13:29	0755346362	\N	\N	\N
7	Aisha Buheti	aishabuheti@gmail.com	\N	$2y$12$zyEt/oJjf4cW6DDVF5HCgeFThnkDdQR50l1HJ/KH/p/FrMVm4PDJO	customer	\N	2026-07-27 04:02:08	2026-07-27 04:02:08	07752368525	Pwani	333	123456
9	Halima ally	halima@gmail.com	\N	$2y$12$jCff2ZvzJkfz1v26zjXdnu/2lnhWfaDbZec0qVj0zIgZTjBtN.wZW	customer	\N	2026-07-27 04:33:39	2026-07-27 04:33:39	0785636698	Mbn	pwani	123456
11	Riziki Mkoba	rizikimkoba@gmail.com	\N	$2y$12$K0wRTtTYRjWlFIdS8BaH5u71xt5diazH4weon6VwQDfXnnDmCZFTC	customer	\N	2026-07-27 05:17:57	2026-07-27 07:08:38	0863256996	kibaha	Kisarawe	Pwani
1	Riziki	riziki@gmail.com	\N	$2y$12$AplUn1hPHHkbMOxwtWb7K./f0u6PsQ15U3JH4qTx11RqntE92RVrC	seller	\N	2026-07-14 19:24:56	2026-07-14 19:24:56	\N	\N	\N	\N
12	nseller	nseller@gmail.com	\N	$2y$12$1nDN6XDS7A9mtN/0mIKFU.tpQOl4AJ3HNfrwagsk75SjxPq.epqbW	seller	\N	2026-07-28 05:01:42	2026-07-28 05:01:42	0785256546	Clean	Clean city	Clean region
10	Halima Ally	halimaally@gmail.com	\N	$2y$12$D9xXmJEOUf152tFRcLR03OVphzth23yV8WLqdQoe9Ch4jGeodC0Ly	seller	\N	2026-07-27 04:50:10	2026-07-28 14:42:22	0785364698	Kibaha	Kibaha	Pwani
8	Juma Ally	jumaally@gmail.com	\N	$2y$12$CIYuY/5/9qMsR14gd5tafeaxe6xiQitySffUOktnke6bKZn/AKu3S	seller	\N	2026-07-27 04:19:34	2026-07-29 05:10:40	0752362580	Kisarawe	Pwani	123456
\.


--
-- Name: cart_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cart_items_id_seq', 33, true);


--
-- Name: carts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.carts_id_seq', 11, true);


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 7, true);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 15, true);


--
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_id_seq', 26, true);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 26, true);


--
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_id_seq', 5, true);


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 273, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 48, true);


--
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reviews_id_seq', 6, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 12, true);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: cart_items cart_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT cart_items_pkey PRIMARY KEY (id);


--
-- Name: carts carts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT carts_pkey PRIMARY KEY (id);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: payments payments_transaction_reference_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_transaction_reference_unique UNIQUE (transaction_reference);


--
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


--
-- Name: reviews reviews_product_id_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_product_id_user_id_unique UNIQUE (product_id, user_id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: cart_items cart_items_cart_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT cart_items_cart_id_foreign FOREIGN KEY (cart_id) REFERENCES public.carts(id) ON DELETE CASCADE;


--
-- Name: cart_items cart_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT cart_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: carts carts_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT carts_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: orders orders_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: payments payments_order_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_order_id_foreign FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: payments payments_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: payments payments_verified_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_verified_by_foreign FOREIGN KEY (verified_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: products products_category_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_foreign FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE CASCADE;


--
-- Name: products products_seller_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_seller_id_foreign FOREIGN KEY (seller_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: reviews reviews_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: reviews reviews_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict hBbW9iGHIZy7kPYYb9QhROTmwZM3Nioo7c0Iuq2tOc6kk8Ycn64d4c4mOajgjus

