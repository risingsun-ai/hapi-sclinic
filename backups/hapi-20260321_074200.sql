--
-- PostgreSQL database dump
--

\restrict FNoupqRddbCRifxwHftVq3lKZXCyyGuZHXCrsGVyopk1KPC3GUtlkXmqKBcSDWS

-- Dumped from database version 13.23
-- Dumped by pg_dump version 13.23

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: hfj_blk_export_colfile; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_blk_export_colfile (
    pid bigint NOT NULL,
    res_id character varying(100) NOT NULL,
    collection_pid bigint NOT NULL
);


ALTER TABLE public.hfj_blk_export_colfile OWNER TO hapi_admin;

--
-- Name: hfj_blk_export_collection; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_blk_export_collection (
    pid bigint NOT NULL,
    type_filter character varying(1000),
    res_type character varying(40) NOT NULL,
    optlock integer NOT NULL,
    job_pid bigint NOT NULL
);


ALTER TABLE public.hfj_blk_export_collection OWNER TO hapi_admin;

--
-- Name: hfj_blk_export_job; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_blk_export_job (
    pid bigint NOT NULL,
    created_time timestamp(6) without time zone NOT NULL,
    exp_time timestamp(6) without time zone,
    job_id character varying(36) NOT NULL,
    request character varying(1024) NOT NULL,
    exp_since timestamp(6) without time zone,
    job_status character varying(10) NOT NULL,
    status_message character varying(500),
    status_time timestamp(6) without time zone NOT NULL,
    optlock integer NOT NULL
);


ALTER TABLE public.hfj_blk_export_job OWNER TO hapi_admin;

--
-- Name: hfj_blk_import_job; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_blk_import_job (
    pid bigint NOT NULL,
    batch_size integer NOT NULL,
    file_count integer NOT NULL,
    job_desc character varying(500),
    job_id character varying(36) NOT NULL,
    row_processing_mode character varying(20) NOT NULL,
    job_status character varying(10) NOT NULL,
    status_message character varying(500),
    status_time timestamp(6) without time zone NOT NULL,
    optlock integer NOT NULL
);


ALTER TABLE public.hfj_blk_import_job OWNER TO hapi_admin;

--
-- Name: hfj_forced_id; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_forced_id (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    forced_id character varying(100) NOT NULL,
    resource_pid bigint NOT NULL,
    resource_type character varying(100) DEFAULT ''::character varying
);


ALTER TABLE public.hfj_forced_id OWNER TO hapi_admin;

--
-- Name: hfj_history_tag; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_history_tag (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    tag_id bigint,
    res_ver_pid bigint NOT NULL,
    res_id bigint NOT NULL,
    res_type character varying(40) NOT NULL,
    res_type_id smallint
);


ALTER TABLE public.hfj_history_tag OWNER TO hapi_admin;

--
-- Name: hfj_idx_cmb_tok_nu; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_idx_cmb_tok_nu (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_complete bigint NOT NULL,
    idx_string character varying(500),
    res_id bigint
);


ALTER TABLE public.hfj_idx_cmb_tok_nu OWNER TO hapi_admin;

--
-- Name: hfj_idx_cmp_string_uniq; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_idx_cmp_string_uniq (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_complete bigint,
    hash_complete_2 bigint,
    idx_string character varying(500) NOT NULL,
    res_id bigint
);


ALTER TABLE public.hfj_idx_cmp_string_uniq OWNER TO hapi_admin;

--
-- Name: hfj_partition; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_partition (
    part_id integer NOT NULL,
    part_desc character varying(200),
    part_name character varying(200) NOT NULL
);


ALTER TABLE public.hfj_partition OWNER TO hapi_admin;

--
-- Name: hfj_res_identifier_pt_uniq; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_res_identifier_pt_uniq (
    ident_system_pid bigint NOT NULL,
    ident_value character varying(500) NOT NULL,
    fhir_id character varying(64) NOT NULL
);


ALTER TABLE public.hfj_res_identifier_pt_uniq OWNER TO hapi_admin;

--
-- Name: hfj_res_link; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_res_link (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    src_path character varying(500) NOT NULL,
    src_resource_id bigint NOT NULL,
    source_resource_type character varying(40) NOT NULL,
    src_res_type_id smallint,
    target_res_partition_date date,
    target_res_partition_id integer,
    target_resource_id bigint,
    target_resource_type character varying(40) NOT NULL,
    target_res_type_id smallint,
    target_resource_url character varying(200),
    target_resource_version bigint,
    sp_updated timestamp(6) without time zone
);


ALTER TABLE public.hfj_res_link OWNER TO hapi_admin;

--
-- Name: hfj_res_param_present; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_res_param_present (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_presence bigint,
    sp_present boolean NOT NULL,
    res_id bigint NOT NULL
);


ALTER TABLE public.hfj_res_param_present OWNER TO hapi_admin;

--
-- Name: hfj_res_reindex_job; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_res_reindex_job (
    pid bigint NOT NULL,
    job_deleted boolean NOT NULL,
    reindex_count integer,
    res_type character varying(100),
    suspended_until timestamp(6) without time zone,
    update_threshold_high timestamp(6) without time zone NOT NULL,
    update_threshold_low timestamp(6) without time zone
);


ALTER TABLE public.hfj_res_reindex_job OWNER TO hapi_admin;

--
-- Name: hfj_res_search_url; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_res_search_url (
    res_search_url character varying(768) NOT NULL,
    partition_id integer NOT NULL,
    created_time timestamp(6) without time zone NOT NULL,
    partition_date date,
    res_id bigint NOT NULL
);


ALTER TABLE public.hfj_res_search_url OWNER TO hapi_admin;

--
-- Name: hfj_res_system; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_res_system (
    pid bigint NOT NULL,
    system_url character varying(500) NOT NULL
);


ALTER TABLE public.hfj_res_system OWNER TO hapi_admin;

--
-- Name: hfj_res_tag; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_res_tag (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    tag_id bigint,
    res_id bigint,
    res_type character varying(40) NOT NULL,
    res_type_id smallint
);


ALTER TABLE public.hfj_res_tag OWNER TO hapi_admin;

--
-- Name: hfj_res_ver_prov; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_res_ver_prov (
    res_ver_pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    request_id character varying(16),
    res_pid bigint NOT NULL,
    source_uri character varying(768)
);


ALTER TABLE public.hfj_res_ver_prov OWNER TO hapi_admin;

--
-- Name: hfj_resource_modified; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_resource_modified (
    res_id character varying(256) NOT NULL,
    resource_type character varying(40) NOT NULL,
    res_ver character varying(8) NOT NULL,
    created_time timestamp(6) without time zone NOT NULL,
    summary_message character varying(4000) NOT NULL
);


ALTER TABLE public.hfj_resource_modified OWNER TO hapi_admin;

--
-- Name: hfj_resource_type; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_resource_type (
    res_type_id smallint NOT NULL,
    res_type character varying(100) NOT NULL
);


ALTER TABLE public.hfj_resource_type OWNER TO hapi_admin;

--
-- Name: hfj_revinfo; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_revinfo (
    rev bigint NOT NULL,
    revtstmp timestamp(6) without time zone
);


ALTER TABLE public.hfj_revinfo OWNER TO hapi_admin;

--
-- Name: hfj_search_include; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_search_include (
    pid bigint NOT NULL,
    search_include character varying(200) NOT NULL,
    inc_recurse boolean NOT NULL,
    revinclude boolean NOT NULL,
    search_pid bigint NOT NULL
);


ALTER TABLE public.hfj_search_include OWNER TO hapi_admin;

--
-- Name: hfj_search_result; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_search_result (
    pid bigint NOT NULL,
    search_order integer NOT NULL,
    resource_partition_id integer,
    resource_pid bigint NOT NULL,
    search_pid bigint NOT NULL
);


ALTER TABLE public.hfj_search_result OWNER TO hapi_admin;

--
-- Name: hfj_spidx_coords; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_coords (
    sp_id bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_identity bigint,
    sp_missing boolean NOT NULL,
    sp_name character varying(100),
    res_id bigint NOT NULL,
    res_type character varying(100),
    sp_updated timestamp(6) without time zone,
    sp_latitude double precision,
    sp_longitude double precision
);


ALTER TABLE public.hfj_spidx_coords OWNER TO hapi_admin;

--
-- Name: hfj_spidx_date; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_date (
    sp_id bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_identity bigint,
    sp_missing boolean NOT NULL,
    sp_name character varying(100),
    res_id bigint NOT NULL,
    res_type character varying(100),
    sp_updated timestamp(6) without time zone,
    sp_value_high timestamp(6) without time zone,
    sp_value_high_date_ordinal integer,
    sp_value_low timestamp(6) without time zone,
    sp_value_low_date_ordinal integer
);


ALTER TABLE public.hfj_spidx_date OWNER TO hapi_admin;

--
-- Name: hfj_spidx_identity; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_identity (
    sp_identity_id integer NOT NULL,
    hash_identity bigint NOT NULL,
    sp_name character varying(256) NOT NULL,
    res_type character varying(100) NOT NULL
);


ALTER TABLE public.hfj_spidx_identity OWNER TO hapi_admin;

--
-- Name: hfj_spidx_number; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_number (
    sp_id bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_identity bigint,
    sp_missing boolean NOT NULL,
    sp_name character varying(100),
    res_id bigint NOT NULL,
    res_type character varying(100),
    sp_updated timestamp(6) without time zone,
    sp_value numeric(19,2)
);


ALTER TABLE public.hfj_spidx_number OWNER TO hapi_admin;

--
-- Name: hfj_spidx_quantity; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_quantity (
    sp_id bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_identity bigint,
    sp_missing boolean NOT NULL,
    sp_name character varying(100),
    res_id bigint NOT NULL,
    res_type character varying(100),
    sp_updated timestamp(6) without time zone,
    hash_identity_and_units bigint,
    hash_identity_sys_units bigint,
    sp_system character varying(200),
    sp_units character varying(200),
    sp_value double precision
);


ALTER TABLE public.hfj_spidx_quantity OWNER TO hapi_admin;

--
-- Name: hfj_spidx_quantity_nrml; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_quantity_nrml (
    sp_id bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_identity bigint,
    sp_missing boolean NOT NULL,
    sp_name character varying(100),
    res_id bigint NOT NULL,
    res_type character varying(100),
    sp_updated timestamp(6) without time zone,
    hash_identity_and_units bigint,
    hash_identity_sys_units bigint,
    sp_system character varying(200),
    sp_units character varying(200),
    sp_value double precision
);


ALTER TABLE public.hfj_spidx_quantity_nrml OWNER TO hapi_admin;

--
-- Name: hfj_spidx_string; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_string (
    sp_id bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_identity bigint,
    sp_missing boolean NOT NULL,
    sp_name character varying(100),
    res_id bigint NOT NULL,
    res_type character varying(100),
    sp_updated timestamp(6) without time zone,
    hash_exact bigint,
    hash_norm_prefix bigint,
    sp_value_exact character varying(768),
    sp_value_normalized character varying(768)
);


ALTER TABLE public.hfj_spidx_string OWNER TO hapi_admin;

--
-- Name: hfj_spidx_token; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_token (
    sp_id bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_identity bigint,
    sp_missing boolean NOT NULL,
    sp_name character varying(100),
    res_id bigint NOT NULL,
    res_type character varying(100),
    sp_updated timestamp(6) without time zone,
    hash_sys bigint,
    hash_sys_and_value bigint,
    hash_value bigint,
    sp_system character varying(200),
    sp_value character varying(200)
);


ALTER TABLE public.hfj_spidx_token OWNER TO hapi_admin;

--
-- Name: hfj_spidx_uri; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_spidx_uri (
    sp_id bigint NOT NULL,
    partition_id integer,
    partition_date date,
    hash_identity bigint,
    sp_missing boolean NOT NULL,
    sp_name character varying(100),
    res_id bigint NOT NULL,
    res_type character varying(100),
    sp_updated timestamp(6) without time zone,
    hash_uri bigint,
    sp_uri character varying(500)
);


ALTER TABLE public.hfj_spidx_uri OWNER TO hapi_admin;

--
-- Name: hfj_subscription_stats; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_subscription_stats (
    pid bigint NOT NULL,
    created_time timestamp(6) without time zone NOT NULL,
    res_id bigint
);


ALTER TABLE public.hfj_subscription_stats OWNER TO hapi_admin;

--
-- Name: hfj_tag_def; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.hfj_tag_def (
    tag_id bigint NOT NULL,
    tag_code character varying(200),
    tag_display character varying(200),
    tag_system character varying(200),
    tag_type integer NOT NULL,
    tag_user_selected boolean,
    tag_version character varying(30)
);


ALTER TABLE public.hfj_tag_def OWNER TO hapi_admin;

--
-- Name: mpi_link; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.mpi_link (
    pid bigint NOT NULL,
    partition_date date,
    partition_id integer,
    created timestamp(6) without time zone NOT NULL,
    eid_match boolean,
    golden_resource_partition_id integer,
    golden_resource_pid bigint NOT NULL,
    new_person boolean,
    link_source integer NOT NULL,
    match_result integer NOT NULL,
    target_type character varying(40),
    person_partition_id integer,
    person_pid bigint NOT NULL,
    rule_count bigint,
    score double precision,
    target_partition_id integer,
    target_pid bigint NOT NULL,
    updated timestamp(6) without time zone NOT NULL,
    vector bigint,
    version character varying(16) NOT NULL
);


ALTER TABLE public.mpi_link OWNER TO hapi_admin;

--
-- Name: npm_package; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.npm_package (
    pid bigint NOT NULL,
    cur_version_id character varying(200),
    package_desc character varying(512),
    package_id character varying(200) NOT NULL,
    updated_time timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.npm_package OWNER TO hapi_admin;

--
-- Name: npm_package_ver; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.npm_package_ver (
    pid bigint NOT NULL,
    pkg_author character varying(512),
    author_upper character varying(512),
    current_version boolean NOT NULL,
    pkg_desc character varying(512),
    desc_upper character varying(512),
    fhir_version character varying(10) NOT NULL,
    fhir_version_id character varying(20) NOT NULL,
    partition_id integer,
    binary_res_id bigint NOT NULL,
    package_id character varying(200) NOT NULL,
    package_size_bytes bigint NOT NULL,
    saved_time timestamp(6) without time zone NOT NULL,
    updated_time timestamp(6) without time zone NOT NULL,
    version_id character varying(200) NOT NULL,
    package_pid bigint NOT NULL
);


ALTER TABLE public.npm_package_ver OWNER TO hapi_admin;

--
-- Name: npm_package_ver_res; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.npm_package_ver_res (
    pid bigint NOT NULL,
    canonical_url character varying(200),
    canonical_version character varying(200),
    file_dir character varying(200),
    fhir_version character varying(10) NOT NULL,
    fhir_version_id character varying(20) NOT NULL,
    file_name character varying(200),
    partition_id integer,
    res_size_bytes bigint NOT NULL,
    binary_res_id bigint NOT NULL,
    res_type character varying(40) NOT NULL,
    updated_time timestamp(6) without time zone NOT NULL,
    packver_pid bigint NOT NULL
);


ALTER TABLE public.npm_package_ver_res OWNER TO hapi_admin;

--
-- Name: seq_blkexcol_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_blkexcol_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_blkexcol_pid OWNER TO hapi_admin;

--
-- Name: seq_blkexcolfile_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_blkexcolfile_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_blkexcolfile_pid OWNER TO hapi_admin;

--
-- Name: seq_blkexjob_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_blkexjob_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_blkexjob_pid OWNER TO hapi_admin;

--
-- Name: seq_blkimjob_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_blkimjob_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_blkimjob_pid OWNER TO hapi_admin;

--
-- Name: seq_blkimjobfile_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_blkimjobfile_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_blkimjobfile_pid OWNER TO hapi_admin;

--
-- Name: seq_cncpt_map_grp_elm_tgt_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_cncpt_map_grp_elm_tgt_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_cncpt_map_grp_elm_tgt_pid OWNER TO hapi_admin;

--
-- Name: seq_codesystem_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_codesystem_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_codesystem_pid OWNER TO hapi_admin;

--
-- Name: seq_codesystemver_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_codesystemver_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_codesystemver_pid OWNER TO hapi_admin;

--
-- Name: seq_concept_desig_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_concept_desig_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_concept_desig_pid OWNER TO hapi_admin;

--
-- Name: seq_concept_map_group_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_concept_map_group_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_concept_map_group_pid OWNER TO hapi_admin;

--
-- Name: seq_concept_map_grp_elm_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_concept_map_grp_elm_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_concept_map_grp_elm_pid OWNER TO hapi_admin;

--
-- Name: seq_concept_map_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_concept_map_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_concept_map_pid OWNER TO hapi_admin;

--
-- Name: seq_concept_pc_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_concept_pc_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_concept_pc_pid OWNER TO hapi_admin;

--
-- Name: seq_concept_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_concept_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_concept_pid OWNER TO hapi_admin;

--
-- Name: seq_concept_prop_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_concept_prop_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_concept_prop_pid OWNER TO hapi_admin;

--
-- Name: seq_empi_link_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_empi_link_id
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_empi_link_id OWNER TO hapi_admin;

--
-- Name: seq_forcedid_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_forcedid_id
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_forcedid_id OWNER TO hapi_admin;

--
-- Name: seq_hfj_revinfo; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_hfj_revinfo
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_hfj_revinfo OWNER TO hapi_admin;

--
-- Name: seq_historytag_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_historytag_id
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_historytag_id OWNER TO hapi_admin;

--
-- Name: seq_idxcmbtoknu_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_idxcmbtoknu_id
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_idxcmbtoknu_id OWNER TO hapi_admin;

--
-- Name: seq_idxcmpstruniq_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_idxcmpstruniq_id
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_idxcmpstruniq_id OWNER TO hapi_admin;

--
-- Name: seq_npm_pack; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_npm_pack
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_npm_pack OWNER TO hapi_admin;

--
-- Name: seq_npm_packver; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_npm_packver
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_npm_packver OWNER TO hapi_admin;

--
-- Name: seq_npm_packverres; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_npm_packverres
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_npm_packverres OWNER TO hapi_admin;

--
-- Name: seq_res_reindex_job; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_res_reindex_job
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_res_reindex_job OWNER TO hapi_admin;

--
-- Name: seq_reslink_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_reslink_id
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_reslink_id OWNER TO hapi_admin;

--
-- Name: seq_resource_history_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_resource_history_id
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_resource_history_id OWNER TO hapi_admin;

--
-- Name: seq_resource_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_resource_id
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_resource_id OWNER TO hapi_admin;

--
-- Name: seq_resource_type; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_resource_type
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_resource_type OWNER TO hapi_admin;

--
-- Name: seq_resparmpresent_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_resparmpresent_id
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_resparmpresent_id OWNER TO hapi_admin;

--
-- Name: seq_restag_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_restag_id
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_restag_id OWNER TO hapi_admin;

--
-- Name: seq_search; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_search
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_search OWNER TO hapi_admin;

--
-- Name: seq_search_inc; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_search_inc
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_search_inc OWNER TO hapi_admin;

--
-- Name: seq_search_res; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_search_res
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_search_res OWNER TO hapi_admin;

--
-- Name: seq_spidx_coords; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_coords
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_coords OWNER TO hapi_admin;

--
-- Name: seq_spidx_date; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_date
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_date OWNER TO hapi_admin;

--
-- Name: seq_spidx_identity; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_identity
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_identity OWNER TO hapi_admin;

--
-- Name: seq_spidx_number; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_number
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_number OWNER TO hapi_admin;

--
-- Name: seq_spidx_quantity; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_quantity
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_quantity OWNER TO hapi_admin;

--
-- Name: seq_spidx_quantity_nrml; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_quantity_nrml
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_quantity_nrml OWNER TO hapi_admin;

--
-- Name: seq_spidx_string; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_string
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_string OWNER TO hapi_admin;

--
-- Name: seq_spidx_token; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_token
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_token OWNER TO hapi_admin;

--
-- Name: seq_spidx_uri; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_spidx_uri
    START WITH 1000
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_spidx_uri OWNER TO hapi_admin;

--
-- Name: seq_subscription_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_subscription_id
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_subscription_id OWNER TO hapi_admin;

--
-- Name: seq_tagdef_id; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_tagdef_id
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_tagdef_id OWNER TO hapi_admin;

--
-- Name: seq_valueset_c_dsgntn_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_valueset_c_dsgntn_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_valueset_c_dsgntn_pid OWNER TO hapi_admin;

--
-- Name: seq_valueset_concept_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_valueset_concept_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_valueset_concept_pid OWNER TO hapi_admin;

--
-- Name: seq_valueset_pid; Type: SEQUENCE; Schema: public; Owner: hapi_admin
--

CREATE SEQUENCE public.seq_valueset_pid
    START WITH 1
    INCREMENT BY 50
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seq_valueset_pid OWNER TO hapi_admin;

--
-- Name: trm_codesystem; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_codesystem (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    code_system_uri character varying(200) NOT NULL,
    current_version_partition_id integer,
    current_version_pid bigint,
    cs_name character varying(200),
    res_id bigint NOT NULL
);


ALTER TABLE public.trm_codesystem OWNER TO hapi_admin;

--
-- Name: trm_codesystem_ver; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_codesystem_ver (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    cs_display character varying(200),
    codesystem_pid bigint,
    cs_version_id character varying(200),
    res_id bigint NOT NULL
);


ALTER TABLE public.trm_codesystem_ver OWNER TO hapi_admin;

--
-- Name: trm_concept_map; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_concept_map (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    res_id bigint NOT NULL,
    source_url character varying(200),
    target_url character varying(200),
    url character varying(200) NOT NULL,
    ver character varying(200)
);


ALTER TABLE public.trm_concept_map OWNER TO hapi_admin;

--
-- Name: trm_concept_map_group; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_concept_map_group (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    concept_map_pid bigint NOT NULL,
    concept_map_url character varying(200),
    source_url character varying(200) NOT NULL,
    source_vs character varying(200),
    source_version character varying(200),
    target_url character varying(200) NOT NULL,
    target_vs character varying(200),
    target_version character varying(200)
);


ALTER TABLE public.trm_concept_map_group OWNER TO hapi_admin;

--
-- Name: trm_concept_map_grp_element; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_concept_map_grp_element (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    source_code character varying(500) NOT NULL,
    concept_map_group_pid bigint NOT NULL,
    concept_map_url character varying(200),
    source_display character varying(500),
    system_url character varying(200),
    system_version character varying(200),
    valueset_url character varying(200)
);


ALTER TABLE public.trm_concept_map_grp_element OWNER TO hapi_admin;

--
-- Name: trm_concept_map_grp_elm_tgt; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_concept_map_grp_elm_tgt (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    target_code character varying(500),
    concept_map_grp_elm_pid bigint NOT NULL,
    concept_map_url character varying(200),
    target_display character varying(500),
    target_equivalence character varying(50),
    system_url character varying(200),
    system_version character varying(200),
    valueset_url character varying(200)
);


ALTER TABLE public.trm_concept_map_grp_elm_tgt OWNER TO hapi_admin;

--
-- Name: trm_concept_pc_link; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_concept_pc_link (
    pid bigint NOT NULL,
    partition_id integer,
    child_pid bigint NOT NULL,
    codesystem_pid bigint NOT NULL,
    parent_pid bigint NOT NULL,
    rel_type integer
);


ALTER TABLE public.trm_concept_pc_link OWNER TO hapi_admin;

--
-- Name: trm_valueset; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_valueset (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    expansion_status character varying(50) NOT NULL,
    expanded_at timestamp(6) without time zone,
    vsname character varying(200),
    res_id bigint NOT NULL,
    total_concept_designations bigint DEFAULT 0 NOT NULL,
    total_concepts bigint DEFAULT 0 NOT NULL,
    url character varying(200) NOT NULL,
    ver character varying(200)
);


ALTER TABLE public.trm_valueset OWNER TO hapi_admin;

--
-- Name: trm_valueset_c_designation; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.trm_valueset_c_designation (
    pid bigint NOT NULL,
    partition_id integer,
    partition_date date,
    valueset_concept_pid bigint NOT NULL,
    lang character varying(500),
    use_code character varying(500),
    use_display character varying(500),
    use_system character varying(500),
    val character varying(2000) NOT NULL,
    valueset_pid bigint NOT NULL
);


ALTER TABLE public.trm_valueset_c_designation OWNER TO hapi_admin;

--
-- Data for Name: hfj_blk_export_colfile; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_blk_export_colfile (pid, res_id, collection_pid) FROM stdin;
\.


--
-- Data for Name: hfj_blk_export_collection; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_blk_export_collection (pid, type_filter, res_type, optlock, job_pid) FROM stdin;
\.


--
-- Data for Name: hfj_blk_export_job; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_blk_export_job (pid, created_time, exp_time, job_id, request, exp_since, job_status, status_message, status_time, optlock) FROM stdin;
\.


--
-- Data for Name: hfj_blk_import_job; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_blk_import_job (pid, batch_size, file_count, job_desc, job_id, row_processing_mode, job_status, status_message, status_time, optlock) FROM stdin;
\.


--
-- Data for Name: hfj_forced_id; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_forced_id (pid, partition_id, partition_date, forced_id, resource_pid, resource_type) FROM stdin;
\.


--
-- Data for Name: hfj_history_tag; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_history_tag (pid, partition_id, partition_date, tag_id, res_ver_pid, res_id, res_type, res_type_id) FROM stdin;
\.


--
-- Data for Name: hfj_idx_cmb_tok_nu; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_idx_cmb_tok_nu (pid, partition_id, partition_date, hash_complete, idx_string, res_id) FROM stdin;
\.


--
-- Data for Name: hfj_idx_cmp_string_uniq; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_idx_cmp_string_uniq (pid, partition_id, partition_date, hash_complete, hash_complete_2, idx_string, res_id) FROM stdin;
\.


--
-- Data for Name: hfj_partition; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_partition (part_id, part_desc, part_name) FROM stdin;
\.


--
-- Data for Name: hfj_res_identifier_pt_uniq; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_res_identifier_pt_uniq (ident_system_pid, ident_value, fhir_id) FROM stdin;
\.


--
-- Data for Name: hfj_res_link; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_res_link (pid, partition_id, partition_date, src_path, src_resource_id, source_resource_type, src_res_type_id, target_res_partition_date, target_res_partition_id, target_resource_id, target_resource_type, target_res_type_id, target_resource_url, target_resource_version, sp_updated) FROM stdin;
\.


--
-- Data for Name: hfj_res_param_present; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_res_param_present (pid, partition_id, partition_date, hash_presence, sp_present, res_id) FROM stdin;
\.


--
-- Data for Name: hfj_res_reindex_job; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_res_reindex_job (pid, job_deleted, reindex_count, res_type, suspended_until, update_threshold_high, update_threshold_low) FROM stdin;
\.


--
-- Data for Name: hfj_res_search_url; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_res_search_url (res_search_url, partition_id, created_time, partition_date, res_id) FROM stdin;
\.


--
-- Data for Name: hfj_res_system; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_res_system (pid, system_url) FROM stdin;
\.


--
-- Data for Name: hfj_res_tag; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_res_tag (pid, partition_id, partition_date, tag_id, res_id, res_type, res_type_id) FROM stdin;
\.


--
-- Data for Name: hfj_res_ver_prov; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_res_ver_prov (res_ver_pid, partition_id, partition_date, request_id, res_pid, source_uri) FROM stdin;
\.


--
-- Data for Name: hfj_resource_modified; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_resource_modified (res_id, resource_type, res_ver, created_time, summary_message) FROM stdin;
\.


--
-- Data for Name: hfj_resource_type; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_resource_type (res_type_id, res_type) FROM stdin;
\.


--
-- Data for Name: hfj_revinfo; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_revinfo (rev, revtstmp) FROM stdin;
\.


--
-- Data for Name: hfj_search_include; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_search_include (pid, search_include, inc_recurse, revinclude, search_pid) FROM stdin;
\.


--
-- Data for Name: hfj_search_result; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_search_result (pid, search_order, resource_partition_id, resource_pid, search_pid) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_coords; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_coords (sp_id, partition_id, partition_date, hash_identity, sp_missing, sp_name, res_id, res_type, sp_updated, sp_latitude, sp_longitude) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_date; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_date (sp_id, partition_id, partition_date, hash_identity, sp_missing, sp_name, res_id, res_type, sp_updated, sp_value_high, sp_value_high_date_ordinal, sp_value_low, sp_value_low_date_ordinal) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_identity; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_identity (sp_identity_id, hash_identity, sp_name, res_type) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_number; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_number (sp_id, partition_id, partition_date, hash_identity, sp_missing, sp_name, res_id, res_type, sp_updated, sp_value) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_quantity; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_quantity (sp_id, partition_id, partition_date, hash_identity, sp_missing, sp_name, res_id, res_type, sp_updated, hash_identity_and_units, hash_identity_sys_units, sp_system, sp_units, sp_value) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_quantity_nrml; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_quantity_nrml (sp_id, partition_id, partition_date, hash_identity, sp_missing, sp_name, res_id, res_type, sp_updated, hash_identity_and_units, hash_identity_sys_units, sp_system, sp_units, sp_value) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_string; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_string (sp_id, partition_id, partition_date, hash_identity, sp_missing, sp_name, res_id, res_type, sp_updated, hash_exact, hash_norm_prefix, sp_value_exact, sp_value_normalized) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_token; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_token (sp_id, partition_id, partition_date, hash_identity, sp_missing, sp_name, res_id, res_type, sp_updated, hash_sys, hash_sys_and_value, hash_value, sp_system, sp_value) FROM stdin;
\.


--
-- Data for Name: hfj_spidx_uri; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_spidx_uri (sp_id, partition_id, partition_date, hash_identity, sp_missing, sp_name, res_id, res_type, sp_updated, hash_uri, sp_uri) FROM stdin;
\.


--
-- Data for Name: hfj_subscription_stats; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_subscription_stats (pid, created_time, res_id) FROM stdin;
\.


--
-- Data for Name: hfj_tag_def; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.hfj_tag_def (tag_id, tag_code, tag_display, tag_system, tag_type, tag_user_selected, tag_version) FROM stdin;
\.


--
-- Data for Name: mpi_link; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.mpi_link (pid, partition_date, partition_id, created, eid_match, golden_resource_partition_id, golden_resource_pid, new_person, link_source, match_result, target_type, person_partition_id, person_pid, rule_count, score, target_partition_id, target_pid, updated, vector, version) FROM stdin;
\.


--
-- Data for Name: npm_package; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.npm_package (pid, cur_version_id, package_desc, package_id, updated_time) FROM stdin;
\.


--
-- Data for Name: npm_package_ver; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.npm_package_ver (pid, pkg_author, author_upper, current_version, pkg_desc, desc_upper, fhir_version, fhir_version_id, partition_id, binary_res_id, package_id, package_size_bytes, saved_time, updated_time, version_id, package_pid) FROM stdin;
\.


--
-- Data for Name: npm_package_ver_res; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.npm_package_ver_res (pid, canonical_url, canonical_version, file_dir, fhir_version, fhir_version_id, file_name, partition_id, res_size_bytes, binary_res_id, res_type, updated_time, packver_pid) FROM stdin;
\.


--
-- Data for Name: trm_codesystem; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_codesystem (pid, partition_id, partition_date, code_system_uri, current_version_partition_id, current_version_pid, cs_name, res_id) FROM stdin;
\.


--
-- Data for Name: trm_codesystem_ver; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_codesystem_ver (pid, partition_id, partition_date, cs_display, codesystem_pid, cs_version_id, res_id) FROM stdin;
\.


--
-- Data for Name: trm_concept_map; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_concept_map (pid, partition_id, partition_date, res_id, source_url, target_url, url, ver) FROM stdin;
\.


--
-- Data for Name: trm_concept_map_group; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_concept_map_group (pid, partition_id, partition_date, concept_map_pid, concept_map_url, source_url, source_vs, source_version, target_url, target_vs, target_version) FROM stdin;
\.


--
-- Data for Name: trm_concept_map_grp_element; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_concept_map_grp_element (pid, partition_id, partition_date, source_code, concept_map_group_pid, concept_map_url, source_display, system_url, system_version, valueset_url) FROM stdin;
\.


--
-- Data for Name: trm_concept_map_grp_elm_tgt; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_concept_map_grp_elm_tgt (pid, partition_id, partition_date, target_code, concept_map_grp_elm_pid, concept_map_url, target_display, target_equivalence, system_url, system_version, valueset_url) FROM stdin;
\.


--
-- Data for Name: trm_concept_pc_link; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_concept_pc_link (pid, partition_id, child_pid, codesystem_pid, parent_pid, rel_type) FROM stdin;
\.


--
-- Data for Name: trm_valueset; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_valueset (pid, partition_id, partition_date, expansion_status, expanded_at, vsname, res_id, total_concept_designations, total_concepts, url, ver) FROM stdin;
\.


--
-- Data for Name: trm_valueset_c_designation; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.trm_valueset_c_designation (pid, partition_id, partition_date, valueset_concept_pid, lang, use_code, use_display, use_system, val, valueset_pid) FROM stdin;
\.


--
-- Name: seq_blkexcol_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_blkexcol_pid', 1, false);


--
-- Name: seq_blkexcolfile_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_blkexcolfile_pid', 1, false);


--
-- Name: seq_blkexjob_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_blkexjob_pid', 1, false);


--
-- Name: seq_blkimjob_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_blkimjob_pid', 1, false);


--
-- Name: seq_blkimjobfile_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_blkimjobfile_pid', 1, false);


--
-- Name: seq_cncpt_map_grp_elm_tgt_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_cncpt_map_grp_elm_tgt_pid', 1, false);


--
-- Name: seq_codesystem_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_codesystem_pid', 1, false);


--
-- Name: seq_codesystemver_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_codesystemver_pid', 1, false);


--
-- Name: seq_concept_desig_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_concept_desig_pid', 1, false);


--
-- Name: seq_concept_map_group_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_concept_map_group_pid', 1, false);


--
-- Name: seq_concept_map_grp_elm_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_concept_map_grp_elm_pid', 1, false);


--
-- Name: seq_concept_map_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_concept_map_pid', 1, false);


--
-- Name: seq_concept_pc_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_concept_pc_pid', 1, false);


--
-- Name: seq_concept_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_concept_pid', 1, false);


--
-- Name: seq_concept_prop_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_concept_prop_pid', 1, false);


--
-- Name: seq_empi_link_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_empi_link_id', 1, false);


--
-- Name: seq_forcedid_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_forcedid_id', 1, false);


--
-- Name: seq_hfj_revinfo; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_hfj_revinfo', 1, false);


--
-- Name: seq_historytag_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_historytag_id', 1000, false);


--
-- Name: seq_idxcmbtoknu_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_idxcmbtoknu_id', 1000, false);


--
-- Name: seq_idxcmpstruniq_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_idxcmpstruniq_id', 1000, false);


--
-- Name: seq_npm_pack; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_npm_pack', 1, false);


--
-- Name: seq_npm_packver; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_npm_packver', 1, false);


--
-- Name: seq_npm_packverres; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_npm_packverres', 1, false);


--
-- Name: seq_res_reindex_job; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_res_reindex_job', 1, false);


--
-- Name: seq_reslink_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_reslink_id', 1000, false);


--
-- Name: seq_resource_history_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_resource_history_id', 1000, false);


--
-- Name: seq_resource_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_resource_id', 1000, false);


--
-- Name: seq_resource_type; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_resource_type', 1, false);


--
-- Name: seq_resparmpresent_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_resparmpresent_id', 1000, false);


--
-- Name: seq_restag_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_restag_id', 1000, false);


--
-- Name: seq_search; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_search', 1, false);


--
-- Name: seq_search_inc; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_search_inc', 1, false);


--
-- Name: seq_search_res; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_search_res', 1, false);


--
-- Name: seq_spidx_coords; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_coords', 1000, false);


--
-- Name: seq_spidx_date; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_date', 1000, false);


--
-- Name: seq_spidx_identity; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_identity', 1, false);


--
-- Name: seq_spidx_number; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_number', 1000, false);


--
-- Name: seq_spidx_quantity; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_quantity', 1000, false);


--
-- Name: seq_spidx_quantity_nrml; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_quantity_nrml', 1000, false);


--
-- Name: seq_spidx_string; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_string', 1000, false);


--
-- Name: seq_spidx_token; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_token', 1000, false);


--
-- Name: seq_spidx_uri; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_spidx_uri', 1000, false);


--
-- Name: seq_subscription_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_subscription_id', 1, false);


--
-- Name: seq_tagdef_id; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_tagdef_id', 1, false);


--
-- Name: seq_valueset_c_dsgntn_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_valueset_c_dsgntn_pid', 1, false);


--
-- Name: seq_valueset_concept_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_valueset_concept_pid', 1, false);


--
-- Name: seq_valueset_pid; Type: SEQUENCE SET; Schema: public; Owner: hapi_admin
--

SELECT pg_catalog.setval('public.seq_valueset_pid', 1, false);


--
-- Name: hfj_blk_export_colfile hfj_blk_export_colfile_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_blk_export_colfile
    ADD CONSTRAINT hfj_blk_export_colfile_pkey PRIMARY KEY (pid);


--
-- Name: hfj_blk_export_collection hfj_blk_export_collection_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_blk_export_collection
    ADD CONSTRAINT hfj_blk_export_collection_pkey PRIMARY KEY (pid);


--
-- Name: hfj_blk_export_job hfj_blk_export_job_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_blk_export_job
    ADD CONSTRAINT hfj_blk_export_job_pkey PRIMARY KEY (pid);


--
-- Name: hfj_blk_import_job hfj_blk_import_job_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_blk_import_job
    ADD CONSTRAINT hfj_blk_import_job_pkey PRIMARY KEY (pid);


--
-- Name: hfj_forced_id hfj_forced_id_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_forced_id
    ADD CONSTRAINT hfj_forced_id_pkey PRIMARY KEY (pid);


--
-- Name: hfj_history_tag hfj_history_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_history_tag
    ADD CONSTRAINT hfj_history_tag_pkey PRIMARY KEY (pid);


--
-- Name: hfj_idx_cmb_tok_nu hfj_idx_cmb_tok_nu_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_idx_cmb_tok_nu
    ADD CONSTRAINT hfj_idx_cmb_tok_nu_pkey PRIMARY KEY (pid);


--
-- Name: hfj_idx_cmp_string_uniq hfj_idx_cmp_string_uniq_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_idx_cmp_string_uniq
    ADD CONSTRAINT hfj_idx_cmp_string_uniq_pkey PRIMARY KEY (pid);


--
-- Name: hfj_partition hfj_partition_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_partition
    ADD CONSTRAINT hfj_partition_pkey PRIMARY KEY (part_id);


--
-- Name: hfj_res_identifier_pt_uniq hfj_res_identifier_pt_uniq_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_identifier_pt_uniq
    ADD CONSTRAINT hfj_res_identifier_pt_uniq_pkey PRIMARY KEY (ident_system_pid, ident_value);


--
-- Name: hfj_res_link hfj_res_link_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_link
    ADD CONSTRAINT hfj_res_link_pkey PRIMARY KEY (pid);


--
-- Name: hfj_res_param_present hfj_res_param_present_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_param_present
    ADD CONSTRAINT hfj_res_param_present_pkey PRIMARY KEY (pid);


--
-- Name: hfj_res_reindex_job hfj_res_reindex_job_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_reindex_job
    ADD CONSTRAINT hfj_res_reindex_job_pkey PRIMARY KEY (pid);


--
-- Name: hfj_res_search_url hfj_res_search_url_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_search_url
    ADD CONSTRAINT hfj_res_search_url_pkey PRIMARY KEY (res_search_url, partition_id);


--
-- Name: hfj_res_system hfj_res_system_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_system
    ADD CONSTRAINT hfj_res_system_pkey PRIMARY KEY (pid);


--
-- Name: hfj_res_tag hfj_res_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_tag
    ADD CONSTRAINT hfj_res_tag_pkey PRIMARY KEY (pid);


--
-- Name: hfj_res_ver_prov hfj_res_ver_prov_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_ver_prov
    ADD CONSTRAINT hfj_res_ver_prov_pkey PRIMARY KEY (res_ver_pid);


--
-- Name: hfj_resource_modified hfj_resource_modified_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_resource_modified
    ADD CONSTRAINT hfj_resource_modified_pkey PRIMARY KEY (res_id, resource_type, res_ver);


--
-- Name: hfj_resource_type hfj_resource_type_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_resource_type
    ADD CONSTRAINT hfj_resource_type_pkey PRIMARY KEY (res_type_id);


--
-- Name: hfj_revinfo hfj_revinfo_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_revinfo
    ADD CONSTRAINT hfj_revinfo_pkey PRIMARY KEY (rev);


--
-- Name: hfj_search_include hfj_search_include_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_search_include
    ADD CONSTRAINT hfj_search_include_pkey PRIMARY KEY (pid);


--
-- Name: hfj_search_result hfj_search_result_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_search_result
    ADD CONSTRAINT hfj_search_result_pkey PRIMARY KEY (pid);


--
-- Name: hfj_spidx_coords hfj_spidx_coords_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_coords
    ADD CONSTRAINT hfj_spidx_coords_pkey PRIMARY KEY (sp_id);


--
-- Name: hfj_spidx_date hfj_spidx_date_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_date
    ADD CONSTRAINT hfj_spidx_date_pkey PRIMARY KEY (sp_id);


--
-- Name: hfj_spidx_identity hfj_spidx_identity_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_identity
    ADD CONSTRAINT hfj_spidx_identity_pkey PRIMARY KEY (sp_identity_id);


--
-- Name: hfj_spidx_number hfj_spidx_number_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_number
    ADD CONSTRAINT hfj_spidx_number_pkey PRIMARY KEY (sp_id);


--
-- Name: hfj_spidx_quantity_nrml hfj_spidx_quantity_nrml_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_quantity_nrml
    ADD CONSTRAINT hfj_spidx_quantity_nrml_pkey PRIMARY KEY (sp_id);


--
-- Name: hfj_spidx_quantity hfj_spidx_quantity_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_quantity
    ADD CONSTRAINT hfj_spidx_quantity_pkey PRIMARY KEY (sp_id);


--
-- Name: hfj_spidx_string hfj_spidx_string_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_string
    ADD CONSTRAINT hfj_spidx_string_pkey PRIMARY KEY (sp_id);


--
-- Name: hfj_spidx_token hfj_spidx_token_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_token
    ADD CONSTRAINT hfj_spidx_token_pkey PRIMARY KEY (sp_id);


--
-- Name: hfj_spidx_uri hfj_spidx_uri_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_uri
    ADD CONSTRAINT hfj_spidx_uri_pkey PRIMARY KEY (sp_id);


--
-- Name: hfj_subscription_stats hfj_subscription_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_subscription_stats
    ADD CONSTRAINT hfj_subscription_stats_pkey PRIMARY KEY (pid);


--
-- Name: hfj_tag_def hfj_tag_def_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_tag_def
    ADD CONSTRAINT hfj_tag_def_pkey PRIMARY KEY (tag_id);


--
-- Name: hfj_blk_export_job idx_blkex_job_id; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_blk_export_job
    ADD CONSTRAINT idx_blkex_job_id UNIQUE (job_id);


--
-- Name: hfj_blk_import_job idx_blkim_job_id; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_blk_import_job
    ADD CONSTRAINT idx_blkim_job_id UNIQUE (job_id);


--
-- Name: trm_codesystem_ver idx_codesystem_and_ver; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_codesystem_ver
    ADD CONSTRAINT idx_codesystem_and_ver UNIQUE (codesystem_pid, cs_version_id);


--
-- Name: trm_concept_map idx_concept_map_url; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_map
    ADD CONSTRAINT idx_concept_map_url UNIQUE (url, ver);


--
-- Name: trm_codesystem idx_cs_codesystem; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_codesystem
    ADD CONSTRAINT idx_cs_codesystem UNIQUE (code_system_uri);


--
-- Name: mpi_link idx_empi_person_tgt; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.mpi_link
    ADD CONSTRAINT idx_empi_person_tgt UNIQUE (person_pid, target_pid);


--
-- Name: hfj_spidx_identity idx_hash_identity; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_spidx_identity
    ADD CONSTRAINT idx_hash_identity UNIQUE (hash_identity);


--
-- Name: hfj_idx_cmp_string_uniq idx_idxcmpstruniq_string; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_idx_cmp_string_uniq
    ADD CONSTRAINT idx_idxcmpstruniq_string UNIQUE (idx_string);


--
-- Name: npm_package idx_pack_id; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.npm_package
    ADD CONSTRAINT idx_pack_id UNIQUE (package_id);


--
-- Name: npm_package_ver idx_packver; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.npm_package_ver
    ADD CONSTRAINT idx_packver UNIQUE (package_id, version_id);


--
-- Name: hfj_partition idx_part_name; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_partition
    ADD CONSTRAINT idx_part_name UNIQUE (part_name);


--
-- Name: hfj_resource_type idx_res_type_name; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_resource_type
    ADD CONSTRAINT idx_res_type_name UNIQUE (res_type);


--
-- Name: hfj_history_tag idx_reshisttag_tagid; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_history_tag
    ADD CONSTRAINT idx_reshisttag_tagid UNIQUE (res_ver_pid, tag_id);


--
-- Name: hfj_res_system idx_resident_sys; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_system
    ADD CONSTRAINT idx_resident_sys UNIQUE (system_url);


--
-- Name: hfj_res_tag idx_restag_tagid; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_res_tag
    ADD CONSTRAINT idx_restag_tagid UNIQUE (res_id, tag_id);


--
-- Name: hfj_search_result idx_searchres_order; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_search_result
    ADD CONSTRAINT idx_searchres_order UNIQUE (search_pid, search_order);


--
-- Name: hfj_subscription_stats idx_subsc_resid; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_subscription_stats
    ADD CONSTRAINT idx_subsc_resid UNIQUE (res_id);


--
-- Name: trm_valueset idx_valueset_url; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_valueset
    ADD CONSTRAINT idx_valueset_url UNIQUE (url, ver);


--
-- Name: mpi_link mpi_link_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.mpi_link
    ADD CONSTRAINT mpi_link_pkey PRIMARY KEY (pid);


--
-- Name: npm_package npm_package_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.npm_package
    ADD CONSTRAINT npm_package_pkey PRIMARY KEY (pid);


--
-- Name: npm_package_ver npm_package_ver_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.npm_package_ver
    ADD CONSTRAINT npm_package_ver_pkey PRIMARY KEY (pid);


--
-- Name: npm_package_ver_res npm_package_ver_res_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.npm_package_ver_res
    ADD CONSTRAINT npm_package_ver_res_pkey PRIMARY KEY (pid);


--
-- Name: trm_codesystem trm_codesystem_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_codesystem
    ADD CONSTRAINT trm_codesystem_pkey PRIMARY KEY (pid);


--
-- Name: trm_codesystem_ver trm_codesystem_ver_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_codesystem_ver
    ADD CONSTRAINT trm_codesystem_ver_pkey PRIMARY KEY (pid);


--
-- Name: trm_concept_map_group trm_concept_map_group_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_map_group
    ADD CONSTRAINT trm_concept_map_group_pkey PRIMARY KEY (pid);


--
-- Name: trm_concept_map_grp_element trm_concept_map_grp_element_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_map_grp_element
    ADD CONSTRAINT trm_concept_map_grp_element_pkey PRIMARY KEY (pid);


--
-- Name: trm_concept_map_grp_elm_tgt trm_concept_map_grp_elm_tgt_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_map_grp_elm_tgt
    ADD CONSTRAINT trm_concept_map_grp_elm_tgt_pkey PRIMARY KEY (pid);


--
-- Name: trm_concept_map trm_concept_map_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_map
    ADD CONSTRAINT trm_concept_map_pkey PRIMARY KEY (pid);


--
-- Name: trm_concept_pc_link trm_concept_pc_link_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_pc_link
    ADD CONSTRAINT trm_concept_pc_link_pkey PRIMARY KEY (pid);


--
-- Name: trm_valueset_c_designation trm_valueset_c_designation_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_valueset_c_designation
    ADD CONSTRAINT trm_valueset_c_designation_pkey PRIMARY KEY (pid);


--
-- Name: trm_valueset trm_valueset_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_valueset
    ADD CONSTRAINT trm_valueset_pkey PRIMARY KEY (pid);


--
-- Name: fk_codesysver_cs_id; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_codesysver_cs_id ON public.trm_codesystem_ver USING btree (codesystem_pid);


--
-- Name: fk_codesysver_res_id; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_codesysver_res_id ON public.trm_codesystem_ver USING btree (res_id);


--
-- Name: fk_empi_link_target; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_empi_link_target ON public.mpi_link USING btree (target_pid);


--
-- Name: fk_npm_packverres_packver; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_npm_packverres_packver ON public.npm_package_ver_res USING btree (packver_pid);


--
-- Name: fk_npm_pkv_pkg; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_npm_pkv_pkg ON public.npm_package_ver USING btree (package_pid);


--
-- Name: fk_npm_pkv_resid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_npm_pkv_resid ON public.npm_package_ver USING btree (binary_res_id);


--
-- Name: fk_npm_pkvr_resid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_npm_pkvr_resid ON public.npm_package_ver_res USING btree (binary_res_id);


--
-- Name: fk_searchinc_search; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_searchinc_search ON public.hfj_search_include USING btree (search_pid);


--
-- Name: fk_tcmgelement_group; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_tcmgelement_group ON public.trm_concept_map_grp_element USING btree (concept_map_group_pid);


--
-- Name: fk_tcmgetarget_element; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_tcmgetarget_element ON public.trm_concept_map_grp_elm_tgt USING btree (concept_map_grp_elm_pid);


--
-- Name: fk_tcmgroup_conceptmap; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_tcmgroup_conceptmap ON public.trm_concept_map_group USING btree (concept_map_pid);


--
-- Name: fk_term_conceptpc_child; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_term_conceptpc_child ON public.trm_concept_pc_link USING btree (child_pid);


--
-- Name: fk_term_conceptpc_cs; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_term_conceptpc_cs ON public.trm_concept_pc_link USING btree (codesystem_pid);


--
-- Name: fk_term_conceptpc_parent; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_term_conceptpc_parent ON public.trm_concept_pc_link USING btree (parent_pid);


--
-- Name: fk_trm_valueset_concept_pid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_trm_valueset_concept_pid ON public.trm_valueset_c_designation USING btree (valueset_concept_pid);


--
-- Name: fk_trm_vscd_vs_pid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_trm_vscd_vs_pid ON public.trm_valueset_c_designation USING btree (valueset_pid);


--
-- Name: fk_trmcodesystem_curver; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_trmcodesystem_curver ON public.trm_codesystem USING btree (current_version_pid);


--
-- Name: fk_trmcodesystem_res; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_trmcodesystem_res ON public.trm_codesystem USING btree (res_id);


--
-- Name: fk_trmconceptmap_res; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_trmconceptmap_res ON public.trm_concept_map USING btree (res_id);


--
-- Name: fk_trmvalueset_res; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX fk_trmvalueset_res ON public.trm_valueset USING btree (res_id);


--
-- Name: idx_blkex_exptime; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_blkex_exptime ON public.hfj_blk_export_job USING btree (exp_time);


--
-- Name: idx_cncpt_map_grp_cd; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_cncpt_map_grp_cd ON public.trm_concept_map_grp_element USING btree (source_code);


--
-- Name: idx_cncpt_mp_grp_elm_tgt_cd; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_cncpt_mp_grp_elm_tgt_cd ON public.trm_concept_map_grp_elm_tgt USING btree (target_code);


--
-- Name: idx_empi_gr_tgt; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_empi_gr_tgt ON public.mpi_link USING btree (golden_resource_pid, target_pid);


--
-- Name: idx_empi_match_tgt_ver; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_empi_match_tgt_ver ON public.mpi_link USING btree (match_result, target_pid, version);


--
-- Name: idx_empi_tgt_mr_ls; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_empi_tgt_mr_ls ON public.mpi_link USING btree (target_type, match_result, link_source);


--
-- Name: idx_empi_tgt_mr_score; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_empi_tgt_mr_score ON public.mpi_link USING btree (target_type, match_result, score);


--
-- Name: idx_idxcmbtoknu_hashc; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_idxcmbtoknu_hashc ON public.hfj_idx_cmb_tok_nu USING btree (hash_complete, res_id, partition_id);


--
-- Name: idx_idxcmbtoknu_res; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_idxcmbtoknu_res ON public.hfj_idx_cmb_tok_nu USING btree (res_id);


--
-- Name: idx_idxcmbtoknu_str; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_idxcmbtoknu_str ON public.hfj_idx_cmb_tok_nu USING btree (idx_string);


--
-- Name: idx_idxcmpstruniq_resource; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_idxcmpstruniq_resource ON public.hfj_idx_cmp_string_uniq USING btree (res_id);


--
-- Name: idx_packverres_url; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_packverres_url ON public.npm_package_ver_res USING btree (canonical_url);


--
-- Name: idx_res_tag_res_tag; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_res_tag_res_tag ON public.hfj_res_tag USING btree (res_id, tag_id, partition_id);


--
-- Name: idx_res_tag_tag_res; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_res_tag_tag_res ON public.hfj_res_tag USING btree (tag_id, res_id, partition_id);


--
-- Name: idx_reshisttag_resid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_reshisttag_resid ON public.hfj_history_tag USING btree (res_id);


--
-- Name: idx_resparmpresent_hashpres; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_resparmpresent_hashpres ON public.hfj_res_param_present USING btree (hash_presence);


--
-- Name: idx_resparmpresent_resid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_resparmpresent_resid ON public.hfj_res_param_present USING btree (res_id);


--
-- Name: idx_ressearchurl_res; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_ressearchurl_res ON public.hfj_res_search_url USING btree (res_id);


--
-- Name: idx_ressearchurl_time; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_ressearchurl_time ON public.hfj_res_search_url USING btree (created_time);


--
-- Name: idx_resverprov_requestid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_resverprov_requestid ON public.hfj_res_ver_prov USING btree (request_id);


--
-- Name: idx_resverprov_res_pid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_resverprov_res_pid ON public.hfj_res_ver_prov USING btree (res_pid);


--
-- Name: idx_resverprov_sourceuri; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_resverprov_sourceuri ON public.hfj_res_ver_prov USING btree (source_uri);


--
-- Name: idx_rl_src; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_rl_src ON public.hfj_res_link USING btree (src_resource_id);


--
-- Name: idx_rl_srcpath_tgturl; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_rl_srcpath_tgturl ON public.hfj_res_link USING btree (src_path, target_resource_url, partition_id, src_resource_id);


--
-- Name: idx_rl_tgt_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_rl_tgt_v2 ON public.hfj_res_link USING btree (target_resource_id, src_path, src_resource_id, target_resource_type, partition_id);


--
-- Name: idx_sp_coords_hash_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_coords_hash_v2 ON public.hfj_spidx_coords USING btree (hash_identity, sp_latitude, sp_longitude, res_id, partition_id);


--
-- Name: idx_sp_coords_resid; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_coords_resid ON public.hfj_spidx_coords USING btree (res_id);


--
-- Name: idx_sp_coords_updated; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_coords_updated ON public.hfj_spidx_coords USING btree (sp_updated);


--
-- Name: idx_sp_date_hash_high_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_date_hash_high_v2 ON public.hfj_spidx_date USING btree (hash_identity, sp_value_high, res_id, partition_id);


--
-- Name: idx_sp_date_hash_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_date_hash_v2 ON public.hfj_spidx_date USING btree (hash_identity, sp_value_low, sp_value_high, res_id, partition_id);


--
-- Name: idx_sp_date_ord_hash_high_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_date_ord_hash_high_v2 ON public.hfj_spidx_date USING btree (hash_identity, sp_value_high_date_ordinal, res_id, partition_id);


--
-- Name: idx_sp_date_ord_hash_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_date_ord_hash_v2 ON public.hfj_spidx_date USING btree (hash_identity, sp_value_low_date_ordinal, sp_value_high_date_ordinal, res_id, partition_id);


--
-- Name: idx_sp_date_resid_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_date_resid_v2 ON public.hfj_spidx_date USING btree (res_id, hash_identity, sp_value_low, sp_value_high, sp_value_low_date_ordinal, sp_value_high_date_ordinal, partition_id);


--
-- Name: idx_sp_number_hash_val_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_number_hash_val_v2 ON public.hfj_spidx_number USING btree (hash_identity, sp_value, res_id, partition_id);


--
-- Name: idx_sp_number_resid_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_number_resid_v2 ON public.hfj_spidx_number USING btree (res_id, hash_identity, sp_value, partition_id);


--
-- Name: idx_sp_qnty_nrml_hash_sysun_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_qnty_nrml_hash_sysun_v2 ON public.hfj_spidx_quantity_nrml USING btree (hash_identity_sys_units, sp_value, res_id, partition_id);


--
-- Name: idx_sp_qnty_nrml_hash_un_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_qnty_nrml_hash_un_v2 ON public.hfj_spidx_quantity_nrml USING btree (hash_identity_and_units, sp_value, res_id, partition_id);


--
-- Name: idx_sp_qnty_nrml_hash_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_qnty_nrml_hash_v2 ON public.hfj_spidx_quantity_nrml USING btree (hash_identity, sp_value, res_id, partition_id);


--
-- Name: idx_sp_qnty_nrml_resid_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_qnty_nrml_resid_v2 ON public.hfj_spidx_quantity_nrml USING btree (res_id, hash_identity, hash_identity_sys_units, hash_identity_and_units, sp_value, partition_id);


--
-- Name: idx_sp_quantity_hash_sysun_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_quantity_hash_sysun_v2 ON public.hfj_spidx_quantity USING btree (hash_identity_sys_units, sp_value, res_id, partition_id);


--
-- Name: idx_sp_quantity_hash_un_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_quantity_hash_un_v2 ON public.hfj_spidx_quantity USING btree (hash_identity_and_units, sp_value, res_id, partition_id);


--
-- Name: idx_sp_quantity_hash_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_quantity_hash_v2 ON public.hfj_spidx_quantity USING btree (hash_identity, sp_value, res_id, partition_id);


--
-- Name: idx_sp_quantity_resid_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_quantity_resid_v2 ON public.hfj_spidx_quantity USING btree (res_id, hash_identity, hash_identity_sys_units, hash_identity_and_units, sp_value, partition_id);


--
-- Name: idx_sp_string_hash_exct_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_string_hash_exct_v2 ON public.hfj_spidx_string USING btree (hash_exact, res_id, partition_id);


--
-- Name: idx_sp_string_hash_ident_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_string_hash_ident_v2 ON public.hfj_spidx_string USING btree (hash_identity, res_id, partition_id);


--
-- Name: idx_sp_string_hash_nrm_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_string_hash_nrm_v2 ON public.hfj_spidx_string USING btree (hash_norm_prefix, sp_value_normalized, res_id, partition_id);


--
-- Name: idx_sp_string_resid_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_string_resid_v2 ON public.hfj_spidx_string USING btree (res_id, hash_norm_prefix, partition_id);


--
-- Name: idx_sp_token_hash_s_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_token_hash_s_v2 ON public.hfj_spidx_token USING btree (hash_sys, res_id, partition_id);


--
-- Name: idx_sp_token_hash_sv_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_token_hash_sv_v2 ON public.hfj_spidx_token USING btree (hash_sys_and_value, res_id, partition_id);


--
-- Name: idx_sp_token_hash_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_token_hash_v2 ON public.hfj_spidx_token USING btree (hash_identity, sp_system, sp_value, res_id, partition_id);


--
-- Name: idx_sp_token_hash_v_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_token_hash_v_v2 ON public.hfj_spidx_token USING btree (hash_value, res_id, partition_id);


--
-- Name: idx_sp_token_resid_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_token_resid_v2 ON public.hfj_spidx_token USING btree (res_id, hash_sys_and_value, hash_value, hash_sys, hash_identity, partition_id);


--
-- Name: idx_sp_uri_coords; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_uri_coords ON public.hfj_spidx_uri USING btree (res_id);


--
-- Name: idx_sp_uri_hash_identity_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_uri_hash_identity_v2 ON public.hfj_spidx_uri USING btree (hash_identity, sp_uri, res_id, partition_id);


--
-- Name: idx_sp_uri_hash_uri_v2; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_sp_uri_hash_uri_v2 ON public.hfj_spidx_uri USING btree (hash_uri, res_id, partition_id);


--
-- Name: idx_tag_def_tp_cd_sys; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_tag_def_tp_cd_sys ON public.hfj_tag_def USING btree (tag_type, tag_code, tag_system, tag_id, tag_version, tag_user_selected);


--
-- Name: hfj_blk_export_collection fk_blkexcol_job; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_blk_export_collection
    ADD CONSTRAINT fk_blkexcol_job FOREIGN KEY (job_pid) REFERENCES public.hfj_blk_export_job(pid);


--
-- Name: hfj_blk_export_colfile fk_blkexcolfile_collect; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.hfj_blk_export_colfile
    ADD CONSTRAINT fk_blkexcolfile_collect FOREIGN KEY (collection_pid) REFERENCES public.hfj_blk_export_collection(pid);


--
-- Name: trm_codesystem_ver fk_codesysver_cs_id; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_codesystem_ver
    ADD CONSTRAINT fk_codesysver_cs_id FOREIGN KEY (codesystem_pid) REFERENCES public.trm_codesystem(pid);


--
-- Name: npm_package_ver_res fk_npm_packverres_packver; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.npm_package_ver_res
    ADD CONSTRAINT fk_npm_packverres_packver FOREIGN KEY (packver_pid) REFERENCES public.npm_package_ver(pid);


--
-- Name: npm_package_ver fk_npm_pkv_pkg; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.npm_package_ver
    ADD CONSTRAINT fk_npm_pkv_pkg FOREIGN KEY (package_pid) REFERENCES public.npm_package(pid);


--
-- Name: trm_concept_map_grp_element fk_tcmgelement_group; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_map_grp_element
    ADD CONSTRAINT fk_tcmgelement_group FOREIGN KEY (concept_map_group_pid) REFERENCES public.trm_concept_map_group(pid);


--
-- Name: trm_concept_map_grp_elm_tgt fk_tcmgetarget_element; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_map_grp_elm_tgt
    ADD CONSTRAINT fk_tcmgetarget_element FOREIGN KEY (concept_map_grp_elm_pid) REFERENCES public.trm_concept_map_grp_element(pid);


--
-- Name: trm_concept_map_group fk_tcmgroup_conceptmap; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_map_group
    ADD CONSTRAINT fk_tcmgroup_conceptmap FOREIGN KEY (concept_map_pid) REFERENCES public.trm_concept_map(pid);


--
-- Name: trm_concept_pc_link fk_term_conceptpc_cs; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_concept_pc_link
    ADD CONSTRAINT fk_term_conceptpc_cs FOREIGN KEY (codesystem_pid) REFERENCES public.trm_codesystem_ver(pid);


--
-- Name: trm_valueset_c_designation fk_trm_vscd_vs_pid; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_valueset_c_designation
    ADD CONSTRAINT fk_trm_vscd_vs_pid FOREIGN KEY (valueset_pid) REFERENCES public.trm_valueset(pid);


--
-- Name: trm_codesystem fk_trmcodesystem_curver; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.trm_codesystem
    ADD CONSTRAINT fk_trmcodesystem_curver FOREIGN KEY (current_version_pid) REFERENCES public.trm_codesystem_ver(pid);


--
-- PostgreSQL database dump complete
--

\unrestrict FNoupqRddbCRifxwHftVq3lKZXCyyGuZHXCrsGVyopk1KPC3GUtlkXmqKBcSDWS

