--
-- PostgreSQL database dump
--

\restrict yHhFttPz1TxD8L7Sgo8utVUXxa0nx1vCQqJfmcR8hgL54hsAWWF1UmG1tMaqufa

-- Dumped from database version 16.11
-- Dumped by pg_dump version 16.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: timescaledb; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS timescaledb WITH SCHEMA public;


--
-- Name: EXTENSION timescaledb; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION timescaledb IS 'Enables scalable inserts and complex queries for time-series data (Community Edition)';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: blocks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.blocks (
    "time" timestamp with time zone NOT NULL,
    block_number bigint NOT NULL,
    tx_count integer NOT NULL,
    low_activity boolean GENERATED ALWAYS AS ((tx_count < 10)) STORED
);


ALTER TABLE public.blocks OWNER TO postgres;

--
-- Name: _hyper_1_11_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_11_chunk (
    CONSTRAINT constraint_11 CHECK ((("time" >= '2026-01-29 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-02-05 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_11_chunk OWNER TO postgres;

--
-- Name: _hyper_1_13_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_13_chunk (
    CONSTRAINT constraint_13 CHECK ((("time" >= '2026-02-05 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-02-12 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_13_chunk OWNER TO postgres;

--
-- Name: _hyper_1_15_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_15_chunk (
    CONSTRAINT constraint_15 CHECK ((("time" >= '2026-02-19 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-02-26 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_15_chunk OWNER TO postgres;

--
-- Name: _hyper_1_17_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_17_chunk (
    CONSTRAINT constraint_17 CHECK ((("time" >= '2026-02-26 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-03-05 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_17_chunk OWNER TO postgres;

--
-- Name: _hyper_1_19_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_19_chunk (
    CONSTRAINT constraint_19 CHECK ((("time" >= '2026-03-05 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-03-12 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_19_chunk OWNER TO postgres;

--
-- Name: _hyper_1_1_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_1_chunk (
    CONSTRAINT constraint_1 CHECK ((("time" >= '2026-02-12 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-02-19 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_1_chunk OWNER TO postgres;

--
-- Name: _hyper_1_21_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_21_chunk (
    CONSTRAINT constraint_21 CHECK ((("time" >= '2026-03-12 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-03-19 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_21_chunk OWNER TO postgres;

--
-- Name: _hyper_1_23_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_23_chunk (
    CONSTRAINT constraint_23 CHECK ((("time" >= '2026-03-19 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-03-26 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_23_chunk OWNER TO postgres;

--
-- Name: _hyper_1_25_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_25_chunk (
    CONSTRAINT constraint_25 CHECK ((("time" >= '2026-03-26 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-02 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_25_chunk OWNER TO postgres;

--
-- Name: _hyper_1_27_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_27_chunk (
    CONSTRAINT constraint_27 CHECK ((("time" >= '2026-04-02 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-09 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_27_chunk OWNER TO postgres;

--
-- Name: _hyper_1_29_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_29_chunk (
    CONSTRAINT constraint_29 CHECK ((("time" >= '2026-04-09 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-16 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_29_chunk OWNER TO postgres;

--
-- Name: _hyper_1_31_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_31_chunk (
    CONSTRAINT constraint_31 CHECK ((("time" >= '2026-04-16 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-23 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_31_chunk OWNER TO postgres;

--
-- Name: _hyper_1_33_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_33_chunk (
    CONSTRAINT constraint_33 CHECK ((("time" >= '2026-04-23 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-30 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_33_chunk OWNER TO postgres;

--
-- Name: _hyper_1_35_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_35_chunk (
    CONSTRAINT constraint_35 CHECK ((("time" >= '2026-04-30 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-05-07 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_35_chunk OWNER TO postgres;

--
-- Name: _hyper_1_37_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_37_chunk (
    CONSTRAINT constraint_37 CHECK ((("time" >= '2026-05-07 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-05-14 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_37_chunk OWNER TO postgres;

--
-- Name: _hyper_1_39_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_39_chunk (
    CONSTRAINT constraint_39 CHECK ((("time" >= '2026-05-14 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-05-21 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_39_chunk OWNER TO postgres;

--
-- Name: _hyper_1_3_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_3_chunk (
    CONSTRAINT constraint_3 CHECK ((("time" >= '2026-01-01 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-01-08 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_3_chunk OWNER TO postgres;

--
-- Name: _hyper_1_41_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_41_chunk (
    CONSTRAINT constraint_41 CHECK ((("time" >= '2026-05-21 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-05-28 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_41_chunk OWNER TO postgres;

--
-- Name: _hyper_1_43_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_43_chunk (
    CONSTRAINT constraint_43 CHECK ((("time" >= '2026-05-28 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-06-04 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_43_chunk OWNER TO postgres;

--
-- Name: _hyper_1_5_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_5_chunk (
    CONSTRAINT constraint_5 CHECK ((("time" >= '2026-01-08 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-01-15 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_5_chunk OWNER TO postgres;

--
-- Name: _hyper_1_7_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_7_chunk (
    CONSTRAINT constraint_7 CHECK ((("time" >= '2026-01-15 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-01-22 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_7_chunk OWNER TO postgres;

--
-- Name: _hyper_1_9_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_1_9_chunk (
    CONSTRAINT constraint_9 CHECK ((("time" >= '2026-01-22 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-01-29 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.blocks);


ALTER TABLE _timescaledb_internal._hyper_1_9_chunk OWNER TO postgres;

--
-- Name: transactions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.transactions (
    "time" timestamp with time zone NOT NULL,
    block_number bigint NOT NULL,
    tx_hash text NOT NULL,
    from_address text NOT NULL,
    to_address text,
    value numeric
);


ALTER TABLE public.transactions OWNER TO postgres;

--
-- Name: _hyper_2_10_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_10_chunk (
    CONSTRAINT constraint_10 CHECK ((("time" >= '2026-01-22 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-01-29 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_10_chunk OWNER TO postgres;

--
-- Name: _hyper_2_12_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_12_chunk (
    CONSTRAINT constraint_12 CHECK ((("time" >= '2026-01-29 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-02-05 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_12_chunk OWNER TO postgres;

--
-- Name: _hyper_2_14_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_14_chunk (
    CONSTRAINT constraint_14 CHECK ((("time" >= '2026-02-05 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-02-12 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_14_chunk OWNER TO postgres;

--
-- Name: _hyper_2_16_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_16_chunk (
    CONSTRAINT constraint_16 CHECK ((("time" >= '2026-02-19 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-02-26 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_16_chunk OWNER TO postgres;

--
-- Name: _hyper_2_18_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_18_chunk (
    CONSTRAINT constraint_18 CHECK ((("time" >= '2026-02-26 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-03-05 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_18_chunk OWNER TO postgres;

--
-- Name: _hyper_2_20_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_20_chunk (
    CONSTRAINT constraint_20 CHECK ((("time" >= '2026-03-05 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-03-12 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_20_chunk OWNER TO postgres;

--
-- Name: _hyper_2_22_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_22_chunk (
    CONSTRAINT constraint_22 CHECK ((("time" >= '2026-03-12 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-03-19 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_22_chunk OWNER TO postgres;

--
-- Name: _hyper_2_24_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_24_chunk (
    CONSTRAINT constraint_24 CHECK ((("time" >= '2026-03-19 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-03-26 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_24_chunk OWNER TO postgres;

--
-- Name: _hyper_2_26_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_26_chunk (
    CONSTRAINT constraint_26 CHECK ((("time" >= '2026-03-26 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-02 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_26_chunk OWNER TO postgres;

--
-- Name: _hyper_2_28_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_28_chunk (
    CONSTRAINT constraint_28 CHECK ((("time" >= '2026-04-02 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-09 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_28_chunk OWNER TO postgres;

--
-- Name: _hyper_2_2_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_2_chunk (
    CONSTRAINT constraint_2 CHECK ((("time" >= '2026-02-12 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-02-19 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_2_chunk OWNER TO postgres;

--
-- Name: _hyper_2_30_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_30_chunk (
    CONSTRAINT constraint_30 CHECK ((("time" >= '2026-04-09 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-16 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_30_chunk OWNER TO postgres;

--
-- Name: _hyper_2_32_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_32_chunk (
    CONSTRAINT constraint_32 CHECK ((("time" >= '2026-04-16 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-23 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_32_chunk OWNER TO postgres;

--
-- Name: _hyper_2_34_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_34_chunk (
    CONSTRAINT constraint_34 CHECK ((("time" >= '2026-04-23 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-04-30 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_34_chunk OWNER TO postgres;

--
-- Name: _hyper_2_36_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_36_chunk (
    CONSTRAINT constraint_36 CHECK ((("time" >= '2026-04-30 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-05-07 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_36_chunk OWNER TO postgres;

--
-- Name: _hyper_2_38_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_38_chunk (
    CONSTRAINT constraint_38 CHECK ((("time" >= '2026-05-07 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-05-14 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_38_chunk OWNER TO postgres;

--
-- Name: _hyper_2_40_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_40_chunk (
    CONSTRAINT constraint_40 CHECK ((("time" >= '2026-05-14 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-05-21 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_40_chunk OWNER TO postgres;

--
-- Name: _hyper_2_42_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_42_chunk (
    CONSTRAINT constraint_42 CHECK ((("time" >= '2026-05-21 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-05-28 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_42_chunk OWNER TO postgres;

--
-- Name: _hyper_2_44_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_44_chunk (
    CONSTRAINT constraint_44 CHECK ((("time" >= '2026-05-28 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-06-04 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_44_chunk OWNER TO postgres;

--
-- Name: _hyper_2_4_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_4_chunk (
    CONSTRAINT constraint_4 CHECK ((("time" >= '2026-01-01 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-01-08 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_4_chunk OWNER TO postgres;

--
-- Name: _hyper_2_6_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_6_chunk (
    CONSTRAINT constraint_6 CHECK ((("time" >= '2026-01-08 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-01-15 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_6_chunk OWNER TO postgres;

--
-- Name: _hyper_2_8_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: postgres
--

CREATE TABLE _timescaledb_internal._hyper_2_8_chunk (
    CONSTRAINT constraint_8 CHECK ((("time" >= '2026-01-15 00:00:00+00'::timestamp with time zone) AND ("time" < '2026-01-22 00:00:00+00'::timestamp with time zone)))
)
INHERITS (public.transactions);


ALTER TABLE _timescaledb_internal._hyper_2_8_chunk OWNER TO postgres;

--
-- Name: daily_stats; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.daily_stats (
    day date NOT NULL,
    total_blocks integer NOT NULL,
    total_tx integer NOT NULL,
    low_activity_blocks integer NOT NULL,
    avg_tx_per_block numeric(10,2)
);


ALTER TABLE public.daily_stats OWNER TO postgres;

--
-- Name: monitor_state; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.monitor_state (
    id integer DEFAULT 1 NOT NULL,
    last_processed_block bigint NOT NULL,
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.monitor_state OWNER TO postgres;

--
-- Name: relayer_summary_24h; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.relayer_summary_24h (
    from_address text NOT NULL,
    total_tx bigint,
    blocks_participated bigint,
    last_activity timestamp with time zone
);


ALTER TABLE public.relayer_summary_24h OWNER TO postgres;

--
-- Name: relayer_summary_30d; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.relayer_summary_30d (
    from_address text NOT NULL,
    total_tx bigint,
    blocks_participated bigint,
    last_activity timestamp with time zone
);


ALTER TABLE public.relayer_summary_30d OWNER TO postgres;

--
-- Name: relayer_summary_7d; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.relayer_summary_7d (
    from_address text NOT NULL,
    total_tx bigint,
    blocks_participated bigint,
    last_activity timestamp with time zone
);


ALTER TABLE public.relayer_summary_7d OWNER TO postgres;

--
-- Name: _hyper_2_10_chunk 10_10_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_10_chunk
    ADD CONSTRAINT "10_10_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_11_chunk 11_11_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_11_chunk
    ADD CONSTRAINT "11_11_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_12_chunk 12_12_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_12_chunk
    ADD CONSTRAINT "12_12_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_13_chunk 13_13_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_13_chunk
    ADD CONSTRAINT "13_13_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_14_chunk 14_14_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_14_chunk
    ADD CONSTRAINT "14_14_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_15_chunk 15_15_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_15_chunk
    ADD CONSTRAINT "15_15_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_16_chunk 16_16_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_16_chunk
    ADD CONSTRAINT "16_16_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_17_chunk 17_17_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_17_chunk
    ADD CONSTRAINT "17_17_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_18_chunk 18_18_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_18_chunk
    ADD CONSTRAINT "18_18_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_19_chunk 19_19_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_19_chunk
    ADD CONSTRAINT "19_19_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_1_1_chunk 1_1_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_1_chunk
    ADD CONSTRAINT "1_1_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_20_chunk 20_20_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_20_chunk
    ADD CONSTRAINT "20_20_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_21_chunk 21_21_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_21_chunk
    ADD CONSTRAINT "21_21_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_22_chunk 22_22_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_22_chunk
    ADD CONSTRAINT "22_22_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_23_chunk 23_23_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_23_chunk
    ADD CONSTRAINT "23_23_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_24_chunk 24_24_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_24_chunk
    ADD CONSTRAINT "24_24_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_25_chunk 25_25_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_25_chunk
    ADD CONSTRAINT "25_25_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_26_chunk 26_26_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_26_chunk
    ADD CONSTRAINT "26_26_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_27_chunk 27_27_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_27_chunk
    ADD CONSTRAINT "27_27_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_28_chunk 28_28_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_28_chunk
    ADD CONSTRAINT "28_28_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_29_chunk 29_29_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_29_chunk
    ADD CONSTRAINT "29_29_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_2_chunk 2_2_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_2_chunk
    ADD CONSTRAINT "2_2_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_2_30_chunk 30_30_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_30_chunk
    ADD CONSTRAINT "30_30_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_31_chunk 31_31_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_31_chunk
    ADD CONSTRAINT "31_31_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_32_chunk 32_32_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_32_chunk
    ADD CONSTRAINT "32_32_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_33_chunk 33_33_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_33_chunk
    ADD CONSTRAINT "33_33_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_34_chunk 34_34_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_34_chunk
    ADD CONSTRAINT "34_34_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_35_chunk 35_35_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_35_chunk
    ADD CONSTRAINT "35_35_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_36_chunk 36_36_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_36_chunk
    ADD CONSTRAINT "36_36_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_37_chunk 37_37_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_37_chunk
    ADD CONSTRAINT "37_37_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_38_chunk 38_38_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_38_chunk
    ADD CONSTRAINT "38_38_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_39_chunk 39_39_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_39_chunk
    ADD CONSTRAINT "39_39_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_1_3_chunk 3_3_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_3_chunk
    ADD CONSTRAINT "3_3_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_40_chunk 40_40_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_40_chunk
    ADD CONSTRAINT "40_40_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_41_chunk 41_41_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_41_chunk
    ADD CONSTRAINT "41_41_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_42_chunk 42_42_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_42_chunk
    ADD CONSTRAINT "42_42_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_43_chunk 43_43_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_43_chunk
    ADD CONSTRAINT "43_43_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_44_chunk 44_44_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_44_chunk
    ADD CONSTRAINT "44_44_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_2_4_chunk 4_4_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_4_chunk
    ADD CONSTRAINT "4_4_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_5_chunk 5_5_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_5_chunk
    ADD CONSTRAINT "5_5_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_6_chunk 6_6_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_6_chunk
    ADD CONSTRAINT "6_6_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_7_chunk 7_7_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_7_chunk
    ADD CONSTRAINT "7_7_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: _hyper_2_8_chunk 8_8_transactions_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_2_8_chunk
    ADD CONSTRAINT "8_8_transactions_pkey" PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_9_chunk 9_9_blocks_pkey; Type: CONSTRAINT; Schema: _timescaledb_internal; Owner: postgres
--

ALTER TABLE ONLY _timescaledb_internal._hyper_1_9_chunk
    ADD CONSTRAINT "9_9_blocks_pkey" PRIMARY KEY ("time", block_number);


--
-- Name: blocks blocks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.blocks
    ADD CONSTRAINT blocks_pkey PRIMARY KEY ("time", block_number);


--
-- Name: daily_stats daily_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_stats
    ADD CONSTRAINT daily_stats_pkey PRIMARY KEY (day);


--
-- Name: monitor_state monitor_state_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.monitor_state
    ADD CONSTRAINT monitor_state_pkey PRIMARY KEY (id);


--
-- Name: relayer_summary_24h relayer_summary_24h_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.relayer_summary_24h
    ADD CONSTRAINT relayer_summary_24h_pkey PRIMARY KEY (from_address);


--
-- Name: relayer_summary_30d relayer_summary_30d_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.relayer_summary_30d
    ADD CONSTRAINT relayer_summary_30d_pkey PRIMARY KEY (from_address);


--
-- Name: relayer_summary_7d relayer_summary_7d_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.relayer_summary_7d
    ADD CONSTRAINT relayer_summary_7d_pkey PRIMARY KEY (from_address);


--
-- Name: transactions transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.transactions
    ADD CONSTRAINT transactions_pkey PRIMARY KEY ("time", tx_hash);


--
-- Name: _hyper_1_11_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_11_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_11_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_11_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_11_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_11_chunk USING btree (block_number);


--
-- Name: _hyper_1_13_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_13_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_13_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_13_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_13_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_13_chunk USING btree (block_number);


--
-- Name: _hyper_1_15_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_15_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_15_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_15_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_15_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_15_chunk USING btree (block_number);


--
-- Name: _hyper_1_17_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_17_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_17_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_17_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_17_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_17_chunk USING btree (block_number);


--
-- Name: _hyper_1_19_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_19_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_19_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_19_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_19_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_19_chunk USING btree (block_number);


--
-- Name: _hyper_1_1_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_1_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_1_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_1_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_1_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_1_chunk USING btree (block_number);


--
-- Name: _hyper_1_21_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_21_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_21_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_21_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_21_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_21_chunk USING btree (block_number);


--
-- Name: _hyper_1_23_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_23_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_23_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_23_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_23_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_23_chunk USING btree (block_number);


--
-- Name: _hyper_1_25_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_25_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_25_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_25_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_25_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_25_chunk USING btree (block_number);


--
-- Name: _hyper_1_27_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_27_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_27_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_27_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_27_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_27_chunk USING btree (block_number);


--
-- Name: _hyper_1_29_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_29_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_29_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_29_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_29_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_29_chunk USING btree (block_number);


--
-- Name: _hyper_1_31_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_31_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_31_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_31_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_31_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_31_chunk USING btree (block_number);


--
-- Name: _hyper_1_33_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_33_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_33_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_33_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_33_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_33_chunk USING btree (block_number);


--
-- Name: _hyper_1_35_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_35_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_35_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_35_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_35_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_35_chunk USING btree (block_number);


--
-- Name: _hyper_1_37_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_37_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_37_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_37_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_37_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_37_chunk USING btree (block_number);


--
-- Name: _hyper_1_39_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_39_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_39_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_39_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_39_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_39_chunk USING btree (block_number);


--
-- Name: _hyper_1_3_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_3_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_3_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_3_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_3_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_3_chunk USING btree (block_number);


--
-- Name: _hyper_1_41_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_41_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_41_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_41_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_41_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_41_chunk USING btree (block_number);


--
-- Name: _hyper_1_43_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_43_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_43_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_43_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_43_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_43_chunk USING btree (block_number);


--
-- Name: _hyper_1_5_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_5_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_5_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_5_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_5_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_5_chunk USING btree (block_number);


--
-- Name: _hyper_1_7_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_7_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_7_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_7_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_7_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_7_chunk USING btree (block_number);


--
-- Name: _hyper_1_9_chunk_blocks_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_9_chunk_blocks_time_idx ON _timescaledb_internal._hyper_1_9_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_9_chunk_idx_blocks_block; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_1_9_chunk_idx_blocks_block ON _timescaledb_internal._hyper_1_9_chunk USING btree (block_number);


--
-- Name: _hyper_2_10_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_10_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_10_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_10_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_10_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_10_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_10_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_10_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_10_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_10_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_10_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_10_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_12_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_12_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_12_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_12_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_12_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_12_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_12_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_12_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_12_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_12_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_12_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_12_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_14_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_14_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_14_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_14_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_14_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_14_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_14_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_14_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_14_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_14_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_14_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_14_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_16_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_16_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_16_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_16_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_16_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_16_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_16_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_16_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_16_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_16_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_16_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_16_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_18_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_18_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_18_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_18_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_18_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_18_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_18_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_18_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_18_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_18_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_18_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_18_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_20_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_20_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_20_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_20_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_20_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_20_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_20_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_20_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_20_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_20_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_20_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_20_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_22_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_22_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_22_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_22_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_22_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_22_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_22_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_22_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_22_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_22_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_22_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_22_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_24_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_24_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_24_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_24_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_24_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_24_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_24_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_24_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_24_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_24_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_24_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_24_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_26_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_26_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_26_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_26_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_26_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_26_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_26_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_26_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_26_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_26_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_26_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_26_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_28_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_28_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_28_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_28_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_28_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_28_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_28_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_28_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_28_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_28_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_28_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_28_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_2_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_2_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_2_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_2_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_2_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_2_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_2_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_2_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_2_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_2_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_2_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_2_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_30_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_30_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_30_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_30_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_30_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_30_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_30_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_30_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_30_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_30_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_30_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_30_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_32_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_32_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_32_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_32_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_32_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_32_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_32_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_32_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_32_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_32_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_32_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_32_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_34_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_34_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_34_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_34_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_34_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_34_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_34_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_34_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_34_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_34_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_34_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_34_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_36_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_36_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_36_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_36_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_36_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_36_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_36_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_36_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_36_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_36_chunk_idx_tx_time; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_36_chunk_idx_tx_time ON _timescaledb_internal._hyper_2_36_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_38_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_38_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_38_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_38_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_38_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_38_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_38_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_38_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_38_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_38_chunk_idx_tx_time; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_38_chunk_idx_tx_time ON _timescaledb_internal._hyper_2_38_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_40_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_40_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_40_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_40_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_40_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_40_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_40_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_40_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_40_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_40_chunk_idx_tx_time; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_40_chunk_idx_tx_time ON _timescaledb_internal._hyper_2_40_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_42_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_42_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_42_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_42_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_42_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_42_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_42_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_42_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_42_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_42_chunk_idx_tx_time; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_42_chunk_idx_tx_time ON _timescaledb_internal._hyper_2_42_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_44_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_44_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_44_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_44_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_44_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_44_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_44_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_44_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_44_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_44_chunk_idx_tx_time; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_44_chunk_idx_tx_time ON _timescaledb_internal._hyper_2_44_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_4_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_4_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_4_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_4_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_4_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_4_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_4_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_4_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_4_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_4_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_4_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_4_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_6_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_6_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_6_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_6_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_6_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_6_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_6_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_6_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_6_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_6_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_6_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_6_chunk USING btree ("time" DESC);


--
-- Name: _hyper_2_8_chunk_idx_transactions_from_time_tx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_8_chunk_idx_transactions_from_time_tx ON _timescaledb_internal._hyper_2_8_chunk USING btree (from_address, "time" DESC, block_number);


--
-- Name: _hyper_2_8_chunk_idx_transactions_time_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_8_chunk_idx_transactions_time_from ON _timescaledb_internal._hyper_2_8_chunk USING btree ("time", from_address);


--
-- Name: _hyper_2_8_chunk_idx_tx_from; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_8_chunk_idx_tx_from ON _timescaledb_internal._hyper_2_8_chunk USING btree (from_address, "time" DESC);


--
-- Name: _hyper_2_8_chunk_transactions_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: postgres
--

CREATE INDEX _hyper_2_8_chunk_transactions_time_idx ON _timescaledb_internal._hyper_2_8_chunk USING btree ("time" DESC);


--
-- Name: blocks_time_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX blocks_time_idx ON public.blocks USING btree ("time" DESC);


--
-- Name: idx_blocks_block; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_blocks_block ON public.blocks USING btree (block_number);


--
-- Name: idx_blocks_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_blocks_time ON public.blocks USING btree ("time" DESC);


--
-- Name: idx_summary_24h_addr; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_summary_24h_addr ON public.relayer_summary_24h USING btree (from_address);


--
-- Name: idx_summary_24h_tx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_summary_24h_tx ON public.relayer_summary_24h USING btree (total_tx DESC);


--
-- Name: idx_summary_30d_addr; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_summary_30d_addr ON public.relayer_summary_30d USING btree (from_address);


--
-- Name: idx_summary_7d_addr; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_summary_7d_addr ON public.relayer_summary_7d USING btree (from_address);


--
-- Name: idx_summary_7d_tx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_summary_7d_tx ON public.relayer_summary_7d USING btree (total_tx DESC);


--
-- Name: idx_transactions_from_time_tx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_transactions_from_time_tx ON public.transactions USING btree (from_address, "time" DESC, block_number);


--
-- Name: idx_transactions_time_from; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_transactions_time_from ON public.transactions USING btree ("time", from_address);


--
-- Name: idx_tx_from; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_tx_from ON public.transactions USING btree (from_address, "time" DESC);


--
-- Name: idx_tx_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_tx_time ON public.transactions USING btree ("time" DESC);


--
-- Name: transactions_time_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX transactions_time_idx ON public.transactions USING btree ("time" DESC);


--
-- PostgreSQL database dump complete
--

\unrestrict yHhFttPz1TxD8L7Sgo8utVUXxa0nx1vCQqJfmcR8hgL54hsAWWF1UmG1tMaqufa
