--
-- PostgreSQL database dump
--

\restrict e3q9Rq8EEKc0PYgiruvqFNpL5Rhcu7XVFMDSZvVmShCEABH8b8PsxbaSYTqmca0

-- Dumped from database version 17.9
-- Dumped by pg_dump version 17.9

-- Started on 2026-12-16 20:49:19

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

DROP DATABASE pharma;
--
-- TOC entry 5505 (class 1262 OID 18653)
-- Name: pharma; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE pharma WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'English_United States.1252';


ALTER DATABASE pharma OWNER TO postgres;

\unrestrict e3q9Rq8EEKc0PYgiruvqFNpL5Rhcu7XVFMDSZvVmShCEABH8b8PsxbaSYTqmca0
\connect pharma
\restrict e3q9Rq8EEKc0PYgiruvqFNpL5Rhcu7XVFMDSZvVmShCEABH8b8PsxbaSYTqmca0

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
-- TOC entry 288 (class 1259 OID 19202)
-- Name: wc_admin_note_actions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_admin_note_actions (
    action_id bigint NOT NULL,
    note_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    label character varying(255) NOT NULL,
    query text NOT NULL,
    status character varying(255) NOT NULL,
    actioned_text character varying(255) NOT NULL,
    nonce_action character varying(255) DEFAULT NULL::character varying,
    nonce_name character varying(255) DEFAULT NULL::character varying
);


ALTER TABLE public.wc_admin_note_actions OWNER TO postgres;

--
-- TOC entry 287 (class 1259 OID 19201)
-- Name: wc_admin_note_actions_action_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_admin_note_actions_action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_admin_note_actions_action_id_seq OWNER TO postgres;

--
-- TOC entry 5506 (class 0 OID 0)
-- Dependencies: 287
-- Name: wc_admin_note_actions_action_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_admin_note_actions_action_id_seq OWNED BY public.wc_admin_note_actions.action_id;


--
-- TOC entry 286 (class 1259 OID 19186)
-- Name: wc_admin_notes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_admin_notes (
    note_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(20) NOT NULL,
    locale character varying(20) NOT NULL,
    title text NOT NULL,
    content text NOT NULL,
    content_data text,
    status character varying(200) NOT NULL,
    source character varying(200) NOT NULL,
    date_created timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    date_reminder timestamp without time zone,
    is_snoozable smallint DEFAULT 0 NOT NULL,
    layout character varying(20) DEFAULT ''::character varying NOT NULL,
    image character varying(200) DEFAULT NULL::character varying,
    is_deleted smallint DEFAULT 0 NOT NULL,
    is_read smallint DEFAULT 0 NOT NULL,
    icon character varying(200) DEFAULT 'info'::character varying NOT NULL
);


ALTER TABLE public.wc_admin_notes OWNER TO postgres;

--
-- TOC entry 285 (class 1259 OID 19185)
-- Name: wc_admin_notes_note_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_admin_notes_note_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_admin_notes_note_id_seq OWNER TO postgres;

--
-- TOC entry 5507 (class 0 OID 0)
-- Dependencies: 285
-- Name: wc_admin_notes_note_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_admin_notes_note_id_seq OWNED BY public.wc_admin_notes.note_id;


--
-- TOC entry 291 (class 1259 OID 19233)
-- Name: wc_category_lookup; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_category_lookup (
    category_tree_id bigint NOT NULL,
    category_id bigint NOT NULL
);


ALTER TABLE public.wc_category_lookup OWNER TO postgres;

--
-- TOC entry 290 (class 1259 OID 19214)
-- Name: wc_customer_lookup; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_customer_lookup (
    customer_id bigint NOT NULL,
    user_id bigint,
    username character varying(60) DEFAULT ''::character varying NOT NULL,
    first_name character varying(255) NOT NULL,
    last_name character varying(255) NOT NULL,
    email character varying(100) DEFAULT NULL::character varying,
    date_last_active timestamp without time zone,
    date_registered timestamp without time zone,
    country character(2) DEFAULT ''::bpchar NOT NULL,
    postcode character varying(20) DEFAULT ''::character varying NOT NULL,
    city character varying(100) DEFAULT ''::character varying NOT NULL,
    state character varying(100) DEFAULT ''::character varying NOT NULL,
    billing_phone character varying(100) DEFAULT ''::character varying NOT NULL,
    shipping_phone character varying(100) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE public.wc_customer_lookup OWNER TO postgres;

--
-- TOC entry 289 (class 1259 OID 19213)
-- Name: wc_customer_lookup_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_customer_lookup_customer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_customer_lookup_customer_id_seq OWNER TO postgres;

--
-- TOC entry 5508 (class 0 OID 0)
-- Dependencies: 289
-- Name: wc_customer_lookup_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_customer_lookup_customer_id_seq OWNED BY public.wc_customer_lookup.customer_id;


--
-- TOC entry 271 (class 1259 OID 19055)
-- Name: wc_download_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_download_log (
    download_log_id bigint NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    permission_id bigint NOT NULL,
    user_id bigint,
    user_ip_address character varying(100) DEFAULT ''::character varying
);


ALTER TABLE public.wc_download_log OWNER TO postgres;

--
-- TOC entry 270 (class 1259 OID 19054)
-- Name: wc_download_log_download_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_download_log_download_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_download_log_download_log_id_seq OWNER TO postgres;

--
-- TOC entry 5509 (class 0 OID 0)
-- Dependencies: 270
-- Name: wc_download_log_download_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_download_log_download_log_id_seq OWNED BY public.wc_download_log.download_log_id;


--
-- TOC entry 284 (class 1259 OID 19176)
-- Name: wc_order_coupon_lookup; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_order_coupon_lookup (
    order_id bigint NOT NULL,
    coupon_id bigint NOT NULL,
    date_created timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    discount_amount double precision DEFAULT 0 NOT NULL
);


ALTER TABLE public.wc_order_coupon_lookup OWNER TO postgres;

--
-- TOC entry 282 (class 1259 OID 19146)
-- Name: wc_order_product_lookup; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_order_product_lookup (
    order_item_id bigint NOT NULL,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    variation_id bigint NOT NULL,
    customer_id bigint,
    date_created timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    product_qty integer NOT NULL,
    product_net_revenue double precision DEFAULT 0 NOT NULL,
    product_gross_revenue double precision DEFAULT 0 NOT NULL,
    coupon_amount double precision DEFAULT 0 NOT NULL,
    tax_amount double precision DEFAULT 0 NOT NULL,
    shipping_amount double precision DEFAULT 0 NOT NULL,
    shipping_tax_amount double precision DEFAULT 0 NOT NULL
);


ALTER TABLE public.wc_order_product_lookup OWNER TO postgres;

--
-- TOC entry 283 (class 1259 OID 19163)
-- Name: wc_order_tax_lookup; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_order_tax_lookup (
    order_id bigint NOT NULL,
    tax_rate_id bigint NOT NULL,
    order_item_id bigint DEFAULT 0 NOT NULL,
    date_created timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    shipping_tax double precision DEFAULT 0 NOT NULL,
    order_tax double precision DEFAULT 0 NOT NULL,
    total_tax double precision DEFAULT 0 NOT NULL,
    taxable_amount double precision DEFAULT 0 NOT NULL,
    order_taxable_amount double precision,
    shipping_taxable_amount double precision
);


ALTER TABLE public.wc_order_tax_lookup OWNER TO postgres;

--
-- TOC entry 281 (class 1259 OID 19138)
-- Name: wc_product_download_directories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_product_download_directories (
    url_id bigint NOT NULL,
    url character varying(256) NOT NULL,
    enabled smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.wc_product_download_directories OWNER TO postgres;

--
-- TOC entry 280 (class 1259 OID 19137)
-- Name: wc_product_download_directories_url_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_product_download_directories_url_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_product_download_directories_url_id_seq OWNER TO postgres;

--
-- TOC entry 5510 (class 0 OID 0)
-- Dependencies: 280
-- Name: wc_product_download_directories_url_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_product_download_directories_url_id_seq OWNED BY public.wc_product_download_directories.url_id;


--
-- TOC entry 272 (class 1259 OID 19064)
-- Name: wc_product_meta_lookup; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_product_meta_lookup (
    product_id bigint NOT NULL,
    sku character varying(100) DEFAULT ''::character varying,
    global_unique_id character varying(100) DEFAULT ''::character varying,
    mpn character varying(100) DEFAULT ''::character varying NOT NULL,
    virtual smallint DEFAULT 0,
    downloadable smallint DEFAULT 0,
    min_price numeric(19,4) DEFAULT NULL::numeric,
    max_price numeric(19,4) DEFAULT NULL::numeric,
    onsale smallint DEFAULT 0,
    stock_quantity double precision,
    stock_status character varying(100) DEFAULT 'instock'::character varying,
    rating_count bigint DEFAULT 0,
    average_rating numeric(3,2) DEFAULT 0.00,
    total_sales bigint DEFAULT 0,
    tax_status character varying(100) DEFAULT 'taxable'::character varying,
    tax_class character varying(100) DEFAULT ''::character varying
);


ALTER TABLE public.wc_product_meta_lookup OWNER TO postgres;

--
-- TOC entry 277 (class 1259 OID 19115)
-- Name: wc_rate_limits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_rate_limits (
    rate_limit_id bigint NOT NULL,
    rate_limit_key character varying(200) NOT NULL,
    rate_limit_expiry bigint NOT NULL,
    rate_limit_remaining smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.wc_rate_limits OWNER TO postgres;

--
-- TOC entry 276 (class 1259 OID 19114)
-- Name: wc_rate_limits_rate_limit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_rate_limits_rate_limit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_rate_limits_rate_limit_id_seq OWNER TO postgres;

--
-- TOC entry 5511 (class 0 OID 0)
-- Dependencies: 276
-- Name: wc_rate_limits_rate_limit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_rate_limits_rate_limit_id_seq OWNED BY public.wc_rate_limits.rate_limit_id;


--
-- TOC entry 275 (class 1259 OID 19105)
-- Name: wc_reserved_stock; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_reserved_stock (
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    stock_quantity double precision DEFAULT 0 NOT NULL,
    "timestamp" timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    expires timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL
);


ALTER TABLE public.wc_reserved_stock OWNER TO postgres;

--
-- TOC entry 274 (class 1259 OID 19095)
-- Name: wc_tax_rate_classes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_tax_rate_classes (
    tax_rate_class_id bigint NOT NULL,
    name character varying(200) DEFAULT ''::character varying NOT NULL,
    slug character varying(200) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE public.wc_tax_rate_classes OWNER TO postgres;

--
-- TOC entry 273 (class 1259 OID 19094)
-- Name: wc_tax_rate_classes_tax_rate_class_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_tax_rate_classes_tax_rate_class_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_tax_rate_classes_tax_rate_class_id_seq OWNER TO postgres;

--
-- TOC entry 5512 (class 0 OID 0)
-- Dependencies: 273
-- Name: wc_tax_rate_classes_tax_rate_class_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_tax_rate_classes_tax_rate_class_id_seq OWNED BY public.wc_tax_rate_classes.tax_rate_class_id;


--
-- TOC entry 279 (class 1259 OID 19125)
-- Name: wc_ucp_idempotency_keys; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_ucp_idempotency_keys (
    idempotency_key_id bigint NOT NULL,
    idempotency_key character varying(191) NOT NULL,
    request_fingerprint character(64) NOT NULL,
    state character varying(16) DEFAULT 'in_progress'::character varying NOT NULL,
    response_status integer,
    response_body text,
    created_at timestamp without time zone NOT NULL,
    completed_at timestamp without time zone
);


ALTER TABLE public.wc_ucp_idempotency_keys OWNER TO postgres;

--
-- TOC entry 278 (class 1259 OID 19124)
-- Name: wc_ucp_idempotency_keys_idempotency_key_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_ucp_idempotency_keys_idempotency_key_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_ucp_idempotency_keys_idempotency_key_id_seq OWNER TO postgres;

--
-- TOC entry 5513 (class 0 OID 0)
-- Dependencies: 278
-- Name: wc_ucp_idempotency_keys_idempotency_key_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_ucp_idempotency_keys_idempotency_key_id_seq OWNED BY public.wc_ucp_idempotency_keys.idempotency_key_id;


--
-- TOC entry 269 (class 1259 OID 19039)
-- Name: wc_webhooks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wc_webhooks (
    webhook_id bigint NOT NULL,
    status character varying(200) NOT NULL,
    name text NOT NULL,
    user_id bigint NOT NULL,
    delivery_url text NOT NULL,
    secret text NOT NULL,
    topic character varying(200) NOT NULL,
    date_created timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    date_created_gmt timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    date_modified timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    date_modified_gmt timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    api_version smallint NOT NULL,
    failure_count smallint DEFAULT 0 NOT NULL,
    pending_delivery smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.wc_webhooks OWNER TO postgres;

--
-- TOC entry 268 (class 1259 OID 19038)
-- Name: wc_webhooks_webhook_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wc_webhooks_webhook_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wc_webhooks_webhook_id_seq OWNER TO postgres;

--
-- TOC entry 5514 (class 0 OID 0)
-- Dependencies: 268
-- Name: wc_webhooks_webhook_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wc_webhooks_webhook_id_seq OWNED BY public.wc_webhooks.webhook_id;


--
-- TOC entry 243 (class 1259 OID 18892)
-- Name: woocommerce_api_keys; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_api_keys (
    key_id bigint NOT NULL,
    user_id bigint NOT NULL,
    description character varying(200),
    permissions character varying(10) NOT NULL,
    consumer_key character(64) NOT NULL,
    consumer_secret character(43) NOT NULL,
    nonces text,
    truncated_key character(7) NOT NULL,
    last_access timestamp without time zone
);


ALTER TABLE public.woocommerce_api_keys OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 18891)
-- Name: woocommerce_api_keys_key_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_api_keys_key_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_api_keys_key_id_seq OWNER TO postgres;

--
-- TOC entry 5515 (class 0 OID 0)
-- Dependencies: 242
-- Name: woocommerce_api_keys_key_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_api_keys_key_id_seq OWNED BY public.woocommerce_api_keys.key_id;


--
-- TOC entry 245 (class 1259 OID 18903)
-- Name: woocommerce_attribute_taxonomies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_attribute_taxonomies (
    attribute_id bigint NOT NULL,
    attribute_name character varying(200) NOT NULL,
    attribute_label character varying(200),
    attribute_type character varying(20) NOT NULL,
    attribute_orderby character varying(20) NOT NULL,
    attribute_public integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.woocommerce_attribute_taxonomies OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 18902)
-- Name: woocommerce_attribute_taxonomies_attribute_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_attribute_taxonomies_attribute_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_attribute_taxonomies_attribute_id_seq OWNER TO postgres;

--
-- TOC entry 5516 (class 0 OID 0)
-- Dependencies: 244
-- Name: woocommerce_attribute_taxonomies_attribute_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_attribute_taxonomies_attribute_id_seq OWNED BY public.woocommerce_attribute_taxonomies.attribute_id;


--
-- TOC entry 247 (class 1259 OID 18912)
-- Name: woocommerce_downloadable_product_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_downloadable_product_permissions (
    permission_id bigint NOT NULL,
    download_id character varying(36) NOT NULL,
    product_id bigint NOT NULL,
    order_id bigint DEFAULT 0 NOT NULL,
    order_key character varying(200) NOT NULL,
    user_email character varying(200) NOT NULL,
    user_id bigint,
    downloads_remaining character varying(9),
    access_granted timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    access_expires timestamp without time zone,
    download_count bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.woocommerce_downloadable_product_permissions OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 18911)
-- Name: woocommerce_downloadable_product_permissions_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_downloadable_product_permissions_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_downloadable_product_permissions_permission_id_seq OWNER TO postgres;

--
-- TOC entry 5517 (class 0 OID 0)
-- Dependencies: 246
-- Name: woocommerce_downloadable_product_permissions_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_downloadable_product_permissions_permission_id_seq OWNED BY public.woocommerce_downloadable_product_permissions.permission_id;


--
-- TOC entry 267 (class 1259 OID 19029)
-- Name: woocommerce_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_log (
    log_id bigint NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    level smallint NOT NULL,
    source character varying(200) NOT NULL,
    message text NOT NULL,
    context text
);


ALTER TABLE public.woocommerce_log OWNER TO postgres;

--
-- TOC entry 266 (class 1259 OID 19028)
-- Name: woocommerce_log_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_log_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_log_log_id_seq OWNER TO postgres;

--
-- TOC entry 5518 (class 0 OID 0)
-- Dependencies: 266
-- Name: woocommerce_log_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_log_log_id_seq OWNED BY public.woocommerce_log.log_id;


--
-- TOC entry 251 (class 1259 OID 18938)
-- Name: woocommerce_order_itemmeta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_order_itemmeta (
    meta_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    meta_key character varying(255) DEFAULT NULL::character varying,
    meta_value text
);


ALTER TABLE public.woocommerce_order_itemmeta OWNER TO postgres;

--
-- TOC entry 250 (class 1259 OID 18937)
-- Name: woocommerce_order_itemmeta_meta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_order_itemmeta_meta_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_order_itemmeta_meta_id_seq OWNER TO postgres;

--
-- TOC entry 5519 (class 0 OID 0)
-- Dependencies: 250
-- Name: woocommerce_order_itemmeta_meta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_order_itemmeta_meta_id_seq OWNED BY public.woocommerce_order_itemmeta.meta_id;


--
-- TOC entry 249 (class 1259 OID 18927)
-- Name: woocommerce_order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_order_items (
    order_item_id bigint NOT NULL,
    order_item_name text NOT NULL,
    order_item_type character varying(200) DEFAULT ''::character varying NOT NULL,
    order_id bigint NOT NULL
);


ALTER TABLE public.woocommerce_order_items OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 18926)
-- Name: woocommerce_order_items_order_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_order_items_order_item_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_order_items_order_item_id_seq OWNER TO postgres;

--
-- TOC entry 5520 (class 0 OID 0)
-- Dependencies: 248
-- Name: woocommerce_order_items_order_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_order_items_order_item_id_seq OWNED BY public.woocommerce_order_items.order_item_id;


--
-- TOC entry 265 (class 1259 OID 19018)
-- Name: woocommerce_payment_tokenmeta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_payment_tokenmeta (
    meta_id bigint NOT NULL,
    payment_token_id bigint NOT NULL,
    meta_key character varying(255),
    meta_value text
);


ALTER TABLE public.woocommerce_payment_tokenmeta OWNER TO postgres;

--
-- TOC entry 264 (class 1259 OID 19017)
-- Name: woocommerce_payment_tokenmeta_meta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_payment_tokenmeta_meta_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_payment_tokenmeta_meta_id_seq OWNER TO postgres;

--
-- TOC entry 5521 (class 0 OID 0)
-- Dependencies: 264
-- Name: woocommerce_payment_tokenmeta_meta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_payment_tokenmeta_meta_id_seq OWNED BY public.woocommerce_payment_tokenmeta.meta_id;


--
-- TOC entry 263 (class 1259 OID 19006)
-- Name: woocommerce_payment_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_payment_tokens (
    token_id bigint NOT NULL,
    gateway_id character varying(200) NOT NULL,
    token text NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    type character varying(200) NOT NULL,
    is_default smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.woocommerce_payment_tokens OWNER TO postgres;

--
-- TOC entry 262 (class 1259 OID 19005)
-- Name: woocommerce_payment_tokens_token_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_payment_tokens_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_payment_tokens_token_id_seq OWNER TO postgres;

--
-- TOC entry 5522 (class 0 OID 0)
-- Dependencies: 262
-- Name: woocommerce_payment_tokens_token_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_payment_tokens_token_id_seq OWNED BY public.woocommerce_payment_tokens.token_id;


--
-- TOC entry 241 (class 1259 OID 18880)
-- Name: woocommerce_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_sessions (
    session_id bigint NOT NULL,
    session_key character(32) NOT NULL,
    session_value text NOT NULL,
    session_expiry bigint NOT NULL
);


ALTER TABLE public.woocommerce_sessions OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 18879)
-- Name: woocommerce_sessions_session_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_sessions_session_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_sessions_session_id_seq OWNER TO postgres;

--
-- TOC entry 5523 (class 0 OID 0)
-- Dependencies: 240
-- Name: woocommerce_sessions_session_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_sessions_session_id_seq OWNED BY public.woocommerce_sessions.session_id;


--
-- TOC entry 259 (class 1259 OID 18987)
-- Name: woocommerce_shipping_zone_locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_shipping_zone_locations (
    location_id bigint NOT NULL,
    zone_id bigint NOT NULL,
    location_code character varying(200) NOT NULL,
    location_type character varying(40) NOT NULL
);


ALTER TABLE public.woocommerce_shipping_zone_locations OWNER TO postgres;

--
-- TOC entry 258 (class 1259 OID 18986)
-- Name: woocommerce_shipping_zone_locations_location_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_shipping_zone_locations_location_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_shipping_zone_locations_location_id_seq OWNER TO postgres;

--
-- TOC entry 5524 (class 0 OID 0)
-- Dependencies: 258
-- Name: woocommerce_shipping_zone_locations_location_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_shipping_zone_locations_location_id_seq OWNED BY public.woocommerce_shipping_zone_locations.location_id;


--
-- TOC entry 261 (class 1259 OID 18996)
-- Name: woocommerce_shipping_zone_methods; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_shipping_zone_methods (
    zone_id bigint NOT NULL,
    instance_id bigint NOT NULL,
    method_id character varying(200) NOT NULL,
    method_order bigint NOT NULL,
    is_enabled smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.woocommerce_shipping_zone_methods OWNER TO postgres;

--
-- TOC entry 260 (class 1259 OID 18995)
-- Name: woocommerce_shipping_zone_methods_instance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_shipping_zone_methods_instance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_shipping_zone_methods_instance_id_seq OWNER TO postgres;

--
-- TOC entry 5525 (class 0 OID 0)
-- Dependencies: 260
-- Name: woocommerce_shipping_zone_methods_instance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_shipping_zone_methods_instance_id_seq OWNED BY public.woocommerce_shipping_zone_methods.instance_id;


--
-- TOC entry 257 (class 1259 OID 18979)
-- Name: woocommerce_shipping_zones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_shipping_zones (
    zone_id bigint NOT NULL,
    zone_name character varying(200) NOT NULL,
    zone_order bigint NOT NULL
);


ALTER TABLE public.woocommerce_shipping_zones OWNER TO postgres;

--
-- TOC entry 256 (class 1259 OID 18978)
-- Name: woocommerce_shipping_zones_zone_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_shipping_zones_zone_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_shipping_zones_zone_id_seq OWNER TO postgres;

--
-- TOC entry 5526 (class 0 OID 0)
-- Dependencies: 256
-- Name: woocommerce_shipping_zones_zone_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_shipping_zones_zone_id_seq OWNED BY public.woocommerce_shipping_zones.zone_id;


--
-- TOC entry 255 (class 1259 OID 18970)
-- Name: woocommerce_tax_rate_locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_tax_rate_locations (
    location_id bigint NOT NULL,
    location_code character varying(200) NOT NULL,
    tax_rate_id bigint NOT NULL,
    location_type character varying(40) NOT NULL
);


ALTER TABLE public.woocommerce_tax_rate_locations OWNER TO postgres;

--
-- TOC entry 254 (class 1259 OID 18969)
-- Name: woocommerce_tax_rate_locations_location_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_tax_rate_locations_location_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_tax_rate_locations_location_id_seq OWNER TO postgres;

--
-- TOC entry 5527 (class 0 OID 0)
-- Dependencies: 254
-- Name: woocommerce_tax_rate_locations_location_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_tax_rate_locations_location_id_seq OWNED BY public.woocommerce_tax_rate_locations.location_id;


--
-- TOC entry 253 (class 1259 OID 18950)
-- Name: woocommerce_tax_rates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.woocommerce_tax_rates (
    tax_rate_id bigint NOT NULL,
    tax_rate_country character varying(2) DEFAULT ''::character varying NOT NULL,
    tax_rate_state character varying(200) DEFAULT ''::character varying NOT NULL,
    tax_rate character varying(8) DEFAULT ''::character varying NOT NULL,
    tax_rate_name character varying(200) DEFAULT ''::character varying NOT NULL,
    tax_rate_priority bigint NOT NULL,
    tax_rate_compound integer DEFAULT 0 NOT NULL,
    tax_rate_shipping integer DEFAULT 1 NOT NULL,
    tax_rate_order bigint NOT NULL,
    tax_rate_class character varying(200) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE public.woocommerce_tax_rates OWNER TO postgres;

--
-- TOC entry 252 (class 1259 OID 18949)
-- Name: woocommerce_tax_rates_tax_rate_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.woocommerce_tax_rates_tax_rate_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.woocommerce_tax_rates_tax_rate_id_seq OWNER TO postgres;

--
-- TOC entry 5528 (class 0 OID 0)
-- Dependencies: 252
-- Name: woocommerce_tax_rates_tax_rate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.woocommerce_tax_rates_tax_rate_id_seq OWNED BY public.woocommerce_tax_rates.tax_rate_id;


--
-- TOC entry 218 (class 1259 OID 18688)
-- Name: wp_commentmeta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_commentmeta (
    meta_id bigint NOT NULL,
    comment_id bigint DEFAULT 0 NOT NULL,
    meta_key character varying(255) DEFAULT NULL::character varying,
    meta_value text
);


ALTER TABLE public.wp_commentmeta OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 18687)
-- Name: wp_commentmeta_meta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_commentmeta_meta_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_commentmeta_meta_id_seq OWNER TO postgres;

--
-- TOC entry 5529 (class 0 OID 0)
-- Dependencies: 217
-- Name: wp_commentmeta_meta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_commentmeta_meta_id_seq OWNED BY public.wp_commentmeta.meta_id;


--
-- TOC entry 220 (class 1259 OID 18701)
-- Name: wp_comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_comments (
    comment_id bigint NOT NULL,
    comment_post_id bigint DEFAULT 0 NOT NULL,
    comment_author text NOT NULL,
    comment_author_email character varying(100) DEFAULT ''::character varying NOT NULL,
    comment_author_url character varying(200) DEFAULT ''::character varying NOT NULL,
    comment_author_ip character varying(100) DEFAULT ''::character varying NOT NULL,
    comment_date timestamp without time zone,
    comment_date_gmt timestamp without time zone,
    comment_content text NOT NULL,
    comment_karma integer DEFAULT 0 NOT NULL,
    comment_approved character varying(20) DEFAULT '1'::character varying NOT NULL,
    comment_agent character varying(255) DEFAULT ''::character varying NOT NULL,
    comment_type character varying(20) DEFAULT ''::character varying NOT NULL,
    comment_parent bigint DEFAULT 0 NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.wp_comments OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 18700)
-- Name: wp_comments_comment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_comments_comment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_comments_comment_id_seq OWNER TO postgres;

--
-- TOC entry 5530 (class 0 OID 0)
-- Dependencies: 219
-- Name: wp_comments_comment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_comments_comment_id_seq OWNED BY public.wp_comments.comment_id;


--
-- TOC entry 222 (class 1259 OID 18725)
-- Name: wp_links; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_links (
    link_id bigint NOT NULL,
    link_url character varying(255) DEFAULT ''::character varying NOT NULL,
    link_name character varying(255) DEFAULT ''::character varying NOT NULL,
    link_image character varying(255) DEFAULT ''::character varying NOT NULL,
    link_target character varying(25) DEFAULT ''::character varying NOT NULL,
    link_description character varying(255) DEFAULT ''::character varying NOT NULL,
    link_visible character varying(20) DEFAULT 'Y'::character varying NOT NULL,
    link_owner bigint DEFAULT 1 NOT NULL,
    link_rating integer DEFAULT 0 NOT NULL,
    link_updated timestamp without time zone,
    link_rel character varying(255) DEFAULT ''::character varying NOT NULL,
    link_notes text NOT NULL,
    link_rss character varying(255) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE public.wp_links OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 18724)
-- Name: wp_links_link_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_links_link_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_links_link_id_seq OWNER TO postgres;

--
-- TOC entry 5531 (class 0 OID 0)
-- Dependencies: 221
-- Name: wp_links_link_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_links_link_id_seq OWNED BY public.wp_links.link_id;


--
-- TOC entry 224 (class 1259 OID 18745)
-- Name: wp_options; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_options (
    option_id bigint NOT NULL,
    option_name character varying(191) DEFAULT ''::character varying NOT NULL,
    option_value text NOT NULL,
    autoload character varying(20) DEFAULT 'yes'::character varying NOT NULL
);


ALTER TABLE public.wp_options OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 18744)
-- Name: wp_options_option_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_options_option_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_options_option_id_seq OWNER TO postgres;

--
-- TOC entry 5532 (class 0 OID 0)
-- Dependencies: 223
-- Name: wp_options_option_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_options_option_id_seq OWNED BY public.wp_options.option_id;


--
-- TOC entry 226 (class 1259 OID 18758)
-- Name: wp_postmeta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_postmeta (
    meta_id bigint NOT NULL,
    post_id bigint DEFAULT 0 NOT NULL,
    meta_key character varying(255) DEFAULT NULL::character varying,
    meta_value text
);


ALTER TABLE public.wp_postmeta OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 18757)
-- Name: wp_postmeta_meta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_postmeta_meta_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_postmeta_meta_id_seq OWNER TO postgres;

--
-- TOC entry 5533 (class 0 OID 0)
-- Dependencies: 225
-- Name: wp_postmeta_meta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_postmeta_meta_id_seq OWNED BY public.wp_postmeta.meta_id;


--
-- TOC entry 228 (class 1259 OID 18771)
-- Name: wp_posts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_posts (
    id bigint NOT NULL,
    post_author bigint DEFAULT 0 NOT NULL,
    post_date timestamp without time zone,
    post_date_gmt timestamp without time zone,
    post_content text NOT NULL,
    post_title text NOT NULL,
    post_excerpt text NOT NULL,
    post_status character varying(20) DEFAULT 'publish'::character varying NOT NULL,
    comment_status character varying(20) DEFAULT 'open'::character varying NOT NULL,
    ping_status character varying(20) DEFAULT 'open'::character varying NOT NULL,
    post_password character varying(255) DEFAULT ''::character varying NOT NULL,
    post_name character varying(200) DEFAULT ''::character varying NOT NULL,
    to_ping text NOT NULL,
    pinged text NOT NULL,
    post_modified timestamp without time zone,
    post_modified_gmt timestamp without time zone,
    post_content_filtered text NOT NULL,
    post_parent bigint DEFAULT 0 NOT NULL,
    guid character varying(255) DEFAULT ''::character varying NOT NULL,
    menu_order integer DEFAULT 0 NOT NULL,
    post_type character varying(20) DEFAULT 'post'::character varying NOT NULL,
    post_mime_type character varying(100) DEFAULT ''::character varying NOT NULL,
    comment_count bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.wp_posts OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 18770)
-- Name: wp_posts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_posts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_posts_id_seq OWNER TO postgres;

--
-- TOC entry 5534 (class 0 OID 0)
-- Dependencies: 227
-- Name: wp_posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_posts_id_seq OWNED BY public.wp_posts.id;


--
-- TOC entry 229 (class 1259 OID 18795)
-- Name: wp_term_relationships; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_term_relationships (
    object_id bigint DEFAULT 0 NOT NULL,
    term_taxonomy_id bigint DEFAULT 0 NOT NULL,
    term_order integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.wp_term_relationships OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 18805)
-- Name: wp_term_taxonomy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_term_taxonomy (
    term_taxonomy_id bigint NOT NULL,
    term_id bigint DEFAULT 0 NOT NULL,
    taxonomy character varying(32) DEFAULT ''::character varying NOT NULL,
    description text NOT NULL,
    parent bigint DEFAULT 0 NOT NULL,
    count bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.wp_term_taxonomy OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 18804)
-- Name: wp_term_taxonomy_term_taxonomy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_term_taxonomy_term_taxonomy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_term_taxonomy_term_taxonomy_id_seq OWNER TO postgres;

--
-- TOC entry 5535 (class 0 OID 0)
-- Dependencies: 230
-- Name: wp_term_taxonomy_term_taxonomy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_term_taxonomy_term_taxonomy_id_seq OWNED BY public.wp_term_taxonomy.term_taxonomy_id;


--
-- TOC entry 233 (class 1259 OID 18821)
-- Name: wp_termmeta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_termmeta (
    meta_id bigint NOT NULL,
    term_id bigint DEFAULT 0 NOT NULL,
    meta_key character varying(255) DEFAULT NULL::character varying,
    meta_value text
);


ALTER TABLE public.wp_termmeta OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 18820)
-- Name: wp_termmeta_meta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_termmeta_meta_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_termmeta_meta_id_seq OWNER TO postgres;

--
-- TOC entry 5536 (class 0 OID 0)
-- Dependencies: 232
-- Name: wp_termmeta_meta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_termmeta_meta_id_seq OWNED BY public.wp_termmeta.meta_id;


--
-- TOC entry 235 (class 1259 OID 18834)
-- Name: wp_terms; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_terms (
    term_id bigint NOT NULL,
    name character varying(200) DEFAULT ''::character varying NOT NULL,
    slug character varying(200) DEFAULT ''::character varying NOT NULL,
    term_group bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.wp_terms OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 18833)
-- Name: wp_terms_term_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_terms_term_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_terms_term_id_seq OWNER TO postgres;

--
-- TOC entry 5537 (class 0 OID 0)
-- Dependencies: 234
-- Name: wp_terms_term_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_terms_term_id_seq OWNED BY public.wp_terms.term_id;


--
-- TOC entry 237 (class 1259 OID 18846)
-- Name: wp_usermeta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_usermeta (
    umeta_id bigint NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    meta_key character varying(255) DEFAULT NULL::character varying,
    meta_value text
);


ALTER TABLE public.wp_usermeta OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 18845)
-- Name: wp_usermeta_umeta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_usermeta_umeta_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_usermeta_umeta_id_seq OWNER TO postgres;

--
-- TOC entry 5538 (class 0 OID 0)
-- Dependencies: 236
-- Name: wp_usermeta_umeta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_usermeta_umeta_id_seq OWNED BY public.wp_usermeta.umeta_id;


--
-- TOC entry 239 (class 1259 OID 18859)
-- Name: wp_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wp_users (
    id bigint NOT NULL,
    user_login character varying(60) DEFAULT ''::character varying NOT NULL,
    user_pass character varying(255) DEFAULT ''::character varying NOT NULL,
    user_nicename character varying(50) DEFAULT ''::character varying NOT NULL,
    user_email character varying(100) DEFAULT ''::character varying NOT NULL,
    user_url character varying(100) DEFAULT ''::character varying NOT NULL,
    user_registered timestamp without time zone,
    user_activation_key character varying(255) DEFAULT ''::character varying NOT NULL,
    user_status integer DEFAULT 0 NOT NULL,
    display_name character varying(250) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE public.wp_users OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 18858)
-- Name: wp_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wp_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wp_users_id_seq OWNER TO postgres;

--
-- TOC entry 5539 (class 0 OID 0)
-- Dependencies: 238
-- Name: wp_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wp_users_id_seq OWNED BY public.wp_users.id;


--
-- TOC entry 5094 (class 2604 OID 19205)
-- Name: wc_admin_note_actions action_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_admin_note_actions ALTER COLUMN action_id SET DEFAULT nextval('public.wc_admin_note_actions_action_id_seq'::regclass);


--
-- TOC entry 5086 (class 2604 OID 19189)
-- Name: wc_admin_notes note_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_admin_notes ALTER COLUMN note_id SET DEFAULT nextval('public.wc_admin_notes_note_id_seq'::regclass);


--
-- TOC entry 5097 (class 2604 OID 19217)
-- Name: wc_customer_lookup customer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_customer_lookup ALTER COLUMN customer_id SET DEFAULT nextval('public.wc_customer_lookup_customer_id_seq'::regclass);


--
-- TOC entry 5043 (class 2604 OID 19058)
-- Name: wc_download_log download_log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_download_log ALTER COLUMN download_log_id SET DEFAULT nextval('public.wc_download_log_download_log_id_seq'::regclass);


--
-- TOC entry 5069 (class 2604 OID 19141)
-- Name: wc_product_download_directories url_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_product_download_directories ALTER COLUMN url_id SET DEFAULT nextval('public.wc_product_download_directories_url_id_seq'::regclass);


--
-- TOC entry 5065 (class 2604 OID 19118)
-- Name: wc_rate_limits rate_limit_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_rate_limits ALTER COLUMN rate_limit_id SET DEFAULT nextval('public.wc_rate_limits_rate_limit_id_seq'::regclass);


--
-- TOC entry 5059 (class 2604 OID 19098)
-- Name: wc_tax_rate_classes tax_rate_class_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_tax_rate_classes ALTER COLUMN tax_rate_class_id SET DEFAULT nextval('public.wc_tax_rate_classes_tax_rate_class_id_seq'::regclass);


--
-- TOC entry 5067 (class 2604 OID 19128)
-- Name: wc_ucp_idempotency_keys idempotency_key_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_ucp_idempotency_keys ALTER COLUMN idempotency_key_id SET DEFAULT nextval('public.wc_ucp_idempotency_keys_idempotency_key_id_seq'::regclass);


--
-- TOC entry 5036 (class 2604 OID 19042)
-- Name: wc_webhooks webhook_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_webhooks ALTER COLUMN webhook_id SET DEFAULT nextval('public.wc_webhooks_webhook_id_seq'::regclass);


--
-- TOC entry 5007 (class 2604 OID 18895)
-- Name: woocommerce_api_keys key_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_api_keys ALTER COLUMN key_id SET DEFAULT nextval('public.woocommerce_api_keys_key_id_seq'::regclass);


--
-- TOC entry 5008 (class 2604 OID 18906)
-- Name: woocommerce_attribute_taxonomies attribute_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_attribute_taxonomies ALTER COLUMN attribute_id SET DEFAULT nextval('public.woocommerce_attribute_taxonomies_attribute_id_seq'::regclass);


--
-- TOC entry 5010 (class 2604 OID 18915)
-- Name: woocommerce_downloadable_product_permissions permission_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_downloadable_product_permissions ALTER COLUMN permission_id SET DEFAULT nextval('public.woocommerce_downloadable_product_permissions_permission_id_seq'::regclass);


--
-- TOC entry 5035 (class 2604 OID 19032)
-- Name: woocommerce_log log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_log ALTER COLUMN log_id SET DEFAULT nextval('public.woocommerce_log_log_id_seq'::regclass);


--
-- TOC entry 5016 (class 2604 OID 18941)
-- Name: woocommerce_order_itemmeta meta_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_order_itemmeta ALTER COLUMN meta_id SET DEFAULT nextval('public.woocommerce_order_itemmeta_meta_id_seq'::regclass);


--
-- TOC entry 5014 (class 2604 OID 18930)
-- Name: woocommerce_order_items order_item_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_order_items ALTER COLUMN order_item_id SET DEFAULT nextval('public.woocommerce_order_items_order_item_id_seq'::regclass);


--
-- TOC entry 5034 (class 2604 OID 19021)
-- Name: woocommerce_payment_tokenmeta meta_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_payment_tokenmeta ALTER COLUMN meta_id SET DEFAULT nextval('public.woocommerce_payment_tokenmeta_meta_id_seq'::regclass);


--
-- TOC entry 5031 (class 2604 OID 19009)
-- Name: woocommerce_payment_tokens token_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_payment_tokens ALTER COLUMN token_id SET DEFAULT nextval('public.woocommerce_payment_tokens_token_id_seq'::regclass);


--
-- TOC entry 5006 (class 2604 OID 18883)
-- Name: woocommerce_sessions session_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_sessions ALTER COLUMN session_id SET DEFAULT nextval('public.woocommerce_sessions_session_id_seq'::regclass);


--
-- TOC entry 5028 (class 2604 OID 18990)
-- Name: woocommerce_shipping_zone_locations location_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_shipping_zone_locations ALTER COLUMN location_id SET DEFAULT nextval('public.woocommerce_shipping_zone_locations_location_id_seq'::regclass);


--
-- TOC entry 5029 (class 2604 OID 18999)
-- Name: woocommerce_shipping_zone_methods instance_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_shipping_zone_methods ALTER COLUMN instance_id SET DEFAULT nextval('public.woocommerce_shipping_zone_methods_instance_id_seq'::regclass);


--
-- TOC entry 5027 (class 2604 OID 18982)
-- Name: woocommerce_shipping_zones zone_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_shipping_zones ALTER COLUMN zone_id SET DEFAULT nextval('public.woocommerce_shipping_zones_zone_id_seq'::regclass);


--
-- TOC entry 5026 (class 2604 OID 18973)
-- Name: woocommerce_tax_rate_locations location_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_tax_rate_locations ALTER COLUMN location_id SET DEFAULT nextval('public.woocommerce_tax_rate_locations_location_id_seq'::regclass);


--
-- TOC entry 5018 (class 2604 OID 18953)
-- Name: woocommerce_tax_rates tax_rate_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_tax_rates ALTER COLUMN tax_rate_id SET DEFAULT nextval('public.woocommerce_tax_rates_tax_rate_id_seq'::regclass);


--
-- TOC entry 4935 (class 2604 OID 18691)
-- Name: wp_commentmeta meta_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_commentmeta ALTER COLUMN meta_id SET DEFAULT nextval('public.wp_commentmeta_meta_id_seq'::regclass);


--
-- TOC entry 4938 (class 2604 OID 18704)
-- Name: wp_comments comment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_comments ALTER COLUMN comment_id SET DEFAULT nextval('public.wp_comments_comment_id_seq'::regclass);


--
-- TOC entry 4949 (class 2604 OID 18728)
-- Name: wp_links link_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_links ALTER COLUMN link_id SET DEFAULT nextval('public.wp_links_link_id_seq'::regclass);


--
-- TOC entry 4960 (class 2604 OID 18748)
-- Name: wp_options option_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_options ALTER COLUMN option_id SET DEFAULT nextval('public.wp_options_option_id_seq'::regclass);


--
-- TOC entry 4963 (class 2604 OID 18761)
-- Name: wp_postmeta meta_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_postmeta ALTER COLUMN meta_id SET DEFAULT nextval('public.wp_postmeta_meta_id_seq'::regclass);


--
-- TOC entry 4966 (class 2604 OID 18774)
-- Name: wp_posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_posts ALTER COLUMN id SET DEFAULT nextval('public.wp_posts_id_seq'::regclass);


--
-- TOC entry 4982 (class 2604 OID 18808)
-- Name: wp_term_taxonomy term_taxonomy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_term_taxonomy ALTER COLUMN term_taxonomy_id SET DEFAULT nextval('public.wp_term_taxonomy_term_taxonomy_id_seq'::regclass);


--
-- TOC entry 4987 (class 2604 OID 18824)
-- Name: wp_termmeta meta_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_termmeta ALTER COLUMN meta_id SET DEFAULT nextval('public.wp_termmeta_meta_id_seq'::regclass);


--
-- TOC entry 4990 (class 2604 OID 18837)
-- Name: wp_terms term_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_terms ALTER COLUMN term_id SET DEFAULT nextval('public.wp_terms_term_id_seq'::regclass);


--
-- TOC entry 4994 (class 2604 OID 18849)
-- Name: wp_usermeta umeta_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_usermeta ALTER COLUMN umeta_id SET DEFAULT nextval('public.wp_usermeta_umeta_id_seq'::regclass);


--
-- TOC entry 4997 (class 2604 OID 18862)
-- Name: wp_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_users ALTER COLUMN id SET DEFAULT nextval('public.wp_users_id_seq'::regclass);


--
-- TOC entry 5496 (class 0 OID 19202)
-- Dependencies: 288
-- Data for Name: wc_admin_note_actions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_admin_note_actions (action_id, note_id, name, label, query, status, actioned_text, nonce_action, nonce_name) FROM stdin;
\.


--
-- TOC entry 5494 (class 0 OID 19186)
-- Dependencies: 286
-- Data for Name: wc_admin_notes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_admin_notes (note_id, name, type, locale, title, content, content_data, status, source, date_created, date_reminder, is_snoozable, layout, image, is_deleted, is_read, icon) FROM stdin;
\.


--
-- TOC entry 5499 (class 0 OID 19233)
-- Dependencies: 291
-- Data for Name: wc_category_lookup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_category_lookup (category_tree_id, category_id) FROM stdin;
\.


--
-- TOC entry 5498 (class 0 OID 19214)
-- Dependencies: 290
-- Data for Name: wc_customer_lookup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_customer_lookup (customer_id, user_id, username, first_name, last_name, email, date_last_active, date_registered, country, postcode, city, state, billing_phone, shipping_phone) FROM stdin;
\.


--
-- TOC entry 5479 (class 0 OID 19055)
-- Dependencies: 271
-- Data for Name: wc_download_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_download_log (download_log_id, "timestamp", permission_id, user_id, user_ip_address) FROM stdin;
\.


--
-- TOC entry 5492 (class 0 OID 19176)
-- Dependencies: 284
-- Data for Name: wc_order_coupon_lookup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_order_coupon_lookup (order_id, coupon_id, date_created, discount_amount) FROM stdin;
\.


--
-- TOC entry 5490 (class 0 OID 19146)
-- Dependencies: 282
-- Data for Name: wc_order_product_lookup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_order_product_lookup (order_item_id, order_id, product_id, variation_id, customer_id, date_created, product_qty, product_net_revenue, product_gross_revenue, coupon_amount, tax_amount, shipping_amount, shipping_tax_amount) FROM stdin;
\.


--
-- TOC entry 5491 (class 0 OID 19163)
-- Dependencies: 283
-- Data for Name: wc_order_tax_lookup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_order_tax_lookup (order_id, tax_rate_id, order_item_id, date_created, shipping_tax, order_tax, total_tax, taxable_amount, order_taxable_amount, shipping_taxable_amount) FROM stdin;
\.


--
-- TOC entry 5489 (class 0 OID 19138)
-- Dependencies: 281
-- Data for Name: wc_product_download_directories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_product_download_directories (url_id, url, enabled) FROM stdin;
\.


--
-- TOC entry 5480 (class 0 OID 19064)
-- Dependencies: 272
-- Data for Name: wc_product_meta_lookup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_product_meta_lookup (product_id, sku, global_unique_id, mpn, virtual, downloadable, min_price, max_price, onsale, stock_quantity, stock_status, rating_count, average_rating, total_sales, tax_status, tax_class) FROM stdin;
\.


--
-- TOC entry 5485 (class 0 OID 19115)
-- Dependencies: 277
-- Data for Name: wc_rate_limits; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_rate_limits (rate_limit_id, rate_limit_key, rate_limit_expiry, rate_limit_remaining) FROM stdin;
\.


--
-- TOC entry 5483 (class 0 OID 19105)
-- Dependencies: 275
-- Data for Name: wc_reserved_stock; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_reserved_stock (order_id, product_id, stock_quantity, "timestamp", expires) FROM stdin;
\.


--
-- TOC entry 5482 (class 0 OID 19095)
-- Dependencies: 274
-- Data for Name: wc_tax_rate_classes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_tax_rate_classes (tax_rate_class_id, name, slug) FROM stdin;
\.


--
-- TOC entry 5487 (class 0 OID 19125)
-- Dependencies: 279
-- Data for Name: wc_ucp_idempotency_keys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_ucp_idempotency_keys (idempotency_key_id, idempotency_key, request_fingerprint, state, response_status, response_body, created_at, completed_at) FROM stdin;
\.


--
-- TOC entry 5477 (class 0 OID 19039)
-- Dependencies: 269
-- Data for Name: wc_webhooks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wc_webhooks (webhook_id, status, name, user_id, delivery_url, secret, topic, date_created, date_created_gmt, date_modified, date_modified_gmt, api_version, failure_count, pending_delivery) FROM stdin;
\.


--
-- TOC entry 5451 (class 0 OID 18892)
-- Dependencies: 243
-- Data for Name: woocommerce_api_keys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_api_keys (key_id, user_id, description, permissions, consumer_key, consumer_secret, nonces, truncated_key, last_access) FROM stdin;
\.


--
-- TOC entry 5453 (class 0 OID 18903)
-- Dependencies: 245
-- Data for Name: woocommerce_attribute_taxonomies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_attribute_taxonomies (attribute_id, attribute_name, attribute_label, attribute_type, attribute_orderby, attribute_public) FROM stdin;
\.


--
-- TOC entry 5455 (class 0 OID 18912)
-- Dependencies: 247
-- Data for Name: woocommerce_downloadable_product_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_downloadable_product_permissions (permission_id, download_id, product_id, order_id, order_key, user_email, user_id, downloads_remaining, access_granted, access_expires, download_count) FROM stdin;
\.


--
-- TOC entry 5475 (class 0 OID 19029)
-- Dependencies: 267
-- Data for Name: woocommerce_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_log (log_id, "timestamp", level, source, message, context) FROM stdin;
\.


--
-- TOC entry 5459 (class 0 OID 18938)
-- Dependencies: 251
-- Data for Name: woocommerce_order_itemmeta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_order_itemmeta (meta_id, order_item_id, meta_key, meta_value) FROM stdin;
\.


--
-- TOC entry 5457 (class 0 OID 18927)
-- Dependencies: 249
-- Data for Name: woocommerce_order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_order_items (order_item_id, order_item_name, order_item_type, order_id) FROM stdin;
\.


--
-- TOC entry 5473 (class 0 OID 19018)
-- Dependencies: 265
-- Data for Name: woocommerce_payment_tokenmeta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_payment_tokenmeta (meta_id, payment_token_id, meta_key, meta_value) FROM stdin;
\.


--
-- TOC entry 5471 (class 0 OID 19006)
-- Dependencies: 263
-- Data for Name: woocommerce_payment_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_payment_tokens (token_id, gateway_id, token, user_id, type, is_default) FROM stdin;
\.


--
-- TOC entry 5449 (class 0 OID 18880)
-- Dependencies: 241
-- Data for Name: woocommerce_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_sessions (session_id, session_key, session_value, session_expiry) FROM stdin;
\.


--
-- TOC entry 5467 (class 0 OID 18987)
-- Dependencies: 259
-- Data for Name: woocommerce_shipping_zone_locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_shipping_zone_locations (location_id, zone_id, location_code, location_type) FROM stdin;
\.


--
-- TOC entry 5469 (class 0 OID 18996)
-- Dependencies: 261
-- Data for Name: woocommerce_shipping_zone_methods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_shipping_zone_methods (zone_id, instance_id, method_id, method_order, is_enabled) FROM stdin;
\.


--
-- TOC entry 5465 (class 0 OID 18979)
-- Dependencies: 257
-- Data for Name: woocommerce_shipping_zones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_shipping_zones (zone_id, zone_name, zone_order) FROM stdin;
\.


--
-- TOC entry 5463 (class 0 OID 18970)
-- Dependencies: 255
-- Data for Name: woocommerce_tax_rate_locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_tax_rate_locations (location_id, location_code, tax_rate_id, location_type) FROM stdin;
\.


--
-- TOC entry 5461 (class 0 OID 18950)
-- Dependencies: 253
-- Data for Name: woocommerce_tax_rates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.woocommerce_tax_rates (tax_rate_id, tax_rate_country, tax_rate_state, tax_rate, tax_rate_name, tax_rate_priority, tax_rate_compound, tax_rate_shipping, tax_rate_order, tax_rate_class) FROM stdin;
\.


--
-- TOC entry 5426 (class 0 OID 18688)
-- Dependencies: 218
-- Data for Name: wp_commentmeta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_commentmeta (meta_id, comment_id, meta_key, meta_value) FROM stdin;
\.


--
-- TOC entry 5428 (class 0 OID 18701)
-- Dependencies: 220
-- Data for Name: wp_comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_comments (comment_id, comment_post_id, comment_author, comment_author_email, comment_author_url, comment_author_ip, comment_date, comment_date_gmt, comment_content, comment_karma, comment_approved, comment_agent, comment_type, comment_parent, user_id) FROM stdin;
\.


--
-- TOC entry 5430 (class 0 OID 18725)
-- Dependencies: 222
-- Data for Name: wp_links; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_links (link_id, link_url, link_name, link_image, link_target, link_description, link_visible, link_owner, link_rating, link_updated, link_rel, link_notes, link_rss) FROM stdin;
\.


--
-- TOC entry 5432 (class 0 OID 18745)
-- Dependencies: 224
-- Data for Name: wp_options; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_options (option_id, option_name, option_value, autoload) FROM stdin;
\.


--
-- TOC entry 5434 (class 0 OID 18758)
-- Dependencies: 226
-- Data for Name: wp_postmeta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_postmeta (meta_id, post_id, meta_key, meta_value) FROM stdin;
\.


--
-- TOC entry 5436 (class 0 OID 18771)
-- Dependencies: 228
-- Data for Name: wp_posts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_posts (id, post_author, post_date, post_date_gmt, post_content, post_title, post_excerpt, post_status, comment_status, ping_status, post_password, post_name, to_ping, pinged, post_modified, post_modified_gmt, post_content_filtered, post_parent, guid, menu_order, post_type, post_mime_type, comment_count) FROM stdin;
\.


--
-- TOC entry 5437 (class 0 OID 18795)
-- Dependencies: 229
-- Data for Name: wp_term_relationships; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_term_relationships (object_id, term_taxonomy_id, term_order) FROM stdin;
\.


--
-- TOC entry 5439 (class 0 OID 18805)
-- Dependencies: 231
-- Data for Name: wp_term_taxonomy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_term_taxonomy (term_taxonomy_id, term_id, taxonomy, description, parent, count) FROM stdin;
\.


--
-- TOC entry 5441 (class 0 OID 18821)
-- Dependencies: 233
-- Data for Name: wp_termmeta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_termmeta (meta_id, term_id, meta_key, meta_value) FROM stdin;
\.


--
-- TOC entry 5443 (class 0 OID 18834)
-- Dependencies: 235
-- Data for Name: wp_terms; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_terms (term_id, name, slug, term_group) FROM stdin;
\.


--
-- TOC entry 5445 (class 0 OID 18846)
-- Dependencies: 237
-- Data for Name: wp_usermeta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_usermeta (umeta_id, user_id, meta_key, meta_value) FROM stdin;
\.


--
-- TOC entry 5447 (class 0 OID 18859)
-- Dependencies: 239
-- Data for Name: wp_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wp_users (id, user_login, user_pass, user_nicename, user_email, user_url, user_registered, user_activation_key, user_status, display_name) FROM stdin;
\.


--
-- TOC entry 5540 (class 0 OID 0)
-- Dependencies: 287
-- Name: wc_admin_note_actions_action_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_admin_note_actions_action_id_seq', 1, false);


--
-- TOC entry 5541 (class 0 OID 0)
-- Dependencies: 285
-- Name: wc_admin_notes_note_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_admin_notes_note_id_seq', 1, false);


--
-- TOC entry 5542 (class 0 OID 0)
-- Dependencies: 289
-- Name: wc_customer_lookup_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_customer_lookup_customer_id_seq', 1, false);


--
-- TOC entry 5543 (class 0 OID 0)
-- Dependencies: 270
-- Name: wc_download_log_download_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_download_log_download_log_id_seq', 1, false);


--
-- TOC entry 5544 (class 0 OID 0)
-- Dependencies: 280
-- Name: wc_product_download_directories_url_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_product_download_directories_url_id_seq', 1, false);


--
-- TOC entry 5545 (class 0 OID 0)
-- Dependencies: 276
-- Name: wc_rate_limits_rate_limit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_rate_limits_rate_limit_id_seq', 1, false);


--
-- TOC entry 5546 (class 0 OID 0)
-- Dependencies: 273
-- Name: wc_tax_rate_classes_tax_rate_class_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_tax_rate_classes_tax_rate_class_id_seq', 1, false);


--
-- TOC entry 5547 (class 0 OID 0)
-- Dependencies: 278
-- Name: wc_ucp_idempotency_keys_idempotency_key_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_ucp_idempotency_keys_idempotency_key_id_seq', 1, false);


--
-- TOC entry 5548 (class 0 OID 0)
-- Dependencies: 268
-- Name: wc_webhooks_webhook_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wc_webhooks_webhook_id_seq', 1, false);


--
-- TOC entry 5549 (class 0 OID 0)
-- Dependencies: 242
-- Name: woocommerce_api_keys_key_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_api_keys_key_id_seq', 1, false);


--
-- TOC entry 5550 (class 0 OID 0)
-- Dependencies: 244
-- Name: woocommerce_attribute_taxonomies_attribute_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_attribute_taxonomies_attribute_id_seq', 1, false);


--
-- TOC entry 5551 (class 0 OID 0)
-- Dependencies: 246
-- Name: woocommerce_downloadable_product_permissions_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_downloadable_product_permissions_permission_id_seq', 1, false);


--
-- TOC entry 5552 (class 0 OID 0)
-- Dependencies: 266
-- Name: woocommerce_log_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_log_log_id_seq', 1, false);


--
-- TOC entry 5553 (class 0 OID 0)
-- Dependencies: 250
-- Name: woocommerce_order_itemmeta_meta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_order_itemmeta_meta_id_seq', 1, false);


--
-- TOC entry 5554 (class 0 OID 0)
-- Dependencies: 248
-- Name: woocommerce_order_items_order_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_order_items_order_item_id_seq', 1, false);


--
-- TOC entry 5555 (class 0 OID 0)
-- Dependencies: 264
-- Name: woocommerce_payment_tokenmeta_meta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_payment_tokenmeta_meta_id_seq', 1, false);


--
-- TOC entry 5556 (class 0 OID 0)
-- Dependencies: 262
-- Name: woocommerce_payment_tokens_token_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_payment_tokens_token_id_seq', 1, false);


--
-- TOC entry 5557 (class 0 OID 0)
-- Dependencies: 240
-- Name: woocommerce_sessions_session_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_sessions_session_id_seq', 1, false);


--
-- TOC entry 5558 (class 0 OID 0)
-- Dependencies: 258
-- Name: woocommerce_shipping_zone_locations_location_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_shipping_zone_locations_location_id_seq', 1, false);


--
-- TOC entry 5559 (class 0 OID 0)
-- Dependencies: 260
-- Name: woocommerce_shipping_zone_methods_instance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_shipping_zone_methods_instance_id_seq', 1, false);


--
-- TOC entry 5560 (class 0 OID 0)
-- Dependencies: 256
-- Name: woocommerce_shipping_zones_zone_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_shipping_zones_zone_id_seq', 1, false);


--
-- TOC entry 5561 (class 0 OID 0)
-- Dependencies: 254
-- Name: woocommerce_tax_rate_locations_location_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_tax_rate_locations_location_id_seq', 1, false);


--
-- TOC entry 5562 (class 0 OID 0)
-- Dependencies: 252
-- Name: woocommerce_tax_rates_tax_rate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.woocommerce_tax_rates_tax_rate_id_seq', 1, false);


--
-- TOC entry 5563 (class 0 OID 0)
-- Dependencies: 217
-- Name: wp_commentmeta_meta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_commentmeta_meta_id_seq', 1, false);


--
-- TOC entry 5564 (class 0 OID 0)
-- Dependencies: 219
-- Name: wp_comments_comment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_comments_comment_id_seq', 1, false);


--
-- TOC entry 5565 (class 0 OID 0)
-- Dependencies: 221
-- Name: wp_links_link_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_links_link_id_seq', 1, false);


--
-- TOC entry 5566 (class 0 OID 0)
-- Dependencies: 223
-- Name: wp_options_option_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_options_option_id_seq', 1, false);


--
-- TOC entry 5567 (class 0 OID 0)
-- Dependencies: 225
-- Name: wp_postmeta_meta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_postmeta_meta_id_seq', 1, false);


--
-- TOC entry 5568 (class 0 OID 0)
-- Dependencies: 227
-- Name: wp_posts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_posts_id_seq', 1, false);


--
-- TOC entry 5569 (class 0 OID 0)
-- Dependencies: 230
-- Name: wp_term_taxonomy_term_taxonomy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_term_taxonomy_term_taxonomy_id_seq', 1, false);


--
-- TOC entry 5570 (class 0 OID 0)
-- Dependencies: 232
-- Name: wp_termmeta_meta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_termmeta_meta_id_seq', 1, false);


--
-- TOC entry 5571 (class 0 OID 0)
-- Dependencies: 234
-- Name: wp_terms_term_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_terms_term_id_seq', 1, false);


--
-- TOC entry 5572 (class 0 OID 0)
-- Dependencies: 236
-- Name: wp_usermeta_umeta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_usermeta_umeta_id_seq', 1, false);


--
-- TOC entry 5573 (class 0 OID 0)
-- Dependencies: 238
-- Name: wp_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wp_users_id_seq', 1, false);


--
-- TOC entry 5272 (class 2606 OID 19211)
-- Name: wc_admin_note_actions wc_admin_note_actions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_admin_note_actions
    ADD CONSTRAINT wc_admin_note_actions_pkey PRIMARY KEY (action_id);


--
-- TOC entry 5269 (class 2606 OID 19200)
-- Name: wc_admin_notes wc_admin_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_admin_notes
    ADD CONSTRAINT wc_admin_notes_pkey PRIMARY KEY (note_id);


--
-- TOC entry 5279 (class 2606 OID 19237)
-- Name: wc_category_lookup wc_category_lookup_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_category_lookup
    ADD CONSTRAINT wc_category_lookup_pkey PRIMARY KEY (category_tree_id, category_id);


--
-- TOC entry 5275 (class 2606 OID 19229)
-- Name: wc_customer_lookup wc_customer_lookup_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_customer_lookup
    ADD CONSTRAINT wc_customer_lookup_pkey PRIMARY KEY (customer_id);


--
-- TOC entry 5277 (class 2606 OID 19231)
-- Name: wc_customer_lookup wc_customer_lookup_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_customer_lookup
    ADD CONSTRAINT wc_customer_lookup_user_id_key UNIQUE (user_id);


--
-- TOC entry 5222 (class 2606 OID 19061)
-- Name: wc_download_log wc_download_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_download_log
    ADD CONSTRAINT wc_download_log_pkey PRIMARY KEY (download_log_id);


--
-- TOC entry 5267 (class 2606 OID 19182)
-- Name: wc_order_coupon_lookup wc_order_coupon_lookup_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_order_coupon_lookup
    ADD CONSTRAINT wc_order_coupon_lookup_pkey PRIMARY KEY (order_id, coupon_id);


--
-- TOC entry 5259 (class 2606 OID 19157)
-- Name: wc_order_product_lookup wc_order_product_lookup_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_order_product_lookup
    ADD CONSTRAINT wc_order_product_lookup_pkey PRIMARY KEY (order_item_id, order_id);


--
-- TOC entry 5263 (class 2606 OID 19173)
-- Name: wc_order_tax_lookup wc_order_tax_lookup_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_order_tax_lookup
    ADD CONSTRAINT wc_order_tax_lookup_pkey PRIMARY KEY (order_id, tax_rate_id, order_item_id);


--
-- TOC entry 5252 (class 2606 OID 19144)
-- Name: wc_product_download_directories wc_product_download_directories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_product_download_directories
    ADD CONSTRAINT wc_product_download_directories_pkey PRIMARY KEY (url_id);


--
-- TOC entry 5233 (class 2606 OID 19084)
-- Name: wc_product_meta_lookup wc_product_meta_lookup_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_product_meta_lookup
    ADD CONSTRAINT wc_product_meta_lookup_pkey PRIMARY KEY (product_id);


--
-- TOC entry 5242 (class 2606 OID 19121)
-- Name: wc_rate_limits wc_rate_limits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_rate_limits
    ADD CONSTRAINT wc_rate_limits_pkey PRIMARY KEY (rate_limit_id);


--
-- TOC entry 5244 (class 2606 OID 19123)
-- Name: wc_rate_limits wc_rate_limits_rate_limit_key_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_rate_limits
    ADD CONSTRAINT wc_rate_limits_rate_limit_key_key UNIQUE (rate_limit_key);


--
-- TOC entry 5240 (class 2606 OID 19112)
-- Name: wc_reserved_stock wc_reserved_stock_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_reserved_stock
    ADD CONSTRAINT wc_reserved_stock_pkey PRIMARY KEY (order_id, product_id);


--
-- TOC entry 5235 (class 2606 OID 19102)
-- Name: wc_tax_rate_classes wc_tax_rate_classes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_tax_rate_classes
    ADD CONSTRAINT wc_tax_rate_classes_pkey PRIMARY KEY (tax_rate_class_id);


--
-- TOC entry 5237 (class 2606 OID 19104)
-- Name: wc_tax_rate_classes wc_tax_rate_classes_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_tax_rate_classes
    ADD CONSTRAINT wc_tax_rate_classes_slug_key UNIQUE (slug);


--
-- TOC entry 5247 (class 2606 OID 19135)
-- Name: wc_ucp_idempotency_keys wc_ucp_idempotency_keys_idempotency_key_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_ucp_idempotency_keys
    ADD CONSTRAINT wc_ucp_idempotency_keys_idempotency_key_key UNIQUE (idempotency_key);


--
-- TOC entry 5249 (class 2606 OID 19133)
-- Name: wc_ucp_idempotency_keys wc_ucp_idempotency_keys_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_ucp_idempotency_keys
    ADD CONSTRAINT wc_ucp_idempotency_keys_pkey PRIMARY KEY (idempotency_key_id);


--
-- TOC entry 5218 (class 2606 OID 19052)
-- Name: wc_webhooks wc_webhooks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wc_webhooks
    ADD CONSTRAINT wc_webhooks_pkey PRIMARY KEY (webhook_id);


--
-- TOC entry 5167 (class 2606 OID 18899)
-- Name: woocommerce_api_keys woocommerce_api_keys_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_api_keys
    ADD CONSTRAINT woocommerce_api_keys_pkey PRIMARY KEY (key_id);


--
-- TOC entry 5170 (class 2606 OID 18909)
-- Name: woocommerce_attribute_taxonomies woocommerce_attribute_taxonomies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_attribute_taxonomies
    ADD CONSTRAINT woocommerce_attribute_taxonomies_pkey PRIMARY KEY (attribute_id);


--
-- TOC entry 5177 (class 2606 OID 18920)
-- Name: woocommerce_downloadable_product_permissions woocommerce_downloadable_product_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_downloadable_product_permissions
    ADD CONSTRAINT woocommerce_downloadable_product_permissions_pkey PRIMARY KEY (permission_id);


--
-- TOC entry 5215 (class 2606 OID 19036)
-- Name: woocommerce_log woocommerce_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_log
    ADD CONSTRAINT woocommerce_log_pkey PRIMARY KEY (log_id);


--
-- TOC entry 5184 (class 2606 OID 18946)
-- Name: woocommerce_order_itemmeta woocommerce_order_itemmeta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_order_itemmeta
    ADD CONSTRAINT woocommerce_order_itemmeta_pkey PRIMARY KEY (meta_id);


--
-- TOC entry 5180 (class 2606 OID 18935)
-- Name: woocommerce_order_items woocommerce_order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_order_items
    ADD CONSTRAINT woocommerce_order_items_pkey PRIMARY KEY (order_item_id);


--
-- TOC entry 5212 (class 2606 OID 19025)
-- Name: woocommerce_payment_tokenmeta woocommerce_payment_tokenmeta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_payment_tokenmeta
    ADD CONSTRAINT woocommerce_payment_tokenmeta_pkey PRIMARY KEY (meta_id);


--
-- TOC entry 5208 (class 2606 OID 19015)
-- Name: woocommerce_payment_tokens woocommerce_payment_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_payment_tokens
    ADD CONSTRAINT woocommerce_payment_tokens_pkey PRIMARY KEY (token_id);


--
-- TOC entry 5161 (class 2606 OID 18887)
-- Name: woocommerce_sessions woocommerce_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_sessions
    ADD CONSTRAINT woocommerce_sessions_pkey PRIMARY KEY (session_id);


--
-- TOC entry 5163 (class 2606 OID 18889)
-- Name: woocommerce_sessions woocommerce_sessions_session_key_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_sessions
    ADD CONSTRAINT woocommerce_sessions_session_key_key UNIQUE (session_key);


--
-- TOC entry 5201 (class 2606 OID 18992)
-- Name: woocommerce_shipping_zone_locations woocommerce_shipping_zone_locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_shipping_zone_locations
    ADD CONSTRAINT woocommerce_shipping_zone_locations_pkey PRIMARY KEY (location_id);


--
-- TOC entry 5205 (class 2606 OID 19002)
-- Name: woocommerce_shipping_zone_methods woocommerce_shipping_zone_methods_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_shipping_zone_methods
    ADD CONSTRAINT woocommerce_shipping_zone_methods_pkey PRIMARY KEY (instance_id);


--
-- TOC entry 5197 (class 2606 OID 18984)
-- Name: woocommerce_shipping_zones woocommerce_shipping_zones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_shipping_zones
    ADD CONSTRAINT woocommerce_shipping_zones_pkey PRIMARY KEY (zone_id);


--
-- TOC entry 5194 (class 2606 OID 18975)
-- Name: woocommerce_tax_rate_locations woocommerce_tax_rate_locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_tax_rate_locations
    ADD CONSTRAINT woocommerce_tax_rate_locations_pkey PRIMARY KEY (location_id);


--
-- TOC entry 5190 (class 2606 OID 18964)
-- Name: woocommerce_tax_rates woocommerce_tax_rates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.woocommerce_tax_rates
    ADD CONSTRAINT woocommerce_tax_rates_pkey PRIMARY KEY (tax_rate_id);


--
-- TOC entry 5109 (class 2606 OID 18697)
-- Name: wp_commentmeta wp_commentmeta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_commentmeta
    ADD CONSTRAINT wp_commentmeta_pkey PRIMARY KEY (meta_id);


--
-- TOC entry 5116 (class 2606 OID 18718)
-- Name: wp_comments wp_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_comments
    ADD CONSTRAINT wp_comments_pkey PRIMARY KEY (comment_id);


--
-- TOC entry 5119 (class 2606 OID 18742)
-- Name: wp_links wp_links_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_links
    ADD CONSTRAINT wp_links_pkey PRIMARY KEY (link_id);


--
-- TOC entry 5121 (class 2606 OID 18756)
-- Name: wp_options wp_options_option_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_options
    ADD CONSTRAINT wp_options_option_name_key UNIQUE (option_name);


--
-- TOC entry 5123 (class 2606 OID 18754)
-- Name: wp_options wp_options_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_options
    ADD CONSTRAINT wp_options_pkey PRIMARY KEY (option_id);


--
-- TOC entry 5127 (class 2606 OID 18767)
-- Name: wp_postmeta wp_postmeta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_postmeta
    ADD CONSTRAINT wp_postmeta_pkey PRIMARY KEY (meta_id);


--
-- TOC entry 5133 (class 2606 OID 18790)
-- Name: wp_posts wp_posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_posts
    ADD CONSTRAINT wp_posts_pkey PRIMARY KEY (id);


--
-- TOC entry 5136 (class 2606 OID 18802)
-- Name: wp_term_relationships wp_term_relationships_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_term_relationships
    ADD CONSTRAINT wp_term_relationships_pkey PRIMARY KEY (object_id, term_taxonomy_id);


--
-- TOC entry 5139 (class 2606 OID 18816)
-- Name: wp_term_taxonomy wp_term_taxonomy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_term_taxonomy
    ADD CONSTRAINT wp_term_taxonomy_pkey PRIMARY KEY (term_taxonomy_id);


--
-- TOC entry 5141 (class 2606 OID 18818)
-- Name: wp_term_taxonomy wp_term_taxonomy_term_id_taxonomy_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_term_taxonomy
    ADD CONSTRAINT wp_term_taxonomy_term_id_taxonomy_key UNIQUE (term_id, taxonomy);


--
-- TOC entry 5145 (class 2606 OID 18830)
-- Name: wp_termmeta wp_termmeta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_termmeta
    ADD CONSTRAINT wp_termmeta_pkey PRIMARY KEY (meta_id);


--
-- TOC entry 5149 (class 2606 OID 18842)
-- Name: wp_terms wp_terms_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_terms
    ADD CONSTRAINT wp_terms_pkey PRIMARY KEY (term_id);


--
-- TOC entry 5153 (class 2606 OID 18855)
-- Name: wp_usermeta wp_usermeta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_usermeta
    ADD CONSTRAINT wp_usermeta_pkey PRIMARY KEY (umeta_id);


--
-- TOC entry 5158 (class 2606 OID 18874)
-- Name: wp_users wp_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wp_users
    ADD CONSTRAINT wp_users_pkey PRIMARY KEY (id);


--
-- TOC entry 5270 (class 1259 OID 19212)
-- Name: idx_wc_admin_note_actions_note_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_admin_note_actions_note_id ON public.wc_admin_note_actions USING btree (note_id);


--
-- TOC entry 5273 (class 1259 OID 19232)
-- Name: idx_wc_customer_lookup_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_customer_lookup_email ON public.wc_customer_lookup USING btree (email);


--
-- TOC entry 5171 (class 1259 OID 18923)
-- Name: idx_wc_dl_perm_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_dl_perm_order_id ON public.woocommerce_downloadable_product_permissions USING btree (order_id);


--
-- TOC entry 5172 (class 1259 OID 18921)
-- Name: idx_wc_dl_perm_order_key_product; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_dl_perm_order_key_product ON public.woocommerce_downloadable_product_permissions USING btree (product_id, order_id, order_key, download_id);


--
-- TOC entry 5173 (class 1259 OID 18922)
-- Name: idx_wc_dl_perm_order_product; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_dl_perm_order_product ON public.woocommerce_downloadable_product_permissions USING btree (download_id, order_id, product_id);


--
-- TOC entry 5174 (class 1259 OID 18925)
-- Name: idx_wc_dl_perm_user_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_dl_perm_user_email ON public.woocommerce_downloadable_product_permissions USING btree (user_email);


--
-- TOC entry 5175 (class 1259 OID 18924)
-- Name: idx_wc_dl_perm_user_order; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_dl_perm_user_order ON public.woocommerce_downloadable_product_permissions USING btree (user_id, order_id, downloads_remaining, access_expires);


--
-- TOC entry 5219 (class 1259 OID 19062)
-- Name: idx_wc_download_log_permission_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_download_log_permission_id ON public.wc_download_log USING btree (permission_id);


--
-- TOC entry 5220 (class 1259 OID 19063)
-- Name: idx_wc_download_log_timestamp; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_download_log_timestamp ON public.wc_download_log USING btree ("timestamp");


--
-- TOC entry 5264 (class 1259 OID 19183)
-- Name: idx_wc_order_coupon_lookup_coupon_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_coupon_lookup_coupon_id ON public.wc_order_coupon_lookup USING btree (coupon_id);


--
-- TOC entry 5265 (class 1259 OID 19184)
-- Name: idx_wc_order_coupon_lookup_date_created; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_coupon_lookup_date_created ON public.wc_order_coupon_lookup USING btree (date_created);


--
-- TOC entry 5253 (class 1259 OID 19162)
-- Name: idx_wc_order_prod_lookup_cust_prod_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_prod_lookup_cust_prod_date ON public.wc_order_product_lookup USING btree (customer_id, product_id, date_created);


--
-- TOC entry 5254 (class 1259 OID 19160)
-- Name: idx_wc_order_prod_lookup_customer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_prod_lookup_customer_id ON public.wc_order_product_lookup USING btree (customer_id);


--
-- TOC entry 5255 (class 1259 OID 19161)
-- Name: idx_wc_order_prod_lookup_date_created; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_prod_lookup_date_created ON public.wc_order_product_lookup USING btree (date_created);


--
-- TOC entry 5256 (class 1259 OID 19158)
-- Name: idx_wc_order_prod_lookup_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_prod_lookup_order_id ON public.wc_order_product_lookup USING btree (order_id);


--
-- TOC entry 5257 (class 1259 OID 19159)
-- Name: idx_wc_order_prod_lookup_product_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_prod_lookup_product_id ON public.wc_order_product_lookup USING btree (product_id);


--
-- TOC entry 5260 (class 1259 OID 19175)
-- Name: idx_wc_order_tax_lookup_date_created; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_tax_lookup_date_created ON public.wc_order_tax_lookup USING btree (date_created);


--
-- TOC entry 5261 (class 1259 OID 19174)
-- Name: idx_wc_order_tax_lookup_rate_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_order_tax_lookup_rate_id ON public.wc_order_tax_lookup USING btree (tax_rate_id);


--
-- TOC entry 5209 (class 1259 OID 19027)
-- Name: idx_wc_payment_tokenmeta_meta_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_payment_tokenmeta_meta_key ON public.woocommerce_payment_tokenmeta USING btree (meta_key);


--
-- TOC entry 5210 (class 1259 OID 19026)
-- Name: idx_wc_payment_tokenmeta_token_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_payment_tokenmeta_token_id ON public.woocommerce_payment_tokenmeta USING btree (payment_token_id);


--
-- TOC entry 5206 (class 1259 OID 19016)
-- Name: idx_wc_payment_tokens_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_payment_tokens_user_id ON public.woocommerce_payment_tokens USING btree (user_id);


--
-- TOC entry 5250 (class 1259 OID 19145)
-- Name: idx_wc_product_download_dir_url; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_download_dir_url ON public.wc_product_download_directories USING btree (url);


--
-- TOC entry 5223 (class 1259 OID 19086)
-- Name: idx_wc_product_meta_downloadable; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_downloadable ON public.wc_product_meta_lookup USING btree (downloadable);


--
-- TOC entry 5224 (class 1259 OID 19092)
-- Name: idx_wc_product_meta_global_unique_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_global_unique_id ON public.wc_product_meta_lookup USING btree (global_unique_id);


--
-- TOC entry 5225 (class 1259 OID 19090)
-- Name: idx_wc_product_meta_min_max_price; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_min_max_price ON public.wc_product_meta_lookup USING btree (min_price, max_price);


--
-- TOC entry 5226 (class 1259 OID 19093)
-- Name: idx_wc_product_meta_mpn; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_mpn ON public.wc_product_meta_lookup USING btree (mpn);


--
-- TOC entry 5227 (class 1259 OID 19089)
-- Name: idx_wc_product_meta_onsale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_onsale ON public.wc_product_meta_lookup USING btree (onsale);


--
-- TOC entry 5228 (class 1259 OID 19091)
-- Name: idx_wc_product_meta_sku; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_sku ON public.wc_product_meta_lookup USING btree (sku);


--
-- TOC entry 5229 (class 1259 OID 19088)
-- Name: idx_wc_product_meta_stock_quantity; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_stock_quantity ON public.wc_product_meta_lookup USING btree (stock_quantity);


--
-- TOC entry 5230 (class 1259 OID 19087)
-- Name: idx_wc_product_meta_stock_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_stock_status ON public.wc_product_meta_lookup USING btree (stock_status);


--
-- TOC entry 5231 (class 1259 OID 19085)
-- Name: idx_wc_product_meta_virtual; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_product_meta_virtual ON public.wc_product_meta_lookup USING btree (virtual);


--
-- TOC entry 5238 (class 1259 OID 19113)
-- Name: idx_wc_reserved_stock_product_expires; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_reserved_stock_product_expires ON public.wc_reserved_stock USING btree (product_id, expires);


--
-- TOC entry 5198 (class 1259 OID 18994)
-- Name: idx_wc_shipping_zone_loc_type_code; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_shipping_zone_loc_type_code ON public.woocommerce_shipping_zone_locations USING btree (location_type, location_code);


--
-- TOC entry 5199 (class 1259 OID 18993)
-- Name: idx_wc_shipping_zone_loc_zone_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_shipping_zone_loc_zone_id ON public.woocommerce_shipping_zone_locations USING btree (zone_id);


--
-- TOC entry 5202 (class 1259 OID 19004)
-- Name: idx_wc_shipping_zone_methods_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_shipping_zone_methods_method_id ON public.woocommerce_shipping_zone_methods USING btree (method_id);


--
-- TOC entry 5203 (class 1259 OID 19003)
-- Name: idx_wc_shipping_zone_methods_zone_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_shipping_zone_methods_zone_id ON public.woocommerce_shipping_zone_methods USING btree (zone_id);


--
-- TOC entry 5195 (class 1259 OID 18985)
-- Name: idx_wc_shipping_zones_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_shipping_zones_order_id ON public.woocommerce_shipping_zones USING btree (zone_order, zone_id);


--
-- TOC entry 5191 (class 1259 OID 18976)
-- Name: idx_wc_tax_rate_loc_rate_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_tax_rate_loc_rate_id ON public.woocommerce_tax_rate_locations USING btree (tax_rate_id);


--
-- TOC entry 5192 (class 1259 OID 18977)
-- Name: idx_wc_tax_rate_loc_type_code; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_tax_rate_loc_type_code ON public.woocommerce_tax_rate_locations USING btree (location_type, location_code);


--
-- TOC entry 5185 (class 1259 OID 18967)
-- Name: idx_wc_tax_rates_class; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_tax_rates_class ON public.woocommerce_tax_rates USING btree (tax_rate_class);


--
-- TOC entry 5186 (class 1259 OID 18965)
-- Name: idx_wc_tax_rates_country; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_tax_rates_country ON public.woocommerce_tax_rates USING btree (tax_rate_country);


--
-- TOC entry 5187 (class 1259 OID 18968)
-- Name: idx_wc_tax_rates_priority; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_tax_rates_priority ON public.woocommerce_tax_rates USING btree (tax_rate_priority);


--
-- TOC entry 5188 (class 1259 OID 18966)
-- Name: idx_wc_tax_rates_state; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_tax_rates_state ON public.woocommerce_tax_rates USING btree (tax_rate_state);


--
-- TOC entry 5245 (class 1259 OID 19136)
-- Name: idx_wc_ucp_idempotency_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_ucp_idempotency_created_at ON public.wc_ucp_idempotency_keys USING btree (created_at);


--
-- TOC entry 5216 (class 1259 OID 19053)
-- Name: idx_wc_webhooks_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wc_webhooks_user_id ON public.wc_webhooks USING btree (user_id);


--
-- TOC entry 5164 (class 1259 OID 18900)
-- Name: idx_woocommerce_api_keys_consumer_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_woocommerce_api_keys_consumer_key ON public.woocommerce_api_keys USING btree (consumer_key);


--
-- TOC entry 5165 (class 1259 OID 18901)
-- Name: idx_woocommerce_api_keys_consumer_secret; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_woocommerce_api_keys_consumer_secret ON public.woocommerce_api_keys USING btree (consumer_secret);


--
-- TOC entry 5168 (class 1259 OID 18910)
-- Name: idx_woocommerce_attribute_taxonomies_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_woocommerce_attribute_taxonomies_name ON public.woocommerce_attribute_taxonomies USING btree (attribute_name);


--
-- TOC entry 5213 (class 1259 OID 19037)
-- Name: idx_woocommerce_log_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_woocommerce_log_level ON public.woocommerce_log USING btree (level);


--
-- TOC entry 5181 (class 1259 OID 18947)
-- Name: idx_woocommerce_order_itemmeta_item_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_woocommerce_order_itemmeta_item_id ON public.woocommerce_order_itemmeta USING btree (order_item_id);


--
-- TOC entry 5182 (class 1259 OID 18948)
-- Name: idx_woocommerce_order_itemmeta_meta_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_woocommerce_order_itemmeta_meta_key ON public.woocommerce_order_itemmeta USING btree (meta_key);


--
-- TOC entry 5178 (class 1259 OID 18936)
-- Name: idx_woocommerce_order_items_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_woocommerce_order_items_order_id ON public.woocommerce_order_items USING btree (order_id);


--
-- TOC entry 5159 (class 1259 OID 18890)
-- Name: idx_woocommerce_sessions_expiry; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_woocommerce_sessions_expiry ON public.woocommerce_sessions USING btree (session_expiry);


--
-- TOC entry 5106 (class 1259 OID 18698)
-- Name: idx_wp_commentmeta_comment_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_commentmeta_comment_id ON public.wp_commentmeta USING btree (comment_id);


--
-- TOC entry 5107 (class 1259 OID 18699)
-- Name: idx_wp_commentmeta_meta_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_commentmeta_meta_key ON public.wp_commentmeta USING btree (meta_key);


--
-- TOC entry 5110 (class 1259 OID 18720)
-- Name: idx_wp_comments_approved_date_gmt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_comments_approved_date_gmt ON public.wp_comments USING btree (comment_approved, comment_date_gmt);


--
-- TOC entry 5111 (class 1259 OID 18723)
-- Name: idx_wp_comments_author_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_comments_author_email ON public.wp_comments USING btree (comment_author_email);


--
-- TOC entry 5112 (class 1259 OID 18721)
-- Name: idx_wp_comments_date_gmt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_comments_date_gmt ON public.wp_comments USING btree (comment_date_gmt);


--
-- TOC entry 5113 (class 1259 OID 18722)
-- Name: idx_wp_comments_parent; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_comments_parent ON public.wp_comments USING btree (comment_parent);


--
-- TOC entry 5114 (class 1259 OID 18719)
-- Name: idx_wp_comments_post_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_comments_post_id ON public.wp_comments USING btree (comment_post_id);


--
-- TOC entry 5117 (class 1259 OID 18743)
-- Name: idx_wp_links_visible; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_links_visible ON public.wp_links USING btree (link_visible);


--
-- TOC entry 5124 (class 1259 OID 18769)
-- Name: idx_wp_postmeta_meta_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_postmeta_meta_key ON public.wp_postmeta USING btree (meta_key);


--
-- TOC entry 5125 (class 1259 OID 18768)
-- Name: idx_wp_postmeta_post_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_postmeta_post_id ON public.wp_postmeta USING btree (post_id);


--
-- TOC entry 5128 (class 1259 OID 18794)
-- Name: idx_wp_posts_author; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_posts_author ON public.wp_posts USING btree (post_author);


--
-- TOC entry 5129 (class 1259 OID 18791)
-- Name: idx_wp_posts_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_posts_name ON public.wp_posts USING btree (post_name);


--
-- TOC entry 5130 (class 1259 OID 18793)
-- Name: idx_wp_posts_parent; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_posts_parent ON public.wp_posts USING btree (post_parent);


--
-- TOC entry 5131 (class 1259 OID 18792)
-- Name: idx_wp_posts_type_status_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_posts_type_status_date ON public.wp_posts USING btree (post_type, post_status, post_date, id);


--
-- TOC entry 5134 (class 1259 OID 18803)
-- Name: idx_wp_term_relationships_taxonomy_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_term_relationships_taxonomy_id ON public.wp_term_relationships USING btree (term_taxonomy_id);


--
-- TOC entry 5137 (class 1259 OID 18819)
-- Name: idx_wp_term_taxonomy_taxonomy; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_term_taxonomy_taxonomy ON public.wp_term_taxonomy USING btree (taxonomy);


--
-- TOC entry 5142 (class 1259 OID 18832)
-- Name: idx_wp_termmeta_meta_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_termmeta_meta_key ON public.wp_termmeta USING btree (meta_key);


--
-- TOC entry 5143 (class 1259 OID 18831)
-- Name: idx_wp_termmeta_term_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_termmeta_term_id ON public.wp_termmeta USING btree (term_id);


--
-- TOC entry 5146 (class 1259 OID 18844)
-- Name: idx_wp_terms_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_terms_name ON public.wp_terms USING btree (name);


--
-- TOC entry 5147 (class 1259 OID 18843)
-- Name: idx_wp_terms_slug; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_terms_slug ON public.wp_terms USING btree (slug);


--
-- TOC entry 5150 (class 1259 OID 18857)
-- Name: idx_wp_usermeta_meta_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_usermeta_meta_key ON public.wp_usermeta USING btree (meta_key);


--
-- TOC entry 5151 (class 1259 OID 18856)
-- Name: idx_wp_usermeta_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_usermeta_user_id ON public.wp_usermeta USING btree (user_id);


--
-- TOC entry 5154 (class 1259 OID 18877)
-- Name: idx_wp_users_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_users_email ON public.wp_users USING btree (user_email);


--
-- TOC entry 5155 (class 1259 OID 18875)
-- Name: idx_wp_users_login_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_users_login_key ON public.wp_users USING btree (user_login);


--
-- TOC entry 5156 (class 1259 OID 18876)
-- Name: idx_wp_users_nicename; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_wp_users_nicename ON public.wp_users USING btree (user_nicename);


-- Completed on 2026-12-16 20:49:19

--
-- PostgreSQL database dump complete
--

\unrestrict e3q9Rq8EEKc0PYgiruvqFNpL5Rhcu7XVFMDSZvVmShCEABH8b8PsxbaSYTqmca0

