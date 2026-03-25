--
-- PostgreSQL database dump
--

\restrict UwOiWGkH9S8Dua6zUZB3Xjg6ngxBqqKYyQgqqW4LyoeGcXlit7OwdiietWmXtsT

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
-- Name: admin_event_entity; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.admin_event_entity (
    id character varying(36) NOT NULL,
    admin_event_time bigint,
    realm_id character varying(255),
    operation_type character varying(255),
    auth_realm_id character varying(255),
    auth_client_id character varying(255),
    auth_user_id character varying(255),
    ip_address character varying(255),
    resource_path character varying(2550),
    representation text,
    error character varying(255),
    resource_type character varying(64)
);


ALTER TABLE public.admin_event_entity OWNER TO hapi_admin;

--
-- Name: associated_policy; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.associated_policy (
    policy_id character varying(36) NOT NULL,
    associated_policy_id character varying(36) NOT NULL
);


ALTER TABLE public.associated_policy OWNER TO hapi_admin;

--
-- Name: authentication_execution; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.authentication_execution (
    id character varying(36) NOT NULL,
    alias character varying(255),
    authenticator character varying(36),
    realm_id character varying(36),
    flow_id character varying(36),
    requirement integer,
    priority integer,
    authenticator_flow boolean DEFAULT false NOT NULL,
    auth_flow_id character varying(36),
    auth_config character varying(36)
);


ALTER TABLE public.authentication_execution OWNER TO hapi_admin;

--
-- Name: authentication_flow; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.authentication_flow (
    id character varying(36) NOT NULL,
    alias character varying(255),
    description character varying(255),
    realm_id character varying(36),
    provider_id character varying(36) DEFAULT 'basic-flow'::character varying NOT NULL,
    top_level boolean DEFAULT false NOT NULL,
    built_in boolean DEFAULT false NOT NULL
);


ALTER TABLE public.authentication_flow OWNER TO hapi_admin;

--
-- Name: authenticator_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.authenticator_config (
    id character varying(36) NOT NULL,
    alias character varying(255),
    realm_id character varying(36)
);


ALTER TABLE public.authenticator_config OWNER TO hapi_admin;

--
-- Name: authenticator_config_entry; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.authenticator_config_entry (
    authenticator_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.authenticator_config_entry OWNER TO hapi_admin;

--
-- Name: broker_link; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.broker_link (
    identity_provider character varying(255) NOT NULL,
    storage_provider_id character varying(255),
    realm_id character varying(36) NOT NULL,
    broker_user_id character varying(255),
    broker_username character varying(255),
    token text,
    user_id character varying(255) NOT NULL
);


ALTER TABLE public.broker_link OWNER TO hapi_admin;

--
-- Name: client; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client (
    id character varying(36) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    full_scope_allowed boolean DEFAULT false NOT NULL,
    client_id character varying(255),
    not_before integer,
    public_client boolean DEFAULT false NOT NULL,
    secret character varying(255),
    base_url character varying(255),
    bearer_only boolean DEFAULT false NOT NULL,
    management_url character varying(255),
    surrogate_auth_required boolean DEFAULT false NOT NULL,
    realm_id character varying(36),
    protocol character varying(255),
    node_rereg_timeout integer DEFAULT 0,
    frontchannel_logout boolean DEFAULT false NOT NULL,
    consent_required boolean DEFAULT false NOT NULL,
    name character varying(255),
    service_accounts_enabled boolean DEFAULT false NOT NULL,
    client_authenticator_type character varying(255),
    root_url character varying(255),
    description character varying(255),
    registration_token character varying(255),
    standard_flow_enabled boolean DEFAULT true NOT NULL,
    implicit_flow_enabled boolean DEFAULT false NOT NULL,
    direct_access_grants_enabled boolean DEFAULT false NOT NULL,
    always_display_in_console boolean DEFAULT false NOT NULL
);


ALTER TABLE public.client OWNER TO hapi_admin;

--
-- Name: client_attributes; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_attributes (
    client_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.client_attributes OWNER TO hapi_admin;

--
-- Name: client_auth_flow_bindings; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_auth_flow_bindings (
    client_id character varying(36) NOT NULL,
    flow_id character varying(36),
    binding_name character varying(255) NOT NULL
);


ALTER TABLE public.client_auth_flow_bindings OWNER TO hapi_admin;

--
-- Name: client_initial_access; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_initial_access (
    id character varying(36) NOT NULL,
    realm_id character varying(36) NOT NULL,
    "timestamp" integer,
    expiration integer,
    count integer,
    remaining_count integer
);


ALTER TABLE public.client_initial_access OWNER TO hapi_admin;

--
-- Name: client_node_registrations; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_node_registrations (
    client_id character varying(36) NOT NULL,
    value integer,
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_node_registrations OWNER TO hapi_admin;

--
-- Name: client_scope; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_scope (
    id character varying(36) NOT NULL,
    name character varying(255),
    realm_id character varying(36),
    description character varying(255),
    protocol character varying(255)
);


ALTER TABLE public.client_scope OWNER TO hapi_admin;

--
-- Name: client_scope_attributes; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_scope_attributes (
    scope_id character varying(36) NOT NULL,
    value character varying(2048),
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_scope_attributes OWNER TO hapi_admin;

--
-- Name: client_scope_client; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_scope_client (
    client_id character varying(255) NOT NULL,
    scope_id character varying(255) NOT NULL,
    default_scope boolean DEFAULT false NOT NULL
);


ALTER TABLE public.client_scope_client OWNER TO hapi_admin;

--
-- Name: client_scope_role_mapping; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_scope_role_mapping (
    scope_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.client_scope_role_mapping OWNER TO hapi_admin;

--
-- Name: client_session; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_session (
    id character varying(36) NOT NULL,
    client_id character varying(36),
    redirect_uri character varying(255),
    state character varying(255),
    "timestamp" integer,
    session_id character varying(36),
    auth_method character varying(255),
    realm_id character varying(255),
    auth_user_id character varying(36),
    current_action character varying(36)
);


ALTER TABLE public.client_session OWNER TO hapi_admin;

--
-- Name: client_session_auth_status; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_session_auth_status (
    authenticator character varying(36) NOT NULL,
    status integer,
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_session_auth_status OWNER TO hapi_admin;

--
-- Name: client_session_note; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_session_note (
    name character varying(255) NOT NULL,
    value character varying(255),
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_session_note OWNER TO hapi_admin;

--
-- Name: client_session_prot_mapper; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_session_prot_mapper (
    protocol_mapper_id character varying(36) NOT NULL,
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_session_prot_mapper OWNER TO hapi_admin;

--
-- Name: client_session_role; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_session_role (
    role_id character varying(255) NOT NULL,
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_session_role OWNER TO hapi_admin;

--
-- Name: client_user_session_note; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.client_user_session_note (
    name character varying(255) NOT NULL,
    value character varying(2048),
    client_session character varying(36) NOT NULL
);


ALTER TABLE public.client_user_session_note OWNER TO hapi_admin;

--
-- Name: component; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.component (
    id character varying(36) NOT NULL,
    name character varying(255),
    parent_id character varying(36),
    provider_id character varying(36),
    provider_type character varying(255),
    realm_id character varying(36),
    sub_type character varying(255)
);


ALTER TABLE public.component OWNER TO hapi_admin;

--
-- Name: component_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.component_config (
    id character varying(36) NOT NULL,
    component_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.component_config OWNER TO hapi_admin;

--
-- Name: composite_role; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.composite_role (
    composite character varying(36) NOT NULL,
    child_role character varying(36) NOT NULL
);


ALTER TABLE public.composite_role OWNER TO hapi_admin;

--
-- Name: credential; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.credential (
    id character varying(36) NOT NULL,
    salt bytea,
    type character varying(255),
    user_id character varying(36),
    created_date bigint,
    user_label character varying(255),
    secret_data text,
    credential_data text,
    priority integer
);


ALTER TABLE public.credential OWNER TO hapi_admin;

--
-- Name: databasechangelog; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.databasechangelog (
    id character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    filename character varying(255) NOT NULL,
    dateexecuted timestamp without time zone NOT NULL,
    orderexecuted integer NOT NULL,
    exectype character varying(10) NOT NULL,
    md5sum character varying(35),
    description character varying(255),
    comments character varying(255),
    tag character varying(255),
    liquibase character varying(20),
    contexts character varying(255),
    labels character varying(255),
    deployment_id character varying(10)
);


ALTER TABLE public.databasechangelog OWNER TO hapi_admin;

--
-- Name: databasechangeloglock; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.databasechangeloglock (
    id integer NOT NULL,
    locked boolean NOT NULL,
    lockgranted timestamp without time zone,
    lockedby character varying(255)
);


ALTER TABLE public.databasechangeloglock OWNER TO hapi_admin;

--
-- Name: default_client_scope; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.default_client_scope (
    realm_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL,
    default_scope boolean DEFAULT false NOT NULL
);


ALTER TABLE public.default_client_scope OWNER TO hapi_admin;

--
-- Name: event_entity; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.event_entity (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    details_json character varying(2550),
    error character varying(255),
    ip_address character varying(255),
    realm_id character varying(255),
    session_id character varying(255),
    event_time bigint,
    type character varying(255),
    user_id character varying(255),
    details_json_long_value text
);


ALTER TABLE public.event_entity OWNER TO hapi_admin;

--
-- Name: fed_user_attribute; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.fed_user_attribute (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    value character varying(2024)
);


ALTER TABLE public.fed_user_attribute OWNER TO hapi_admin;

--
-- Name: fed_user_consent; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.fed_user_consent (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    created_date bigint,
    last_updated_date bigint,
    client_storage_provider character varying(36),
    external_client_id character varying(255)
);


ALTER TABLE public.fed_user_consent OWNER TO hapi_admin;

--
-- Name: fed_user_consent_cl_scope; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.fed_user_consent_cl_scope (
    user_consent_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.fed_user_consent_cl_scope OWNER TO hapi_admin;

--
-- Name: fed_user_credential; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.fed_user_credential (
    id character varying(36) NOT NULL,
    salt bytea,
    type character varying(255),
    created_date bigint,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    user_label character varying(255),
    secret_data text,
    credential_data text,
    priority integer
);


ALTER TABLE public.fed_user_credential OWNER TO hapi_admin;

--
-- Name: fed_user_group_membership; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.fed_user_group_membership (
    group_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_group_membership OWNER TO hapi_admin;

--
-- Name: fed_user_required_action; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.fed_user_required_action (
    required_action character varying(255) DEFAULT ' '::character varying NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_required_action OWNER TO hapi_admin;

--
-- Name: fed_user_role_mapping; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.fed_user_role_mapping (
    role_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_role_mapping OWNER TO hapi_admin;

--
-- Name: federated_identity; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.federated_identity (
    identity_provider character varying(255) NOT NULL,
    realm_id character varying(36),
    federated_user_id character varying(255),
    federated_username character varying(255),
    token text,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.federated_identity OWNER TO hapi_admin;

--
-- Name: federated_user; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.federated_user (
    id character varying(255) NOT NULL,
    storage_provider_id character varying(255),
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.federated_user OWNER TO hapi_admin;

--
-- Name: group_attribute; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.group_attribute (
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255),
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.group_attribute OWNER TO hapi_admin;

--
-- Name: group_role_mapping; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.group_role_mapping (
    role_id character varying(36) NOT NULL,
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.group_role_mapping OWNER TO hapi_admin;

--
-- Name: identity_provider; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.identity_provider (
    internal_id character varying(36) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    provider_alias character varying(255),
    provider_id character varying(255),
    store_token boolean DEFAULT false NOT NULL,
    authenticate_by_default boolean DEFAULT false NOT NULL,
    realm_id character varying(36),
    add_token_role boolean DEFAULT true NOT NULL,
    trust_email boolean DEFAULT false NOT NULL,
    first_broker_login_flow_id character varying(36),
    post_broker_login_flow_id character varying(36),
    provider_display_name character varying(255),
    link_only boolean DEFAULT false NOT NULL
);


ALTER TABLE public.identity_provider OWNER TO hapi_admin;

--
-- Name: identity_provider_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.identity_provider_config (
    identity_provider_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.identity_provider_config OWNER TO hapi_admin;

--
-- Name: identity_provider_mapper; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.identity_provider_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    idp_alias character varying(255) NOT NULL,
    idp_mapper_name character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.identity_provider_mapper OWNER TO hapi_admin;

--
-- Name: idp_mapper_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.idp_mapper_config (
    idp_mapper_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.idp_mapper_config OWNER TO hapi_admin;

--
-- Name: keycloak_group; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.keycloak_group (
    id character varying(36) NOT NULL,
    name character varying(255),
    parent_group character varying(36) NOT NULL,
    realm_id character varying(36)
);


ALTER TABLE public.keycloak_group OWNER TO hapi_admin;

--
-- Name: keycloak_role; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.keycloak_role (
    id character varying(36) NOT NULL,
    client_realm_constraint character varying(255),
    client_role boolean DEFAULT false NOT NULL,
    description character varying(255),
    name character varying(255),
    realm_id character varying(255),
    client character varying(36),
    realm character varying(36)
);


ALTER TABLE public.keycloak_role OWNER TO hapi_admin;

--
-- Name: migration_model; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.migration_model (
    id character varying(36) NOT NULL,
    version character varying(36),
    update_time bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.migration_model OWNER TO hapi_admin;

--
-- Name: offline_client_session; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.offline_client_session (
    user_session_id character varying(36) NOT NULL,
    client_id character varying(255) NOT NULL,
    offline_flag character varying(4) NOT NULL,
    "timestamp" integer,
    data text,
    client_storage_provider character varying(36) DEFAULT 'local'::character varying NOT NULL,
    external_client_id character varying(255) DEFAULT 'local'::character varying NOT NULL
);


ALTER TABLE public.offline_client_session OWNER TO hapi_admin;

--
-- Name: offline_user_session; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.offline_user_session (
    user_session_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    created_on integer NOT NULL,
    offline_flag character varying(4) NOT NULL,
    data text,
    last_session_refresh integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.offline_user_session OWNER TO hapi_admin;

--
-- Name: policy_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.policy_config (
    policy_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.policy_config OWNER TO hapi_admin;

--
-- Name: protocol_mapper; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.protocol_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    protocol character varying(255) NOT NULL,
    protocol_mapper_name character varying(255) NOT NULL,
    client_id character varying(36),
    client_scope_id character varying(36)
);


ALTER TABLE public.protocol_mapper OWNER TO hapi_admin;

--
-- Name: protocol_mapper_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.protocol_mapper_config (
    protocol_mapper_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.protocol_mapper_config OWNER TO hapi_admin;

--
-- Name: realm; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm (
    id character varying(36) NOT NULL,
    access_code_lifespan integer,
    user_action_lifespan integer,
    access_token_lifespan integer,
    account_theme character varying(255),
    admin_theme character varying(255),
    email_theme character varying(255),
    enabled boolean DEFAULT false NOT NULL,
    events_enabled boolean DEFAULT false NOT NULL,
    events_expiration bigint,
    login_theme character varying(255),
    name character varying(255),
    not_before integer,
    password_policy character varying(2550),
    registration_allowed boolean DEFAULT false NOT NULL,
    remember_me boolean DEFAULT false NOT NULL,
    reset_password_allowed boolean DEFAULT false NOT NULL,
    social boolean DEFAULT false NOT NULL,
    ssl_required character varying(255),
    sso_idle_timeout integer,
    sso_max_lifespan integer,
    update_profile_on_soc_login boolean DEFAULT false NOT NULL,
    verify_email boolean DEFAULT false NOT NULL,
    master_admin_client character varying(36),
    login_lifespan integer,
    internationalization_enabled boolean DEFAULT false NOT NULL,
    default_locale character varying(255),
    reg_email_as_username boolean DEFAULT false NOT NULL,
    admin_events_enabled boolean DEFAULT false NOT NULL,
    admin_events_details_enabled boolean DEFAULT false NOT NULL,
    edit_username_allowed boolean DEFAULT false NOT NULL,
    otp_policy_counter integer DEFAULT 0,
    otp_policy_window integer DEFAULT 1,
    otp_policy_period integer DEFAULT 30,
    otp_policy_digits integer DEFAULT 6,
    otp_policy_alg character varying(36) DEFAULT 'HmacSHA1'::character varying,
    otp_policy_type character varying(36) DEFAULT 'totp'::character varying,
    browser_flow character varying(36),
    registration_flow character varying(36),
    direct_grant_flow character varying(36),
    reset_credentials_flow character varying(36),
    client_auth_flow character varying(36),
    offline_session_idle_timeout integer DEFAULT 0,
    revoke_refresh_token boolean DEFAULT false NOT NULL,
    access_token_life_implicit integer DEFAULT 0,
    login_with_email_allowed boolean DEFAULT true NOT NULL,
    duplicate_emails_allowed boolean DEFAULT false NOT NULL,
    docker_auth_flow character varying(36),
    refresh_token_max_reuse integer DEFAULT 0,
    allow_user_managed_access boolean DEFAULT false NOT NULL,
    sso_max_lifespan_remember_me integer DEFAULT 0 NOT NULL,
    sso_idle_timeout_remember_me integer DEFAULT 0 NOT NULL,
    default_role character varying(255)
);


ALTER TABLE public.realm OWNER TO hapi_admin;

--
-- Name: realm_attribute; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm_attribute (
    name character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    value text
);


ALTER TABLE public.realm_attribute OWNER TO hapi_admin;

--
-- Name: realm_default_groups; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm_default_groups (
    realm_id character varying(36) NOT NULL,
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_default_groups OWNER TO hapi_admin;

--
-- Name: realm_enabled_event_types; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm_enabled_event_types (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_enabled_event_types OWNER TO hapi_admin;

--
-- Name: realm_events_listeners; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm_events_listeners (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_events_listeners OWNER TO hapi_admin;

--
-- Name: realm_localizations; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm_localizations (
    realm_id character varying(255) NOT NULL,
    locale character varying(255) NOT NULL,
    texts text NOT NULL
);


ALTER TABLE public.realm_localizations OWNER TO hapi_admin;

--
-- Name: realm_required_credential; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm_required_credential (
    type character varying(255) NOT NULL,
    form_label character varying(255),
    input boolean DEFAULT false NOT NULL,
    secret boolean DEFAULT false NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_required_credential OWNER TO hapi_admin;

--
-- Name: realm_smtp_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm_smtp_config (
    realm_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.realm_smtp_config OWNER TO hapi_admin;

--
-- Name: realm_supported_locales; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.realm_supported_locales (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_supported_locales OWNER TO hapi_admin;

--
-- Name: redirect_uris; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.redirect_uris (
    client_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.redirect_uris OWNER TO hapi_admin;

--
-- Name: required_action_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.required_action_config (
    required_action_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.required_action_config OWNER TO hapi_admin;

--
-- Name: required_action_provider; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.required_action_provider (
    id character varying(36) NOT NULL,
    alias character varying(255),
    name character varying(255),
    realm_id character varying(36),
    enabled boolean DEFAULT false NOT NULL,
    default_action boolean DEFAULT false NOT NULL,
    provider_id character varying(255),
    priority integer
);


ALTER TABLE public.required_action_provider OWNER TO hapi_admin;

--
-- Name: resource_attribute; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_attribute (
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255),
    resource_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_attribute OWNER TO hapi_admin;

--
-- Name: resource_policy; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_policy (
    resource_id character varying(36) NOT NULL,
    policy_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_policy OWNER TO hapi_admin;

--
-- Name: resource_scope; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_scope (
    resource_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_scope OWNER TO hapi_admin;

--
-- Name: resource_server; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_server (
    id character varying(36) NOT NULL,
    allow_rs_remote_mgmt boolean DEFAULT false NOT NULL,
    policy_enforce_mode smallint NOT NULL,
    decision_strategy smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.resource_server OWNER TO hapi_admin;

--
-- Name: resource_server_perm_ticket; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_server_perm_ticket (
    id character varying(36) NOT NULL,
    owner character varying(255) NOT NULL,
    requester character varying(255) NOT NULL,
    created_timestamp bigint NOT NULL,
    granted_timestamp bigint,
    resource_id character varying(36) NOT NULL,
    scope_id character varying(36),
    resource_server_id character varying(36) NOT NULL,
    policy_id character varying(36)
);


ALTER TABLE public.resource_server_perm_ticket OWNER TO hapi_admin;

--
-- Name: resource_server_policy; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_server_policy (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    type character varying(255) NOT NULL,
    decision_strategy smallint,
    logic smallint,
    resource_server_id character varying(36) NOT NULL,
    owner character varying(255)
);


ALTER TABLE public.resource_server_policy OWNER TO hapi_admin;

--
-- Name: resource_server_resource; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_server_resource (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(255),
    icon_uri character varying(255),
    owner character varying(255) NOT NULL,
    resource_server_id character varying(36) NOT NULL,
    owner_managed_access boolean DEFAULT false NOT NULL,
    display_name character varying(255)
);


ALTER TABLE public.resource_server_resource OWNER TO hapi_admin;

--
-- Name: resource_server_scope; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_server_scope (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    icon_uri character varying(255),
    resource_server_id character varying(36) NOT NULL,
    display_name character varying(255)
);


ALTER TABLE public.resource_server_scope OWNER TO hapi_admin;

--
-- Name: resource_uris; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.resource_uris (
    resource_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.resource_uris OWNER TO hapi_admin;

--
-- Name: role_attribute; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.role_attribute (
    id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255)
);


ALTER TABLE public.role_attribute OWNER TO hapi_admin;

--
-- Name: scope_mapping; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.scope_mapping (
    client_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.scope_mapping OWNER TO hapi_admin;

--
-- Name: scope_policy; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.scope_policy (
    scope_id character varying(36) NOT NULL,
    policy_id character varying(36) NOT NULL
);


ALTER TABLE public.scope_policy OWNER TO hapi_admin;

--
-- Name: user_attribute; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_attribute (
    name character varying(255) NOT NULL,
    value character varying(255),
    user_id character varying(36) NOT NULL,
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL
);


ALTER TABLE public.user_attribute OWNER TO hapi_admin;

--
-- Name: user_consent; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_consent (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    user_id character varying(36) NOT NULL,
    created_date bigint,
    last_updated_date bigint,
    client_storage_provider character varying(36),
    external_client_id character varying(255)
);


ALTER TABLE public.user_consent OWNER TO hapi_admin;

--
-- Name: user_consent_client_scope; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_consent_client_scope (
    user_consent_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.user_consent_client_scope OWNER TO hapi_admin;

--
-- Name: user_entity; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_entity (
    id character varying(36) NOT NULL,
    email character varying(255),
    email_constraint character varying(255),
    email_verified boolean DEFAULT false NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    federation_link character varying(255),
    first_name character varying(255),
    last_name character varying(255),
    realm_id character varying(255),
    username character varying(255),
    created_timestamp bigint,
    service_account_client_link character varying(255),
    not_before integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.user_entity OWNER TO hapi_admin;

--
-- Name: user_federation_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_federation_config (
    user_federation_provider_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.user_federation_config OWNER TO hapi_admin;

--
-- Name: user_federation_mapper; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_federation_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    federation_provider_id character varying(36) NOT NULL,
    federation_mapper_type character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.user_federation_mapper OWNER TO hapi_admin;

--
-- Name: user_federation_mapper_config; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_federation_mapper_config (
    user_federation_mapper_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.user_federation_mapper_config OWNER TO hapi_admin;

--
-- Name: user_federation_provider; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_federation_provider (
    id character varying(36) NOT NULL,
    changed_sync_period integer,
    display_name character varying(255),
    full_sync_period integer,
    last_sync integer,
    priority integer,
    provider_name character varying(255),
    realm_id character varying(36)
);


ALTER TABLE public.user_federation_provider OWNER TO hapi_admin;

--
-- Name: user_group_membership; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_group_membership (
    group_id character varying(36) NOT NULL,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.user_group_membership OWNER TO hapi_admin;

--
-- Name: user_required_action; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_required_action (
    user_id character varying(36) NOT NULL,
    required_action character varying(255) DEFAULT ' '::character varying NOT NULL
);


ALTER TABLE public.user_required_action OWNER TO hapi_admin;

--
-- Name: user_role_mapping; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_role_mapping (
    role_id character varying(255) NOT NULL,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.user_role_mapping OWNER TO hapi_admin;

--
-- Name: user_session; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_session (
    id character varying(36) NOT NULL,
    auth_method character varying(255),
    ip_address character varying(255),
    last_session_refresh integer,
    login_username character varying(255),
    realm_id character varying(255),
    remember_me boolean DEFAULT false NOT NULL,
    started integer,
    user_id character varying(255),
    user_session_state integer,
    broker_session_id character varying(255),
    broker_user_id character varying(255)
);


ALTER TABLE public.user_session OWNER TO hapi_admin;

--
-- Name: user_session_note; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.user_session_note (
    user_session character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(2048)
);


ALTER TABLE public.user_session_note OWNER TO hapi_admin;

--
-- Name: username_login_failure; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.username_login_failure (
    realm_id character varying(36) NOT NULL,
    username character varying(255) NOT NULL,
    failed_login_not_before integer,
    last_failure bigint,
    last_ip_failure character varying(255),
    num_failures integer
);


ALTER TABLE public.username_login_failure OWNER TO hapi_admin;

--
-- Name: web_origins; Type: TABLE; Schema: public; Owner: hapi_admin
--

CREATE TABLE public.web_origins (
    client_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.web_origins OWNER TO hapi_admin;

--
-- Data for Name: admin_event_entity; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.admin_event_entity (id, admin_event_time, realm_id, operation_type, auth_realm_id, auth_client_id, auth_user_id, ip_address, resource_path, representation, error, resource_type) FROM stdin;
\.


--
-- Data for Name: associated_policy; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.associated_policy (policy_id, associated_policy_id) FROM stdin;
e15369e6-d97f-4a3a-a752-dc515199a30c	a18b8f1e-6e89-4e85-adaa-4be073acdcbe
\.


--
-- Data for Name: authentication_execution; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) FROM stdin;
b15bc9f6-1ac2-4f10-a711-97a78c142c48	\N	auth-cookie	37d4f45c-5459-45ea-ba77-f357d838b481	651241a9-5f13-422d-8482-3a69fc53601d	2	10	f	\N	\N
6ce53c0d-d5e6-4893-954e-9806813118a8	\N	auth-spnego	37d4f45c-5459-45ea-ba77-f357d838b481	651241a9-5f13-422d-8482-3a69fc53601d	3	20	f	\N	\N
7bd01907-2564-461c-8f61-01eff25ecdbc	\N	identity-provider-redirector	37d4f45c-5459-45ea-ba77-f357d838b481	651241a9-5f13-422d-8482-3a69fc53601d	2	25	f	\N	\N
d9ef0774-8927-4188-baf4-adf70c814d2e	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	651241a9-5f13-422d-8482-3a69fc53601d	2	30	t	48de279a-dc55-451d-a5a6-4fafe896b8f4	\N
9b81b7f3-8fe9-45c6-a99e-65a1e93dc8a1	\N	auth-username-password-form	37d4f45c-5459-45ea-ba77-f357d838b481	48de279a-dc55-451d-a5a6-4fafe896b8f4	0	10	f	\N	\N
75387872-87a2-482d-b2e9-66dd6b431ef3	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	48de279a-dc55-451d-a5a6-4fafe896b8f4	1	20	t	a98bbf8c-3769-450b-96d4-a5214c2c47d7	\N
7b92f17c-2e87-4f0b-ab1e-bc17ab34ba8f	\N	conditional-user-configured	37d4f45c-5459-45ea-ba77-f357d838b481	a98bbf8c-3769-450b-96d4-a5214c2c47d7	0	10	f	\N	\N
3b4e30cc-99ac-4ce7-b781-513396247611	\N	auth-otp-form	37d4f45c-5459-45ea-ba77-f357d838b481	a98bbf8c-3769-450b-96d4-a5214c2c47d7	0	20	f	\N	\N
f38b0140-bcc8-434a-b931-266a2044c7d0	\N	direct-grant-validate-username	37d4f45c-5459-45ea-ba77-f357d838b481	164112ad-adcc-4731-b09a-c32a36448d84	0	10	f	\N	\N
ec970fd9-6658-4775-973d-a7633443e0f6	\N	direct-grant-validate-password	37d4f45c-5459-45ea-ba77-f357d838b481	164112ad-adcc-4731-b09a-c32a36448d84	0	20	f	\N	\N
360fda72-2fde-46df-a38b-8e42e3ceb411	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	164112ad-adcc-4731-b09a-c32a36448d84	1	30	t	f9ba623d-5729-42eb-b704-aca999fdef10	\N
b8a35969-c936-483f-a0e5-0139e219f1b4	\N	conditional-user-configured	37d4f45c-5459-45ea-ba77-f357d838b481	f9ba623d-5729-42eb-b704-aca999fdef10	0	10	f	\N	\N
ae246ee5-87b5-4a0c-9c18-463f1d7e34de	\N	direct-grant-validate-otp	37d4f45c-5459-45ea-ba77-f357d838b481	f9ba623d-5729-42eb-b704-aca999fdef10	0	20	f	\N	\N
fad0af7e-7f14-437b-826c-aedd7096a1d0	\N	registration-page-form	37d4f45c-5459-45ea-ba77-f357d838b481	d7920abc-7a3a-4760-b8cc-a1abe36ccca8	0	10	t	fc3e640a-5fdd-4ffa-9fe6-d0e30960bf0d	\N
e15c6089-e5d7-4c6c-ac87-1db7b348d003	\N	registration-user-creation	37d4f45c-5459-45ea-ba77-f357d838b481	fc3e640a-5fdd-4ffa-9fe6-d0e30960bf0d	0	20	f	\N	\N
6b33a190-8255-4297-9e65-5265118fdaea	\N	registration-password-action	37d4f45c-5459-45ea-ba77-f357d838b481	fc3e640a-5fdd-4ffa-9fe6-d0e30960bf0d	0	50	f	\N	\N
bbedcc32-d082-4e61-8f45-591815db842d	\N	registration-recaptcha-action	37d4f45c-5459-45ea-ba77-f357d838b481	fc3e640a-5fdd-4ffa-9fe6-d0e30960bf0d	3	60	f	\N	\N
bc926005-5ffe-4e00-b1b5-4d63057f5518	\N	registration-terms-and-conditions	37d4f45c-5459-45ea-ba77-f357d838b481	fc3e640a-5fdd-4ffa-9fe6-d0e30960bf0d	3	70	f	\N	\N
486aec73-a91d-4c1f-ac9a-3e3dbdffd12c	\N	reset-credentials-choose-user	37d4f45c-5459-45ea-ba77-f357d838b481	cc793f55-73a8-41bc-8f29-91a36970cb0a	0	10	f	\N	\N
bffef7b0-f705-4487-865b-c0b70e4cc8c5	\N	reset-credential-email	37d4f45c-5459-45ea-ba77-f357d838b481	cc793f55-73a8-41bc-8f29-91a36970cb0a	0	20	f	\N	\N
8cc48491-e41a-4fc1-9c9b-4272348c5b04	\N	reset-password	37d4f45c-5459-45ea-ba77-f357d838b481	cc793f55-73a8-41bc-8f29-91a36970cb0a	0	30	f	\N	\N
9ad6187c-e5eb-4217-b278-54bffe45bc0b	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	cc793f55-73a8-41bc-8f29-91a36970cb0a	1	40	t	f5e99ec8-d9e4-4686-b9e5-3392cdbaca4b	\N
03601bb4-f399-4970-83ec-b2149ce635e1	\N	conditional-user-configured	37d4f45c-5459-45ea-ba77-f357d838b481	f5e99ec8-d9e4-4686-b9e5-3392cdbaca4b	0	10	f	\N	\N
2a822246-7031-4881-a018-a654047d0a22	\N	reset-otp	37d4f45c-5459-45ea-ba77-f357d838b481	f5e99ec8-d9e4-4686-b9e5-3392cdbaca4b	0	20	f	\N	\N
a1c199c6-a7fd-4f5a-bbf5-6a6c1718267b	\N	client-secret	37d4f45c-5459-45ea-ba77-f357d838b481	946390b9-8532-4907-b891-75fffff52756	2	10	f	\N	\N
37aa4b60-f2e0-4769-aaab-e34c0496b726	\N	client-jwt	37d4f45c-5459-45ea-ba77-f357d838b481	946390b9-8532-4907-b891-75fffff52756	2	20	f	\N	\N
54012008-1421-4169-8821-b40bcf9f1070	\N	client-secret-jwt	37d4f45c-5459-45ea-ba77-f357d838b481	946390b9-8532-4907-b891-75fffff52756	2	30	f	\N	\N
49a17c3f-8e16-40d6-a314-14c25033f4ea	\N	client-x509	37d4f45c-5459-45ea-ba77-f357d838b481	946390b9-8532-4907-b891-75fffff52756	2	40	f	\N	\N
666bea0d-79d3-4464-b18c-4c7df33bd7f6	\N	idp-review-profile	37d4f45c-5459-45ea-ba77-f357d838b481	ec262d98-4aa9-4dcd-93be-386b691fd867	0	10	f	\N	edcb6aa3-cedc-4a00-a6a5-6cb338bfc687
da2666b2-5ad7-452f-a605-23aa5b8459ab	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	ec262d98-4aa9-4dcd-93be-386b691fd867	0	20	t	cc575bdf-e14e-4a76-ab14-cd3eff3be83f	\N
f018ae24-7a7a-4be9-a1bc-a1589e7e9cd7	\N	idp-create-user-if-unique	37d4f45c-5459-45ea-ba77-f357d838b481	cc575bdf-e14e-4a76-ab14-cd3eff3be83f	2	10	f	\N	823d02ca-9384-4c89-aa67-4f6dc24308ba
0ba31e00-1523-494b-abaa-44671c039d61	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	cc575bdf-e14e-4a76-ab14-cd3eff3be83f	2	20	t	d6ca00e5-c696-4d57-9c12-bf51ae6a827d	\N
d8298de2-cc3a-4cad-b574-b4e709396fb7	\N	idp-confirm-link	37d4f45c-5459-45ea-ba77-f357d838b481	d6ca00e5-c696-4d57-9c12-bf51ae6a827d	0	10	f	\N	\N
897c60a4-9b11-4eab-95a9-718f50981c9a	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	d6ca00e5-c696-4d57-9c12-bf51ae6a827d	0	20	t	5ea937e4-3f88-46fe-8481-edf0c511cf5a	\N
2a58ffd6-6a51-40be-9ace-9f9b5761f66a	\N	idp-email-verification	37d4f45c-5459-45ea-ba77-f357d838b481	5ea937e4-3f88-46fe-8481-edf0c511cf5a	2	10	f	\N	\N
7e4455cc-7d79-4a53-a535-6185b7d028eb	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	5ea937e4-3f88-46fe-8481-edf0c511cf5a	2	20	t	44686b59-51eb-41d6-85f6-3e90263c4720	\N
a933958a-cdf6-416e-9196-95812ef65ebc	\N	idp-username-password-form	37d4f45c-5459-45ea-ba77-f357d838b481	44686b59-51eb-41d6-85f6-3e90263c4720	0	10	f	\N	\N
7eb362bb-b4c4-404e-a734-aaeb63d74f54	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	44686b59-51eb-41d6-85f6-3e90263c4720	1	20	t	7fa110ff-190e-45f5-92e1-310539672a92	\N
4e496d81-3b61-4afa-bdf0-743e1329dbd0	\N	conditional-user-configured	37d4f45c-5459-45ea-ba77-f357d838b481	7fa110ff-190e-45f5-92e1-310539672a92	0	10	f	\N	\N
a5aa09c1-e4cd-4fa2-af63-3cf9dfb09363	\N	auth-otp-form	37d4f45c-5459-45ea-ba77-f357d838b481	7fa110ff-190e-45f5-92e1-310539672a92	0	20	f	\N	\N
bb961e30-cab9-4079-9eff-f7d313fc1fc9	\N	http-basic-authenticator	37d4f45c-5459-45ea-ba77-f357d838b481	eb52d06b-d7ee-4642-b8c9-ae93e5f165e9	0	10	f	\N	\N
cdc8a6e4-623e-408d-80f6-555d7872de22	\N	docker-http-basic-authenticator	37d4f45c-5459-45ea-ba77-f357d838b481	6a743917-8200-4c07-85c1-08b6353a6fb2	0	10	f	\N	\N
2cb13f9f-e9fd-4906-b304-110b62968839	\N	auth-cookie	1ba5f144-55a1-4b23-af4d-e008b25938c4	e0311c5b-2c73-4f42-855f-96e2cb3ef9c4	2	10	f	\N	\N
0e27098b-977c-49c4-9c53-99689c7070c4	\N	auth-spnego	1ba5f144-55a1-4b23-af4d-e008b25938c4	e0311c5b-2c73-4f42-855f-96e2cb3ef9c4	3	20	f	\N	\N
fec23452-61c6-4f42-9c15-5ff99ef9ae9b	\N	identity-provider-redirector	1ba5f144-55a1-4b23-af4d-e008b25938c4	e0311c5b-2c73-4f42-855f-96e2cb3ef9c4	2	25	f	\N	\N
3bdb317b-df6c-43c3-9051-293aee5248b5	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	e0311c5b-2c73-4f42-855f-96e2cb3ef9c4	2	30	t	c1a0318b-cb66-47cc-81fc-c6791831ba94	\N
3fa54c45-8757-49ce-b2a9-b469a2791614	\N	auth-username-password-form	1ba5f144-55a1-4b23-af4d-e008b25938c4	c1a0318b-cb66-47cc-81fc-c6791831ba94	0	10	f	\N	\N
baecf314-40eb-44c3-82b7-26e1cbeed286	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	c1a0318b-cb66-47cc-81fc-c6791831ba94	1	20	t	662e4a09-bc84-4626-b5fb-7ab4d430a32e	\N
367afcc8-722f-4fcb-b2b1-80659343b925	\N	conditional-user-configured	1ba5f144-55a1-4b23-af4d-e008b25938c4	662e4a09-bc84-4626-b5fb-7ab4d430a32e	0	10	f	\N	\N
7f78368f-1d1c-42ff-b203-25575e660600	\N	auth-otp-form	1ba5f144-55a1-4b23-af4d-e008b25938c4	662e4a09-bc84-4626-b5fb-7ab4d430a32e	0	20	f	\N	\N
ab337713-a9a0-4e20-82b3-475b94459d4c	\N	direct-grant-validate-username	1ba5f144-55a1-4b23-af4d-e008b25938c4	3cb2bc69-bf89-4394-9c04-6219313672a9	0	10	f	\N	\N
10245cfd-f939-419c-81fc-900181e3229c	\N	direct-grant-validate-password	1ba5f144-55a1-4b23-af4d-e008b25938c4	3cb2bc69-bf89-4394-9c04-6219313672a9	0	20	f	\N	\N
8dfd1c41-15b8-4937-ba83-d8851a8859f9	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	3cb2bc69-bf89-4394-9c04-6219313672a9	1	30	t	a75f7f51-ae3a-4c94-8d45-9b93db007a86	\N
59c24413-4e48-415c-8017-8761d34b6787	\N	conditional-user-configured	1ba5f144-55a1-4b23-af4d-e008b25938c4	a75f7f51-ae3a-4c94-8d45-9b93db007a86	0	10	f	\N	\N
14b62aff-18ee-4b29-b844-3401ae68c437	\N	direct-grant-validate-otp	1ba5f144-55a1-4b23-af4d-e008b25938c4	a75f7f51-ae3a-4c94-8d45-9b93db007a86	0	20	f	\N	\N
c33d5835-305e-420d-b99a-a70eb95397ed	\N	registration-page-form	1ba5f144-55a1-4b23-af4d-e008b25938c4	beb24493-8851-4130-beab-2304524e322e	0	10	t	2976aa82-7004-41cf-a711-47d1192198e1	\N
545a76b9-d28b-457d-86dc-3a9b13a9a4ab	\N	registration-user-creation	1ba5f144-55a1-4b23-af4d-e008b25938c4	2976aa82-7004-41cf-a711-47d1192198e1	0	20	f	\N	\N
202eb4a4-7185-4850-8a26-38645df6ef76	\N	registration-password-action	1ba5f144-55a1-4b23-af4d-e008b25938c4	2976aa82-7004-41cf-a711-47d1192198e1	0	50	f	\N	\N
55ad0d6b-699b-4d3e-b8db-fb7bbdbc852a	\N	registration-recaptcha-action	1ba5f144-55a1-4b23-af4d-e008b25938c4	2976aa82-7004-41cf-a711-47d1192198e1	3	60	f	\N	\N
3ea76fde-8279-4b6b-9f6a-25227bffd4e3	\N	reset-credentials-choose-user	1ba5f144-55a1-4b23-af4d-e008b25938c4	521decec-f268-4124-8570-d66db46c0a8e	0	10	f	\N	\N
6c46df44-cb53-402c-b7df-ae9e4eafb624	\N	reset-credential-email	1ba5f144-55a1-4b23-af4d-e008b25938c4	521decec-f268-4124-8570-d66db46c0a8e	0	20	f	\N	\N
2b7b0fe3-bd14-4ac0-a8fa-477dc2d1a369	\N	reset-password	1ba5f144-55a1-4b23-af4d-e008b25938c4	521decec-f268-4124-8570-d66db46c0a8e	0	30	f	\N	\N
62bbcc8e-abbf-4b7e-831c-0f30a51ffb2e	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	521decec-f268-4124-8570-d66db46c0a8e	1	40	t	3757e6c9-e934-423b-af95-60f4e5bf45cd	\N
95a2952d-c2c2-4c60-957a-9a47a260cf0b	\N	conditional-user-configured	1ba5f144-55a1-4b23-af4d-e008b25938c4	3757e6c9-e934-423b-af95-60f4e5bf45cd	0	10	f	\N	\N
aee77023-844c-4fa6-884c-450a339601a4	\N	reset-otp	1ba5f144-55a1-4b23-af4d-e008b25938c4	3757e6c9-e934-423b-af95-60f4e5bf45cd	0	20	f	\N	\N
ad3ebe29-3c13-4d8f-aaa1-0ada355ccf73	\N	client-secret	1ba5f144-55a1-4b23-af4d-e008b25938c4	befde0ff-8255-4926-a152-ac58c7ae1f3c	2	10	f	\N	\N
c06a6314-0136-4952-84c2-5d93da5b9a80	\N	client-jwt	1ba5f144-55a1-4b23-af4d-e008b25938c4	befde0ff-8255-4926-a152-ac58c7ae1f3c	2	20	f	\N	\N
f0d80ef3-780a-48db-810e-d752cc6f752b	\N	client-secret-jwt	1ba5f144-55a1-4b23-af4d-e008b25938c4	befde0ff-8255-4926-a152-ac58c7ae1f3c	2	30	f	\N	\N
f750eee7-2236-428d-958a-67b28076661c	\N	client-x509	1ba5f144-55a1-4b23-af4d-e008b25938c4	befde0ff-8255-4926-a152-ac58c7ae1f3c	2	40	f	\N	\N
0d5bec31-76d2-482b-8cf8-ef9add49273a	\N	idp-review-profile	1ba5f144-55a1-4b23-af4d-e008b25938c4	1ff72653-ae84-4000-9f56-c20891b7bd50	0	10	f	\N	f9187262-8a31-460a-95ea-7dc67296eb61
23047f66-aca1-4d67-a4bc-f114929b0aa5	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	1ff72653-ae84-4000-9f56-c20891b7bd50	0	20	t	04757ffb-dfec-4c80-84a0-ba86aa214321	\N
36bd9968-e5bc-42b3-a524-d92dd0d34456	\N	idp-create-user-if-unique	1ba5f144-55a1-4b23-af4d-e008b25938c4	04757ffb-dfec-4c80-84a0-ba86aa214321	2	10	f	\N	2cf7974b-dbfd-4512-8e42-23ba78e6d01d
ee838682-9783-4fb7-9b14-213448d4b57c	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	04757ffb-dfec-4c80-84a0-ba86aa214321	2	20	t	5a02c92b-3162-4a79-b2dc-a34f12053fc3	\N
226f9583-3609-42f5-9e24-ebb89dd16ebe	\N	idp-confirm-link	1ba5f144-55a1-4b23-af4d-e008b25938c4	5a02c92b-3162-4a79-b2dc-a34f12053fc3	0	10	f	\N	\N
28cfe109-b736-4d51-9c23-fbfce76e01ce	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	5a02c92b-3162-4a79-b2dc-a34f12053fc3	0	20	t	fc419edb-75a1-406d-986d-c5044f4217ca	\N
8f3299dd-965d-4511-aa21-78a283ddc516	\N	idp-email-verification	1ba5f144-55a1-4b23-af4d-e008b25938c4	fc419edb-75a1-406d-986d-c5044f4217ca	2	10	f	\N	\N
6892d3de-d0dd-4915-9738-edb9adebcb59	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	fc419edb-75a1-406d-986d-c5044f4217ca	2	20	t	e0d8d52c-3bcc-4324-8a57-306c980fc8a5	\N
bdaf930c-16a5-4487-b8d4-f21bceed62af	\N	idp-username-password-form	1ba5f144-55a1-4b23-af4d-e008b25938c4	e0d8d52c-3bcc-4324-8a57-306c980fc8a5	0	10	f	\N	\N
1c73d173-8cb9-4b3b-a8a4-1a96d781e094	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	e0d8d52c-3bcc-4324-8a57-306c980fc8a5	1	20	t	5edfacc8-e627-4efc-85c8-2825c442be28	\N
fb3fad27-68cd-4c78-ab3c-477b11816432	\N	conditional-user-configured	1ba5f144-55a1-4b23-af4d-e008b25938c4	5edfacc8-e627-4efc-85c8-2825c442be28	0	10	f	\N	\N
1e30875f-c5f4-4150-ae28-0868346c949f	\N	auth-otp-form	1ba5f144-55a1-4b23-af4d-e008b25938c4	5edfacc8-e627-4efc-85c8-2825c442be28	0	20	f	\N	\N
ee5d552f-6ca5-4175-bcb8-315110910347	\N	http-basic-authenticator	1ba5f144-55a1-4b23-af4d-e008b25938c4	a33e9b43-b29d-4ae1-b2af-a124cd75d960	0	10	f	\N	\N
aa65e663-7ddf-410a-9030-c81e7015592a	\N	docker-http-basic-authenticator	1ba5f144-55a1-4b23-af4d-e008b25938c4	0583ede8-1938-46ab-a373-31cad1883a04	0	10	f	\N	\N
\.


--
-- Data for Name: authentication_flow; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) FROM stdin;
651241a9-5f13-422d-8482-3a69fc53601d	browser	browser based authentication	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	t	t
48de279a-dc55-451d-a5a6-4fafe896b8f4	forms	Username, password, otp and other auth forms.	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
a98bbf8c-3769-450b-96d4-a5214c2c47d7	Browser - Conditional OTP	Flow to determine if the OTP is required for the authentication	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
164112ad-adcc-4731-b09a-c32a36448d84	direct grant	OpenID Connect Resource Owner Grant	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	t	t
f9ba623d-5729-42eb-b704-aca999fdef10	Direct Grant - Conditional OTP	Flow to determine if the OTP is required for the authentication	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
d7920abc-7a3a-4760-b8cc-a1abe36ccca8	registration	registration flow	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	t	t
fc3e640a-5fdd-4ffa-9fe6-d0e30960bf0d	registration form	registration form	37d4f45c-5459-45ea-ba77-f357d838b481	form-flow	f	t
cc793f55-73a8-41bc-8f29-91a36970cb0a	reset credentials	Reset credentials for a user if they forgot their password or something	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	t	t
f5e99ec8-d9e4-4686-b9e5-3392cdbaca4b	Reset - Conditional OTP	Flow to determine if the OTP should be reset or not. Set to REQUIRED to force.	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
946390b9-8532-4907-b891-75fffff52756	clients	Base authentication for clients	37d4f45c-5459-45ea-ba77-f357d838b481	client-flow	t	t
ec262d98-4aa9-4dcd-93be-386b691fd867	first broker login	Actions taken after first broker login with identity provider account, which is not yet linked to any Keycloak account	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	t	t
cc575bdf-e14e-4a76-ab14-cd3eff3be83f	User creation or linking	Flow for the existing/non-existing user alternatives	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
d6ca00e5-c696-4d57-9c12-bf51ae6a827d	Handle Existing Account	Handle what to do if there is existing account with same email/username like authenticated identity provider	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
5ea937e4-3f88-46fe-8481-edf0c511cf5a	Account verification options	Method with which to verity the existing account	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
44686b59-51eb-41d6-85f6-3e90263c4720	Verify Existing Account by Re-authentication	Reauthentication of existing account	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
7fa110ff-190e-45f5-92e1-310539672a92	First broker login - Conditional OTP	Flow to determine if the OTP is required for the authentication	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	f	t
eb52d06b-d7ee-4642-b8c9-ae93e5f165e9	saml ecp	SAML ECP Profile Authentication Flow	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	t	t
6a743917-8200-4c07-85c1-08b6353a6fb2	docker auth	Used by Docker clients to authenticate against the IDP	37d4f45c-5459-45ea-ba77-f357d838b481	basic-flow	t	t
e0311c5b-2c73-4f42-855f-96e2cb3ef9c4	browser	browser based authentication	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	t	t
c1a0318b-cb66-47cc-81fc-c6791831ba94	forms	Username, password, otp and other auth forms.	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
662e4a09-bc84-4626-b5fb-7ab4d430a32e	Browser - Conditional OTP	Flow to determine if the OTP is required for the authentication	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
3cb2bc69-bf89-4394-9c04-6219313672a9	direct grant	OpenID Connect Resource Owner Grant	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	t	t
a75f7f51-ae3a-4c94-8d45-9b93db007a86	Direct Grant - Conditional OTP	Flow to determine if the OTP is required for the authentication	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
beb24493-8851-4130-beab-2304524e322e	registration	registration flow	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	t	t
2976aa82-7004-41cf-a711-47d1192198e1	registration form	registration form	1ba5f144-55a1-4b23-af4d-e008b25938c4	form-flow	f	t
521decec-f268-4124-8570-d66db46c0a8e	reset credentials	Reset credentials for a user if they forgot their password or something	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	t	t
3757e6c9-e934-423b-af95-60f4e5bf45cd	Reset - Conditional OTP	Flow to determine if the OTP should be reset or not. Set to REQUIRED to force.	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
befde0ff-8255-4926-a152-ac58c7ae1f3c	clients	Base authentication for clients	1ba5f144-55a1-4b23-af4d-e008b25938c4	client-flow	t	t
1ff72653-ae84-4000-9f56-c20891b7bd50	first broker login	Actions taken after first broker login with identity provider account, which is not yet linked to any Keycloak account	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	t	t
04757ffb-dfec-4c80-84a0-ba86aa214321	User creation or linking	Flow for the existing/non-existing user alternatives	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
5a02c92b-3162-4a79-b2dc-a34f12053fc3	Handle Existing Account	Handle what to do if there is existing account with same email/username like authenticated identity provider	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
fc419edb-75a1-406d-986d-c5044f4217ca	Account verification options	Method with which to verity the existing account	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
e0d8d52c-3bcc-4324-8a57-306c980fc8a5	Verify Existing Account by Re-authentication	Reauthentication of existing account	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
5edfacc8-e627-4efc-85c8-2825c442be28	First broker login - Conditional OTP	Flow to determine if the OTP is required for the authentication	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	f	t
a33e9b43-b29d-4ae1-b2af-a124cd75d960	saml ecp	SAML ECP Profile Authentication Flow	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	t	t
0583ede8-1938-46ab-a373-31cad1883a04	docker auth	Used by Docker clients to authenticate against the IDP	1ba5f144-55a1-4b23-af4d-e008b25938c4	basic-flow	t	t
\.


--
-- Data for Name: authenticator_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.authenticator_config (id, alias, realm_id) FROM stdin;
edcb6aa3-cedc-4a00-a6a5-6cb338bfc687	review profile config	37d4f45c-5459-45ea-ba77-f357d838b481
823d02ca-9384-4c89-aa67-4f6dc24308ba	create unique user config	37d4f45c-5459-45ea-ba77-f357d838b481
f9187262-8a31-460a-95ea-7dc67296eb61	review profile config	1ba5f144-55a1-4b23-af4d-e008b25938c4
2cf7974b-dbfd-4512-8e42-23ba78e6d01d	create unique user config	1ba5f144-55a1-4b23-af4d-e008b25938c4
\.


--
-- Data for Name: authenticator_config_entry; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.authenticator_config_entry (authenticator_id, value, name) FROM stdin;
823d02ca-9384-4c89-aa67-4f6dc24308ba	false	require.password.update.after.registration
edcb6aa3-cedc-4a00-a6a5-6cb338bfc687	missing	update.profile.on.first.login
2cf7974b-dbfd-4512-8e42-23ba78e6d01d	false	require.password.update.after.registration
f9187262-8a31-460a-95ea-7dc67296eb61	missing	update.profile.on.first.login
\.


--
-- Data for Name: broker_link; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.broker_link (identity_provider, storage_provider_id, realm_id, broker_user_id, broker_username, token, user_id) FROM stdin;
\.


--
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) FROM stdin;
fca0042c-613d-4ddb-a11a-07fa0ed71275	t	f	master-realm	0	f	\N	\N	t	\N	f	37d4f45c-5459-45ea-ba77-f357d838b481	\N	0	f	f	master Realm	f	client-secret	\N	\N	\N	t	f	f	f
a5382454-6800-48d0-a433-97addb5a3d57	t	f	account	0	t	\N	/realms/master/account/	f	\N	f	37d4f45c-5459-45ea-ba77-f357d838b481	openid-connect	0	f	f	${client_account}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
2c789934-00e1-43b4-a767-4afc45b6be49	t	f	account-console	0	t	\N	/realms/master/account/	f	\N	f	37d4f45c-5459-45ea-ba77-f357d838b481	openid-connect	0	f	f	${client_account-console}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
006b2f8a-960f-431d-b2a1-463eb086ad7a	t	f	broker	0	f	\N	\N	t	\N	f	37d4f45c-5459-45ea-ba77-f357d838b481	openid-connect	0	f	f	${client_broker}	f	client-secret	\N	\N	\N	t	f	f	f
0516f053-3fcc-4ecb-a941-88c67ab3b072	t	f	security-admin-console	0	t	\N	/admin/master/console/	f	\N	f	37d4f45c-5459-45ea-ba77-f357d838b481	openid-connect	0	f	f	${client_security-admin-console}	f	client-secret	${authAdminUrl}	\N	\N	t	f	f	f
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	t	f	admin-cli	0	t	\N	\N	f	\N	f	37d4f45c-5459-45ea-ba77-f357d838b481	openid-connect	0	f	f	${client_admin-cli}	f	client-secret	\N	\N	\N	f	f	t	f
2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	f	clinic-realm-realm	0	f	\N	\N	t	\N	f	37d4f45c-5459-45ea-ba77-f357d838b481	\N	0	f	f	clinic-realm Realm	f	client-secret	\N	\N	\N	t	f	f	f
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	f	realm-management	0	f	\N	\N	t	\N	f	1ba5f144-55a1-4b23-af4d-e008b25938c4	openid-connect	0	f	f	${client_realm-management}	f	client-secret	\N	\N	\N	t	f	f	f
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	f	account	0	t	\N	/realms/clinic-realm/account/	f	\N	f	1ba5f144-55a1-4b23-af4d-e008b25938c4	openid-connect	0	f	f	${client_account}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
e2e69fc3-913a-4348-972c-5e718ce53aff	t	f	account-console	0	t	\N	/realms/clinic-realm/account/	f	\N	f	1ba5f144-55a1-4b23-af4d-e008b25938c4	openid-connect	0	f	f	${client_account-console}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	t	f	broker	0	f	\N	\N	t	\N	f	1ba5f144-55a1-4b23-af4d-e008b25938c4	openid-connect	0	f	f	${client_broker}	f	client-secret	\N	\N	\N	t	f	f	f
af963c75-4cb1-4faf-bc5f-70a66de8fd95	t	f	security-admin-console	0	t	\N	/admin/clinic-realm/console/	f	\N	f	1ba5f144-55a1-4b23-af4d-e008b25938c4	openid-connect	0	f	f	${client_security-admin-console}	f	client-secret	${authAdminUrl}	\N	\N	t	f	f	f
55d1e0d1-54f5-4c82-a91a-9c64c1067805	t	f	admin-cli	0	t	\N	\N	f	\N	f	1ba5f144-55a1-4b23-af4d-e008b25938c4	openid-connect	0	f	f	${client_admin-cli}	f	client-secret	\N	\N	\N	f	f	t	f
d283ddd5-d949-4a07-a847-718fe309c879	t	t	hapi-fhir-client	0	f	eDLwxhWfUualQ5BJMeCdiLluFHElTyf4		f	https://localhost/	f	1ba5f144-55a1-4b23-af4d-e008b25938c4	openid-connect	-1	t	f	hapi-fhir-client-name	t	client-secret	https://localhost	hapi-fhir-client description	\N	t	f	t	f
\.


--
-- Data for Name: client_attributes; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_attributes (client_id, name, value) FROM stdin;
a5382454-6800-48d0-a433-97addb5a3d57	post.logout.redirect.uris	+
2c789934-00e1-43b4-a767-4afc45b6be49	post.logout.redirect.uris	+
2c789934-00e1-43b4-a767-4afc45b6be49	pkce.code.challenge.method	S256
0516f053-3fcc-4ecb-a941-88c67ab3b072	post.logout.redirect.uris	+
0516f053-3fcc-4ecb-a941-88c67ab3b072	pkce.code.challenge.method	S256
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	post.logout.redirect.uris	+
e2e69fc3-913a-4348-972c-5e718ce53aff	post.logout.redirect.uris	+
e2e69fc3-913a-4348-972c-5e718ce53aff	pkce.code.challenge.method	S256
af963c75-4cb1-4faf-bc5f-70a66de8fd95	post.logout.redirect.uris	+
af963c75-4cb1-4faf-bc5f-70a66de8fd95	pkce.code.challenge.method	S256
d283ddd5-d949-4a07-a847-718fe309c879	client.secret.creation.time	1774027386
d283ddd5-d949-4a07-a847-718fe309c879	oauth2.device.authorization.grant.enabled	false
d283ddd5-d949-4a07-a847-718fe309c879	oidc.ciba.grant.enabled	false
d283ddd5-d949-4a07-a847-718fe309c879	backchannel.logout.session.required	true
d283ddd5-d949-4a07-a847-718fe309c879	backchannel.logout.revoke.offline.tokens	false
d283ddd5-d949-4a07-a847-718fe309c879	display.on.consent.screen	false
\.


--
-- Data for Name: client_auth_flow_bindings; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_auth_flow_bindings (client_id, flow_id, binding_name) FROM stdin;
\.


--
-- Data for Name: client_initial_access; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_initial_access (id, realm_id, "timestamp", expiration, count, remaining_count) FROM stdin;
\.


--
-- Data for Name: client_node_registrations; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_node_registrations (client_id, value, name) FROM stdin;
\.


--
-- Data for Name: client_scope; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_scope (id, name, realm_id, description, protocol) FROM stdin;
5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	offline_access	37d4f45c-5459-45ea-ba77-f357d838b481	OpenID Connect built-in scope: offline_access	openid-connect
4952acf1-ac9c-4123-8df9-ab513dc0164b	role_list	37d4f45c-5459-45ea-ba77-f357d838b481	SAML role list	saml
f880ba2e-8945-4c29-97e6-e5911922f314	profile	37d4f45c-5459-45ea-ba77-f357d838b481	OpenID Connect built-in scope: profile	openid-connect
8a47ad5b-8116-486b-977c-0d612a7815d4	email	37d4f45c-5459-45ea-ba77-f357d838b481	OpenID Connect built-in scope: email	openid-connect
a7b48a70-686e-49a7-ac3f-f99f219ccae1	address	37d4f45c-5459-45ea-ba77-f357d838b481	OpenID Connect built-in scope: address	openid-connect
5cda217f-11e2-4ac1-abb7-541a4b1d5f79	phone	37d4f45c-5459-45ea-ba77-f357d838b481	OpenID Connect built-in scope: phone	openid-connect
dd5695cb-c0a5-4987-81fa-847d2c021445	roles	37d4f45c-5459-45ea-ba77-f357d838b481	OpenID Connect scope for add user roles to the access token	openid-connect
0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	web-origins	37d4f45c-5459-45ea-ba77-f357d838b481	OpenID Connect scope for add allowed web origins to the access token	openid-connect
111f22fc-1c5c-4c51-945e-62a7c15d14b9	microprofile-jwt	37d4f45c-5459-45ea-ba77-f357d838b481	Microprofile - JWT built-in scope	openid-connect
2e80cdca-362b-4155-a2b4-b956fafd7ba4	acr	37d4f45c-5459-45ea-ba77-f357d838b481	OpenID Connect scope for add acr (authentication context class reference) to the token	openid-connect
a65df738-2dca-4a3a-8215-7f62472a7860	offline_access	1ba5f144-55a1-4b23-af4d-e008b25938c4	OpenID Connect built-in scope: offline_access	openid-connect
b92effdf-b3ba-4dc7-867b-b2fa2ecf3dd3	role_list	1ba5f144-55a1-4b23-af4d-e008b25938c4	SAML role list	saml
eb1d8618-0425-49c2-8440-3640929e6055	profile	1ba5f144-55a1-4b23-af4d-e008b25938c4	OpenID Connect built-in scope: profile	openid-connect
3f31ad81-903b-4f90-b901-13725d6c7fba	email	1ba5f144-55a1-4b23-af4d-e008b25938c4	OpenID Connect built-in scope: email	openid-connect
46a4d283-4df3-4b93-91bf-7b604fb4f067	address	1ba5f144-55a1-4b23-af4d-e008b25938c4	OpenID Connect built-in scope: address	openid-connect
bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	phone	1ba5f144-55a1-4b23-af4d-e008b25938c4	OpenID Connect built-in scope: phone	openid-connect
a6d6f071-ad47-4e09-80af-71511f0f9437	roles	1ba5f144-55a1-4b23-af4d-e008b25938c4	OpenID Connect scope for add user roles to the access token	openid-connect
e17d338d-057a-478a-a92d-725096fa1316	web-origins	1ba5f144-55a1-4b23-af4d-e008b25938c4	OpenID Connect scope for add allowed web origins to the access token	openid-connect
3112d570-9214-40db-b6f2-9fb13cfe1019	microprofile-jwt	1ba5f144-55a1-4b23-af4d-e008b25938c4	Microprofile - JWT built-in scope	openid-connect
6dc83670-e528-40ef-8705-cc99f05f6b21	acr	1ba5f144-55a1-4b23-af4d-e008b25938c4	OpenID Connect scope for add acr (authentication context class reference) to the token	openid-connect
\.


--
-- Data for Name: client_scope_attributes; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_scope_attributes (scope_id, value, name) FROM stdin;
5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	true	display.on.consent.screen
5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	${offlineAccessScopeConsentText}	consent.screen.text
4952acf1-ac9c-4123-8df9-ab513dc0164b	true	display.on.consent.screen
4952acf1-ac9c-4123-8df9-ab513dc0164b	${samlRoleListScopeConsentText}	consent.screen.text
f880ba2e-8945-4c29-97e6-e5911922f314	true	display.on.consent.screen
f880ba2e-8945-4c29-97e6-e5911922f314	${profileScopeConsentText}	consent.screen.text
f880ba2e-8945-4c29-97e6-e5911922f314	true	include.in.token.scope
8a47ad5b-8116-486b-977c-0d612a7815d4	true	display.on.consent.screen
8a47ad5b-8116-486b-977c-0d612a7815d4	${emailScopeConsentText}	consent.screen.text
8a47ad5b-8116-486b-977c-0d612a7815d4	true	include.in.token.scope
a7b48a70-686e-49a7-ac3f-f99f219ccae1	true	display.on.consent.screen
a7b48a70-686e-49a7-ac3f-f99f219ccae1	${addressScopeConsentText}	consent.screen.text
a7b48a70-686e-49a7-ac3f-f99f219ccae1	true	include.in.token.scope
5cda217f-11e2-4ac1-abb7-541a4b1d5f79	true	display.on.consent.screen
5cda217f-11e2-4ac1-abb7-541a4b1d5f79	${phoneScopeConsentText}	consent.screen.text
5cda217f-11e2-4ac1-abb7-541a4b1d5f79	true	include.in.token.scope
dd5695cb-c0a5-4987-81fa-847d2c021445	true	display.on.consent.screen
dd5695cb-c0a5-4987-81fa-847d2c021445	${rolesScopeConsentText}	consent.screen.text
dd5695cb-c0a5-4987-81fa-847d2c021445	false	include.in.token.scope
0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	false	display.on.consent.screen
0d6c0dd6-c850-467f-9f7c-3f4fdee09baf		consent.screen.text
0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	false	include.in.token.scope
111f22fc-1c5c-4c51-945e-62a7c15d14b9	false	display.on.consent.screen
111f22fc-1c5c-4c51-945e-62a7c15d14b9	true	include.in.token.scope
2e80cdca-362b-4155-a2b4-b956fafd7ba4	false	display.on.consent.screen
2e80cdca-362b-4155-a2b4-b956fafd7ba4	false	include.in.token.scope
a65df738-2dca-4a3a-8215-7f62472a7860	true	display.on.consent.screen
a65df738-2dca-4a3a-8215-7f62472a7860	${offlineAccessScopeConsentText}	consent.screen.text
b92effdf-b3ba-4dc7-867b-b2fa2ecf3dd3	true	display.on.consent.screen
b92effdf-b3ba-4dc7-867b-b2fa2ecf3dd3	${samlRoleListScopeConsentText}	consent.screen.text
eb1d8618-0425-49c2-8440-3640929e6055	true	display.on.consent.screen
eb1d8618-0425-49c2-8440-3640929e6055	${profileScopeConsentText}	consent.screen.text
eb1d8618-0425-49c2-8440-3640929e6055	true	include.in.token.scope
3f31ad81-903b-4f90-b901-13725d6c7fba	true	display.on.consent.screen
3f31ad81-903b-4f90-b901-13725d6c7fba	${emailScopeConsentText}	consent.screen.text
3f31ad81-903b-4f90-b901-13725d6c7fba	true	include.in.token.scope
46a4d283-4df3-4b93-91bf-7b604fb4f067	true	display.on.consent.screen
46a4d283-4df3-4b93-91bf-7b604fb4f067	${addressScopeConsentText}	consent.screen.text
46a4d283-4df3-4b93-91bf-7b604fb4f067	true	include.in.token.scope
bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	true	display.on.consent.screen
bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	${phoneScopeConsentText}	consent.screen.text
bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	true	include.in.token.scope
a6d6f071-ad47-4e09-80af-71511f0f9437	true	display.on.consent.screen
a6d6f071-ad47-4e09-80af-71511f0f9437	${rolesScopeConsentText}	consent.screen.text
a6d6f071-ad47-4e09-80af-71511f0f9437	false	include.in.token.scope
e17d338d-057a-478a-a92d-725096fa1316	false	display.on.consent.screen
e17d338d-057a-478a-a92d-725096fa1316		consent.screen.text
e17d338d-057a-478a-a92d-725096fa1316	false	include.in.token.scope
3112d570-9214-40db-b6f2-9fb13cfe1019	false	display.on.consent.screen
3112d570-9214-40db-b6f2-9fb13cfe1019	true	include.in.token.scope
6dc83670-e528-40ef-8705-cc99f05f6b21	false	display.on.consent.screen
6dc83670-e528-40ef-8705-cc99f05f6b21	false	include.in.token.scope
\.


--
-- Data for Name: client_scope_client; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_scope_client (client_id, scope_id, default_scope) FROM stdin;
a5382454-6800-48d0-a433-97addb5a3d57	f880ba2e-8945-4c29-97e6-e5911922f314	t
a5382454-6800-48d0-a433-97addb5a3d57	8a47ad5b-8116-486b-977c-0d612a7815d4	t
a5382454-6800-48d0-a433-97addb5a3d57	0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	t
a5382454-6800-48d0-a433-97addb5a3d57	2e80cdca-362b-4155-a2b4-b956fafd7ba4	t
a5382454-6800-48d0-a433-97addb5a3d57	dd5695cb-c0a5-4987-81fa-847d2c021445	t
a5382454-6800-48d0-a433-97addb5a3d57	5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	f
a5382454-6800-48d0-a433-97addb5a3d57	111f22fc-1c5c-4c51-945e-62a7c15d14b9	f
a5382454-6800-48d0-a433-97addb5a3d57	5cda217f-11e2-4ac1-abb7-541a4b1d5f79	f
a5382454-6800-48d0-a433-97addb5a3d57	a7b48a70-686e-49a7-ac3f-f99f219ccae1	f
2c789934-00e1-43b4-a767-4afc45b6be49	f880ba2e-8945-4c29-97e6-e5911922f314	t
2c789934-00e1-43b4-a767-4afc45b6be49	8a47ad5b-8116-486b-977c-0d612a7815d4	t
2c789934-00e1-43b4-a767-4afc45b6be49	0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	t
2c789934-00e1-43b4-a767-4afc45b6be49	2e80cdca-362b-4155-a2b4-b956fafd7ba4	t
2c789934-00e1-43b4-a767-4afc45b6be49	dd5695cb-c0a5-4987-81fa-847d2c021445	t
2c789934-00e1-43b4-a767-4afc45b6be49	5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	f
2c789934-00e1-43b4-a767-4afc45b6be49	111f22fc-1c5c-4c51-945e-62a7c15d14b9	f
2c789934-00e1-43b4-a767-4afc45b6be49	5cda217f-11e2-4ac1-abb7-541a4b1d5f79	f
2c789934-00e1-43b4-a767-4afc45b6be49	a7b48a70-686e-49a7-ac3f-f99f219ccae1	f
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	f880ba2e-8945-4c29-97e6-e5911922f314	t
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	8a47ad5b-8116-486b-977c-0d612a7815d4	t
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	t
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	2e80cdca-362b-4155-a2b4-b956fafd7ba4	t
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	dd5695cb-c0a5-4987-81fa-847d2c021445	t
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	f
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	111f22fc-1c5c-4c51-945e-62a7c15d14b9	f
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	5cda217f-11e2-4ac1-abb7-541a4b1d5f79	f
7d951d1a-2f8c-4331-88c9-d2b7cfcdf5da	a7b48a70-686e-49a7-ac3f-f99f219ccae1	f
006b2f8a-960f-431d-b2a1-463eb086ad7a	f880ba2e-8945-4c29-97e6-e5911922f314	t
006b2f8a-960f-431d-b2a1-463eb086ad7a	8a47ad5b-8116-486b-977c-0d612a7815d4	t
006b2f8a-960f-431d-b2a1-463eb086ad7a	0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	t
006b2f8a-960f-431d-b2a1-463eb086ad7a	2e80cdca-362b-4155-a2b4-b956fafd7ba4	t
006b2f8a-960f-431d-b2a1-463eb086ad7a	dd5695cb-c0a5-4987-81fa-847d2c021445	t
006b2f8a-960f-431d-b2a1-463eb086ad7a	5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	f
006b2f8a-960f-431d-b2a1-463eb086ad7a	111f22fc-1c5c-4c51-945e-62a7c15d14b9	f
006b2f8a-960f-431d-b2a1-463eb086ad7a	5cda217f-11e2-4ac1-abb7-541a4b1d5f79	f
006b2f8a-960f-431d-b2a1-463eb086ad7a	a7b48a70-686e-49a7-ac3f-f99f219ccae1	f
fca0042c-613d-4ddb-a11a-07fa0ed71275	f880ba2e-8945-4c29-97e6-e5911922f314	t
fca0042c-613d-4ddb-a11a-07fa0ed71275	8a47ad5b-8116-486b-977c-0d612a7815d4	t
fca0042c-613d-4ddb-a11a-07fa0ed71275	0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	t
fca0042c-613d-4ddb-a11a-07fa0ed71275	2e80cdca-362b-4155-a2b4-b956fafd7ba4	t
fca0042c-613d-4ddb-a11a-07fa0ed71275	dd5695cb-c0a5-4987-81fa-847d2c021445	t
fca0042c-613d-4ddb-a11a-07fa0ed71275	5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	f
fca0042c-613d-4ddb-a11a-07fa0ed71275	111f22fc-1c5c-4c51-945e-62a7c15d14b9	f
fca0042c-613d-4ddb-a11a-07fa0ed71275	5cda217f-11e2-4ac1-abb7-541a4b1d5f79	f
fca0042c-613d-4ddb-a11a-07fa0ed71275	a7b48a70-686e-49a7-ac3f-f99f219ccae1	f
0516f053-3fcc-4ecb-a941-88c67ab3b072	f880ba2e-8945-4c29-97e6-e5911922f314	t
0516f053-3fcc-4ecb-a941-88c67ab3b072	8a47ad5b-8116-486b-977c-0d612a7815d4	t
0516f053-3fcc-4ecb-a941-88c67ab3b072	0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	t
0516f053-3fcc-4ecb-a941-88c67ab3b072	2e80cdca-362b-4155-a2b4-b956fafd7ba4	t
0516f053-3fcc-4ecb-a941-88c67ab3b072	dd5695cb-c0a5-4987-81fa-847d2c021445	t
0516f053-3fcc-4ecb-a941-88c67ab3b072	5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	f
0516f053-3fcc-4ecb-a941-88c67ab3b072	111f22fc-1c5c-4c51-945e-62a7c15d14b9	f
0516f053-3fcc-4ecb-a941-88c67ab3b072	5cda217f-11e2-4ac1-abb7-541a4b1d5f79	f
0516f053-3fcc-4ecb-a941-88c67ab3b072	a7b48a70-686e-49a7-ac3f-f99f219ccae1	f
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	a6d6f071-ad47-4e09-80af-71511f0f9437	t
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	eb1d8618-0425-49c2-8440-3640929e6055	t
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	e17d338d-057a-478a-a92d-725096fa1316	t
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	3f31ad81-903b-4f90-b901-13725d6c7fba	t
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	6dc83670-e528-40ef-8705-cc99f05f6b21	t
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	3112d570-9214-40db-b6f2-9fb13cfe1019	f
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	a65df738-2dca-4a3a-8215-7f62472a7860	f
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	f
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	46a4d283-4df3-4b93-91bf-7b604fb4f067	f
e2e69fc3-913a-4348-972c-5e718ce53aff	a6d6f071-ad47-4e09-80af-71511f0f9437	t
e2e69fc3-913a-4348-972c-5e718ce53aff	eb1d8618-0425-49c2-8440-3640929e6055	t
e2e69fc3-913a-4348-972c-5e718ce53aff	e17d338d-057a-478a-a92d-725096fa1316	t
e2e69fc3-913a-4348-972c-5e718ce53aff	3f31ad81-903b-4f90-b901-13725d6c7fba	t
e2e69fc3-913a-4348-972c-5e718ce53aff	6dc83670-e528-40ef-8705-cc99f05f6b21	t
e2e69fc3-913a-4348-972c-5e718ce53aff	3112d570-9214-40db-b6f2-9fb13cfe1019	f
e2e69fc3-913a-4348-972c-5e718ce53aff	a65df738-2dca-4a3a-8215-7f62472a7860	f
e2e69fc3-913a-4348-972c-5e718ce53aff	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	f
e2e69fc3-913a-4348-972c-5e718ce53aff	46a4d283-4df3-4b93-91bf-7b604fb4f067	f
55d1e0d1-54f5-4c82-a91a-9c64c1067805	a6d6f071-ad47-4e09-80af-71511f0f9437	t
55d1e0d1-54f5-4c82-a91a-9c64c1067805	eb1d8618-0425-49c2-8440-3640929e6055	t
55d1e0d1-54f5-4c82-a91a-9c64c1067805	e17d338d-057a-478a-a92d-725096fa1316	t
55d1e0d1-54f5-4c82-a91a-9c64c1067805	3f31ad81-903b-4f90-b901-13725d6c7fba	t
55d1e0d1-54f5-4c82-a91a-9c64c1067805	6dc83670-e528-40ef-8705-cc99f05f6b21	t
55d1e0d1-54f5-4c82-a91a-9c64c1067805	3112d570-9214-40db-b6f2-9fb13cfe1019	f
55d1e0d1-54f5-4c82-a91a-9c64c1067805	a65df738-2dca-4a3a-8215-7f62472a7860	f
55d1e0d1-54f5-4c82-a91a-9c64c1067805	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	f
55d1e0d1-54f5-4c82-a91a-9c64c1067805	46a4d283-4df3-4b93-91bf-7b604fb4f067	f
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	a6d6f071-ad47-4e09-80af-71511f0f9437	t
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	eb1d8618-0425-49c2-8440-3640929e6055	t
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	e17d338d-057a-478a-a92d-725096fa1316	t
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	3f31ad81-903b-4f90-b901-13725d6c7fba	t
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	6dc83670-e528-40ef-8705-cc99f05f6b21	t
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	3112d570-9214-40db-b6f2-9fb13cfe1019	f
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	a65df738-2dca-4a3a-8215-7f62472a7860	f
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	f
f1c659d7-119f-4b5f-ab2f-498569c6ed6b	46a4d283-4df3-4b93-91bf-7b604fb4f067	f
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	a6d6f071-ad47-4e09-80af-71511f0f9437	t
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	eb1d8618-0425-49c2-8440-3640929e6055	t
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	e17d338d-057a-478a-a92d-725096fa1316	t
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	3f31ad81-903b-4f90-b901-13725d6c7fba	t
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	6dc83670-e528-40ef-8705-cc99f05f6b21	t
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	3112d570-9214-40db-b6f2-9fb13cfe1019	f
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	a65df738-2dca-4a3a-8215-7f62472a7860	f
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	f
f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	46a4d283-4df3-4b93-91bf-7b604fb4f067	f
af963c75-4cb1-4faf-bc5f-70a66de8fd95	a6d6f071-ad47-4e09-80af-71511f0f9437	t
af963c75-4cb1-4faf-bc5f-70a66de8fd95	eb1d8618-0425-49c2-8440-3640929e6055	t
af963c75-4cb1-4faf-bc5f-70a66de8fd95	e17d338d-057a-478a-a92d-725096fa1316	t
af963c75-4cb1-4faf-bc5f-70a66de8fd95	3f31ad81-903b-4f90-b901-13725d6c7fba	t
af963c75-4cb1-4faf-bc5f-70a66de8fd95	6dc83670-e528-40ef-8705-cc99f05f6b21	t
af963c75-4cb1-4faf-bc5f-70a66de8fd95	3112d570-9214-40db-b6f2-9fb13cfe1019	f
af963c75-4cb1-4faf-bc5f-70a66de8fd95	a65df738-2dca-4a3a-8215-7f62472a7860	f
af963c75-4cb1-4faf-bc5f-70a66de8fd95	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	f
af963c75-4cb1-4faf-bc5f-70a66de8fd95	46a4d283-4df3-4b93-91bf-7b604fb4f067	f
d283ddd5-d949-4a07-a847-718fe309c879	a6d6f071-ad47-4e09-80af-71511f0f9437	t
d283ddd5-d949-4a07-a847-718fe309c879	eb1d8618-0425-49c2-8440-3640929e6055	t
d283ddd5-d949-4a07-a847-718fe309c879	e17d338d-057a-478a-a92d-725096fa1316	t
d283ddd5-d949-4a07-a847-718fe309c879	3f31ad81-903b-4f90-b901-13725d6c7fba	t
d283ddd5-d949-4a07-a847-718fe309c879	6dc83670-e528-40ef-8705-cc99f05f6b21	t
d283ddd5-d949-4a07-a847-718fe309c879	3112d570-9214-40db-b6f2-9fb13cfe1019	f
d283ddd5-d949-4a07-a847-718fe309c879	a65df738-2dca-4a3a-8215-7f62472a7860	f
d283ddd5-d949-4a07-a847-718fe309c879	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	f
d283ddd5-d949-4a07-a847-718fe309c879	46a4d283-4df3-4b93-91bf-7b604fb4f067	f
\.


--
-- Data for Name: client_scope_role_mapping; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_scope_role_mapping (scope_id, role_id) FROM stdin;
5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	5c617dd9-694a-4621-bd56-9b0ed384054d
a65df738-2dca-4a3a-8215-7f62472a7860	3f7f792b-0d76-4879-9db1-b4c5226b35a9
\.


--
-- Data for Name: client_session; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_session (id, client_id, redirect_uri, state, "timestamp", session_id, auth_method, realm_id, auth_user_id, current_action) FROM stdin;
\.


--
-- Data for Name: client_session_auth_status; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_session_auth_status (authenticator, status, client_session) FROM stdin;
\.


--
-- Data for Name: client_session_note; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_session_note (name, value, client_session) FROM stdin;
\.


--
-- Data for Name: client_session_prot_mapper; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_session_prot_mapper (protocol_mapper_id, client_session) FROM stdin;
\.


--
-- Data for Name: client_session_role; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_session_role (role_id, client_session) FROM stdin;
\.


--
-- Data for Name: client_user_session_note; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.client_user_session_note (name, value, client_session) FROM stdin;
\.


--
-- Data for Name: component; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) FROM stdin;
d3a7c3d8-de63-4087-b88f-e04bec992dee	Trusted Hosts	37d4f45c-5459-45ea-ba77-f357d838b481	trusted-hosts	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	anonymous
d7f57ead-787e-46ea-bc77-399b7f13aa72	Consent Required	37d4f45c-5459-45ea-ba77-f357d838b481	consent-required	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	anonymous
e7f488d5-cab6-417f-8929-9bb82de65356	Full Scope Disabled	37d4f45c-5459-45ea-ba77-f357d838b481	scope	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	anonymous
ab770c97-39b6-4028-ba1d-90101461e728	Max Clients Limit	37d4f45c-5459-45ea-ba77-f357d838b481	max-clients	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	anonymous
3b1a6347-921a-4bf2-991c-9c4adf54d757	Allowed Protocol Mapper Types	37d4f45c-5459-45ea-ba77-f357d838b481	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	anonymous
b433c7c8-bd59-44a4-8ba7-0098a24cb64d	Allowed Client Scopes	37d4f45c-5459-45ea-ba77-f357d838b481	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	anonymous
9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	Allowed Protocol Mapper Types	37d4f45c-5459-45ea-ba77-f357d838b481	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	authenticated
1c0b449a-0334-4c96-8bb5-3450c5e09140	Allowed Client Scopes	37d4f45c-5459-45ea-ba77-f357d838b481	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	authenticated
d285eabc-b5c2-40d0-a9d1-30676714446f	rsa-generated	37d4f45c-5459-45ea-ba77-f357d838b481	rsa-generated	org.keycloak.keys.KeyProvider	37d4f45c-5459-45ea-ba77-f357d838b481	\N
ccb800f7-c8b3-4718-bd63-43534916114f	rsa-enc-generated	37d4f45c-5459-45ea-ba77-f357d838b481	rsa-enc-generated	org.keycloak.keys.KeyProvider	37d4f45c-5459-45ea-ba77-f357d838b481	\N
c2a5ad19-4453-479e-948f-6d2862b1ab54	hmac-generated	37d4f45c-5459-45ea-ba77-f357d838b481	hmac-generated	org.keycloak.keys.KeyProvider	37d4f45c-5459-45ea-ba77-f357d838b481	\N
087b5e8e-322b-4d77-bd0a-b3e512d06951	aes-generated	37d4f45c-5459-45ea-ba77-f357d838b481	aes-generated	org.keycloak.keys.KeyProvider	37d4f45c-5459-45ea-ba77-f357d838b481	\N
f3416b4c-eaff-4431-8a3f-d5787cb58a8c	rsa-generated	1ba5f144-55a1-4b23-af4d-e008b25938c4	rsa-generated	org.keycloak.keys.KeyProvider	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N
26baf4f5-1dc0-4407-b401-95d20f3e4c07	rsa-enc-generated	1ba5f144-55a1-4b23-af4d-e008b25938c4	rsa-enc-generated	org.keycloak.keys.KeyProvider	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N
0dfaa61d-5be2-4556-a1ca-a5da48b66adc	hmac-generated	1ba5f144-55a1-4b23-af4d-e008b25938c4	hmac-generated	org.keycloak.keys.KeyProvider	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N
954f0b5f-8346-41b3-a8eb-d1e33df74222	aes-generated	1ba5f144-55a1-4b23-af4d-e008b25938c4	aes-generated	org.keycloak.keys.KeyProvider	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N
7e97e961-782d-4876-a4e1-097aad946814	Trusted Hosts	1ba5f144-55a1-4b23-af4d-e008b25938c4	trusted-hosts	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	anonymous
b47fa5b1-5ba0-47e2-b8c8-bca9423f196c	Consent Required	1ba5f144-55a1-4b23-af4d-e008b25938c4	consent-required	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	anonymous
7d281f8e-b42a-47a5-afc0-f87591c4ec13	Full Scope Disabled	1ba5f144-55a1-4b23-af4d-e008b25938c4	scope	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	anonymous
4f62abc4-f9ed-4fed-9790-9736b74b8c4c	Max Clients Limit	1ba5f144-55a1-4b23-af4d-e008b25938c4	max-clients	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	anonymous
5de46049-e144-472b-9353-07d26d923d39	Allowed Protocol Mapper Types	1ba5f144-55a1-4b23-af4d-e008b25938c4	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	anonymous
1c91bb88-1329-481a-8c28-fcf5c6a03f07	Allowed Client Scopes	1ba5f144-55a1-4b23-af4d-e008b25938c4	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	anonymous
8843231e-7b71-4c51-affc-554e20ca4646	Allowed Protocol Mapper Types	1ba5f144-55a1-4b23-af4d-e008b25938c4	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	authenticated
ebb4ab0f-8337-4dd9-932f-18d83eb72dad	Allowed Client Scopes	1ba5f144-55a1-4b23-af4d-e008b25938c4	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	authenticated
\.


--
-- Data for Name: component_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.component_config (id, component_id, name, value) FROM stdin;
71198cd4-7dac-4e5d-a83a-1e24c9cb794f	ab770c97-39b6-4028-ba1d-90101461e728	max-clients	200
16a58f2a-7df2-431d-a078-d449333c16a4	b433c7c8-bd59-44a4-8ba7-0098a24cb64d	allow-default-scopes	true
c6e0ef7c-a570-4b9d-bdba-0ad8d5a93bd9	d3a7c3d8-de63-4087-b88f-e04bec992dee	host-sending-registration-request-must-match	true
aeab51a4-aefd-4cd5-955f-8bd92fe8aed1	d3a7c3d8-de63-4087-b88f-e04bec992dee	client-uris-must-match	true
3f0b2ec9-c556-4612-8075-7c99b104b1e7	1c0b449a-0334-4c96-8bb5-3450c5e09140	allow-default-scopes	true
4da3fad2-9b8b-42ca-90c9-f8792e76409f	9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	allowed-protocol-mapper-types	oidc-address-mapper
affdf24a-e24b-44d5-8289-50a693ea661e	9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
ea648dab-a9c9-4041-943e-86c974aa8f45	9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
db5f0d6e-1aaf-456f-96c3-d58d8eb3b1c1	9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	allowed-protocol-mapper-types	saml-user-property-mapper
7f72ea24-b705-4d9b-89b2-eb4d81754b76	9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	allowed-protocol-mapper-types	saml-role-list-mapper
ad03ca7b-5624-4032-963b-660ef5eeb707	9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	allowed-protocol-mapper-types	saml-user-attribute-mapper
afc76d51-02ea-4ee1-b74a-44aa8901225d	9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	allowed-protocol-mapper-types	oidc-full-name-mapper
523c890d-a32e-4554-b93e-6495549aa969	9a78739d-b74f-479f-a1f6-c7e0bd2d4ff8	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
9ecb7c74-2838-4979-a268-3c139527c747	3b1a6347-921a-4bf2-991c-9c4adf54d757	allowed-protocol-mapper-types	oidc-address-mapper
d9dfee6d-4f12-42fb-870c-7033194e5acd	3b1a6347-921a-4bf2-991c-9c4adf54d757	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
a6ca5b45-c505-4a6f-a328-f68aa19a79a6	3b1a6347-921a-4bf2-991c-9c4adf54d757	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
05e59f32-b22a-460a-bd9c-5c83690b8938	3b1a6347-921a-4bf2-991c-9c4adf54d757	allowed-protocol-mapper-types	saml-role-list-mapper
f0787cef-e0ea-46a2-ada9-6559d3721c00	3b1a6347-921a-4bf2-991c-9c4adf54d757	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
f9b1edc5-8674-41ca-999a-64ceaa42f098	3b1a6347-921a-4bf2-991c-9c4adf54d757	allowed-protocol-mapper-types	oidc-full-name-mapper
4e9eaef5-916a-434a-b33f-edb8b1ca1676	3b1a6347-921a-4bf2-991c-9c4adf54d757	allowed-protocol-mapper-types	saml-user-property-mapper
67340d2e-45fb-4252-9d29-4a788eeeefba	3b1a6347-921a-4bf2-991c-9c4adf54d757	allowed-protocol-mapper-types	saml-user-attribute-mapper
0410109c-93ee-4f9f-b3a2-196357705380	d285eabc-b5c2-40d0-a9d1-30676714446f	priority	100
1c2bb5de-59cc-4341-a559-4f6151edbfb7	d285eabc-b5c2-40d0-a9d1-30676714446f	certificate	MIICmzCCAYMCBgGdDC4/FDANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZtYXN0ZXIwHhcNMjYwMzIwMTY1NTUwWhcNMzYwMzIwMTY1NzMwWjARMQ8wDQYDVQQDDAZtYXN0ZXIwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC9IQcFxjJhtAHYakwwJMVUVkmUkY7VR1gsyvsqtdCb2+zHuaMIi5vpGNOscJ5eOCRz7YGteB8B8+3C90Ak7H8t2m62TI9WEbk6d2biDsXoPXddvZcuAdzmeRoWn2TfC9tBWf6tF2iCmzl12RXniikLLk/RCyIpvTECjmGkGysnDNwufZPugWthM8YVI66wsZR26ncJFE0BsAMMMdV3Ffw8wUH74JC3HSB8rwQAwEwi1xNRhr94w2A7Z6iqOc/3ZKuWle7tQB4eqQt2FIxEObIgZra6uXdMsQ5/AWMGYlFLD6unPtIAenHNYy11fYR3NcYueTl43tm6KNdaDM1Ig5MtAgMBAAEwDQYJKoZIhvcNAQELBQADggEBALzOO0HFKvW7NKuzGak+aC1WRCZq0t0H1YVAn5zHaS893AF7lgc+VHA9YNzN0SCWR/WrXcwdemKuGV56vBWLPzWWo5Fnhw3e6/pFQ8q5I0VopMXkCJX5mzP6kd1nVGQRguUxQv0Sg+JMBY3VKJVF/cKx9Aalwi07wnLtdh7lRT3tqwGvVTkxIa42FKjHw92tGSQbHnvh6HOsQGnyubuLNfwIYxJ5O5/hFdTGDJ19PgXDMm/ulhK1St9N7VDqzSXGYeOuPaHbzKZMP33V+iZ2kKz0Dyli/10qIak6TKCZeYt/gCLR9A4qz1y7peB0X1otl3ja8Fy9z/t3IPxpphxdPi8=
8fb53b71-3d21-43d7-9a96-d65810c55cdd	d285eabc-b5c2-40d0-a9d1-30676714446f	privateKey	MIIEowIBAAKCAQEAvSEHBcYyYbQB2GpMMCTFVFZJlJGO1UdYLMr7KrXQm9vsx7mjCIub6RjTrHCeXjgkc+2BrXgfAfPtwvdAJOx/LdputkyPVhG5Ondm4g7F6D13Xb2XLgHc5nkaFp9k3wvbQVn+rRdogps5ddkV54opCy5P0QsiKb0xAo5hpBsrJwzcLn2T7oFrYTPGFSOusLGUdup3CRRNAbADDDHVdxX8PMFB++CQtx0gfK8EAMBMItcTUYa/eMNgO2eoqjnP92SrlpXu7UAeHqkLdhSMRDmyIGa2url3TLEOfwFjBmJRSw+rpz7SAHpxzWMtdX2EdzXGLnk5eN7ZuijXWgzNSIOTLQIDAQABAoIBADImadhMH9vsgXjDZwR1G6YrY0Nz/W3shyMJh+RhZbmObZDgVqzTaDo9DRPyoOvW80OSPQqkiYRZDDjgmy+vTmH4Q9cvIerutDEerDdRN4VHlzlSJp5afBrZDePlzDegyzjfBjsbs+i+BFSNhdNpvUxrsVp7G0n6Et7cpmN/mMe3mil9vLRqJDI7iXeXUh6ThddJcmARrGAKEwVs17CZyGVWepbwICwfDgd7q7Emn2Uhy8c6w3XVPzBNWYJY5DzBvtf55uDYBnotLdv64C0sG6JEfK56OSkRb3aSTd0WlwUmmxB3G3dy5zIf9RzkDEqVdIOgQ9kRZi3TANfiWOH7XjkCgYEA7yiQpdwbc2UAvl0KuA9/zaZgnLAcP0R2nh98KQzpJ/CNwwQTNgnvtXpX5Yi/a7v50cEyacjk522LUVrjOQRZBlFuz5tR52nxxNKDJ7VZkryYdnwOINmRZU+ZLft6He32x75qkcSgOjNLRuY9Uugs8BTNu0yP/y2tCatfbVjKe98CgYEAynKOLPFUMZu+L6dZ5zFcIzoGXdiSDD2lEG73LoeOmcxKmH26c83r8zTfe9pYQSGFeUqzk7Jkc9Tk8me6MaIGFULnFnDaViO01HvmiYhrQybgF121oB3SIxnflT8qubd232LNLk/4SfiuOs9YGYmWclL+FYgu7WqOB+qsxjIv0nMCgYEAmvXNw6o6nypysOXYbCqexMFpGB2EL/pMYWhFKtQSvq4/LH0XdYw6pXwAN9nDLis+U4q6/5ALwWhZPP2G/Qq0JEPfaOVazHb5EG7WTIRU5Z8Nqrf275IJg3tv5TtshLgLjqDyrECbERrrS6UjVvTZKTZRl2qkYtNVq04/JrrBeEECgYB5cj1OQruiQu7VwYwSQC8oxr9Y/vmmNDjYYekQ1as7Ii3ByvLWU7rvHFHRB8wXzlc2yxRtTwAp6JYrwQQWkD8b9BWTBcJFGIh7S5Sh/t9x2llmSwYQ9rK/8d6JtuoXnTLHkYrK9JhbL769cvND5qEFFjpsilS0gk6P+z0IbMT5dwKBgFbU6ccRih3ww0F+zit/Ro+eUNjL7F7vNfQqVIRpfFigWeqwIZlmu1Bx10uvdbooHzAHNSKd40CuoVTP83yVDzu9m1WSQ3DRqIqKmhWJw/7k48h3fLpGSV60Th9f9MTYKsVB/F+9pE+mE28tIbMLysNVbUrF4j4sMl/TEPktYpvF
ae50724c-342c-4ead-9b10-0617993d2bd9	d285eabc-b5c2-40d0-a9d1-30676714446f	keyUse	SIG
e84bea92-a15a-4658-a0b7-37a09c705ae6	c2a5ad19-4453-479e-948f-6d2862b1ab54	secret	p4HERBW3-iyOfmFt_EEcviBlIPW1--KkFxX6KXAVX0nHv-vepDGxkgk9VUxvpVJ3fTcodk9YJebIl2yynukrXA
a962af44-f937-43a9-ac86-0edd7b01f743	c2a5ad19-4453-479e-948f-6d2862b1ab54	priority	100
8b67b241-b879-42bf-9a3d-6face754a1a3	c2a5ad19-4453-479e-948f-6d2862b1ab54	kid	34fd787e-9bdc-4f0d-b089-cb216ff7729d
a1210785-bb12-48a3-819e-f2720f0c198a	c2a5ad19-4453-479e-948f-6d2862b1ab54	algorithm	HS256
c1e09119-eef5-490b-927e-1b0b2d151c04	ccb800f7-c8b3-4718-bd63-43534916114f	priority	100
f8967c99-8f95-4fd4-a4b6-e45a1e2cf96d	ccb800f7-c8b3-4718-bd63-43534916114f	privateKey	MIIEpQIBAAKCAQEA7cQmhb6oKCFsZt5vU/i29p+apldQZA8T/+aSCQwSFl0PmBSKLRnv5bT8I5lvoCvaSzTmriVwaul7xrZkpMuVHvOVEFa2Nwg5RFhz5i6ClhiMVuC0sy2vHwIENh0Kj6L5TvLu9xJ80Qk1IAcxBXAsVCBz28RMUU0IdI5qE343rg0hikRc1ejPYZTd1CMFZidxVfxA4U1v1P1OJSGacp1bIHBTZWS/zaaXhBJdsNse9U9OJt2XFJNmrAxFyHE1g7avLPIItd1hgATMgJ/GH1+H6jkj1oj1K9huz0V0WPFCuvtosBgqj4GswY7GAluDSZ3Fm4Ny6hSISlbqPmoWjq+kVwIDAQABAoIBAC+51s2z5ocfpmXDsm8VloxMnztSfXWIPUh5nMiqHptUlMO/I7lH4oqmWJJAw1JQWyILfV5pb3ZWZZ0OkYcuwkETPdGoxiynvu8EHkePAHFmfg0WT89DlUpRGk1OaQdJ/GcnhmYb1OgUxBAowWNJD+zXEsqDTZpoLxFOYOaGyGBsKTzpUWk5cmhptHK2BuBMJGBeSLnUoqiVIzXpWUOHb9YXAW2OqbaYpbwjRgWy+Lyk240NCCp9ne0MVCmPnNb1C74RLFaZWVWneW8pSdMlT+uyK7IYADw9c809ZvzDLeZhBTOZS/q7dT8hK3KMQUJPdpG6MSec7ZGzPPQLaskuewECgYEA/vd6122qaB9Utjs6zY2N6GzVtLgQlhMJoWBuIEB2PHom/B/ENKKsdbA8ILRFFxIREj1CKdoLcfN8wAn1kWc0ClWeukypN+2uXbyfpiICqdKWP9Qp6fkrfAbQjMk/gaG6dAx+CUujAktz0wwTJdqRy3tIagZ1gudc+DLP0Ao4bYECgYEA7rrTXJufJccVlAqVtu9UOT/4MPfNMoz3KYv2pptNcwneKb5RabDvRFC2nLZaoSoRJAla32lRXJs/nUsMiNYf7YDsZHbBE1kR2lliDKNCTY+HgJ7WfAsecJ6ECktxo6T17MjW36n4KMQ/6ZF2+eIo5bpSXrF9aNr44cVh+uwMLdcCgYEAm/KY8y1Dfl4zfSarJ9C+DHyNFfVDR9erG0aU9SsYZpM8RxfS9XLOU0mQ7Vv1qk/Fm0dWsayJNZB9LCSrS9046l1GMaL0GZ5J+VGGwKGqyV5hwfauEEr0Ou8cHhB1xH88QQDnEh5uPNgTpvGKwKt4Y2Irf5YlyARlS/YgP5oQu4ECgYEAruJ6OBthCQHBEwR2DN9iqdXs8aJ21hNidTMta3vVzvJpp9beOTj+7uLaBA+qcOoqSGX6BjRXACpS/d2evxdtqEWL50T/yDa112knZO6sgbkloNm7cn+KuyHExO3jv+f2qJGwp4USYHrz/x0rNX+ySiimcuw/XPMc4/f/ARyvB10CgYEA2Spuv2OGd32Ul+yoOkjTY2mdftueLQF7jy8eX8Bqi0yQWPJiidQpimzwIHZtSoIkkQ8wn8IGPhUDKkM4M+f3tktCI74MwC1vslIik1t2lKwEPjoa9Pao/qEmdDDWg5w7WdM8lwNsnPh0ozCKcvaOk0QBxmoZp6u0ksdhEKDwXdg=
2adba965-f0df-4a04-a5cb-513e61aae50c	ccb800f7-c8b3-4718-bd63-43534916114f	certificate	MIICmzCCAYMCBgGdDC5BLDANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZtYXN0ZXIwHhcNMjYwMzIwMTY1NTUxWhcNMzYwMzIwMTY1NzMxWjARMQ8wDQYDVQQDDAZtYXN0ZXIwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDtxCaFvqgoIWxm3m9T+Lb2n5qmV1BkDxP/5pIJDBIWXQ+YFIotGe/ltPwjmW+gK9pLNOauJXBq6XvGtmSky5Ue85UQVrY3CDlEWHPmLoKWGIxW4LSzLa8fAgQ2HQqPovlO8u73EnzRCTUgBzEFcCxUIHPbxExRTQh0jmoTfjeuDSGKRFzV6M9hlN3UIwVmJ3FV/EDhTW/U/U4lIZpynVsgcFNlZL/NppeEEl2w2x71T04m3ZcUk2asDEXIcTWDtq8s8gi13WGABMyAn8YfX4fqOSPWiPUr2G7PRXRY8UK6+2iwGCqPgazBjsYCW4NJncWbg3LqFIhKVuo+ahaOr6RXAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAGJJruIwevpWG9Z7sTHrusuQQvN383DVSUyZvRjsYy7HpnTlcmKGN8MdciblZEdE9+XUpeThmJrUr5tGWbBbqtC8uFPW0lGeffu7nf/YU9/CW0PesAf6WeGiYpkCyUM3Byyyb5ZriP/0lVnZ7B3uIWlhPcnK8EOrLJPc0JbO7n2z2gRfPcPsfQ2mfTIRf+r6ImkY712gWMGpHXEop9ioEtfpuAdKujZqPNLmw77Qc/dpDTyVt9o35LFhUpNpg5v/r02/wRjWcxEH6Xp61E/jWsJt8wRbup71tsszf6MnOIKLPlfI6C7RNl082QuPLI1JPWPVvpWdDD2v+B+dl53CEBM=
b981d706-19ed-476a-9174-817caf88ab8c	ccb800f7-c8b3-4718-bd63-43534916114f	algorithm	RSA-OAEP
deeb8e08-d9ff-422f-b471-063f7729801d	ccb800f7-c8b3-4718-bd63-43534916114f	keyUse	ENC
2f26835e-4d5a-464d-b64d-0112df39e264	087b5e8e-322b-4d77-bd0a-b3e512d06951	priority	100
92468f7c-c598-4552-a540-2a75c3475e1d	087b5e8e-322b-4d77-bd0a-b3e512d06951	kid	2b0eaa97-33d0-45e1-9c28-b38e10b7b3d8
57d7c83b-e6ff-4ead-bf10-b3b25c7afe82	087b5e8e-322b-4d77-bd0a-b3e512d06951	secret	7gJa4H6K3beJFZ96T2cM1A
87cdfc0c-fa06-4bd2-a151-4690462a8d65	26baf4f5-1dc0-4407-b401-95d20f3e4c07	certificate	MIICpzCCAY8CBgGdDEJdmzANBgkqhkiG9w0BAQsFADAXMRUwEwYDVQQDDAxjbGluaWMtcmVhbG0wHhcNMjYwMzIwMTcxNzQ5WhcNMzYwMzIwMTcxOTI5WjAXMRUwEwYDVQQDDAxjbGluaWMtcmVhbG0wggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCneXuHhAA3tlBq44GzYeBc7fkuThoF8aUO/xwq5guXfYdnm1cxs2ORQRS0zJKucX7rS1sErfrgvHFJb+5DK9kDRdtsTqPX530F5kTi36pJSY1CwkKXYUeGLjS83zB9nmnFcU6XMqYItTsnfS5caSKZ6BdC5rAOrodAef5nKTuSHpaug4Q4VNcglYnhUhJX+fjWThL8etWvXPOdLapExKvyZRPwaG76azDbPngBQ/Eqx3QtJPUSVJmjx9wzyGIxoPBY5HtD2B3usfgcfwoSBzuo9Sk45XQuZLBWLVTgPXswfqLYxGLFlU0vopastGAwmyJz7XbRC9oLEzVLHa/mWepBAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAIZbFyme57LB7pOjjZ48ovWV4//xAuMbWXPOL30wyzLq0hRkVHv3ypnx9Ts+bIz15C2n5XFzqSjJxuz9HgMCQBhhVyTAZ1r7iyeIy2CVbKFZSJ9skf8S48EiDAWuyG9z55zyqy7hPeQcqNCuOGo9P22D+V8D7pTut46L+FjTtBwidO6dCLIxj5UQsDe62bdLjy2u+CKwO32f/HeM4bZ2J5yqZDhKWOIepVImmWmzzqnTx9gHsJI06nGO8PSghAsed+AD29RLf2UfVXqICF2/qZS4QfjCE5Ej6ad9sydCcPTH196axuU1psv2zRF/XX1ymMJub50qyIvkR3AMT4hGhtE=
db13019c-cfc5-448f-912e-4509ae40b17e	26baf4f5-1dc0-4407-b401-95d20f3e4c07	privateKey	MIIEpAIBAAKCAQEAp3l7h4QAN7ZQauOBs2HgXO35Lk4aBfGlDv8cKuYLl32HZ5tXMbNjkUEUtMySrnF+60tbBK364LxxSW/uQyvZA0XbbE6j1+d9BeZE4t+qSUmNQsJCl2FHhi40vN8wfZ5pxXFOlzKmCLU7J30uXGkimegXQuawDq6HQHn+Zyk7kh6WroOEOFTXIJWJ4VISV/n41k4S/HrVr1zznS2qRMSr8mUT8Ghu+msw2z54AUPxKsd0LST1ElSZo8fcM8hiMaDwWOR7Q9gd7rH4HH8KEgc7qPUpOOV0LmSwVi1U4D17MH6i2MRixZVNL6KWrLRgMJsic+120QvaCxM1Sx2v5lnqQQIDAQABAoIBABby7ir9OxxnRrDG+SxwEpMZZwZh3G4JFWGvMphsSpVZNbdMUY/1cYTjgqddyxHNaqNqgY/sGU83c1ypUmBw/z1UEsPOKOR6i6bFzZW7KXX+drV5si9VPLxV05M4EEh+bycHpknQvnC+CNuZ60LtgzjM1Xcs7l4sq0r6DJLtUwTsJAm4aV8goN6tESlu5y9yweDbuGitjSJ7AISNS6ThJ6aijfxU8/9GxadU9nmD09sTZYCae2rtqOR9Tywtz/RVrfaThJaNn+6N+AfWEMMGlpLa8sDNpzCu6UVjvl59iyHZrCKSv4GrP1Mp5o58ne0ZFlXmjWHshydOI4vxCXCZwTsCgYEA5xrACSlJWEkaD+gCCwLBfWATt3NyieHBl0tSTZVbhiW0FYH/M0kY1rhY/MNRAesNPxbgAGq2XGNiO3L5rdkaz87C2xSCexpQNV6L3fApiwQdIt453seL6oLhuGDtWkZXf2hGU3cbCFsMzrK0CB1LNPORt/nwjE8RXb/DMiKNHRsCgYEAuYP8og3cpUYPSSgwcL0kQxZmyobwNrUoriGLT5/We3shF1II7gkDa581axgG73OEFgsx9KhFhM/n3kFxL6GGRoCnUK3WyKqfhFjzHNJlGx3AlvHbCElTYRcRhcVtL+l1xfJBifFP5QJjXJUn2ytbWKu72Jim8Gjq4mrMCO2gl9MCgYEAvGsa1l1K5yfyj7VgtQlyJ34FlTQS1kexRmCqoYZ8MErdIAv0vSODlMyIAMxdZ2r0SdOknbJjK7/7fuymlA7FxVeVlniKSUOS0XBcKH594FFiT+NO20tlz7UVwvWDjm57N+0UKUiaSZ2yO3OHRHZdsrZCv/SPIlX0mrKVunJhCrECgYBvs8ZZOWmC5oVrslRAfdKoxoNMLSXUew4skywT3JVDsqcBKLcRxMGXeryqaEQ8x9xffYwt2WhKiPj/PX5OhL6aEvsrvBCYsQvtn7V6xEB2rFp7SNNu0N/wlPhLCM4uzC7K6oyF55QIu4Bijbj64cdVw8oOqBPUrAfKHy4Nri9FWwKBgQCI38teVMjS9csS7SSFS1jfAdroRgReLHrcBjKe7a3X7FrinWPU08NF4CcXxMIL+wG4AMAOjhbRYiTYh+vfI+6lo6jbTtWcwQsDglKyGua+GpHcGKN7MD5ryPNdTFV7DoCkOPGmZfvvucqAg6PHL0cCfR40/TUV2x7YLSzu1t6SxA==
2172c5cc-d48a-4f03-97b9-1387f89f18ee	26baf4f5-1dc0-4407-b401-95d20f3e4c07	keyUse	ENC
28512f71-0cbd-4918-985e-429e92fc19b3	26baf4f5-1dc0-4407-b401-95d20f3e4c07	priority	100
c40742da-3eea-49be-8713-6625f640a2f6	26baf4f5-1dc0-4407-b401-95d20f3e4c07	algorithm	RSA-OAEP
0521c104-3385-4e59-ae1f-45cfe940f295	954f0b5f-8346-41b3-a8eb-d1e33df74222	priority	100
f07c2d2c-0626-4ff8-98b9-403e2e10d29b	954f0b5f-8346-41b3-a8eb-d1e33df74222	kid	1333d03e-79af-4cbc-86f5-070dbaeede6b
308197f7-325d-4731-b82d-0f03842e94b9	954f0b5f-8346-41b3-a8eb-d1e33df74222	secret	HmIBlmmwFjnLBmWsx9BLSA
120c0ecc-ea4b-4aa5-88ca-2b4592da48c5	f3416b4c-eaff-4431-8a3f-d5787cb58a8c	priority	100
f23ff9af-9966-425b-abd9-7a33c67bca37	f3416b4c-eaff-4431-8a3f-d5787cb58a8c	privateKey	MIIEpAIBAAKCAQEAneQbocKrZLMyXigaHJp3ES/xOpBtHjSQ1cANL9cPzIhShmX8lCBRHOX2Hn4qpbAu6icNiptUI13cbXivOntjx2s1ivaNNwY0Y0HkgOll1iopGwwLtXMjaxa5EadqXHFf1jz7RXNC5DLJOFCyn+U1H6lC9fVJkp6OtaqmD+SwUsdqGbQKUXjmDU23YJHCe6OTo0yi/1TwkCTMHnb5Vs+XN+hQdjfMNJCeMdfJPnUHgqmwCCEQMgovOdqMilPyhg56r3jppDxAo1g0culSDJ6+Bdq+4qaK+16a/C9FYzrnVSmeQ5lrC2kNUNENsTSuan6kUWJQpv5F6FphTe4B/RvjHwIDAQABAoIBAA7IZK3ohBORk42tQ4SaEbvSOUu6af0B/u2EZbes8xW7Tb63ncZgoDeMcFa6iVOqAzp5HZN0p5QIHbNCMWXQV688Im84VlBojE8exD4tnBNJL0ARCKeceBx2rC0y94pgMxDj9MKz3/dtqdlT9OVzmF22g0Z0CMdpgQMRTyr9xmR5kZXOOOhWnMQLIg9+7DNLQJPo2LSI0a0HA1QU6vO97jMh21rLfUMBK9qQJV49gF00cd0iNaID6xTHgns7s72t2Y/PTmBK0mRvtCXhpvoDHwoD5sSmCNikDuElcdn0vTFzz5WhQmd68MO4kVmZHmjtyZOrSna1Y8doL9WBvo7pwMECgYEAzTCATjSQqCDa/SKe/Pvn6YkU/1r/2siOP1hEGdYLtk09TN7q92pv6TTTEjPnEofKQgYg+R2X7bsk5WAHZd2Z6MgW/fCCwbjIINjTCBXorFm20nGpDwogAqSNGuIlb4ORMpZ8nVTVUVeR70OzpxXr2I14IuEnGJGlK7SqJtgP8HUCgYEAxP08d2qx9WKbMUmW1MKCbbmy8NoBYk1mePPqJubcfxQNiefJUwREzTKWkw/GbAWvvWD0SvityaSmqg4BKSM3MDUdPX3wHyfjfoIlxfj1xlw/QofR3XU2RVnKF9aWVoRz/yQ7gkAzQ999p9mKtSNVnKSr15PIDcOvO7PmkK/hksMCgYEAl+rS9BQDDhfVSxm48MFpQQTXYQB08f0PJGMreJ17amvheOqKuMg7N0R/CbkX2iZjX2K+QvLgK4kllhX1JDxf2XNbYoQRq3At6/Pcut3NuN1reH/ilVn/vTUrq73HzbpxZCz68ll+3oyhZa6QcqLOTTTgv6JHme8rhSJr3/qUQokCgYAcNxVxGVQyDJSkA6FaCh46by3FN8SY+vMhgfZY6hpNDWc/CHcar/LW3VcZ61mFYW8hlgCHuITT7AR/ORBLfyLJgeIVS7OYEtOP7D5S0+0II3BgLCoQKVjDqC+9KFxSOhiPQ/ZOGrn9D8bkwtEOTuhVTnTapO0zo4K273an5LlPlwKBgQCq+iNTQVJ6Gr+an/Ei1bMW6GmvqgHNOpvnOESZJSs28upm+VpkSj5lPCEJG/0kRhZnErmSy/8QR1FOYypdMHPtzzseGlZrnKnBgP7Ty90qjKNVjaJKRgwtN9PSvbQVfE7sVAyiiPeqi4u8pOQ66s812saWz0DpqPRpLOHENRCXfg==
71e5b293-41c1-44e0-b5a7-9229559abcf3	f3416b4c-eaff-4431-8a3f-d5787cb58a8c	certificate	MIICpzCCAY8CBgGdDEJbyDANBgkqhkiG9w0BAQsFADAXMRUwEwYDVQQDDAxjbGluaWMtcmVhbG0wHhcNMjYwMzIwMTcxNzQ4WhcNMzYwMzIwMTcxOTI4WjAXMRUwEwYDVQQDDAxjbGluaWMtcmVhbG0wggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCd5BuhwqtkszJeKBocmncRL/E6kG0eNJDVwA0v1w/MiFKGZfyUIFEc5fYefiqlsC7qJw2Km1QjXdxteK86e2PHazWK9o03BjRjQeSA6WXWKikbDAu1cyNrFrkRp2pccV/WPPtFc0LkMsk4ULKf5TUfqUL19UmSno61qqYP5LBSx2oZtApReOYNTbdgkcJ7o5OjTKL/VPCQJMwedvlWz5c36FB2N8w0kJ4x18k+dQeCqbAIIRAyCi852oyKU/KGDnqveOmkPECjWDRy6VIMnr4F2r7ipor7Xpr8L0VjOudVKZ5DmWsLaQ1Q0Q2xNK5qfqRRYlCm/kXoWmFN7gH9G+MfAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAA7MEkzNlToLJJH32hxYnQGCrRBaSxCG/q+gG2aYQl9W/oQTP73R6zaiI9KkoW+7yPZWuTQrSYNJ4M/nyEMrYIqITUo5avH4qJJyAfJHBWIKCWfBMKlKpBQn7x1WNKBxJyra2Ep8wyRD28zcERp8t1UC1tcP1ndnBoS/QkFF5OHcOm/FoytmhY4cXMT4KDHXC0iY2+PdPPPDla6W86Ng+Z+OvAT7PrADkWhYUN8MUGb7rKHZUQFP3rWWjpUCBxOhc6zy/stEIvk1KDXkV5hDPJz58Ab9pZ2KrlU1Qj/NhKiLoMas7ufGCUsJl4pMDc5io0tzSG6ltXs/nzLzJQjFgoI=
5361b706-35d5-4bcb-a0da-45c54f3928ab	f3416b4c-eaff-4431-8a3f-d5787cb58a8c	keyUse	SIG
ccb165ec-e66d-4f0f-a47d-0683ef150aa0	0dfaa61d-5be2-4556-a1ca-a5da48b66adc	priority	100
826589a4-6072-4265-a588-332cec8fc50d	0dfaa61d-5be2-4556-a1ca-a5da48b66adc	secret	Ry-wXbVHz3VEJ1GX_0H6k4r7uB21aNg6IIZhzXWSwlEDvqT6iYkmf3JKroekt5Yix2tuQZWo1YuQLFTLi0FU_w
e71a6774-e3e5-41ee-89a6-a0c8164c94e0	0dfaa61d-5be2-4556-a1ca-a5da48b66adc	algorithm	HS256
97be82c3-b3bd-4231-86ba-fd85da37b979	0dfaa61d-5be2-4556-a1ca-a5da48b66adc	kid	d9810688-f025-41b6-ba9d-711da1200b55
d927d6ed-8145-4a7c-9abd-42810d4d2a9d	7e97e961-782d-4876-a4e1-097aad946814	host-sending-registration-request-must-match	true
055fe595-6802-4132-99fb-57cbd963ce61	7e97e961-782d-4876-a4e1-097aad946814	client-uris-must-match	true
896db483-f2b0-495d-87c1-a42e79f88c50	ebb4ab0f-8337-4dd9-932f-18d83eb72dad	allow-default-scopes	true
456a774b-277f-41a8-894d-d36499e6e405	5de46049-e144-472b-9353-07d26d923d39	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
0f8f44df-2241-4584-905d-dc4e7a571ac9	5de46049-e144-472b-9353-07d26d923d39	allowed-protocol-mapper-types	oidc-address-mapper
6e257355-6465-4248-af35-f5773d33156f	5de46049-e144-472b-9353-07d26d923d39	allowed-protocol-mapper-types	saml-role-list-mapper
87da9fb4-62a5-4141-9d00-ee7c827bdecd	5de46049-e144-472b-9353-07d26d923d39	allowed-protocol-mapper-types	saml-user-property-mapper
729a8fa6-5067-4ed3-8a97-31f462736b81	5de46049-e144-472b-9353-07d26d923d39	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
156eb2ab-c86d-4008-8fb9-e793162f6bef	5de46049-e144-472b-9353-07d26d923d39	allowed-protocol-mapper-types	oidc-full-name-mapper
b7c9c9e0-b588-4317-96dc-5cfe87b4472c	5de46049-e144-472b-9353-07d26d923d39	allowed-protocol-mapper-types	saml-user-attribute-mapper
26c6bb7b-64c3-4c5e-834e-575a4dfbd67e	5de46049-e144-472b-9353-07d26d923d39	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
3ced8d12-8702-44ed-9bfd-fa90fdcfebcd	4f62abc4-f9ed-4fed-9790-9736b74b8c4c	max-clients	200
63436330-06dd-4759-b0c7-6411ff582ddd	8843231e-7b71-4c51-affc-554e20ca4646	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
c68cc5fb-e09d-4b7a-a016-e41ba7060e97	8843231e-7b71-4c51-affc-554e20ca4646	allowed-protocol-mapper-types	oidc-full-name-mapper
8078d7fd-cbea-428a-ae7d-94574fa39743	8843231e-7b71-4c51-affc-554e20ca4646	allowed-protocol-mapper-types	saml-role-list-mapper
0201fab5-3601-4f4d-93be-b126b40878a4	8843231e-7b71-4c51-affc-554e20ca4646	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
3b94c4c9-aa7b-4696-a77e-859e9c437515	8843231e-7b71-4c51-affc-554e20ca4646	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
b8c7a16f-f7ed-4d23-b984-555504c94106	8843231e-7b71-4c51-affc-554e20ca4646	allowed-protocol-mapper-types	saml-user-attribute-mapper
2634434d-4148-4a83-8862-570902f6d042	8843231e-7b71-4c51-affc-554e20ca4646	allowed-protocol-mapper-types	oidc-address-mapper
12644665-18f4-4ba1-bc52-a37c1cd6d78b	8843231e-7b71-4c51-affc-554e20ca4646	allowed-protocol-mapper-types	saml-user-property-mapper
7a93435a-a3f9-4e4c-94a9-04154e4a6de8	1c91bb88-1329-481a-8c28-fcf5c6a03f07	allow-default-scopes	true
\.


--
-- Data for Name: composite_role; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.composite_role (composite, child_role) FROM stdin;
52674046-e0f2-41b7-a0f7-0e85fd228739	a490a18a-b722-4361-9221-82ade82ba78b
52674046-e0f2-41b7-a0f7-0e85fd228739	9f2d1334-6b26-4c4f-a800-ab2c2165f553
52674046-e0f2-41b7-a0f7-0e85fd228739	0123de95-64e7-4206-ae77-73056c9aa1ca
52674046-e0f2-41b7-a0f7-0e85fd228739	5dbe8b00-fae4-4871-865f-ffa411b40065
52674046-e0f2-41b7-a0f7-0e85fd228739	36c10cf7-cca0-4132-9067-9bb06957cdce
52674046-e0f2-41b7-a0f7-0e85fd228739	cc8c3c5d-c05f-4c7a-b361-0af28e0dd0f8
52674046-e0f2-41b7-a0f7-0e85fd228739	b5852679-4594-47d2-b3f2-144bdc2f915e
52674046-e0f2-41b7-a0f7-0e85fd228739	8994ce4f-67c8-408e-8a75-9d7764bb35a4
52674046-e0f2-41b7-a0f7-0e85fd228739	00d52a0e-2469-4e91-b877-3359ecc93d6c
52674046-e0f2-41b7-a0f7-0e85fd228739	6d6c707f-f2e3-4835-84ee-0539f7eca812
52674046-e0f2-41b7-a0f7-0e85fd228739	b9e78440-4ebe-4103-a2c8-faa2a302dedb
52674046-e0f2-41b7-a0f7-0e85fd228739	3d1f8c64-0d1c-480d-b948-90648e404e8e
52674046-e0f2-41b7-a0f7-0e85fd228739	4de2ae0b-ae22-4b2c-860a-2a4ba8b0784e
52674046-e0f2-41b7-a0f7-0e85fd228739	d3301809-851a-4200-8312-f15879d32832
52674046-e0f2-41b7-a0f7-0e85fd228739	a858376f-17d6-4553-8812-c60f20193ece
52674046-e0f2-41b7-a0f7-0e85fd228739	32eb6b84-2228-4ba7-9546-53592cbf6c5f
52674046-e0f2-41b7-a0f7-0e85fd228739	b2368af2-6817-4f86-8600-99e3d0a73234
52674046-e0f2-41b7-a0f7-0e85fd228739	bfb9a8db-786d-4970-adf8-a673e25b5d28
36c10cf7-cca0-4132-9067-9bb06957cdce	32eb6b84-2228-4ba7-9546-53592cbf6c5f
5dbe8b00-fae4-4871-865f-ffa411b40065	bfb9a8db-786d-4970-adf8-a673e25b5d28
5dbe8b00-fae4-4871-865f-ffa411b40065	a858376f-17d6-4553-8812-c60f20193ece
f4b25e78-4855-4067-b145-8f3b818ff133	216ead0d-36c5-41ca-b5a6-3953edeb2744
f4b25e78-4855-4067-b145-8f3b818ff133	7aa8f928-bfb3-486c-9d94-ddbbf8464e13
7aa8f928-bfb3-486c-9d94-ddbbf8464e13	92da5dc5-492b-45b5-afb5-7d2188138ac1
4214d7f6-6f0f-4ff3-a7cc-bb3ce16b3d71	b5e6872a-4061-4533-9734-a2943ec00494
52674046-e0f2-41b7-a0f7-0e85fd228739	3cf611ca-e59c-47da-a02c-d25b90153d4a
f4b25e78-4855-4067-b145-8f3b818ff133	5c617dd9-694a-4621-bd56-9b0ed384054d
f4b25e78-4855-4067-b145-8f3b818ff133	2a156275-43ac-4ac5-8633-b4075aebb58b
52674046-e0f2-41b7-a0f7-0e85fd228739	1867d37e-187d-45ee-9b04-a85433b572df
52674046-e0f2-41b7-a0f7-0e85fd228739	45c7f60f-38bc-4e3f-87c7-3a307158a2c2
52674046-e0f2-41b7-a0f7-0e85fd228739	9b9fcb61-39cb-4ffc-9346-2d27241c5b7a
52674046-e0f2-41b7-a0f7-0e85fd228739	c717b6b0-07be-47d8-9d0c-1309e773ec97
52674046-e0f2-41b7-a0f7-0e85fd228739	fdc8a3e7-d446-40bb-adbc-92e05171e1cf
52674046-e0f2-41b7-a0f7-0e85fd228739	c37f7fdf-6f9e-40fb-b588-4545f1e87688
52674046-e0f2-41b7-a0f7-0e85fd228739	69861e47-9a12-4d44-a7d7-aaa01a14398a
52674046-e0f2-41b7-a0f7-0e85fd228739	a08592b8-2ad2-448e-ae83-58ac9fcc3079
52674046-e0f2-41b7-a0f7-0e85fd228739	866a510a-355a-433c-835b-a353639370d0
52674046-e0f2-41b7-a0f7-0e85fd228739	bf2681ae-b952-4a87-b66e-d46a6bf10e8c
52674046-e0f2-41b7-a0f7-0e85fd228739	b1373d4a-8662-4389-859a-21153754c104
52674046-e0f2-41b7-a0f7-0e85fd228739	020cac64-6654-47b0-a5b5-7d57da3d3c22
52674046-e0f2-41b7-a0f7-0e85fd228739	eecfd5f9-bbda-43c8-837f-3a0806d17947
52674046-e0f2-41b7-a0f7-0e85fd228739	1b936fa6-d36f-4bcc-a80e-c7b8b3e06f48
52674046-e0f2-41b7-a0f7-0e85fd228739	668e0c51-a8ed-4639-9739-3cdb043a0884
52674046-e0f2-41b7-a0f7-0e85fd228739	7f50e7af-80d6-46cf-84fc-459a13a262e6
52674046-e0f2-41b7-a0f7-0e85fd228739	811c7d8e-4c24-40b5-821e-52f4580b6492
9b9fcb61-39cb-4ffc-9346-2d27241c5b7a	1b936fa6-d36f-4bcc-a80e-c7b8b3e06f48
9b9fcb61-39cb-4ffc-9346-2d27241c5b7a	811c7d8e-4c24-40b5-821e-52f4580b6492
c717b6b0-07be-47d8-9d0c-1309e773ec97	668e0c51-a8ed-4639-9739-3cdb043a0884
b3096e03-1437-4b7f-bf8b-a21ed6baedec	7e2712cc-e949-421f-897b-fd93fb3adc93
b3096e03-1437-4b7f-bf8b-a21ed6baedec	3550fbe0-52d9-429a-ac70-dc6fbb13552e
b3096e03-1437-4b7f-bf8b-a21ed6baedec	74c29692-01f3-4217-96ee-408ae4ea75af
b3096e03-1437-4b7f-bf8b-a21ed6baedec	9a5b3062-46e3-45b4-89a2-9303b8131de0
b3096e03-1437-4b7f-bf8b-a21ed6baedec	61b008f7-b14d-47f7-a74e-2ffbeda41d78
b3096e03-1437-4b7f-bf8b-a21ed6baedec	5dccea37-cbca-4ae8-9c37-1a2883c2dae6
b3096e03-1437-4b7f-bf8b-a21ed6baedec	07aca60a-8a1c-4c6a-be23-2b49e699511b
b3096e03-1437-4b7f-bf8b-a21ed6baedec	8bf555b3-1fbb-4fdf-84ed-e0e42e39aa9e
b3096e03-1437-4b7f-bf8b-a21ed6baedec	eb17e855-1b9d-4bb2-9f1c-eeebcff4b755
b3096e03-1437-4b7f-bf8b-a21ed6baedec	2c6a4b81-38a3-4013-b13d-eeb4cfefad07
b3096e03-1437-4b7f-bf8b-a21ed6baedec	12a6bda2-496a-4978-b4b5-91ebb2c5191b
b3096e03-1437-4b7f-bf8b-a21ed6baedec	57580899-766a-46ea-9aaf-3a2f74d5b4ba
b3096e03-1437-4b7f-bf8b-a21ed6baedec	6b2e2fb1-b434-4f7f-8b2c-5c405a96ce41
b3096e03-1437-4b7f-bf8b-a21ed6baedec	c94a5ca9-7812-4ade-9c12-a6c90498d56b
b3096e03-1437-4b7f-bf8b-a21ed6baedec	09a3d462-d552-4d60-b712-1140447debf2
b3096e03-1437-4b7f-bf8b-a21ed6baedec	fa6e43af-c2ae-4fc6-91e0-f030bf70b215
b3096e03-1437-4b7f-bf8b-a21ed6baedec	bb5b2172-aded-4087-8f71-60f75a0a5652
74c29692-01f3-4217-96ee-408ae4ea75af	c94a5ca9-7812-4ade-9c12-a6c90498d56b
74c29692-01f3-4217-96ee-408ae4ea75af	bb5b2172-aded-4087-8f71-60f75a0a5652
9a5b3062-46e3-45b4-89a2-9303b8131de0	09a3d462-d552-4d60-b712-1140447debf2
ee2b0388-7143-444d-a341-9ce70809b6ed	a7b2261e-7472-46c8-99a1-779f3a59a752
ee2b0388-7143-444d-a341-9ce70809b6ed	349676d3-3614-4061-89a9-b1cee190604f
349676d3-3614-4061-89a9-b1cee190604f	9c144977-7a48-4afd-8b75-24fb5e63136f
bd58c7e9-b0ef-4199-92df-54c91b436dcb	4329ebe8-6343-419d-84f7-380e00f4d192
52674046-e0f2-41b7-a0f7-0e85fd228739	f8826671-7c2e-4dc6-a876-ba5b057dac02
b3096e03-1437-4b7f-bf8b-a21ed6baedec	08b93e7a-b254-458f-b702-8b5a289d7ac7
ee2b0388-7143-444d-a341-9ce70809b6ed	3f7f792b-0d76-4879-9db1-b4c5226b35a9
ee2b0388-7143-444d-a341-9ce70809b6ed	b5fc9d24-5570-45cf-b25c-173911c3f073
\.


--
-- Data for Name: credential; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.credential (id, salt, type, user_id, created_date, user_label, secret_data, credential_data, priority) FROM stdin;
51f91c4c-f21c-4d3b-b4de-bf13511c68a7	\N	password	2c1cec49-5c40-433b-b4b6-4ae96e5a8412	1774025852878	\N	{"value":"4LKyXvFWz5zuHK7v2Jik9tc3CR9xibD4F3PGqhX3BDQ=","salt":"AOLAdV/fdqgc2KrZUpbMag==","additionalParameters":{}}	{"hashIterations":27500,"algorithm":"pbkdf2-sha256","additionalParameters":{}}	10
3586efd2-3c69-458c-a855-571d26cbb47b	\N	password	8a6e360a-6196-40ed-ba1f-5aab167332d8	1774027777550	My password	{"value":"gdyur0ybeXWZnsgBGWuaeEleq4kqy3RI3/Jxck03NAU=","salt":"UVWascakPqcOg2ZPjZNjRA==","additionalParameters":{}}	{"hashIterations":27500,"algorithm":"pbkdf2-sha256","additionalParameters":{}}	10
\.


--
-- Data for Name: databasechangelog; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) FROM stdin;
1.0.0.Final-KEYCLOAK-5461	sthorger@redhat.com	META-INF/jpa-changelog-1.0.0.Final.xml	2026-03-20 16:57:17.647557	1	EXECUTED	9:6f1016664e21e16d26517a4418f5e3df	createTable tableName=APPLICATION_DEFAULT_ROLES; createTable tableName=CLIENT; createTable tableName=CLIENT_SESSION; createTable tableName=CLIENT_SESSION_ROLE; createTable tableName=COMPOSITE_ROLE; createTable tableName=CREDENTIAL; createTable tab...		\N	4.23.2	\N	\N	4025833864
1.0.0.Final-KEYCLOAK-5461	sthorger@redhat.com	META-INF/db2-jpa-changelog-1.0.0.Final.xml	2026-03-20 16:57:17.790509	2	MARK_RAN	9:828775b1596a07d1200ba1d49e5e3941	createTable tableName=APPLICATION_DEFAULT_ROLES; createTable tableName=CLIENT; createTable tableName=CLIENT_SESSION; createTable tableName=CLIENT_SESSION_ROLE; createTable tableName=COMPOSITE_ROLE; createTable tableName=CREDENTIAL; createTable tab...		\N	4.23.2	\N	\N	4025833864
1.1.0.Beta1	sthorger@redhat.com	META-INF/jpa-changelog-1.1.0.Beta1.xml	2026-03-20 16:57:18.023073	3	EXECUTED	9:5f090e44a7d595883c1fb61f4b41fd38	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=CLIENT_ATTRIBUTES; createTable tableName=CLIENT_SESSION_NOTE; createTable tableName=APP_NODE_REGISTRATIONS; addColumn table...		\N	4.23.2	\N	\N	4025833864
1.1.0.Final	sthorger@redhat.com	META-INF/jpa-changelog-1.1.0.Final.xml	2026-03-20 16:57:18.049376	4	EXECUTED	9:c07e577387a3d2c04d1adc9aaad8730e	renameColumn newColumnName=EVENT_TIME, oldColumnName=TIME, tableName=EVENT_ENTITY		\N	4.23.2	\N	\N	4025833864
1.2.0.Beta1	psilva@redhat.com	META-INF/jpa-changelog-1.2.0.Beta1.xml	2026-03-20 16:57:18.65733	5	EXECUTED	9:b68ce996c655922dbcd2fe6b6ae72686	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=PROTOCOL_MAPPER; createTable tableName=PROTOCOL_MAPPER_CONFIG; createTable tableName=...		\N	4.23.2	\N	\N	4025833864
1.2.0.Beta1	psilva@redhat.com	META-INF/db2-jpa-changelog-1.2.0.Beta1.xml	2026-03-20 16:57:18.757827	6	MARK_RAN	9:543b5c9989f024fe35c6f6c5a97de88e	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=PROTOCOL_MAPPER; createTable tableName=PROTOCOL_MAPPER_CONFIG; createTable tableName=...		\N	4.23.2	\N	\N	4025833864
1.2.0.RC1	bburke@redhat.com	META-INF/jpa-changelog-1.2.0.CR1.xml	2026-03-20 16:57:19.315159	7	EXECUTED	9:765afebbe21cf5bbca048e632df38336	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=MIGRATION_MODEL; createTable tableName=IDENTITY_P...		\N	4.23.2	\N	\N	4025833864
1.2.0.RC1	bburke@redhat.com	META-INF/db2-jpa-changelog-1.2.0.CR1.xml	2026-03-20 16:57:19.386147	8	MARK_RAN	9:db4a145ba11a6fdaefb397f6dbf829a1	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=MIGRATION_MODEL; createTable tableName=IDENTITY_P...		\N	4.23.2	\N	\N	4025833864
1.2.0.Final	keycloak	META-INF/jpa-changelog-1.2.0.Final.xml	2026-03-20 16:57:19.414584	9	EXECUTED	9:9d05c7be10cdb873f8bcb41bc3a8ab23	update tableName=CLIENT; update tableName=CLIENT; update tableName=CLIENT		\N	4.23.2	\N	\N	4025833864
1.3.0	bburke@redhat.com	META-INF/jpa-changelog-1.3.0.xml	2026-03-20 16:57:19.902433	10	EXECUTED	9:18593702353128d53111f9b1ff0b82b8	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=ADMI...		\N	4.23.2	\N	\N	4025833864
1.4.0	bburke@redhat.com	META-INF/jpa-changelog-1.4.0.xml	2026-03-20 16:57:20.139624	11	EXECUTED	9:6122efe5f090e41a85c0f1c9e52cbb62	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.23.2	\N	\N	4025833864
1.4.0	bburke@redhat.com	META-INF/db2-jpa-changelog-1.4.0.xml	2026-03-20 16:57:20.172259	12	MARK_RAN	9:e1ff28bf7568451453f844c5d54bb0b5	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.23.2	\N	\N	4025833864
1.5.0	bburke@redhat.com	META-INF/jpa-changelog-1.5.0.xml	2026-03-20 16:57:20.24908	13	EXECUTED	9:7af32cd8957fbc069f796b61217483fd	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.23.2	\N	\N	4025833864
1.6.1_from15	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2026-03-20 16:57:20.350366	14	EXECUTED	9:6005e15e84714cd83226bf7879f54190	addColumn tableName=REALM; addColumn tableName=KEYCLOAK_ROLE; addColumn tableName=CLIENT; createTable tableName=OFFLINE_USER_SESSION; createTable tableName=OFFLINE_CLIENT_SESSION; addPrimaryKey constraintName=CONSTRAINT_OFFL_US_SES_PK2, tableName=...		\N	4.23.2	\N	\N	4025833864
1.6.1_from16-pre	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2026-03-20 16:57:20.360615	15	MARK_RAN	9:bf656f5a2b055d07f314431cae76f06c	delete tableName=OFFLINE_CLIENT_SESSION; delete tableName=OFFLINE_USER_SESSION		\N	4.23.2	\N	\N	4025833864
1.6.1_from16	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2026-03-20 16:57:20.37957	16	MARK_RAN	9:f8dadc9284440469dcf71e25ca6ab99b	dropPrimaryKey constraintName=CONSTRAINT_OFFLINE_US_SES_PK, tableName=OFFLINE_USER_SESSION; dropPrimaryKey constraintName=CONSTRAINT_OFFLINE_CL_SES_PK, tableName=OFFLINE_CLIENT_SESSION; addColumn tableName=OFFLINE_USER_SESSION; update tableName=OF...		\N	4.23.2	\N	\N	4025833864
1.6.1	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2026-03-20 16:57:20.391792	17	EXECUTED	9:d41d8cd98f00b204e9800998ecf8427e	empty		\N	4.23.2	\N	\N	4025833864
1.7.0	bburke@redhat.com	META-INF/jpa-changelog-1.7.0.xml	2026-03-20 16:57:20.586092	18	EXECUTED	9:3368ff0be4c2855ee2dd9ca813b38d8e	createTable tableName=KEYCLOAK_GROUP; createTable tableName=GROUP_ROLE_MAPPING; createTable tableName=GROUP_ATTRIBUTE; createTable tableName=USER_GROUP_MEMBERSHIP; createTable tableName=REALM_DEFAULT_GROUPS; addColumn tableName=IDENTITY_PROVIDER; ...		\N	4.23.2	\N	\N	4025833864
1.8.0	mposolda@redhat.com	META-INF/jpa-changelog-1.8.0.xml	2026-03-20 16:57:20.846063	19	EXECUTED	9:8ac2fb5dd030b24c0570a763ed75ed20	addColumn tableName=IDENTITY_PROVIDER; createTable tableName=CLIENT_TEMPLATE; createTable tableName=CLIENT_TEMPLATE_ATTRIBUTES; createTable tableName=TEMPLATE_SCOPE_MAPPING; dropNotNullConstraint columnName=CLIENT_ID, tableName=PROTOCOL_MAPPER; ad...		\N	4.23.2	\N	\N	4025833864
1.8.0-2	keycloak	META-INF/jpa-changelog-1.8.0.xml	2026-03-20 16:57:20.868743	20	EXECUTED	9:f91ddca9b19743db60e3057679810e6c	dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; update tableName=CREDENTIAL		\N	4.23.2	\N	\N	4025833864
1.8.0	mposolda@redhat.com	META-INF/db2-jpa-changelog-1.8.0.xml	2026-03-20 16:57:20.915401	21	MARK_RAN	9:831e82914316dc8a57dc09d755f23c51	addColumn tableName=IDENTITY_PROVIDER; createTable tableName=CLIENT_TEMPLATE; createTable tableName=CLIENT_TEMPLATE_ATTRIBUTES; createTable tableName=TEMPLATE_SCOPE_MAPPING; dropNotNullConstraint columnName=CLIENT_ID, tableName=PROTOCOL_MAPPER; ad...		\N	4.23.2	\N	\N	4025833864
1.8.0-2	keycloak	META-INF/db2-jpa-changelog-1.8.0.xml	2026-03-20 16:57:20.938811	22	MARK_RAN	9:f91ddca9b19743db60e3057679810e6c	dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; update tableName=CREDENTIAL		\N	4.23.2	\N	\N	4025833864
1.9.0	mposolda@redhat.com	META-INF/jpa-changelog-1.9.0.xml	2026-03-20 16:57:21.036593	23	EXECUTED	9:bc3d0f9e823a69dc21e23e94c7a94bb1	update tableName=REALM; update tableName=REALM; update tableName=REALM; update tableName=REALM; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=REALM; update tableName=REALM; customChange; dr...		\N	4.23.2	\N	\N	4025833864
1.9.1	keycloak	META-INF/jpa-changelog-1.9.1.xml	2026-03-20 16:57:21.054811	24	EXECUTED	9:c9999da42f543575ab790e76439a2679	modifyDataType columnName=PRIVATE_KEY, tableName=REALM; modifyDataType columnName=PUBLIC_KEY, tableName=REALM; modifyDataType columnName=CERTIFICATE, tableName=REALM		\N	4.23.2	\N	\N	4025833864
1.9.1	keycloak	META-INF/db2-jpa-changelog-1.9.1.xml	2026-03-20 16:57:21.062331	25	MARK_RAN	9:0d6c65c6f58732d81569e77b10ba301d	modifyDataType columnName=PRIVATE_KEY, tableName=REALM; modifyDataType columnName=CERTIFICATE, tableName=REALM		\N	4.23.2	\N	\N	4025833864
1.9.2	keycloak	META-INF/jpa-changelog-1.9.2.xml	2026-03-20 16:57:21.269558	26	EXECUTED	9:fc576660fc016ae53d2d4778d84d86d0	createIndex indexName=IDX_USER_EMAIL, tableName=USER_ENTITY; createIndex indexName=IDX_USER_ROLE_MAPPING, tableName=USER_ROLE_MAPPING; createIndex indexName=IDX_USER_GROUP_MAPPING, tableName=USER_GROUP_MEMBERSHIP; createIndex indexName=IDX_USER_CO...		\N	4.23.2	\N	\N	4025833864
authz-2.0.0	psilva@redhat.com	META-INF/jpa-changelog-authz-2.0.0.xml	2026-03-20 16:57:21.694969	27	EXECUTED	9:43ed6b0da89ff77206289e87eaa9c024	createTable tableName=RESOURCE_SERVER; addPrimaryKey constraintName=CONSTRAINT_FARS, tableName=RESOURCE_SERVER; addUniqueConstraint constraintName=UK_AU8TT6T700S9V50BU18WS5HA6, tableName=RESOURCE_SERVER; createTable tableName=RESOURCE_SERVER_RESOU...		\N	4.23.2	\N	\N	4025833864
authz-2.5.1	psilva@redhat.com	META-INF/jpa-changelog-authz-2.5.1.xml	2026-03-20 16:57:21.707107	28	EXECUTED	9:44bae577f551b3738740281eceb4ea70	update tableName=RESOURCE_SERVER_POLICY		\N	4.23.2	\N	\N	4025833864
2.1.0-KEYCLOAK-5461	bburke@redhat.com	META-INF/jpa-changelog-2.1.0.xml	2026-03-20 16:57:22.128808	29	EXECUTED	9:bd88e1f833df0420b01e114533aee5e8	createTable tableName=BROKER_LINK; createTable tableName=FED_USER_ATTRIBUTE; createTable tableName=FED_USER_CONSENT; createTable tableName=FED_USER_CONSENT_ROLE; createTable tableName=FED_USER_CONSENT_PROT_MAPPER; createTable tableName=FED_USER_CR...		\N	4.23.2	\N	\N	4025833864
2.2.0	bburke@redhat.com	META-INF/jpa-changelog-2.2.0.xml	2026-03-20 16:57:22.197555	30	EXECUTED	9:a7022af5267f019d020edfe316ef4371	addColumn tableName=ADMIN_EVENT_ENTITY; createTable tableName=CREDENTIAL_ATTRIBUTE; createTable tableName=FED_CREDENTIAL_ATTRIBUTE; modifyDataType columnName=VALUE, tableName=CREDENTIAL; addForeignKeyConstraint baseTableName=FED_CREDENTIAL_ATTRIBU...		\N	4.23.2	\N	\N	4025833864
2.3.0	bburke@redhat.com	META-INF/jpa-changelog-2.3.0.xml	2026-03-20 16:57:22.282592	31	EXECUTED	9:fc155c394040654d6a79227e56f5e25a	createTable tableName=FEDERATED_USER; addPrimaryKey constraintName=CONSTR_FEDERATED_USER, tableName=FEDERATED_USER; dropDefaultValue columnName=TOTP, tableName=USER_ENTITY; dropColumn columnName=TOTP, tableName=USER_ENTITY; addColumn tableName=IDE...		\N	4.23.2	\N	\N	4025833864
2.4.0	bburke@redhat.com	META-INF/jpa-changelog-2.4.0.xml	2026-03-20 16:57:22.293044	32	EXECUTED	9:eac4ffb2a14795e5dc7b426063e54d88	customChange		\N	4.23.2	\N	\N	4025833864
2.5.0	bburke@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2026-03-20 16:57:22.314264	33	EXECUTED	9:54937c05672568c4c64fc9524c1e9462	customChange; modifyDataType columnName=USER_ID, tableName=OFFLINE_USER_SESSION		\N	4.23.2	\N	\N	4025833864
2.5.0-unicode-oracle	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2026-03-20 16:57:22.35603	34	MARK_RAN	9:3a32bace77c84d7678d035a7f5a8084e	modifyDataType columnName=DESCRIPTION, tableName=AUTHENTICATION_FLOW; modifyDataType columnName=DESCRIPTION, tableName=CLIENT_TEMPLATE; modifyDataType columnName=DESCRIPTION, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=DESCRIPTION,...		\N	4.23.2	\N	\N	4025833864
2.5.0-unicode-other-dbs	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2026-03-20 16:57:22.57603	35	EXECUTED	9:33d72168746f81f98ae3a1e8e0ca3554	modifyDataType columnName=DESCRIPTION, tableName=AUTHENTICATION_FLOW; modifyDataType columnName=DESCRIPTION, tableName=CLIENT_TEMPLATE; modifyDataType columnName=DESCRIPTION, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=DESCRIPTION,...		\N	4.23.2	\N	\N	4025833864
2.5.0-duplicate-email-support	slawomir@dabek.name	META-INF/jpa-changelog-2.5.0.xml	2026-03-20 16:57:22.612389	36	EXECUTED	9:61b6d3d7a4c0e0024b0c839da283da0c	addColumn tableName=REALM		\N	4.23.2	\N	\N	4025833864
2.5.0-unique-group-names	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2026-03-20 16:57:22.646075	37	EXECUTED	9:8dcac7bdf7378e7d823cdfddebf72fda	addUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.23.2	\N	\N	4025833864
2.5.1	bburke@redhat.com	META-INF/jpa-changelog-2.5.1.xml	2026-03-20 16:57:22.662771	38	EXECUTED	9:a2b870802540cb3faa72098db5388af3	addColumn tableName=FED_USER_CONSENT		\N	4.23.2	\N	\N	4025833864
3.0.0	bburke@redhat.com	META-INF/jpa-changelog-3.0.0.xml	2026-03-20 16:57:22.684174	39	EXECUTED	9:132a67499ba24bcc54fb5cbdcfe7e4c0	addColumn tableName=IDENTITY_PROVIDER		\N	4.23.2	\N	\N	4025833864
3.2.0-fix	keycloak	META-INF/jpa-changelog-3.2.0.xml	2026-03-20 16:57:22.692635	40	MARK_RAN	9:938f894c032f5430f2b0fafb1a243462	addNotNullConstraint columnName=REALM_ID, tableName=CLIENT_INITIAL_ACCESS		\N	4.23.2	\N	\N	4025833864
3.2.0-fix-with-keycloak-5416	keycloak	META-INF/jpa-changelog-3.2.0.xml	2026-03-20 16:57:22.700694	41	MARK_RAN	9:845c332ff1874dc5d35974b0babf3006	dropIndex indexName=IDX_CLIENT_INIT_ACC_REALM, tableName=CLIENT_INITIAL_ACCESS; addNotNullConstraint columnName=REALM_ID, tableName=CLIENT_INITIAL_ACCESS; createIndex indexName=IDX_CLIENT_INIT_ACC_REALM, tableName=CLIENT_INITIAL_ACCESS		\N	4.23.2	\N	\N	4025833864
3.2.0-fix-offline-sessions	hmlnarik	META-INF/jpa-changelog-3.2.0.xml	2026-03-20 16:57:22.759109	42	EXECUTED	9:fc86359c079781adc577c5a217e4d04c	customChange		\N	4.23.2	\N	\N	4025833864
3.2.0-fixed	keycloak	META-INF/jpa-changelog-3.2.0.xml	2026-03-20 16:57:23.626641	43	EXECUTED	9:59a64800e3c0d09b825f8a3b444fa8f4	addColumn tableName=REALM; dropPrimaryKey constraintName=CONSTRAINT_OFFL_CL_SES_PK2, tableName=OFFLINE_CLIENT_SESSION; dropColumn columnName=CLIENT_SESSION_ID, tableName=OFFLINE_CLIENT_SESSION; addPrimaryKey constraintName=CONSTRAINT_OFFL_CL_SES_P...		\N	4.23.2	\N	\N	4025833864
3.3.0	keycloak	META-INF/jpa-changelog-3.3.0.xml	2026-03-20 16:57:23.661649	44	EXECUTED	9:d48d6da5c6ccf667807f633fe489ce88	addColumn tableName=USER_ENTITY		\N	4.23.2	\N	\N	4025833864
authz-3.4.0.CR1-resource-server-pk-change-part1	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-03-20 16:57:23.701843	45	EXECUTED	9:dde36f7973e80d71fceee683bc5d2951	addColumn tableName=RESOURCE_SERVER_POLICY; addColumn tableName=RESOURCE_SERVER_RESOURCE; addColumn tableName=RESOURCE_SERVER_SCOPE		\N	4.23.2	\N	\N	4025833864
authz-3.4.0.CR1-resource-server-pk-change-part2-KEYCLOAK-6095	hmlnarik@redhat.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-03-20 16:57:23.725262	46	EXECUTED	9:b855e9b0a406b34fa323235a0cf4f640	customChange		\N	4.23.2	\N	\N	4025833864
authz-3.4.0.CR1-resource-server-pk-change-part3-fixed	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-03-20 16:57:23.731496	47	MARK_RAN	9:51abbacd7b416c50c4421a8cabf7927e	dropIndex indexName=IDX_RES_SERV_POL_RES_SERV, tableName=RESOURCE_SERVER_POLICY; dropIndex indexName=IDX_RES_SRV_RES_RES_SRV, tableName=RESOURCE_SERVER_RESOURCE; dropIndex indexName=IDX_RES_SRV_SCOPE_RES_SRV, tableName=RESOURCE_SERVER_SCOPE		\N	4.23.2	\N	\N	4025833864
authz-3.4.0.CR1-resource-server-pk-change-part3-fixed-nodropindex	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-03-20 16:57:23.92536	48	EXECUTED	9:bdc99e567b3398bac83263d375aad143	addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, tableName=RESOURCE_SERVER_POLICY; addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, tableName=RESOURCE_SERVER_RESOURCE; addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, ...		\N	4.23.2	\N	\N	4025833864
authn-3.4.0.CR1-refresh-token-max-reuse	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-03-20 16:57:23.943187	49	EXECUTED	9:d198654156881c46bfba39abd7769e69	addColumn tableName=REALM		\N	4.23.2	\N	\N	4025833864
3.4.0	keycloak	META-INF/jpa-changelog-3.4.0.xml	2026-03-20 16:57:24.091446	50	EXECUTED	9:cfdd8736332ccdd72c5256ccb42335db	addPrimaryKey constraintName=CONSTRAINT_REALM_DEFAULT_ROLES, tableName=REALM_DEFAULT_ROLES; addPrimaryKey constraintName=CONSTRAINT_COMPOSITE_ROLE, tableName=COMPOSITE_ROLE; addPrimaryKey constraintName=CONSTR_REALM_DEFAULT_GROUPS, tableName=REALM...		\N	4.23.2	\N	\N	4025833864
3.4.0-KEYCLOAK-5230	hmlnarik@redhat.com	META-INF/jpa-changelog-3.4.0.xml	2026-03-20 16:57:24.193142	51	EXECUTED	9:7c84de3d9bd84d7f077607c1a4dcb714	createIndex indexName=IDX_FU_ATTRIBUTE, tableName=FED_USER_ATTRIBUTE; createIndex indexName=IDX_FU_CONSENT, tableName=FED_USER_CONSENT; createIndex indexName=IDX_FU_CONSENT_RU, tableName=FED_USER_CONSENT; createIndex indexName=IDX_FU_CREDENTIAL, t...		\N	4.23.2	\N	\N	4025833864
3.4.1	psilva@redhat.com	META-INF/jpa-changelog-3.4.1.xml	2026-03-20 16:57:24.210843	52	EXECUTED	9:5a6bb36cbefb6a9d6928452c0852af2d	modifyDataType columnName=VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	4025833864
3.4.2	keycloak	META-INF/jpa-changelog-3.4.2.xml	2026-03-20 16:57:24.219348	53	EXECUTED	9:8f23e334dbc59f82e0a328373ca6ced0	update tableName=REALM		\N	4.23.2	\N	\N	4025833864
3.4.2-KEYCLOAK-5172	mkanis@redhat.com	META-INF/jpa-changelog-3.4.2.xml	2026-03-20 16:57:24.22857	54	EXECUTED	9:9156214268f09d970cdf0e1564d866af	update tableName=CLIENT		\N	4.23.2	\N	\N	4025833864
4.0.0-KEYCLOAK-6335	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2026-03-20 16:57:24.25211	55	EXECUTED	9:db806613b1ed154826c02610b7dbdf74	createTable tableName=CLIENT_AUTH_FLOW_BINDINGS; addPrimaryKey constraintName=C_CLI_FLOW_BIND, tableName=CLIENT_AUTH_FLOW_BINDINGS		\N	4.23.2	\N	\N	4025833864
4.0.0-CLEANUP-UNUSED-TABLE	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2026-03-20 16:57:24.280073	56	EXECUTED	9:229a041fb72d5beac76bb94a5fa709de	dropTable tableName=CLIENT_IDENTITY_PROV_MAPPING		\N	4.23.2	\N	\N	4025833864
4.0.0-KEYCLOAK-6228	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2026-03-20 16:57:24.357818	57	EXECUTED	9:079899dade9c1e683f26b2aa9ca6ff04	dropUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHOGM8UEWRT, tableName=USER_CONSENT; dropNotNullConstraint columnName=CLIENT_ID, tableName=USER_CONSENT; addColumn tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHO...		\N	4.23.2	\N	\N	4025833864
4.0.0-KEYCLOAK-5579-fixed	mposolda@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2026-03-20 16:57:24.772075	58	EXECUTED	9:139b79bcbbfe903bb1c2d2a4dbf001d9	dropForeignKeyConstraint baseTableName=CLIENT_TEMPLATE_ATTRIBUTES, constraintName=FK_CL_TEMPL_ATTR_TEMPL; renameTable newTableName=CLIENT_SCOPE_ATTRIBUTES, oldTableName=CLIENT_TEMPLATE_ATTRIBUTES; renameColumn newColumnName=SCOPE_ID, oldColumnName...		\N	4.23.2	\N	\N	4025833864
authz-4.0.0.CR1	psilva@redhat.com	META-INF/jpa-changelog-authz-4.0.0.CR1.xml	2026-03-20 16:57:24.942764	59	EXECUTED	9:b55738ad889860c625ba2bf483495a04	createTable tableName=RESOURCE_SERVER_PERM_TICKET; addPrimaryKey constraintName=CONSTRAINT_FAPMT, tableName=RESOURCE_SERVER_PERM_TICKET; addForeignKeyConstraint baseTableName=RESOURCE_SERVER_PERM_TICKET, constraintName=FK_FRSRHO213XCX4WNKOG82SSPMT...		\N	4.23.2	\N	\N	4025833864
authz-4.0.0.Beta3	psilva@redhat.com	META-INF/jpa-changelog-authz-4.0.0.Beta3.xml	2026-03-20 16:57:24.973104	60	EXECUTED	9:e0057eac39aa8fc8e09ac6cfa4ae15fe	addColumn tableName=RESOURCE_SERVER_POLICY; addColumn tableName=RESOURCE_SERVER_PERM_TICKET; addForeignKeyConstraint baseTableName=RESOURCE_SERVER_PERM_TICKET, constraintName=FK_FRSRPO2128CX4WNKOG82SSRFY, referencedTableName=RESOURCE_SERVER_POLICY		\N	4.23.2	\N	\N	4025833864
authz-4.2.0.Final	mhajas@redhat.com	META-INF/jpa-changelog-authz-4.2.0.Final.xml	2026-03-20 16:57:24.996074	61	EXECUTED	9:42a33806f3a0443fe0e7feeec821326c	createTable tableName=RESOURCE_URIS; addForeignKeyConstraint baseTableName=RESOURCE_URIS, constraintName=FK_RESOURCE_SERVER_URIS, referencedTableName=RESOURCE_SERVER_RESOURCE; customChange; dropColumn columnName=URI, tableName=RESOURCE_SERVER_RESO...		\N	4.23.2	\N	\N	4025833864
authz-4.2.0.Final-KEYCLOAK-9944	hmlnarik@redhat.com	META-INF/jpa-changelog-authz-4.2.0.Final.xml	2026-03-20 16:57:25.011005	62	EXECUTED	9:9968206fca46eecc1f51db9c024bfe56	addPrimaryKey constraintName=CONSTRAINT_RESOUR_URIS_PK, tableName=RESOURCE_URIS		\N	4.23.2	\N	\N	4025833864
4.2.0-KEYCLOAK-6313	wadahiro@gmail.com	META-INF/jpa-changelog-4.2.0.xml	2026-03-20 16:57:25.024146	63	EXECUTED	9:92143a6daea0a3f3b8f598c97ce55c3d	addColumn tableName=REQUIRED_ACTION_PROVIDER		\N	4.23.2	\N	\N	4025833864
4.3.0-KEYCLOAK-7984	wadahiro@gmail.com	META-INF/jpa-changelog-4.3.0.xml	2026-03-20 16:57:25.037495	64	EXECUTED	9:82bab26a27195d889fb0429003b18f40	update tableName=REQUIRED_ACTION_PROVIDER		\N	4.23.2	\N	\N	4025833864
4.6.0-KEYCLOAK-7950	psilva@redhat.com	META-INF/jpa-changelog-4.6.0.xml	2026-03-20 16:57:25.050181	65	EXECUTED	9:e590c88ddc0b38b0ae4249bbfcb5abc3	update tableName=RESOURCE_SERVER_RESOURCE		\N	4.23.2	\N	\N	4025833864
4.6.0-KEYCLOAK-8377	keycloak	META-INF/jpa-changelog-4.6.0.xml	2026-03-20 16:57:25.124317	66	EXECUTED	9:5c1f475536118dbdc38d5d7977950cc0	createTable tableName=ROLE_ATTRIBUTE; addPrimaryKey constraintName=CONSTRAINT_ROLE_ATTRIBUTE_PK, tableName=ROLE_ATTRIBUTE; addForeignKeyConstraint baseTableName=ROLE_ATTRIBUTE, constraintName=FK_ROLE_ATTRIBUTE_ID, referencedTableName=KEYCLOAK_ROLE...		\N	4.23.2	\N	\N	4025833864
4.6.0-KEYCLOAK-8555	gideonray@gmail.com	META-INF/jpa-changelog-4.6.0.xml	2026-03-20 16:57:25.14345	67	EXECUTED	9:e7c9f5f9c4d67ccbbcc215440c718a17	createIndex indexName=IDX_COMPONENT_PROVIDER_TYPE, tableName=COMPONENT		\N	4.23.2	\N	\N	4025833864
4.7.0-KEYCLOAK-1267	sguilhen@redhat.com	META-INF/jpa-changelog-4.7.0.xml	2026-03-20 16:57:25.154647	68	EXECUTED	9:88e0bfdda924690d6f4e430c53447dd5	addColumn tableName=REALM		\N	4.23.2	\N	\N	4025833864
4.7.0-KEYCLOAK-7275	keycloak	META-INF/jpa-changelog-4.7.0.xml	2026-03-20 16:57:25.184294	69	EXECUTED	9:f53177f137e1c46b6a88c59ec1cb5218	renameColumn newColumnName=CREATED_ON, oldColumnName=LAST_SESSION_REFRESH, tableName=OFFLINE_USER_SESSION; addNotNullConstraint columnName=CREATED_ON, tableName=OFFLINE_USER_SESSION; addColumn tableName=OFFLINE_USER_SESSION; customChange; createIn...		\N	4.23.2	\N	\N	4025833864
4.8.0-KEYCLOAK-8835	sguilhen@redhat.com	META-INF/jpa-changelog-4.8.0.xml	2026-03-20 16:57:25.201399	70	EXECUTED	9:a74d33da4dc42a37ec27121580d1459f	addNotNullConstraint columnName=SSO_MAX_LIFESPAN_REMEMBER_ME, tableName=REALM; addNotNullConstraint columnName=SSO_IDLE_TIMEOUT_REMEMBER_ME, tableName=REALM		\N	4.23.2	\N	\N	4025833864
authz-7.0.0-KEYCLOAK-10443	psilva@redhat.com	META-INF/jpa-changelog-authz-7.0.0.xml	2026-03-20 16:57:25.213577	71	EXECUTED	9:fd4ade7b90c3b67fae0bfcfcb42dfb5f	addColumn tableName=RESOURCE_SERVER		\N	4.23.2	\N	\N	4025833864
8.0.0-adding-credential-columns	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-03-20 16:57:25.234189	72	EXECUTED	9:aa072ad090bbba210d8f18781b8cebf4	addColumn tableName=CREDENTIAL; addColumn tableName=FED_USER_CREDENTIAL		\N	4.23.2	\N	\N	4025833864
8.0.0-updating-credential-data-not-oracle-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-03-20 16:57:25.265371	73	EXECUTED	9:1ae6be29bab7c2aa376f6983b932be37	update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL		\N	4.23.2	\N	\N	4025833864
8.0.0-updating-credential-data-oracle-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-03-20 16:57:25.278457	74	MARK_RAN	9:14706f286953fc9a25286dbd8fb30d97	update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL		\N	4.23.2	\N	\N	4025833864
8.0.0-credential-cleanup-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-03-20 16:57:25.331051	75	EXECUTED	9:2b9cc12779be32c5b40e2e67711a218b	dropDefaultValue columnName=COUNTER, tableName=CREDENTIAL; dropDefaultValue columnName=DIGITS, tableName=CREDENTIAL; dropDefaultValue columnName=PERIOD, tableName=CREDENTIAL; dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; dropColumn ...		\N	4.23.2	\N	\N	4025833864
8.0.0-resource-tag-support	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-03-20 16:57:25.34521	76	EXECUTED	9:91fa186ce7a5af127a2d7a91ee083cc5	addColumn tableName=MIGRATION_MODEL; createIndex indexName=IDX_UPDATE_TIME, tableName=MIGRATION_MODEL		\N	4.23.2	\N	\N	4025833864
9.0.0-always-display-client	keycloak	META-INF/jpa-changelog-9.0.0.xml	2026-03-20 16:57:25.352733	77	EXECUTED	9:6335e5c94e83a2639ccd68dd24e2e5ad	addColumn tableName=CLIENT		\N	4.23.2	\N	\N	4025833864
9.0.0-drop-constraints-for-column-increase	keycloak	META-INF/jpa-changelog-9.0.0.xml	2026-03-20 16:57:25.355882	78	MARK_RAN	9:6bdb5658951e028bfe16fa0a8228b530	dropUniqueConstraint constraintName=UK_FRSR6T700S9V50BU18WS5PMT, tableName=RESOURCE_SERVER_PERM_TICKET; dropUniqueConstraint constraintName=UK_FRSR6T700S9V50BU18WS5HA6, tableName=RESOURCE_SERVER_RESOURCE; dropPrimaryKey constraintName=CONSTRAINT_O...		\N	4.23.2	\N	\N	4025833864
9.0.0-increase-column-size-federated-fk	keycloak	META-INF/jpa-changelog-9.0.0.xml	2026-03-20 16:57:25.419686	79	EXECUTED	9:d5bc15a64117ccad481ce8792d4c608f	modifyDataType columnName=CLIENT_ID, tableName=FED_USER_CONSENT; modifyDataType columnName=CLIENT_REALM_CONSTRAINT, tableName=KEYCLOAK_ROLE; modifyDataType columnName=OWNER, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=CLIENT_ID, ta...		\N	4.23.2	\N	\N	4025833864
9.0.0-recreate-constraints-after-column-increase	keycloak	META-INF/jpa-changelog-9.0.0.xml	2026-03-20 16:57:25.427696	80	MARK_RAN	9:077cba51999515f4d3e7ad5619ab592c	addNotNullConstraint columnName=CLIENT_ID, tableName=OFFLINE_CLIENT_SESSION; addNotNullConstraint columnName=OWNER, tableName=RESOURCE_SERVER_PERM_TICKET; addNotNullConstraint columnName=REQUESTER, tableName=RESOURCE_SERVER_PERM_TICKET; addNotNull...		\N	4.23.2	\N	\N	4025833864
9.0.1-add-index-to-client.client_id	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-03-20 16:57:25.448104	81	EXECUTED	9:be969f08a163bf47c6b9e9ead8ac2afb	createIndex indexName=IDX_CLIENT_ID, tableName=CLIENT		\N	4.23.2	\N	\N	4025833864
9.0.1-KEYCLOAK-12579-drop-constraints	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-03-20 16:57:25.451041	82	MARK_RAN	9:6d3bb4408ba5a72f39bd8a0b301ec6e3	dropUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.23.2	\N	\N	4025833864
9.0.1-KEYCLOAK-12579-add-not-null-constraint	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-03-20 16:57:25.465318	83	EXECUTED	9:966bda61e46bebf3cc39518fbed52fa7	addNotNullConstraint columnName=PARENT_GROUP, tableName=KEYCLOAK_GROUP		\N	4.23.2	\N	\N	4025833864
9.0.1-KEYCLOAK-12579-recreate-constraints	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-03-20 16:57:25.468707	84	MARK_RAN	9:8dcac7bdf7378e7d823cdfddebf72fda	addUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.23.2	\N	\N	4025833864
9.0.1-add-index-to-events	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-03-20 16:57:25.484351	85	EXECUTED	9:7d93d602352a30c0c317e6a609b56599	createIndex indexName=IDX_EVENT_TIME, tableName=EVENT_ENTITY		\N	4.23.2	\N	\N	4025833864
map-remove-ri	keycloak	META-INF/jpa-changelog-11.0.0.xml	2026-03-20 16:57:25.508092	86	EXECUTED	9:71c5969e6cdd8d7b6f47cebc86d37627	dropForeignKeyConstraint baseTableName=REALM, constraintName=FK_TRAF444KK6QRKMS7N56AIWQ5Y; dropForeignKeyConstraint baseTableName=KEYCLOAK_ROLE, constraintName=FK_KJHO5LE2C0RAL09FL8CM9WFW9		\N	4.23.2	\N	\N	4025833864
map-remove-ri	keycloak	META-INF/jpa-changelog-12.0.0.xml	2026-03-20 16:57:25.534319	87	EXECUTED	9:a9ba7d47f065f041b7da856a81762021	dropForeignKeyConstraint baseTableName=REALM_DEFAULT_GROUPS, constraintName=FK_DEF_GROUPS_GROUP; dropForeignKeyConstraint baseTableName=REALM_DEFAULT_ROLES, constraintName=FK_H4WPD7W4HSOOLNI3H0SW7BTJE; dropForeignKeyConstraint baseTableName=CLIENT...		\N	4.23.2	\N	\N	4025833864
12.1.0-add-realm-localization-table	keycloak	META-INF/jpa-changelog-12.0.0.xml	2026-03-20 16:57:25.557226	88	EXECUTED	9:fffabce2bc01e1a8f5110d5278500065	createTable tableName=REALM_LOCALIZATIONS; addPrimaryKey tableName=REALM_LOCALIZATIONS		\N	4.23.2	\N	\N	4025833864
default-roles	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-03-20 16:57:25.574672	89	EXECUTED	9:fa8a5b5445e3857f4b010bafb5009957	addColumn tableName=REALM; customChange		\N	4.23.2	\N	\N	4025833864
default-roles-cleanup	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-03-20 16:57:25.613481	90	EXECUTED	9:67ac3241df9a8582d591c5ed87125f39	dropTable tableName=REALM_DEFAULT_ROLES; dropTable tableName=CLIENT_DEFAULT_ROLES		\N	4.23.2	\N	\N	4025833864
13.0.0-KEYCLOAK-16844	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-03-20 16:57:25.633752	91	EXECUTED	9:ad1194d66c937e3ffc82386c050ba089	createIndex indexName=IDX_OFFLINE_USS_PRELOAD, tableName=OFFLINE_USER_SESSION		\N	4.23.2	\N	\N	4025833864
map-remove-ri-13.0.0	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-03-20 16:57:25.677976	92	EXECUTED	9:d9be619d94af5a2f5d07b9f003543b91	dropForeignKeyConstraint baseTableName=DEFAULT_CLIENT_SCOPE, constraintName=FK_R_DEF_CLI_SCOPE_SCOPE; dropForeignKeyConstraint baseTableName=CLIENT_SCOPE_CLIENT, constraintName=FK_C_CLI_SCOPE_SCOPE; dropForeignKeyConstraint baseTableName=CLIENT_SC...		\N	4.23.2	\N	\N	4025833864
13.0.0-KEYCLOAK-17992-drop-constraints	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-03-20 16:57:25.681157	93	MARK_RAN	9:544d201116a0fcc5a5da0925fbbc3bde	dropPrimaryKey constraintName=C_CLI_SCOPE_BIND, tableName=CLIENT_SCOPE_CLIENT; dropIndex indexName=IDX_CLSCOPE_CL, tableName=CLIENT_SCOPE_CLIENT; dropIndex indexName=IDX_CL_CLSCOPE, tableName=CLIENT_SCOPE_CLIENT		\N	4.23.2	\N	\N	4025833864
13.0.0-increase-column-size-federated	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-03-20 16:57:25.707565	94	EXECUTED	9:43c0c1055b6761b4b3e89de76d612ccf	modifyDataType columnName=CLIENT_ID, tableName=CLIENT_SCOPE_CLIENT; modifyDataType columnName=SCOPE_ID, tableName=CLIENT_SCOPE_CLIENT		\N	4.23.2	\N	\N	4025833864
13.0.0-KEYCLOAK-17992-recreate-constraints	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-03-20 16:57:25.718144	95	MARK_RAN	9:8bd711fd0330f4fe980494ca43ab1139	addNotNullConstraint columnName=CLIENT_ID, tableName=CLIENT_SCOPE_CLIENT; addNotNullConstraint columnName=SCOPE_ID, tableName=CLIENT_SCOPE_CLIENT; addPrimaryKey constraintName=C_CLI_SCOPE_BIND, tableName=CLIENT_SCOPE_CLIENT; createIndex indexName=...		\N	4.23.2	\N	\N	4025833864
json-string-accomodation-fixed	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-03-20 16:57:25.746409	96	EXECUTED	9:e07d2bc0970c348bb06fb63b1f82ddbf	addColumn tableName=REALM_ATTRIBUTE; update tableName=REALM_ATTRIBUTE; dropColumn columnName=VALUE, tableName=REALM_ATTRIBUTE; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=REALM_ATTRIBUTE		\N	4.23.2	\N	\N	4025833864
14.0.0-KEYCLOAK-11019	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-03-20 16:57:25.805195	97	EXECUTED	9:24fb8611e97f29989bea412aa38d12b7	createIndex indexName=IDX_OFFLINE_CSS_PRELOAD, tableName=OFFLINE_CLIENT_SESSION; createIndex indexName=IDX_OFFLINE_USS_BY_USER, tableName=OFFLINE_USER_SESSION; createIndex indexName=IDX_OFFLINE_USS_BY_USERSESS, tableName=OFFLINE_USER_SESSION		\N	4.23.2	\N	\N	4025833864
14.0.0-KEYCLOAK-18286	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-03-20 16:57:25.810689	98	MARK_RAN	9:259f89014ce2506ee84740cbf7163aa7	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	4025833864
14.0.0-KEYCLOAK-18286-revert	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-03-20 16:57:25.839712	99	MARK_RAN	9:04baaf56c116ed19951cbc2cca584022	dropIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	4025833864
14.0.0-KEYCLOAK-18286-supported-dbs	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-03-20 16:57:25.857642	100	EXECUTED	9:60ca84a0f8c94ec8c3504a5a3bc88ee8	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	4025833864
14.0.0-KEYCLOAK-18286-unsupported-dbs	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-03-20 16:57:25.861614	101	MARK_RAN	9:d3d977031d431db16e2c181ce49d73e9	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	4025833864
KEYCLOAK-17267-add-index-to-user-attributes	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-03-20 16:57:25.878891	102	EXECUTED	9:0b305d8d1277f3a89a0a53a659ad274c	createIndex indexName=IDX_USER_ATTRIBUTE_NAME, tableName=USER_ATTRIBUTE		\N	4.23.2	\N	\N	4025833864
KEYCLOAK-18146-add-saml-art-binding-identifier	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-03-20 16:57:25.892702	103	EXECUTED	9:2c374ad2cdfe20e2905a84c8fac48460	customChange		\N	4.23.2	\N	\N	4025833864
15.0.0-KEYCLOAK-18467	keycloak	META-INF/jpa-changelog-15.0.0.xml	2026-03-20 16:57:25.938897	104	EXECUTED	9:47a760639ac597360a8219f5b768b4de	addColumn tableName=REALM_LOCALIZATIONS; update tableName=REALM_LOCALIZATIONS; dropColumn columnName=TEXTS, tableName=REALM_LOCALIZATIONS; renameColumn newColumnName=TEXTS, oldColumnName=TEXTS_NEW, tableName=REALM_LOCALIZATIONS; addNotNullConstrai...		\N	4.23.2	\N	\N	4025833864
17.0.0-9562	keycloak	META-INF/jpa-changelog-17.0.0.xml	2026-03-20 16:57:25.968573	105	EXECUTED	9:a6272f0576727dd8cad2522335f5d99e	createIndex indexName=IDX_USER_SERVICE_ACCOUNT, tableName=USER_ENTITY		\N	4.23.2	\N	\N	4025833864
18.0.0-10625-IDX_ADMIN_EVENT_TIME	keycloak	META-INF/jpa-changelog-18.0.0.xml	2026-03-20 16:57:26.012323	106	EXECUTED	9:015479dbd691d9cc8669282f4828c41d	createIndex indexName=IDX_ADMIN_EVENT_TIME, tableName=ADMIN_EVENT_ENTITY		\N	4.23.2	\N	\N	4025833864
19.0.0-10135	keycloak	META-INF/jpa-changelog-19.0.0.xml	2026-03-20 16:57:26.033011	107	EXECUTED	9:9518e495fdd22f78ad6425cc30630221	customChange		\N	4.23.2	\N	\N	4025833864
20.0.0-12964-supported-dbs	keycloak	META-INF/jpa-changelog-20.0.0.xml	2026-03-20 16:57:26.062817	108	EXECUTED	9:e5f243877199fd96bcc842f27a1656ac	createIndex indexName=IDX_GROUP_ATT_BY_NAME_VALUE, tableName=GROUP_ATTRIBUTE		\N	4.23.2	\N	\N	4025833864
20.0.0-12964-unsupported-dbs	keycloak	META-INF/jpa-changelog-20.0.0.xml	2026-03-20 16:57:26.069669	109	MARK_RAN	9:1a6fcaa85e20bdeae0a9ce49b41946a5	createIndex indexName=IDX_GROUP_ATT_BY_NAME_VALUE, tableName=GROUP_ATTRIBUTE		\N	4.23.2	\N	\N	4025833864
client-attributes-string-accomodation-fixed	keycloak	META-INF/jpa-changelog-20.0.0.xml	2026-03-20 16:57:26.100596	110	EXECUTED	9:3f332e13e90739ed0c35b0b25b7822ca	addColumn tableName=CLIENT_ATTRIBUTES; update tableName=CLIENT_ATTRIBUTES; dropColumn columnName=VALUE, tableName=CLIENT_ATTRIBUTES; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	4025833864
21.0.2-17277	keycloak	META-INF/jpa-changelog-21.0.2.xml	2026-03-20 16:57:26.113166	111	EXECUTED	9:7ee1f7a3fb8f5588f171fb9a6ab623c0	customChange		\N	4.23.2	\N	\N	4025833864
21.1.0-19404	keycloak	META-INF/jpa-changelog-21.1.0.xml	2026-03-20 16:57:26.192878	112	EXECUTED	9:3d7e830b52f33676b9d64f7f2b2ea634	modifyDataType columnName=DECISION_STRATEGY, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=LOGIC, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=POLICY_ENFORCE_MODE, tableName=RESOURCE_SERVER		\N	4.23.2	\N	\N	4025833864
21.1.0-19404-2	keycloak	META-INF/jpa-changelog-21.1.0.xml	2026-03-20 16:57:26.198282	113	MARK_RAN	9:627d032e3ef2c06c0e1f73d2ae25c26c	addColumn tableName=RESOURCE_SERVER_POLICY; update tableName=RESOURCE_SERVER_POLICY; dropColumn columnName=DECISION_STRATEGY, tableName=RESOURCE_SERVER_POLICY; renameColumn newColumnName=DECISION_STRATEGY, oldColumnName=DECISION_STRATEGY_NEW, tabl...		\N	4.23.2	\N	\N	4025833864
22.0.0-17484-updated	keycloak	META-INF/jpa-changelog-22.0.0.xml	2026-03-20 16:57:26.211855	114	EXECUTED	9:90af0bfd30cafc17b9f4d6eccd92b8b3	customChange		\N	4.23.2	\N	\N	4025833864
22.0.5-24031	keycloak	META-INF/jpa-changelog-22.0.0.xml	2026-03-20 16:57:26.214752	115	MARK_RAN	9:a60d2d7b315ec2d3eba9e2f145f9df28	customChange		\N	4.23.2	\N	\N	4025833864
23.0.0-12062	keycloak	META-INF/jpa-changelog-23.0.0.xml	2026-03-20 16:57:26.229834	116	EXECUTED	9:2168fbe728fec46ae9baf15bf80927b8	addColumn tableName=COMPONENT_CONFIG; update tableName=COMPONENT_CONFIG; dropColumn columnName=VALUE, tableName=COMPONENT_CONFIG; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=COMPONENT_CONFIG		\N	4.23.2	\N	\N	4025833864
23.0.0-17258	keycloak	META-INF/jpa-changelog-23.0.0.xml	2026-03-20 16:57:26.237198	117	EXECUTED	9:36506d679a83bbfda85a27ea1864dca8	addColumn tableName=EVENT_ENTITY		\N	4.23.2	\N	\N	4025833864
\.


--
-- Data for Name: databasechangeloglock; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.databasechangeloglock (id, locked, lockgranted, lockedby) FROM stdin;
1	f	\N	\N
1000	f	\N	\N
1001	f	\N	\N
\.


--
-- Data for Name: default_client_scope; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.default_client_scope (realm_id, scope_id, default_scope) FROM stdin;
37d4f45c-5459-45ea-ba77-f357d838b481	5c6dac2e-8c8c-4c30-9455-1129e4e45e6f	f
37d4f45c-5459-45ea-ba77-f357d838b481	4952acf1-ac9c-4123-8df9-ab513dc0164b	t
37d4f45c-5459-45ea-ba77-f357d838b481	f880ba2e-8945-4c29-97e6-e5911922f314	t
37d4f45c-5459-45ea-ba77-f357d838b481	8a47ad5b-8116-486b-977c-0d612a7815d4	t
37d4f45c-5459-45ea-ba77-f357d838b481	a7b48a70-686e-49a7-ac3f-f99f219ccae1	f
37d4f45c-5459-45ea-ba77-f357d838b481	5cda217f-11e2-4ac1-abb7-541a4b1d5f79	f
37d4f45c-5459-45ea-ba77-f357d838b481	dd5695cb-c0a5-4987-81fa-847d2c021445	t
37d4f45c-5459-45ea-ba77-f357d838b481	0d6c0dd6-c850-467f-9f7c-3f4fdee09baf	t
37d4f45c-5459-45ea-ba77-f357d838b481	111f22fc-1c5c-4c51-945e-62a7c15d14b9	f
37d4f45c-5459-45ea-ba77-f357d838b481	2e80cdca-362b-4155-a2b4-b956fafd7ba4	t
1ba5f144-55a1-4b23-af4d-e008b25938c4	a65df738-2dca-4a3a-8215-7f62472a7860	f
1ba5f144-55a1-4b23-af4d-e008b25938c4	b92effdf-b3ba-4dc7-867b-b2fa2ecf3dd3	t
1ba5f144-55a1-4b23-af4d-e008b25938c4	eb1d8618-0425-49c2-8440-3640929e6055	t
1ba5f144-55a1-4b23-af4d-e008b25938c4	3f31ad81-903b-4f90-b901-13725d6c7fba	t
1ba5f144-55a1-4b23-af4d-e008b25938c4	46a4d283-4df3-4b93-91bf-7b604fb4f067	f
1ba5f144-55a1-4b23-af4d-e008b25938c4	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b	f
1ba5f144-55a1-4b23-af4d-e008b25938c4	a6d6f071-ad47-4e09-80af-71511f0f9437	t
1ba5f144-55a1-4b23-af4d-e008b25938c4	e17d338d-057a-478a-a92d-725096fa1316	t
1ba5f144-55a1-4b23-af4d-e008b25938c4	3112d570-9214-40db-b6f2-9fb13cfe1019	f
1ba5f144-55a1-4b23-af4d-e008b25938c4	6dc83670-e528-40ef-8705-cc99f05f6b21	t
\.


--
-- Data for Name: event_entity; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.event_entity (id, client_id, details_json, error, ip_address, realm_id, session_id, event_time, type, user_id, details_json_long_value) FROM stdin;
\.


--
-- Data for Name: fed_user_attribute; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.fed_user_attribute (id, name, user_id, realm_id, storage_provider_id, value) FROM stdin;
\.


--
-- Data for Name: fed_user_consent; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.fed_user_consent (id, client_id, user_id, realm_id, storage_provider_id, created_date, last_updated_date, client_storage_provider, external_client_id) FROM stdin;
\.


--
-- Data for Name: fed_user_consent_cl_scope; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.fed_user_consent_cl_scope (user_consent_id, scope_id) FROM stdin;
\.


--
-- Data for Name: fed_user_credential; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.fed_user_credential (id, salt, type, created_date, user_id, realm_id, storage_provider_id, user_label, secret_data, credential_data, priority) FROM stdin;
\.


--
-- Data for Name: fed_user_group_membership; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.fed_user_group_membership (group_id, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: fed_user_required_action; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.fed_user_required_action (required_action, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: fed_user_role_mapping; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.fed_user_role_mapping (role_id, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: federated_identity; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.federated_identity (identity_provider, realm_id, federated_user_id, federated_username, token, user_id) FROM stdin;
\.


--
-- Data for Name: federated_user; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.federated_user (id, storage_provider_id, realm_id) FROM stdin;
\.


--
-- Data for Name: group_attribute; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.group_attribute (id, name, value, group_id) FROM stdin;
\.


--
-- Data for Name: group_role_mapping; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.group_role_mapping (role_id, group_id) FROM stdin;
\.


--
-- Data for Name: identity_provider; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.identity_provider (internal_id, enabled, provider_alias, provider_id, store_token, authenticate_by_default, realm_id, add_token_role, trust_email, first_broker_login_flow_id, post_broker_login_flow_id, provider_display_name, link_only) FROM stdin;
\.


--
-- Data for Name: identity_provider_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.identity_provider_config (identity_provider_id, value, name) FROM stdin;
\.


--
-- Data for Name: identity_provider_mapper; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.identity_provider_mapper (id, name, idp_alias, idp_mapper_name, realm_id) FROM stdin;
\.


--
-- Data for Name: idp_mapper_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.idp_mapper_config (idp_mapper_id, value, name) FROM stdin;
\.


--
-- Data for Name: keycloak_group; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.keycloak_group (id, name, parent_group, realm_id) FROM stdin;
\.


--
-- Data for Name: keycloak_role; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) FROM stdin;
f4b25e78-4855-4067-b145-8f3b818ff133	37d4f45c-5459-45ea-ba77-f357d838b481	f	${role_default-roles}	default-roles-master	37d4f45c-5459-45ea-ba77-f357d838b481	\N	\N
52674046-e0f2-41b7-a0f7-0e85fd228739	37d4f45c-5459-45ea-ba77-f357d838b481	f	${role_admin}	admin	37d4f45c-5459-45ea-ba77-f357d838b481	\N	\N
a490a18a-b722-4361-9221-82ade82ba78b	37d4f45c-5459-45ea-ba77-f357d838b481	f	${role_create-realm}	create-realm	37d4f45c-5459-45ea-ba77-f357d838b481	\N	\N
9f2d1334-6b26-4c4f-a800-ab2c2165f553	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_create-client}	create-client	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
0123de95-64e7-4206-ae77-73056c9aa1ca	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_view-realm}	view-realm	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
5dbe8b00-fae4-4871-865f-ffa411b40065	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_view-users}	view-users	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
36c10cf7-cca0-4132-9067-9bb06957cdce	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_view-clients}	view-clients	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
cc8c3c5d-c05f-4c7a-b361-0af28e0dd0f8	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_view-events}	view-events	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
b5852679-4594-47d2-b3f2-144bdc2f915e	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_view-identity-providers}	view-identity-providers	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
8994ce4f-67c8-408e-8a75-9d7764bb35a4	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_view-authorization}	view-authorization	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
00d52a0e-2469-4e91-b877-3359ecc93d6c	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_manage-realm}	manage-realm	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
6d6c707f-f2e3-4835-84ee-0539f7eca812	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_manage-users}	manage-users	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
b9e78440-4ebe-4103-a2c8-faa2a302dedb	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_manage-clients}	manage-clients	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
3d1f8c64-0d1c-480d-b948-90648e404e8e	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_manage-events}	manage-events	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
4de2ae0b-ae22-4b2c-860a-2a4ba8b0784e	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_manage-identity-providers}	manage-identity-providers	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
d3301809-851a-4200-8312-f15879d32832	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_manage-authorization}	manage-authorization	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
a858376f-17d6-4553-8812-c60f20193ece	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_query-users}	query-users	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
32eb6b84-2228-4ba7-9546-53592cbf6c5f	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_query-clients}	query-clients	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
b2368af2-6817-4f86-8600-99e3d0a73234	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_query-realms}	query-realms	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
bfb9a8db-786d-4970-adf8-a673e25b5d28	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_query-groups}	query-groups	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
216ead0d-36c5-41ca-b5a6-3953edeb2744	a5382454-6800-48d0-a433-97addb5a3d57	t	${role_view-profile}	view-profile	37d4f45c-5459-45ea-ba77-f357d838b481	a5382454-6800-48d0-a433-97addb5a3d57	\N
7aa8f928-bfb3-486c-9d94-ddbbf8464e13	a5382454-6800-48d0-a433-97addb5a3d57	t	${role_manage-account}	manage-account	37d4f45c-5459-45ea-ba77-f357d838b481	a5382454-6800-48d0-a433-97addb5a3d57	\N
92da5dc5-492b-45b5-afb5-7d2188138ac1	a5382454-6800-48d0-a433-97addb5a3d57	t	${role_manage-account-links}	manage-account-links	37d4f45c-5459-45ea-ba77-f357d838b481	a5382454-6800-48d0-a433-97addb5a3d57	\N
6764df74-c0d6-4604-85c4-d71dd0bd1900	a5382454-6800-48d0-a433-97addb5a3d57	t	${role_view-applications}	view-applications	37d4f45c-5459-45ea-ba77-f357d838b481	a5382454-6800-48d0-a433-97addb5a3d57	\N
b5e6872a-4061-4533-9734-a2943ec00494	a5382454-6800-48d0-a433-97addb5a3d57	t	${role_view-consent}	view-consent	37d4f45c-5459-45ea-ba77-f357d838b481	a5382454-6800-48d0-a433-97addb5a3d57	\N
4214d7f6-6f0f-4ff3-a7cc-bb3ce16b3d71	a5382454-6800-48d0-a433-97addb5a3d57	t	${role_manage-consent}	manage-consent	37d4f45c-5459-45ea-ba77-f357d838b481	a5382454-6800-48d0-a433-97addb5a3d57	\N
e64d0f6c-5920-4146-ba9f-9f8d09ea2cb3	a5382454-6800-48d0-a433-97addb5a3d57	t	${role_view-groups}	view-groups	37d4f45c-5459-45ea-ba77-f357d838b481	a5382454-6800-48d0-a433-97addb5a3d57	\N
e5db9ae6-9ea3-43a5-9551-8f7930fe8f57	a5382454-6800-48d0-a433-97addb5a3d57	t	${role_delete-account}	delete-account	37d4f45c-5459-45ea-ba77-f357d838b481	a5382454-6800-48d0-a433-97addb5a3d57	\N
a4826dca-0e54-4261-b644-a1fbc92f3de0	006b2f8a-960f-431d-b2a1-463eb086ad7a	t	${role_read-token}	read-token	37d4f45c-5459-45ea-ba77-f357d838b481	006b2f8a-960f-431d-b2a1-463eb086ad7a	\N
3cf611ca-e59c-47da-a02c-d25b90153d4a	fca0042c-613d-4ddb-a11a-07fa0ed71275	t	${role_impersonation}	impersonation	37d4f45c-5459-45ea-ba77-f357d838b481	fca0042c-613d-4ddb-a11a-07fa0ed71275	\N
5c617dd9-694a-4621-bd56-9b0ed384054d	37d4f45c-5459-45ea-ba77-f357d838b481	f	${role_offline-access}	offline_access	37d4f45c-5459-45ea-ba77-f357d838b481	\N	\N
2a156275-43ac-4ac5-8633-b4075aebb58b	37d4f45c-5459-45ea-ba77-f357d838b481	f	${role_uma_authorization}	uma_authorization	37d4f45c-5459-45ea-ba77-f357d838b481	\N	\N
ee2b0388-7143-444d-a341-9ce70809b6ed	1ba5f144-55a1-4b23-af4d-e008b25938c4	f	${role_default-roles}	default-roles-clinic-realm	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N	\N
1867d37e-187d-45ee-9b04-a85433b572df	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_create-client}	create-client	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
45c7f60f-38bc-4e3f-87c7-3a307158a2c2	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_view-realm}	view-realm	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
9b9fcb61-39cb-4ffc-9346-2d27241c5b7a	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_view-users}	view-users	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
c717b6b0-07be-47d8-9d0c-1309e773ec97	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_view-clients}	view-clients	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
fdc8a3e7-d446-40bb-adbc-92e05171e1cf	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_view-events}	view-events	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
c37f7fdf-6f9e-40fb-b588-4545f1e87688	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_view-identity-providers}	view-identity-providers	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
69861e47-9a12-4d44-a7d7-aaa01a14398a	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_view-authorization}	view-authorization	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
a08592b8-2ad2-448e-ae83-58ac9fcc3079	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_manage-realm}	manage-realm	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
866a510a-355a-433c-835b-a353639370d0	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_manage-users}	manage-users	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
bf2681ae-b952-4a87-b66e-d46a6bf10e8c	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_manage-clients}	manage-clients	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
b1373d4a-8662-4389-859a-21153754c104	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_manage-events}	manage-events	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
020cac64-6654-47b0-a5b5-7d57da3d3c22	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_manage-identity-providers}	manage-identity-providers	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
eecfd5f9-bbda-43c8-837f-3a0806d17947	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_manage-authorization}	manage-authorization	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
1b936fa6-d36f-4bcc-a80e-c7b8b3e06f48	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_query-users}	query-users	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
668e0c51-a8ed-4639-9739-3cdb043a0884	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_query-clients}	query-clients	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
7f50e7af-80d6-46cf-84fc-459a13a262e6	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_query-realms}	query-realms	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
811c7d8e-4c24-40b5-821e-52f4580b6492	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_query-groups}	query-groups	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
b3096e03-1437-4b7f-bf8b-a21ed6baedec	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_realm-admin}	realm-admin	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
7e2712cc-e949-421f-897b-fd93fb3adc93	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_create-client}	create-client	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
3550fbe0-52d9-429a-ac70-dc6fbb13552e	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_view-realm}	view-realm	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
74c29692-01f3-4217-96ee-408ae4ea75af	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_view-users}	view-users	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
9a5b3062-46e3-45b4-89a2-9303b8131de0	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_view-clients}	view-clients	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
61b008f7-b14d-47f7-a74e-2ffbeda41d78	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_view-events}	view-events	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
5dccea37-cbca-4ae8-9c37-1a2883c2dae6	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_view-identity-providers}	view-identity-providers	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
07aca60a-8a1c-4c6a-be23-2b49e699511b	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_view-authorization}	view-authorization	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
8bf555b3-1fbb-4fdf-84ed-e0e42e39aa9e	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_manage-realm}	manage-realm	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
eb17e855-1b9d-4bb2-9f1c-eeebcff4b755	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_manage-users}	manage-users	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
2c6a4b81-38a3-4013-b13d-eeb4cfefad07	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_manage-clients}	manage-clients	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
12a6bda2-496a-4978-b4b5-91ebb2c5191b	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_manage-events}	manage-events	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
57580899-766a-46ea-9aaf-3a2f74d5b4ba	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_manage-identity-providers}	manage-identity-providers	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
6b2e2fb1-b434-4f7f-8b2c-5c405a96ce41	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_manage-authorization}	manage-authorization	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
c94a5ca9-7812-4ade-9c12-a6c90498d56b	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_query-users}	query-users	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
09a3d462-d552-4d60-b712-1140447debf2	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_query-clients}	query-clients	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
fa6e43af-c2ae-4fc6-91e0-f030bf70b215	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_query-realms}	query-realms	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
bb5b2172-aded-4087-8f71-60f75a0a5652	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_query-groups}	query-groups	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
a7b2261e-7472-46c8-99a1-779f3a59a752	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	${role_view-profile}	view-profile	1ba5f144-55a1-4b23-af4d-e008b25938c4	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	\N
349676d3-3614-4061-89a9-b1cee190604f	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	${role_manage-account}	manage-account	1ba5f144-55a1-4b23-af4d-e008b25938c4	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	\N
9c144977-7a48-4afd-8b75-24fb5e63136f	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	${role_manage-account-links}	manage-account-links	1ba5f144-55a1-4b23-af4d-e008b25938c4	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	\N
52df9e42-52f9-4b48-8458-5a3f072495bb	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	${role_view-applications}	view-applications	1ba5f144-55a1-4b23-af4d-e008b25938c4	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	\N
4329ebe8-6343-419d-84f7-380e00f4d192	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	${role_view-consent}	view-consent	1ba5f144-55a1-4b23-af4d-e008b25938c4	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	\N
bd58c7e9-b0ef-4199-92df-54c91b436dcb	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	${role_manage-consent}	manage-consent	1ba5f144-55a1-4b23-af4d-e008b25938c4	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	\N
f2716d68-af5c-42bc-a66a-1f8a4a1d89be	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	${role_view-groups}	view-groups	1ba5f144-55a1-4b23-af4d-e008b25938c4	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	\N
a415c648-8dae-4e77-9d72-426216ae32bd	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	t	${role_delete-account}	delete-account	1ba5f144-55a1-4b23-af4d-e008b25938c4	7ac703e8-7754-45fe-84a0-7f44abfc0a1e	\N
f8826671-7c2e-4dc6-a876-ba5b057dac02	2b05da7f-141f-4604-90a8-69f1c1fb01a3	t	${role_impersonation}	impersonation	37d4f45c-5459-45ea-ba77-f357d838b481	2b05da7f-141f-4604-90a8-69f1c1fb01a3	\N
08b93e7a-b254-458f-b702-8b5a289d7ac7	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	t	${role_impersonation}	impersonation	1ba5f144-55a1-4b23-af4d-e008b25938c4	f24dfcb4-aa4a-4907-bc0e-f15cac3010c2	\N
412a2103-a275-4ee7-b6b0-4bd3cb3f68fa	f1c659d7-119f-4b5f-ab2f-498569c6ed6b	t	${role_read-token}	read-token	1ba5f144-55a1-4b23-af4d-e008b25938c4	f1c659d7-119f-4b5f-ab2f-498569c6ed6b	\N
3f7f792b-0d76-4879-9db1-b4c5226b35a9	1ba5f144-55a1-4b23-af4d-e008b25938c4	f	${role_offline-access}	offline_access	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N	\N
b5fc9d24-5570-45cf-b25c-173911c3f073	1ba5f144-55a1-4b23-af4d-e008b25938c4	f	${role_uma_authorization}	uma_authorization	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N	\N
53f269e2-c748-4006-90fd-9e829faa4bcf	d283ddd5-d949-4a07-a847-718fe309c879	t	\N	uma_protection	1ba5f144-55a1-4b23-af4d-e008b25938c4	d283ddd5-d949-4a07-a847-718fe309c879	\N
946b56fc-f4b7-4bb3-a318-22709f7e60e7	1ba5f144-55a1-4b23-af4d-e008b25938c4	f	patient role	patient	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N	\N
41912857-d211-4326-9c33-beea7a3a4ff4	1ba5f144-55a1-4b23-af4d-e008b25938c4	f	Practitioner Role	practitioner	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N	\N
eb64a4b7-4970-4c62-b6d7-b722e8737041	1ba5f144-55a1-4b23-af4d-e008b25938c4	f	Admin Role	admin	1ba5f144-55a1-4b23-af4d-e008b25938c4	\N	\N
\.


--
-- Data for Name: migration_model; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.migration_model (id, version, update_time) FROM stdin;
mdiiy	23.0.7	1774025846
\.


--
-- Data for Name: offline_client_session; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id) FROM stdin;
\.


--
-- Data for Name: offline_user_session; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh) FROM stdin;
\.


--
-- Data for Name: policy_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.policy_config (policy_id, name, value) FROM stdin;
a18b8f1e-6e89-4e85-adaa-4be073acdcbe	code	// by default, grants any permission associated with this policy\n$evaluation.grant();\n
e15369e6-d97f-4a3a-a752-dc515199a30c	defaultResourceType	urn:hapi-fhir-client:resources:default
\.


--
-- Data for Name: protocol_mapper; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) FROM stdin;
eda4a77b-0ef9-4955-9f7c-40ad72af4f46	audience resolve	openid-connect	oidc-audience-resolve-mapper	2c789934-00e1-43b4-a767-4afc45b6be49	\N
7c7f11ad-5e26-494a-a6ee-fcbb01fa109e	locale	openid-connect	oidc-usermodel-attribute-mapper	0516f053-3fcc-4ecb-a941-88c67ab3b072	\N
b1ec40af-0694-4ae3-9948-10278715a5c2	role list	saml	saml-role-list-mapper	\N	4952acf1-ac9c-4123-8df9-ab513dc0164b
e80a0ece-8e04-4758-ad95-355f000bcd78	full name	openid-connect	oidc-full-name-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
eadf6d12-f0f7-4839-8d22-e8e6f4f4e90b	family name	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
379caa66-89c1-49d0-bc38-10c1408d3f5a	given name	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
d4416ddb-4aec-4075-98bc-6e63851c4905	middle name	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
d51f018e-5e95-4f38-bca3-fa482b9e33ad	nickname	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
412b999a-5f3d-4dde-86a1-e0383c06c332	username	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
b9a08a44-f7ac-4eba-97d5-b5040de33d13	profile	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
51fce470-ee93-4aae-a415-354f53d690b5	picture	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
96b77d10-9db6-42d5-a3ca-e336c88de6f2	website	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
92600d8c-acec-4fc5-af1f-e6de53ab74a0	gender	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
dc7307b2-8969-4ae7-9958-9d0f0f338cb6	birthdate	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
3273be55-cf9a-4f73-89be-8d7d9ee0f853	zoneinfo	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
9a999c28-ffd5-464b-aafc-d7f865ae81ff	locale	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
df5a75bf-3cd0-4d21-a665-468f70c98381	updated at	openid-connect	oidc-usermodel-attribute-mapper	\N	f880ba2e-8945-4c29-97e6-e5911922f314
eb46e3ad-fc07-4db0-bd33-1aafbeb00d44	email	openid-connect	oidc-usermodel-attribute-mapper	\N	8a47ad5b-8116-486b-977c-0d612a7815d4
45b36ebc-9c16-4bfc-b7c9-156712330d28	email verified	openid-connect	oidc-usermodel-property-mapper	\N	8a47ad5b-8116-486b-977c-0d612a7815d4
dab9063f-0962-4f77-92a7-b8e1844ec81d	address	openid-connect	oidc-address-mapper	\N	a7b48a70-686e-49a7-ac3f-f99f219ccae1
4d62fa74-1e7d-4cc8-9df5-56262cce1025	phone number	openid-connect	oidc-usermodel-attribute-mapper	\N	5cda217f-11e2-4ac1-abb7-541a4b1d5f79
c152303c-0e66-454f-86f7-59ab9124e5d0	phone number verified	openid-connect	oidc-usermodel-attribute-mapper	\N	5cda217f-11e2-4ac1-abb7-541a4b1d5f79
562c0aa4-ad09-46bb-90d9-063e89713403	realm roles	openid-connect	oidc-usermodel-realm-role-mapper	\N	dd5695cb-c0a5-4987-81fa-847d2c021445
7f0f0a3d-8b3b-48b0-be9a-ad29b2042363	client roles	openid-connect	oidc-usermodel-client-role-mapper	\N	dd5695cb-c0a5-4987-81fa-847d2c021445
9e55fc00-2269-4688-9d28-591032e4ecdb	audience resolve	openid-connect	oidc-audience-resolve-mapper	\N	dd5695cb-c0a5-4987-81fa-847d2c021445
4c992065-f582-4aa2-aa9a-d074c7365cc8	allowed web origins	openid-connect	oidc-allowed-origins-mapper	\N	0d6c0dd6-c850-467f-9f7c-3f4fdee09baf
7097fd2d-ac51-4a4b-908d-d986553c93a7	upn	openid-connect	oidc-usermodel-attribute-mapper	\N	111f22fc-1c5c-4c51-945e-62a7c15d14b9
74365c20-2e51-4311-947e-87e415f17a11	groups	openid-connect	oidc-usermodel-realm-role-mapper	\N	111f22fc-1c5c-4c51-945e-62a7c15d14b9
60a4f848-48bd-4ec8-9ba7-f45951ba8262	acr loa level	openid-connect	oidc-acr-mapper	\N	2e80cdca-362b-4155-a2b4-b956fafd7ba4
0aea04b1-8992-4ccc-81e8-3f70b0627ae1	audience resolve	openid-connect	oidc-audience-resolve-mapper	e2e69fc3-913a-4348-972c-5e718ce53aff	\N
c7c17b01-1d25-4d0e-a331-fd34e44c2a1e	role list	saml	saml-role-list-mapper	\N	b92effdf-b3ba-4dc7-867b-b2fa2ecf3dd3
ddeba43c-e40d-4105-a113-4d99fcbf2d5d	full name	openid-connect	oidc-full-name-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
5d585ba3-06e1-4309-9e41-680e6ccd8889	family name	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
b31b8a69-fcf8-4d10-b31b-dc67bedb39a2	given name	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
d34ed41a-d602-44a2-a47a-c782a0b6254a	middle name	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
f596c297-6ac3-427b-90a9-64bc479ec154	nickname	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
870a0f73-2628-48c4-9b1a-4630e0dcc6e3	username	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
39f484cf-4d80-4b47-8e0b-9d1aedad0bfa	profile	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
a98abe14-b535-4e17-9090-405066222c9e	picture	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
58e9b48b-02c2-4f3d-b50b-5b5efd4e7a4a	website	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
784307b7-42c9-43d9-8d71-9f5dd6c55bd0	gender	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
5924ed44-2083-4b91-8d4f-a5227d4a1da4	birthdate	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
23ff4d8f-239c-4cde-8235-d36cf64e943c	zoneinfo	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
4d3487de-7134-450e-becf-3963dbf5da3a	locale	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
b77ed995-90ad-4a38-ac11-f5f599367ac4	updated at	openid-connect	oidc-usermodel-attribute-mapper	\N	eb1d8618-0425-49c2-8440-3640929e6055
f8960b66-0ada-449e-9e56-01cf6f4feaf6	email	openid-connect	oidc-usermodel-attribute-mapper	\N	3f31ad81-903b-4f90-b901-13725d6c7fba
869da2ab-188d-4362-9ca2-ee6ea9095c8b	email verified	openid-connect	oidc-usermodel-property-mapper	\N	3f31ad81-903b-4f90-b901-13725d6c7fba
45ac76e1-8e65-40cc-9101-7fc60207a71e	address	openid-connect	oidc-address-mapper	\N	46a4d283-4df3-4b93-91bf-7b604fb4f067
dd018249-e8f1-4504-a9a7-ebfe25d3ee8a	phone number	openid-connect	oidc-usermodel-attribute-mapper	\N	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b
ac301fa5-ec66-49e6-8315-9eb942aea8f1	phone number verified	openid-connect	oidc-usermodel-attribute-mapper	\N	bc23709a-47a6-4c90-8c13-a52cdf1d6d0b
357a1b8f-fc89-4f9a-927c-5d9455670dcb	realm roles	openid-connect	oidc-usermodel-realm-role-mapper	\N	a6d6f071-ad47-4e09-80af-71511f0f9437
3ebfe0ca-add9-4d86-909f-267f469f9ba1	client roles	openid-connect	oidc-usermodel-client-role-mapper	\N	a6d6f071-ad47-4e09-80af-71511f0f9437
ece0515b-ff52-41d1-a204-a87a212b58f1	audience resolve	openid-connect	oidc-audience-resolve-mapper	\N	a6d6f071-ad47-4e09-80af-71511f0f9437
4e32365b-cbd1-4162-8c34-c15435292f88	allowed web origins	openid-connect	oidc-allowed-origins-mapper	\N	e17d338d-057a-478a-a92d-725096fa1316
2a14fedd-a9dd-4c06-beb4-581c61983fde	upn	openid-connect	oidc-usermodel-attribute-mapper	\N	3112d570-9214-40db-b6f2-9fb13cfe1019
e2189768-cdcd-46d2-8a7d-67d6a00484ec	groups	openid-connect	oidc-usermodel-realm-role-mapper	\N	3112d570-9214-40db-b6f2-9fb13cfe1019
dd91920d-5303-4eff-9e7a-a1eb7dd82c4c	acr loa level	openid-connect	oidc-acr-mapper	\N	6dc83670-e528-40ef-8705-cc99f05f6b21
7906addc-57c8-485a-9d64-cd0001b7dc59	locale	openid-connect	oidc-usermodel-attribute-mapper	af963c75-4cb1-4faf-bc5f-70a66de8fd95	\N
64b68567-038a-4e11-b5a5-a06cff514ed3	Client ID	openid-connect	oidc-usersessionmodel-note-mapper	d283ddd5-d949-4a07-a847-718fe309c879	\N
d677be16-f51f-4888-a2e5-ef88b80be483	Client Host	openid-connect	oidc-usersessionmodel-note-mapper	d283ddd5-d949-4a07-a847-718fe309c879	\N
55b01481-f003-4fe4-99e7-c37881c61a9d	Client IP Address	openid-connect	oidc-usersessionmodel-note-mapper	d283ddd5-d949-4a07-a847-718fe309c879	\N
f46f0c67-a52b-4cd0-a8a2-b3162d955db4	roles	openid-connect	oidc-usermodel-realm-role-mapper	d283ddd5-d949-4a07-a847-718fe309c879	\N
\.


--
-- Data for Name: protocol_mapper_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.protocol_mapper_config (protocol_mapper_id, value, name) FROM stdin;
7c7f11ad-5e26-494a-a6ee-fcbb01fa109e	true	introspection.token.claim
7c7f11ad-5e26-494a-a6ee-fcbb01fa109e	true	userinfo.token.claim
7c7f11ad-5e26-494a-a6ee-fcbb01fa109e	locale	user.attribute
7c7f11ad-5e26-494a-a6ee-fcbb01fa109e	true	id.token.claim
7c7f11ad-5e26-494a-a6ee-fcbb01fa109e	true	access.token.claim
7c7f11ad-5e26-494a-a6ee-fcbb01fa109e	locale	claim.name
7c7f11ad-5e26-494a-a6ee-fcbb01fa109e	String	jsonType.label
b1ec40af-0694-4ae3-9948-10278715a5c2	false	single
b1ec40af-0694-4ae3-9948-10278715a5c2	Basic	attribute.nameformat
b1ec40af-0694-4ae3-9948-10278715a5c2	Role	attribute.name
3273be55-cf9a-4f73-89be-8d7d9ee0f853	true	introspection.token.claim
3273be55-cf9a-4f73-89be-8d7d9ee0f853	true	userinfo.token.claim
3273be55-cf9a-4f73-89be-8d7d9ee0f853	zoneinfo	user.attribute
3273be55-cf9a-4f73-89be-8d7d9ee0f853	true	id.token.claim
3273be55-cf9a-4f73-89be-8d7d9ee0f853	true	access.token.claim
3273be55-cf9a-4f73-89be-8d7d9ee0f853	zoneinfo	claim.name
3273be55-cf9a-4f73-89be-8d7d9ee0f853	String	jsonType.label
379caa66-89c1-49d0-bc38-10c1408d3f5a	true	introspection.token.claim
379caa66-89c1-49d0-bc38-10c1408d3f5a	true	userinfo.token.claim
379caa66-89c1-49d0-bc38-10c1408d3f5a	firstName	user.attribute
379caa66-89c1-49d0-bc38-10c1408d3f5a	true	id.token.claim
379caa66-89c1-49d0-bc38-10c1408d3f5a	true	access.token.claim
379caa66-89c1-49d0-bc38-10c1408d3f5a	given_name	claim.name
379caa66-89c1-49d0-bc38-10c1408d3f5a	String	jsonType.label
412b999a-5f3d-4dde-86a1-e0383c06c332	true	introspection.token.claim
412b999a-5f3d-4dde-86a1-e0383c06c332	true	userinfo.token.claim
412b999a-5f3d-4dde-86a1-e0383c06c332	username	user.attribute
412b999a-5f3d-4dde-86a1-e0383c06c332	true	id.token.claim
412b999a-5f3d-4dde-86a1-e0383c06c332	true	access.token.claim
412b999a-5f3d-4dde-86a1-e0383c06c332	preferred_username	claim.name
412b999a-5f3d-4dde-86a1-e0383c06c332	String	jsonType.label
51fce470-ee93-4aae-a415-354f53d690b5	true	introspection.token.claim
51fce470-ee93-4aae-a415-354f53d690b5	true	userinfo.token.claim
51fce470-ee93-4aae-a415-354f53d690b5	picture	user.attribute
51fce470-ee93-4aae-a415-354f53d690b5	true	id.token.claim
51fce470-ee93-4aae-a415-354f53d690b5	true	access.token.claim
51fce470-ee93-4aae-a415-354f53d690b5	picture	claim.name
51fce470-ee93-4aae-a415-354f53d690b5	String	jsonType.label
92600d8c-acec-4fc5-af1f-e6de53ab74a0	true	introspection.token.claim
92600d8c-acec-4fc5-af1f-e6de53ab74a0	true	userinfo.token.claim
92600d8c-acec-4fc5-af1f-e6de53ab74a0	gender	user.attribute
92600d8c-acec-4fc5-af1f-e6de53ab74a0	true	id.token.claim
92600d8c-acec-4fc5-af1f-e6de53ab74a0	true	access.token.claim
92600d8c-acec-4fc5-af1f-e6de53ab74a0	gender	claim.name
92600d8c-acec-4fc5-af1f-e6de53ab74a0	String	jsonType.label
96b77d10-9db6-42d5-a3ca-e336c88de6f2	true	introspection.token.claim
96b77d10-9db6-42d5-a3ca-e336c88de6f2	true	userinfo.token.claim
96b77d10-9db6-42d5-a3ca-e336c88de6f2	website	user.attribute
96b77d10-9db6-42d5-a3ca-e336c88de6f2	true	id.token.claim
96b77d10-9db6-42d5-a3ca-e336c88de6f2	true	access.token.claim
96b77d10-9db6-42d5-a3ca-e336c88de6f2	website	claim.name
96b77d10-9db6-42d5-a3ca-e336c88de6f2	String	jsonType.label
9a999c28-ffd5-464b-aafc-d7f865ae81ff	true	introspection.token.claim
9a999c28-ffd5-464b-aafc-d7f865ae81ff	true	userinfo.token.claim
9a999c28-ffd5-464b-aafc-d7f865ae81ff	locale	user.attribute
9a999c28-ffd5-464b-aafc-d7f865ae81ff	true	id.token.claim
9a999c28-ffd5-464b-aafc-d7f865ae81ff	true	access.token.claim
9a999c28-ffd5-464b-aafc-d7f865ae81ff	locale	claim.name
9a999c28-ffd5-464b-aafc-d7f865ae81ff	String	jsonType.label
b9a08a44-f7ac-4eba-97d5-b5040de33d13	true	introspection.token.claim
b9a08a44-f7ac-4eba-97d5-b5040de33d13	true	userinfo.token.claim
b9a08a44-f7ac-4eba-97d5-b5040de33d13	profile	user.attribute
b9a08a44-f7ac-4eba-97d5-b5040de33d13	true	id.token.claim
b9a08a44-f7ac-4eba-97d5-b5040de33d13	true	access.token.claim
b9a08a44-f7ac-4eba-97d5-b5040de33d13	profile	claim.name
b9a08a44-f7ac-4eba-97d5-b5040de33d13	String	jsonType.label
d4416ddb-4aec-4075-98bc-6e63851c4905	true	introspection.token.claim
d4416ddb-4aec-4075-98bc-6e63851c4905	true	userinfo.token.claim
d4416ddb-4aec-4075-98bc-6e63851c4905	middleName	user.attribute
d4416ddb-4aec-4075-98bc-6e63851c4905	true	id.token.claim
d4416ddb-4aec-4075-98bc-6e63851c4905	true	access.token.claim
d4416ddb-4aec-4075-98bc-6e63851c4905	middle_name	claim.name
d4416ddb-4aec-4075-98bc-6e63851c4905	String	jsonType.label
d51f018e-5e95-4f38-bca3-fa482b9e33ad	true	introspection.token.claim
d51f018e-5e95-4f38-bca3-fa482b9e33ad	true	userinfo.token.claim
d51f018e-5e95-4f38-bca3-fa482b9e33ad	nickname	user.attribute
d51f018e-5e95-4f38-bca3-fa482b9e33ad	true	id.token.claim
d51f018e-5e95-4f38-bca3-fa482b9e33ad	true	access.token.claim
d51f018e-5e95-4f38-bca3-fa482b9e33ad	nickname	claim.name
d51f018e-5e95-4f38-bca3-fa482b9e33ad	String	jsonType.label
dc7307b2-8969-4ae7-9958-9d0f0f338cb6	true	introspection.token.claim
dc7307b2-8969-4ae7-9958-9d0f0f338cb6	true	userinfo.token.claim
dc7307b2-8969-4ae7-9958-9d0f0f338cb6	birthdate	user.attribute
dc7307b2-8969-4ae7-9958-9d0f0f338cb6	true	id.token.claim
dc7307b2-8969-4ae7-9958-9d0f0f338cb6	true	access.token.claim
dc7307b2-8969-4ae7-9958-9d0f0f338cb6	birthdate	claim.name
dc7307b2-8969-4ae7-9958-9d0f0f338cb6	String	jsonType.label
df5a75bf-3cd0-4d21-a665-468f70c98381	true	introspection.token.claim
df5a75bf-3cd0-4d21-a665-468f70c98381	true	userinfo.token.claim
df5a75bf-3cd0-4d21-a665-468f70c98381	updatedAt	user.attribute
df5a75bf-3cd0-4d21-a665-468f70c98381	true	id.token.claim
df5a75bf-3cd0-4d21-a665-468f70c98381	true	access.token.claim
df5a75bf-3cd0-4d21-a665-468f70c98381	updated_at	claim.name
df5a75bf-3cd0-4d21-a665-468f70c98381	long	jsonType.label
e80a0ece-8e04-4758-ad95-355f000bcd78	true	introspection.token.claim
e80a0ece-8e04-4758-ad95-355f000bcd78	true	userinfo.token.claim
e80a0ece-8e04-4758-ad95-355f000bcd78	true	id.token.claim
e80a0ece-8e04-4758-ad95-355f000bcd78	true	access.token.claim
eadf6d12-f0f7-4839-8d22-e8e6f4f4e90b	true	introspection.token.claim
eadf6d12-f0f7-4839-8d22-e8e6f4f4e90b	true	userinfo.token.claim
eadf6d12-f0f7-4839-8d22-e8e6f4f4e90b	lastName	user.attribute
eadf6d12-f0f7-4839-8d22-e8e6f4f4e90b	true	id.token.claim
eadf6d12-f0f7-4839-8d22-e8e6f4f4e90b	true	access.token.claim
eadf6d12-f0f7-4839-8d22-e8e6f4f4e90b	family_name	claim.name
eadf6d12-f0f7-4839-8d22-e8e6f4f4e90b	String	jsonType.label
45b36ebc-9c16-4bfc-b7c9-156712330d28	true	introspection.token.claim
45b36ebc-9c16-4bfc-b7c9-156712330d28	true	userinfo.token.claim
45b36ebc-9c16-4bfc-b7c9-156712330d28	emailVerified	user.attribute
45b36ebc-9c16-4bfc-b7c9-156712330d28	true	id.token.claim
45b36ebc-9c16-4bfc-b7c9-156712330d28	true	access.token.claim
45b36ebc-9c16-4bfc-b7c9-156712330d28	email_verified	claim.name
45b36ebc-9c16-4bfc-b7c9-156712330d28	boolean	jsonType.label
eb46e3ad-fc07-4db0-bd33-1aafbeb00d44	true	introspection.token.claim
eb46e3ad-fc07-4db0-bd33-1aafbeb00d44	true	userinfo.token.claim
eb46e3ad-fc07-4db0-bd33-1aafbeb00d44	email	user.attribute
eb46e3ad-fc07-4db0-bd33-1aafbeb00d44	true	id.token.claim
eb46e3ad-fc07-4db0-bd33-1aafbeb00d44	true	access.token.claim
eb46e3ad-fc07-4db0-bd33-1aafbeb00d44	email	claim.name
eb46e3ad-fc07-4db0-bd33-1aafbeb00d44	String	jsonType.label
dab9063f-0962-4f77-92a7-b8e1844ec81d	formatted	user.attribute.formatted
dab9063f-0962-4f77-92a7-b8e1844ec81d	country	user.attribute.country
dab9063f-0962-4f77-92a7-b8e1844ec81d	true	introspection.token.claim
dab9063f-0962-4f77-92a7-b8e1844ec81d	postal_code	user.attribute.postal_code
dab9063f-0962-4f77-92a7-b8e1844ec81d	true	userinfo.token.claim
dab9063f-0962-4f77-92a7-b8e1844ec81d	street	user.attribute.street
dab9063f-0962-4f77-92a7-b8e1844ec81d	true	id.token.claim
dab9063f-0962-4f77-92a7-b8e1844ec81d	region	user.attribute.region
dab9063f-0962-4f77-92a7-b8e1844ec81d	true	access.token.claim
dab9063f-0962-4f77-92a7-b8e1844ec81d	locality	user.attribute.locality
4d62fa74-1e7d-4cc8-9df5-56262cce1025	true	introspection.token.claim
4d62fa74-1e7d-4cc8-9df5-56262cce1025	true	userinfo.token.claim
4d62fa74-1e7d-4cc8-9df5-56262cce1025	phoneNumber	user.attribute
4d62fa74-1e7d-4cc8-9df5-56262cce1025	true	id.token.claim
4d62fa74-1e7d-4cc8-9df5-56262cce1025	true	access.token.claim
4d62fa74-1e7d-4cc8-9df5-56262cce1025	phone_number	claim.name
4d62fa74-1e7d-4cc8-9df5-56262cce1025	String	jsonType.label
c152303c-0e66-454f-86f7-59ab9124e5d0	true	introspection.token.claim
c152303c-0e66-454f-86f7-59ab9124e5d0	true	userinfo.token.claim
c152303c-0e66-454f-86f7-59ab9124e5d0	phoneNumberVerified	user.attribute
c152303c-0e66-454f-86f7-59ab9124e5d0	true	id.token.claim
c152303c-0e66-454f-86f7-59ab9124e5d0	true	access.token.claim
c152303c-0e66-454f-86f7-59ab9124e5d0	phone_number_verified	claim.name
c152303c-0e66-454f-86f7-59ab9124e5d0	boolean	jsonType.label
562c0aa4-ad09-46bb-90d9-063e89713403	true	introspection.token.claim
562c0aa4-ad09-46bb-90d9-063e89713403	true	multivalued
562c0aa4-ad09-46bb-90d9-063e89713403	foo	user.attribute
562c0aa4-ad09-46bb-90d9-063e89713403	true	access.token.claim
562c0aa4-ad09-46bb-90d9-063e89713403	realm_access.roles	claim.name
562c0aa4-ad09-46bb-90d9-063e89713403	String	jsonType.label
7f0f0a3d-8b3b-48b0-be9a-ad29b2042363	true	introspection.token.claim
7f0f0a3d-8b3b-48b0-be9a-ad29b2042363	true	multivalued
7f0f0a3d-8b3b-48b0-be9a-ad29b2042363	foo	user.attribute
7f0f0a3d-8b3b-48b0-be9a-ad29b2042363	true	access.token.claim
7f0f0a3d-8b3b-48b0-be9a-ad29b2042363	resource_access.${client_id}.roles	claim.name
7f0f0a3d-8b3b-48b0-be9a-ad29b2042363	String	jsonType.label
9e55fc00-2269-4688-9d28-591032e4ecdb	true	introspection.token.claim
9e55fc00-2269-4688-9d28-591032e4ecdb	true	access.token.claim
4c992065-f582-4aa2-aa9a-d074c7365cc8	true	introspection.token.claim
4c992065-f582-4aa2-aa9a-d074c7365cc8	true	access.token.claim
7097fd2d-ac51-4a4b-908d-d986553c93a7	true	introspection.token.claim
7097fd2d-ac51-4a4b-908d-d986553c93a7	true	userinfo.token.claim
7097fd2d-ac51-4a4b-908d-d986553c93a7	username	user.attribute
7097fd2d-ac51-4a4b-908d-d986553c93a7	true	id.token.claim
7097fd2d-ac51-4a4b-908d-d986553c93a7	true	access.token.claim
7097fd2d-ac51-4a4b-908d-d986553c93a7	upn	claim.name
7097fd2d-ac51-4a4b-908d-d986553c93a7	String	jsonType.label
74365c20-2e51-4311-947e-87e415f17a11	true	introspection.token.claim
74365c20-2e51-4311-947e-87e415f17a11	true	multivalued
74365c20-2e51-4311-947e-87e415f17a11	foo	user.attribute
74365c20-2e51-4311-947e-87e415f17a11	true	id.token.claim
74365c20-2e51-4311-947e-87e415f17a11	true	access.token.claim
74365c20-2e51-4311-947e-87e415f17a11	groups	claim.name
74365c20-2e51-4311-947e-87e415f17a11	String	jsonType.label
60a4f848-48bd-4ec8-9ba7-f45951ba8262	true	introspection.token.claim
60a4f848-48bd-4ec8-9ba7-f45951ba8262	true	id.token.claim
60a4f848-48bd-4ec8-9ba7-f45951ba8262	true	access.token.claim
c7c17b01-1d25-4d0e-a331-fd34e44c2a1e	false	single
c7c17b01-1d25-4d0e-a331-fd34e44c2a1e	Basic	attribute.nameformat
c7c17b01-1d25-4d0e-a331-fd34e44c2a1e	Role	attribute.name
23ff4d8f-239c-4cde-8235-d36cf64e943c	true	introspection.token.claim
23ff4d8f-239c-4cde-8235-d36cf64e943c	true	userinfo.token.claim
23ff4d8f-239c-4cde-8235-d36cf64e943c	zoneinfo	user.attribute
23ff4d8f-239c-4cde-8235-d36cf64e943c	true	id.token.claim
23ff4d8f-239c-4cde-8235-d36cf64e943c	true	access.token.claim
23ff4d8f-239c-4cde-8235-d36cf64e943c	zoneinfo	claim.name
23ff4d8f-239c-4cde-8235-d36cf64e943c	String	jsonType.label
39f484cf-4d80-4b47-8e0b-9d1aedad0bfa	true	introspection.token.claim
39f484cf-4d80-4b47-8e0b-9d1aedad0bfa	true	userinfo.token.claim
39f484cf-4d80-4b47-8e0b-9d1aedad0bfa	profile	user.attribute
39f484cf-4d80-4b47-8e0b-9d1aedad0bfa	true	id.token.claim
39f484cf-4d80-4b47-8e0b-9d1aedad0bfa	true	access.token.claim
39f484cf-4d80-4b47-8e0b-9d1aedad0bfa	profile	claim.name
39f484cf-4d80-4b47-8e0b-9d1aedad0bfa	String	jsonType.label
4d3487de-7134-450e-becf-3963dbf5da3a	true	introspection.token.claim
4d3487de-7134-450e-becf-3963dbf5da3a	true	userinfo.token.claim
4d3487de-7134-450e-becf-3963dbf5da3a	locale	user.attribute
4d3487de-7134-450e-becf-3963dbf5da3a	true	id.token.claim
4d3487de-7134-450e-becf-3963dbf5da3a	true	access.token.claim
4d3487de-7134-450e-becf-3963dbf5da3a	locale	claim.name
4d3487de-7134-450e-becf-3963dbf5da3a	String	jsonType.label
58e9b48b-02c2-4f3d-b50b-5b5efd4e7a4a	true	introspection.token.claim
58e9b48b-02c2-4f3d-b50b-5b5efd4e7a4a	true	userinfo.token.claim
58e9b48b-02c2-4f3d-b50b-5b5efd4e7a4a	website	user.attribute
58e9b48b-02c2-4f3d-b50b-5b5efd4e7a4a	true	id.token.claim
58e9b48b-02c2-4f3d-b50b-5b5efd4e7a4a	true	access.token.claim
58e9b48b-02c2-4f3d-b50b-5b5efd4e7a4a	website	claim.name
58e9b48b-02c2-4f3d-b50b-5b5efd4e7a4a	String	jsonType.label
5924ed44-2083-4b91-8d4f-a5227d4a1da4	true	introspection.token.claim
5924ed44-2083-4b91-8d4f-a5227d4a1da4	true	userinfo.token.claim
5924ed44-2083-4b91-8d4f-a5227d4a1da4	birthdate	user.attribute
5924ed44-2083-4b91-8d4f-a5227d4a1da4	true	id.token.claim
5924ed44-2083-4b91-8d4f-a5227d4a1da4	true	access.token.claim
5924ed44-2083-4b91-8d4f-a5227d4a1da4	birthdate	claim.name
5924ed44-2083-4b91-8d4f-a5227d4a1da4	String	jsonType.label
5d585ba3-06e1-4309-9e41-680e6ccd8889	true	introspection.token.claim
5d585ba3-06e1-4309-9e41-680e6ccd8889	true	userinfo.token.claim
5d585ba3-06e1-4309-9e41-680e6ccd8889	lastName	user.attribute
5d585ba3-06e1-4309-9e41-680e6ccd8889	true	id.token.claim
5d585ba3-06e1-4309-9e41-680e6ccd8889	true	access.token.claim
5d585ba3-06e1-4309-9e41-680e6ccd8889	family_name	claim.name
5d585ba3-06e1-4309-9e41-680e6ccd8889	String	jsonType.label
784307b7-42c9-43d9-8d71-9f5dd6c55bd0	true	introspection.token.claim
784307b7-42c9-43d9-8d71-9f5dd6c55bd0	true	userinfo.token.claim
784307b7-42c9-43d9-8d71-9f5dd6c55bd0	gender	user.attribute
784307b7-42c9-43d9-8d71-9f5dd6c55bd0	true	id.token.claim
784307b7-42c9-43d9-8d71-9f5dd6c55bd0	true	access.token.claim
784307b7-42c9-43d9-8d71-9f5dd6c55bd0	gender	claim.name
784307b7-42c9-43d9-8d71-9f5dd6c55bd0	String	jsonType.label
870a0f73-2628-48c4-9b1a-4630e0dcc6e3	true	introspection.token.claim
870a0f73-2628-48c4-9b1a-4630e0dcc6e3	true	userinfo.token.claim
870a0f73-2628-48c4-9b1a-4630e0dcc6e3	username	user.attribute
870a0f73-2628-48c4-9b1a-4630e0dcc6e3	true	id.token.claim
870a0f73-2628-48c4-9b1a-4630e0dcc6e3	true	access.token.claim
870a0f73-2628-48c4-9b1a-4630e0dcc6e3	preferred_username	claim.name
870a0f73-2628-48c4-9b1a-4630e0dcc6e3	String	jsonType.label
a98abe14-b535-4e17-9090-405066222c9e	true	introspection.token.claim
a98abe14-b535-4e17-9090-405066222c9e	true	userinfo.token.claim
a98abe14-b535-4e17-9090-405066222c9e	picture	user.attribute
a98abe14-b535-4e17-9090-405066222c9e	true	id.token.claim
a98abe14-b535-4e17-9090-405066222c9e	true	access.token.claim
a98abe14-b535-4e17-9090-405066222c9e	picture	claim.name
a98abe14-b535-4e17-9090-405066222c9e	String	jsonType.label
b31b8a69-fcf8-4d10-b31b-dc67bedb39a2	true	introspection.token.claim
b31b8a69-fcf8-4d10-b31b-dc67bedb39a2	true	userinfo.token.claim
b31b8a69-fcf8-4d10-b31b-dc67bedb39a2	firstName	user.attribute
b31b8a69-fcf8-4d10-b31b-dc67bedb39a2	true	id.token.claim
b31b8a69-fcf8-4d10-b31b-dc67bedb39a2	true	access.token.claim
b31b8a69-fcf8-4d10-b31b-dc67bedb39a2	given_name	claim.name
b31b8a69-fcf8-4d10-b31b-dc67bedb39a2	String	jsonType.label
b77ed995-90ad-4a38-ac11-f5f599367ac4	true	introspection.token.claim
b77ed995-90ad-4a38-ac11-f5f599367ac4	true	userinfo.token.claim
b77ed995-90ad-4a38-ac11-f5f599367ac4	updatedAt	user.attribute
b77ed995-90ad-4a38-ac11-f5f599367ac4	true	id.token.claim
b77ed995-90ad-4a38-ac11-f5f599367ac4	true	access.token.claim
b77ed995-90ad-4a38-ac11-f5f599367ac4	updated_at	claim.name
b77ed995-90ad-4a38-ac11-f5f599367ac4	long	jsonType.label
d34ed41a-d602-44a2-a47a-c782a0b6254a	true	introspection.token.claim
d34ed41a-d602-44a2-a47a-c782a0b6254a	true	userinfo.token.claim
d34ed41a-d602-44a2-a47a-c782a0b6254a	middleName	user.attribute
d34ed41a-d602-44a2-a47a-c782a0b6254a	true	id.token.claim
d34ed41a-d602-44a2-a47a-c782a0b6254a	true	access.token.claim
d34ed41a-d602-44a2-a47a-c782a0b6254a	middle_name	claim.name
d34ed41a-d602-44a2-a47a-c782a0b6254a	String	jsonType.label
ddeba43c-e40d-4105-a113-4d99fcbf2d5d	true	introspection.token.claim
ddeba43c-e40d-4105-a113-4d99fcbf2d5d	true	userinfo.token.claim
ddeba43c-e40d-4105-a113-4d99fcbf2d5d	true	id.token.claim
ddeba43c-e40d-4105-a113-4d99fcbf2d5d	true	access.token.claim
f596c297-6ac3-427b-90a9-64bc479ec154	true	introspection.token.claim
f596c297-6ac3-427b-90a9-64bc479ec154	true	userinfo.token.claim
f596c297-6ac3-427b-90a9-64bc479ec154	nickname	user.attribute
f596c297-6ac3-427b-90a9-64bc479ec154	true	id.token.claim
f596c297-6ac3-427b-90a9-64bc479ec154	true	access.token.claim
f596c297-6ac3-427b-90a9-64bc479ec154	nickname	claim.name
f596c297-6ac3-427b-90a9-64bc479ec154	String	jsonType.label
869da2ab-188d-4362-9ca2-ee6ea9095c8b	true	introspection.token.claim
869da2ab-188d-4362-9ca2-ee6ea9095c8b	true	userinfo.token.claim
869da2ab-188d-4362-9ca2-ee6ea9095c8b	emailVerified	user.attribute
869da2ab-188d-4362-9ca2-ee6ea9095c8b	true	id.token.claim
869da2ab-188d-4362-9ca2-ee6ea9095c8b	true	access.token.claim
869da2ab-188d-4362-9ca2-ee6ea9095c8b	email_verified	claim.name
869da2ab-188d-4362-9ca2-ee6ea9095c8b	boolean	jsonType.label
f8960b66-0ada-449e-9e56-01cf6f4feaf6	true	introspection.token.claim
f8960b66-0ada-449e-9e56-01cf6f4feaf6	true	userinfo.token.claim
f8960b66-0ada-449e-9e56-01cf6f4feaf6	email	user.attribute
f8960b66-0ada-449e-9e56-01cf6f4feaf6	true	id.token.claim
f8960b66-0ada-449e-9e56-01cf6f4feaf6	true	access.token.claim
f8960b66-0ada-449e-9e56-01cf6f4feaf6	email	claim.name
f8960b66-0ada-449e-9e56-01cf6f4feaf6	String	jsonType.label
45ac76e1-8e65-40cc-9101-7fc60207a71e	formatted	user.attribute.formatted
45ac76e1-8e65-40cc-9101-7fc60207a71e	country	user.attribute.country
45ac76e1-8e65-40cc-9101-7fc60207a71e	true	introspection.token.claim
45ac76e1-8e65-40cc-9101-7fc60207a71e	postal_code	user.attribute.postal_code
45ac76e1-8e65-40cc-9101-7fc60207a71e	true	userinfo.token.claim
45ac76e1-8e65-40cc-9101-7fc60207a71e	street	user.attribute.street
45ac76e1-8e65-40cc-9101-7fc60207a71e	true	id.token.claim
45ac76e1-8e65-40cc-9101-7fc60207a71e	region	user.attribute.region
45ac76e1-8e65-40cc-9101-7fc60207a71e	true	access.token.claim
45ac76e1-8e65-40cc-9101-7fc60207a71e	locality	user.attribute.locality
ac301fa5-ec66-49e6-8315-9eb942aea8f1	true	introspection.token.claim
ac301fa5-ec66-49e6-8315-9eb942aea8f1	true	userinfo.token.claim
ac301fa5-ec66-49e6-8315-9eb942aea8f1	phoneNumberVerified	user.attribute
ac301fa5-ec66-49e6-8315-9eb942aea8f1	true	id.token.claim
ac301fa5-ec66-49e6-8315-9eb942aea8f1	true	access.token.claim
ac301fa5-ec66-49e6-8315-9eb942aea8f1	phone_number_verified	claim.name
ac301fa5-ec66-49e6-8315-9eb942aea8f1	boolean	jsonType.label
dd018249-e8f1-4504-a9a7-ebfe25d3ee8a	true	introspection.token.claim
dd018249-e8f1-4504-a9a7-ebfe25d3ee8a	true	userinfo.token.claim
dd018249-e8f1-4504-a9a7-ebfe25d3ee8a	phoneNumber	user.attribute
dd018249-e8f1-4504-a9a7-ebfe25d3ee8a	true	id.token.claim
dd018249-e8f1-4504-a9a7-ebfe25d3ee8a	true	access.token.claim
dd018249-e8f1-4504-a9a7-ebfe25d3ee8a	phone_number	claim.name
dd018249-e8f1-4504-a9a7-ebfe25d3ee8a	String	jsonType.label
357a1b8f-fc89-4f9a-927c-5d9455670dcb	true	introspection.token.claim
357a1b8f-fc89-4f9a-927c-5d9455670dcb	true	multivalued
357a1b8f-fc89-4f9a-927c-5d9455670dcb	foo	user.attribute
357a1b8f-fc89-4f9a-927c-5d9455670dcb	true	access.token.claim
357a1b8f-fc89-4f9a-927c-5d9455670dcb	realm_access.roles	claim.name
357a1b8f-fc89-4f9a-927c-5d9455670dcb	String	jsonType.label
3ebfe0ca-add9-4d86-909f-267f469f9ba1	true	introspection.token.claim
3ebfe0ca-add9-4d86-909f-267f469f9ba1	true	multivalued
3ebfe0ca-add9-4d86-909f-267f469f9ba1	foo	user.attribute
3ebfe0ca-add9-4d86-909f-267f469f9ba1	true	access.token.claim
3ebfe0ca-add9-4d86-909f-267f469f9ba1	resource_access.${client_id}.roles	claim.name
3ebfe0ca-add9-4d86-909f-267f469f9ba1	String	jsonType.label
ece0515b-ff52-41d1-a204-a87a212b58f1	true	introspection.token.claim
ece0515b-ff52-41d1-a204-a87a212b58f1	true	access.token.claim
4e32365b-cbd1-4162-8c34-c15435292f88	true	introspection.token.claim
4e32365b-cbd1-4162-8c34-c15435292f88	true	access.token.claim
2a14fedd-a9dd-4c06-beb4-581c61983fde	true	introspection.token.claim
2a14fedd-a9dd-4c06-beb4-581c61983fde	true	userinfo.token.claim
2a14fedd-a9dd-4c06-beb4-581c61983fde	username	user.attribute
2a14fedd-a9dd-4c06-beb4-581c61983fde	true	id.token.claim
2a14fedd-a9dd-4c06-beb4-581c61983fde	true	access.token.claim
2a14fedd-a9dd-4c06-beb4-581c61983fde	upn	claim.name
2a14fedd-a9dd-4c06-beb4-581c61983fde	String	jsonType.label
e2189768-cdcd-46d2-8a7d-67d6a00484ec	true	introspection.token.claim
e2189768-cdcd-46d2-8a7d-67d6a00484ec	true	multivalued
e2189768-cdcd-46d2-8a7d-67d6a00484ec	foo	user.attribute
e2189768-cdcd-46d2-8a7d-67d6a00484ec	true	id.token.claim
e2189768-cdcd-46d2-8a7d-67d6a00484ec	true	access.token.claim
e2189768-cdcd-46d2-8a7d-67d6a00484ec	groups	claim.name
e2189768-cdcd-46d2-8a7d-67d6a00484ec	String	jsonType.label
dd91920d-5303-4eff-9e7a-a1eb7dd82c4c	true	introspection.token.claim
dd91920d-5303-4eff-9e7a-a1eb7dd82c4c	true	id.token.claim
dd91920d-5303-4eff-9e7a-a1eb7dd82c4c	true	access.token.claim
7906addc-57c8-485a-9d64-cd0001b7dc59	true	introspection.token.claim
7906addc-57c8-485a-9d64-cd0001b7dc59	true	userinfo.token.claim
7906addc-57c8-485a-9d64-cd0001b7dc59	locale	user.attribute
7906addc-57c8-485a-9d64-cd0001b7dc59	true	id.token.claim
7906addc-57c8-485a-9d64-cd0001b7dc59	true	access.token.claim
7906addc-57c8-485a-9d64-cd0001b7dc59	locale	claim.name
7906addc-57c8-485a-9d64-cd0001b7dc59	String	jsonType.label
55b01481-f003-4fe4-99e7-c37881c61a9d	clientAddress	user.session.note
55b01481-f003-4fe4-99e7-c37881c61a9d	true	introspection.token.claim
55b01481-f003-4fe4-99e7-c37881c61a9d	true	id.token.claim
55b01481-f003-4fe4-99e7-c37881c61a9d	true	access.token.claim
55b01481-f003-4fe4-99e7-c37881c61a9d	clientAddress	claim.name
55b01481-f003-4fe4-99e7-c37881c61a9d	String	jsonType.label
64b68567-038a-4e11-b5a5-a06cff514ed3	client_id	user.session.note
64b68567-038a-4e11-b5a5-a06cff514ed3	true	introspection.token.claim
64b68567-038a-4e11-b5a5-a06cff514ed3	true	id.token.claim
64b68567-038a-4e11-b5a5-a06cff514ed3	true	access.token.claim
64b68567-038a-4e11-b5a5-a06cff514ed3	client_id	claim.name
64b68567-038a-4e11-b5a5-a06cff514ed3	String	jsonType.label
d677be16-f51f-4888-a2e5-ef88b80be483	clientHost	user.session.note
d677be16-f51f-4888-a2e5-ef88b80be483	true	introspection.token.claim
d677be16-f51f-4888-a2e5-ef88b80be483	true	id.token.claim
d677be16-f51f-4888-a2e5-ef88b80be483	true	access.token.claim
d677be16-f51f-4888-a2e5-ef88b80be483	clientHost	claim.name
d677be16-f51f-4888-a2e5-ef88b80be483	String	jsonType.label
f46f0c67-a52b-4cd0-a8a2-b3162d955db4	true	introspection.token.claim
f46f0c67-a52b-4cd0-a8a2-b3162d955db4	true	multivalued
f46f0c67-a52b-4cd0-a8a2-b3162d955db4	true	userinfo.token.claim
f46f0c67-a52b-4cd0-a8a2-b3162d955db4	true	id.token.claim
f46f0c67-a52b-4cd0-a8a2-b3162d955db4	true	access.token.claim
f46f0c67-a52b-4cd0-a8a2-b3162d955db4	roles	claim.name
f46f0c67-a52b-4cd0-a8a2-b3162d955db4	String	jsonType.label
\.


--
-- Data for Name: realm; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm (id, access_code_lifespan, user_action_lifespan, access_token_lifespan, account_theme, admin_theme, email_theme, enabled, events_enabled, events_expiration, login_theme, name, not_before, password_policy, registration_allowed, remember_me, reset_password_allowed, social, ssl_required, sso_idle_timeout, sso_max_lifespan, update_profile_on_soc_login, verify_email, master_admin_client, login_lifespan, internationalization_enabled, default_locale, reg_email_as_username, admin_events_enabled, admin_events_details_enabled, edit_username_allowed, otp_policy_counter, otp_policy_window, otp_policy_period, otp_policy_digits, otp_policy_alg, otp_policy_type, browser_flow, registration_flow, direct_grant_flow, reset_credentials_flow, client_auth_flow, offline_session_idle_timeout, revoke_refresh_token, access_token_life_implicit, login_with_email_allowed, duplicate_emails_allowed, docker_auth_flow, refresh_token_max_reuse, allow_user_managed_access, sso_max_lifespan_remember_me, sso_idle_timeout_remember_me, default_role) FROM stdin;
37d4f45c-5459-45ea-ba77-f357d838b481	60	300	60	\N	\N	\N	t	f	0	\N	master	0	\N	f	f	f	f	EXTERNAL	1800	36000	f	f	fca0042c-613d-4ddb-a11a-07fa0ed71275	1800	f	\N	f	f	f	f	0	1	30	6	HmacSHA1	totp	651241a9-5f13-422d-8482-3a69fc53601d	d7920abc-7a3a-4760-b8cc-a1abe36ccca8	164112ad-adcc-4731-b09a-c32a36448d84	cc793f55-73a8-41bc-8f29-91a36970cb0a	946390b9-8532-4907-b891-75fffff52756	2592000	f	900	t	f	6a743917-8200-4c07-85c1-08b6353a6fb2	0	f	0	0	f4b25e78-4855-4067-b145-8f3b818ff133
1ba5f144-55a1-4b23-af4d-e008b25938c4	60	300	300	\N	\N	\N	t	f	0	\N	clinic-realm	0	\N	f	f	f	f	EXTERNAL	1800	36000	f	f	2b05da7f-141f-4604-90a8-69f1c1fb01a3	1800	f	\N	f	f	f	f	0	1	30	6	HmacSHA1	totp	e0311c5b-2c73-4f42-855f-96e2cb3ef9c4	beb24493-8851-4130-beab-2304524e322e	3cb2bc69-bf89-4394-9c04-6219313672a9	521decec-f268-4124-8570-d66db46c0a8e	befde0ff-8255-4926-a152-ac58c7ae1f3c	2592000	f	900	t	f	0583ede8-1938-46ab-a373-31cad1883a04	0	f	0	0	ee2b0388-7143-444d-a341-9ce70809b6ed
\.


--
-- Data for Name: realm_attribute; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm_attribute (name, realm_id, value) FROM stdin;
_browser_header.contentSecurityPolicyReportOnly	37d4f45c-5459-45ea-ba77-f357d838b481	
_browser_header.xContentTypeOptions	37d4f45c-5459-45ea-ba77-f357d838b481	nosniff
_browser_header.referrerPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	no-referrer
_browser_header.xRobotsTag	37d4f45c-5459-45ea-ba77-f357d838b481	none
_browser_header.xFrameOptions	37d4f45c-5459-45ea-ba77-f357d838b481	SAMEORIGIN
_browser_header.contentSecurityPolicy	37d4f45c-5459-45ea-ba77-f357d838b481	frame-src 'self'; frame-ancestors 'self'; object-src 'none';
_browser_header.xXSSProtection	37d4f45c-5459-45ea-ba77-f357d838b481	1; mode=block
_browser_header.strictTransportSecurity	37d4f45c-5459-45ea-ba77-f357d838b481	max-age=31536000; includeSubDomains
bruteForceProtected	37d4f45c-5459-45ea-ba77-f357d838b481	false
permanentLockout	37d4f45c-5459-45ea-ba77-f357d838b481	false
maxFailureWaitSeconds	37d4f45c-5459-45ea-ba77-f357d838b481	900
minimumQuickLoginWaitSeconds	37d4f45c-5459-45ea-ba77-f357d838b481	60
waitIncrementSeconds	37d4f45c-5459-45ea-ba77-f357d838b481	60
quickLoginCheckMilliSeconds	37d4f45c-5459-45ea-ba77-f357d838b481	1000
maxDeltaTimeSeconds	37d4f45c-5459-45ea-ba77-f357d838b481	43200
failureFactor	37d4f45c-5459-45ea-ba77-f357d838b481	30
realmReusableOtpCode	37d4f45c-5459-45ea-ba77-f357d838b481	false
displayName	37d4f45c-5459-45ea-ba77-f357d838b481	Keycloak
displayNameHtml	37d4f45c-5459-45ea-ba77-f357d838b481	<div class="kc-logo-text"><span>Keycloak</span></div>
defaultSignatureAlgorithm	37d4f45c-5459-45ea-ba77-f357d838b481	RS256
offlineSessionMaxLifespanEnabled	37d4f45c-5459-45ea-ba77-f357d838b481	false
offlineSessionMaxLifespan	37d4f45c-5459-45ea-ba77-f357d838b481	5184000
_browser_header.contentSecurityPolicyReportOnly	1ba5f144-55a1-4b23-af4d-e008b25938c4	
_browser_header.xContentTypeOptions	1ba5f144-55a1-4b23-af4d-e008b25938c4	nosniff
_browser_header.referrerPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	no-referrer
_browser_header.xRobotsTag	1ba5f144-55a1-4b23-af4d-e008b25938c4	none
_browser_header.xFrameOptions	1ba5f144-55a1-4b23-af4d-e008b25938c4	SAMEORIGIN
_browser_header.contentSecurityPolicy	1ba5f144-55a1-4b23-af4d-e008b25938c4	frame-src 'self'; frame-ancestors 'self'; object-src 'none';
_browser_header.xXSSProtection	1ba5f144-55a1-4b23-af4d-e008b25938c4	1; mode=block
_browser_header.strictTransportSecurity	1ba5f144-55a1-4b23-af4d-e008b25938c4	max-age=31536000; includeSubDomains
bruteForceProtected	1ba5f144-55a1-4b23-af4d-e008b25938c4	false
permanentLockout	1ba5f144-55a1-4b23-af4d-e008b25938c4	false
maxFailureWaitSeconds	1ba5f144-55a1-4b23-af4d-e008b25938c4	900
minimumQuickLoginWaitSeconds	1ba5f144-55a1-4b23-af4d-e008b25938c4	60
waitIncrementSeconds	1ba5f144-55a1-4b23-af4d-e008b25938c4	60
quickLoginCheckMilliSeconds	1ba5f144-55a1-4b23-af4d-e008b25938c4	1000
maxDeltaTimeSeconds	1ba5f144-55a1-4b23-af4d-e008b25938c4	43200
failureFactor	1ba5f144-55a1-4b23-af4d-e008b25938c4	30
realmReusableOtpCode	1ba5f144-55a1-4b23-af4d-e008b25938c4	false
defaultSignatureAlgorithm	1ba5f144-55a1-4b23-af4d-e008b25938c4	RS256
offlineSessionMaxLifespanEnabled	1ba5f144-55a1-4b23-af4d-e008b25938c4	false
offlineSessionMaxLifespan	1ba5f144-55a1-4b23-af4d-e008b25938c4	5184000
actionTokenGeneratedByAdminLifespan	1ba5f144-55a1-4b23-af4d-e008b25938c4	43200
actionTokenGeneratedByUserLifespan	1ba5f144-55a1-4b23-af4d-e008b25938c4	300
oauth2DeviceCodeLifespan	1ba5f144-55a1-4b23-af4d-e008b25938c4	600
oauth2DevicePollingInterval	1ba5f144-55a1-4b23-af4d-e008b25938c4	5
webAuthnPolicyRpEntityName	1ba5f144-55a1-4b23-af4d-e008b25938c4	keycloak
webAuthnPolicySignatureAlgorithms	1ba5f144-55a1-4b23-af4d-e008b25938c4	ES256
webAuthnPolicyRpId	1ba5f144-55a1-4b23-af4d-e008b25938c4	
webAuthnPolicyAttestationConveyancePreference	1ba5f144-55a1-4b23-af4d-e008b25938c4	not specified
webAuthnPolicyAuthenticatorAttachment	1ba5f144-55a1-4b23-af4d-e008b25938c4	not specified
webAuthnPolicyRequireResidentKey	1ba5f144-55a1-4b23-af4d-e008b25938c4	not specified
webAuthnPolicyUserVerificationRequirement	1ba5f144-55a1-4b23-af4d-e008b25938c4	not specified
webAuthnPolicyCreateTimeout	1ba5f144-55a1-4b23-af4d-e008b25938c4	0
webAuthnPolicyAvoidSameAuthenticatorRegister	1ba5f144-55a1-4b23-af4d-e008b25938c4	false
webAuthnPolicyRpEntityNamePasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	keycloak
webAuthnPolicySignatureAlgorithmsPasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	ES256
webAuthnPolicyRpIdPasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	
webAuthnPolicyAttestationConveyancePreferencePasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	not specified
webAuthnPolicyAuthenticatorAttachmentPasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	not specified
webAuthnPolicyRequireResidentKeyPasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	not specified
webAuthnPolicyUserVerificationRequirementPasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	not specified
webAuthnPolicyCreateTimeoutPasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	0
webAuthnPolicyAvoidSameAuthenticatorRegisterPasswordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	false
cibaBackchannelTokenDeliveryMode	1ba5f144-55a1-4b23-af4d-e008b25938c4	poll
cibaExpiresIn	1ba5f144-55a1-4b23-af4d-e008b25938c4	120
cibaInterval	1ba5f144-55a1-4b23-af4d-e008b25938c4	5
cibaAuthRequestedUserHint	1ba5f144-55a1-4b23-af4d-e008b25938c4	login_hint
parRequestUriLifespan	1ba5f144-55a1-4b23-af4d-e008b25938c4	60
\.


--
-- Data for Name: realm_default_groups; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm_default_groups (realm_id, group_id) FROM stdin;
\.


--
-- Data for Name: realm_enabled_event_types; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm_enabled_event_types (realm_id, value) FROM stdin;
\.


--
-- Data for Name: realm_events_listeners; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm_events_listeners (realm_id, value) FROM stdin;
37d4f45c-5459-45ea-ba77-f357d838b481	jboss-logging
1ba5f144-55a1-4b23-af4d-e008b25938c4	jboss-logging
\.


--
-- Data for Name: realm_localizations; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm_localizations (realm_id, locale, texts) FROM stdin;
\.


--
-- Data for Name: realm_required_credential; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm_required_credential (type, form_label, input, secret, realm_id) FROM stdin;
password	password	t	t	37d4f45c-5459-45ea-ba77-f357d838b481
password	password	t	t	1ba5f144-55a1-4b23-af4d-e008b25938c4
\.


--
-- Data for Name: realm_smtp_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm_smtp_config (realm_id, value, name) FROM stdin;
\.


--
-- Data for Name: realm_supported_locales; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.realm_supported_locales (realm_id, value) FROM stdin;
\.


--
-- Data for Name: redirect_uris; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.redirect_uris (client_id, value) FROM stdin;
a5382454-6800-48d0-a433-97addb5a3d57	/realms/master/account/*
2c789934-00e1-43b4-a767-4afc45b6be49	/realms/master/account/*
0516f053-3fcc-4ecb-a941-88c67ab3b072	/admin/master/console/*
7ac703e8-7754-45fe-84a0-7f44abfc0a1e	/realms/clinic-realm/account/*
e2e69fc3-913a-4348-972c-5e718ce53aff	/realms/clinic-realm/account/*
af963c75-4cb1-4faf-bc5f-70a66de8fd95	/admin/clinic-realm/console/*
d283ddd5-d949-4a07-a847-718fe309c879	https://localhost/*
\.


--
-- Data for Name: required_action_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.required_action_config (required_action_id, value, name) FROM stdin;
\.


--
-- Data for Name: required_action_provider; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) FROM stdin;
fe27d677-d204-49da-a129-79b2be52551a	VERIFY_EMAIL	Verify Email	37d4f45c-5459-45ea-ba77-f357d838b481	t	f	VERIFY_EMAIL	50
7888fa8f-e66f-4f36-a104-6e85303af8d7	UPDATE_PROFILE	Update Profile	37d4f45c-5459-45ea-ba77-f357d838b481	t	f	UPDATE_PROFILE	40
c521ebf1-efe5-4754-b7dc-185c36f32d24	CONFIGURE_TOTP	Configure OTP	37d4f45c-5459-45ea-ba77-f357d838b481	t	f	CONFIGURE_TOTP	10
46de1bbf-9364-449d-a269-1256b6208440	UPDATE_PASSWORD	Update Password	37d4f45c-5459-45ea-ba77-f357d838b481	t	f	UPDATE_PASSWORD	30
f611be39-2c16-4d04-9f92-3754e1ec8d0c	TERMS_AND_CONDITIONS	Terms and Conditions	37d4f45c-5459-45ea-ba77-f357d838b481	f	f	TERMS_AND_CONDITIONS	20
87846506-cff1-4167-8c9e-ee96506e9256	delete_account	Delete Account	37d4f45c-5459-45ea-ba77-f357d838b481	f	f	delete_account	60
072f448a-6d18-44b5-91d7-1719c7f4ad6f	update_user_locale	Update User Locale	37d4f45c-5459-45ea-ba77-f357d838b481	t	f	update_user_locale	1000
b4438515-dbce-4061-a1e3-cef6848b6d82	webauthn-register	Webauthn Register	37d4f45c-5459-45ea-ba77-f357d838b481	t	f	webauthn-register	70
82527771-c530-49ff-ae54-5cc63bcce336	webauthn-register-passwordless	Webauthn Register Passwordless	37d4f45c-5459-45ea-ba77-f357d838b481	t	f	webauthn-register-passwordless	80
4dcd06fd-5d38-4cb8-a000-ba694f49e229	VERIFY_EMAIL	Verify Email	1ba5f144-55a1-4b23-af4d-e008b25938c4	t	f	VERIFY_EMAIL	50
c142170a-41f4-4467-93c0-3e53dd8545fa	UPDATE_PROFILE	Update Profile	1ba5f144-55a1-4b23-af4d-e008b25938c4	t	f	UPDATE_PROFILE	40
e0296cc4-2f78-4507-a39e-a0987f6a8f0e	CONFIGURE_TOTP	Configure OTP	1ba5f144-55a1-4b23-af4d-e008b25938c4	t	f	CONFIGURE_TOTP	10
4a1aeee6-bb27-4ff2-a27c-db02987ab264	UPDATE_PASSWORD	Update Password	1ba5f144-55a1-4b23-af4d-e008b25938c4	t	f	UPDATE_PASSWORD	30
37e351f6-d9d1-4c5c-a4e1-6c2311e8acf6	TERMS_AND_CONDITIONS	Terms and Conditions	1ba5f144-55a1-4b23-af4d-e008b25938c4	f	f	TERMS_AND_CONDITIONS	20
d46796a6-2976-4439-855c-37531ad92738	delete_account	Delete Account	1ba5f144-55a1-4b23-af4d-e008b25938c4	f	f	delete_account	60
72a51717-bd0c-4852-a83a-c732994aa343	update_user_locale	Update User Locale	1ba5f144-55a1-4b23-af4d-e008b25938c4	t	f	update_user_locale	1000
fcb33238-95cc-4e88-ae6f-bf6282259456	webauthn-register	Webauthn Register	1ba5f144-55a1-4b23-af4d-e008b25938c4	t	f	webauthn-register	70
2695ba42-b874-4d85-a78d-6417bf8e92e2	webauthn-register-passwordless	Webauthn Register Passwordless	1ba5f144-55a1-4b23-af4d-e008b25938c4	t	f	webauthn-register-passwordless	80
\.


--
-- Data for Name: resource_attribute; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_attribute (id, name, value, resource_id) FROM stdin;
\.


--
-- Data for Name: resource_policy; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_policy (resource_id, policy_id) FROM stdin;
\.


--
-- Data for Name: resource_scope; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_scope (resource_id, scope_id) FROM stdin;
\.


--
-- Data for Name: resource_server; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_server (id, allow_rs_remote_mgmt, policy_enforce_mode, decision_strategy) FROM stdin;
d283ddd5-d949-4a07-a847-718fe309c879	t	0	1
\.


--
-- Data for Name: resource_server_perm_ticket; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_server_perm_ticket (id, owner, requester, created_timestamp, granted_timestamp, resource_id, scope_id, resource_server_id, policy_id) FROM stdin;
\.


--
-- Data for Name: resource_server_policy; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_server_policy (id, name, description, type, decision_strategy, logic, resource_server_id, owner) FROM stdin;
a18b8f1e-6e89-4e85-adaa-4be073acdcbe	Default Policy	A policy that grants access only for users within this realm	js	0	0	d283ddd5-d949-4a07-a847-718fe309c879	\N
e15369e6-d97f-4a3a-a752-dc515199a30c	Default Permission	A permission that applies to the default resource type	resource	1	0	d283ddd5-d949-4a07-a847-718fe309c879	\N
\.


--
-- Data for Name: resource_server_resource; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_server_resource (id, name, type, icon_uri, owner, resource_server_id, owner_managed_access, display_name) FROM stdin;
ef53b52a-4bf0-43a7-b6ad-1e9ac793770a	Default Resource	urn:hapi-fhir-client:resources:default	\N	d283ddd5-d949-4a07-a847-718fe309c879	d283ddd5-d949-4a07-a847-718fe309c879	f	\N
\.


--
-- Data for Name: resource_server_scope; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_server_scope (id, name, icon_uri, resource_server_id, display_name) FROM stdin;
\.


--
-- Data for Name: resource_uris; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.resource_uris (resource_id, value) FROM stdin;
ef53b52a-4bf0-43a7-b6ad-1e9ac793770a	/*
\.


--
-- Data for Name: role_attribute; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.role_attribute (id, role_id, name, value) FROM stdin;
\.


--
-- Data for Name: scope_mapping; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.scope_mapping (client_id, role_id) FROM stdin;
2c789934-00e1-43b4-a767-4afc45b6be49	e64d0f6c-5920-4146-ba9f-9f8d09ea2cb3
2c789934-00e1-43b4-a767-4afc45b6be49	7aa8f928-bfb3-486c-9d94-ddbbf8464e13
e2e69fc3-913a-4348-972c-5e718ce53aff	349676d3-3614-4061-89a9-b1cee190604f
e2e69fc3-913a-4348-972c-5e718ce53aff	f2716d68-af5c-42bc-a66a-1f8a4a1d89be
\.


--
-- Data for Name: scope_policy; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.scope_policy (scope_id, policy_id) FROM stdin;
\.


--
-- Data for Name: user_attribute; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_attribute (name, value, user_id, id) FROM stdin;
\.


--
-- Data for Name: user_consent; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_consent (id, client_id, user_id, created_date, last_updated_date, client_storage_provider, external_client_id) FROM stdin;
\.


--
-- Data for Name: user_consent_client_scope; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_consent_client_scope (user_consent_id, scope_id) FROM stdin;
\.


--
-- Data for Name: user_entity; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_entity (id, email, email_constraint, email_verified, enabled, federation_link, first_name, last_name, realm_id, username, created_timestamp, service_account_client_link, not_before) FROM stdin;
2c1cec49-5c40-433b-b4b6-4ae96e5a8412	\N	881c6ab4-5b83-4c24-83c2-d60e89705b10	f	t	\N	\N	\N	37d4f45c-5459-45ea-ba77-f357d838b481	admin	1774025852435	\N	0
fe1120c3-215f-4423-a55a-9a5f64fd9f6f	\N	bba9f337-dac2-494c-a436-60dffede30a9	f	t	\N	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	service-account-hapi-fhir-client	1774027386759	d283ddd5-d949-4a07-a847-718fe309c879	0
8a6e360a-6196-40ed-ba1f-5aab167332d8	\N	849fb316-cc0d-445a-8e25-4545591b3cd2	f	t	\N	\N	\N	1ba5f144-55a1-4b23-af4d-e008b25938c4	dr.smith	1774027694496	\N	0
\.


--
-- Data for Name: user_federation_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_federation_config (user_federation_provider_id, value, name) FROM stdin;
\.


--
-- Data for Name: user_federation_mapper; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_federation_mapper (id, name, federation_provider_id, federation_mapper_type, realm_id) FROM stdin;
\.


--
-- Data for Name: user_federation_mapper_config; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_federation_mapper_config (user_federation_mapper_id, value, name) FROM stdin;
\.


--
-- Data for Name: user_federation_provider; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_federation_provider (id, changed_sync_period, display_name, full_sync_period, last_sync, priority, provider_name, realm_id) FROM stdin;
\.


--
-- Data for Name: user_group_membership; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_group_membership (group_id, user_id) FROM stdin;
\.


--
-- Data for Name: user_required_action; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_required_action (user_id, required_action) FROM stdin;
\.


--
-- Data for Name: user_role_mapping; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_role_mapping (role_id, user_id) FROM stdin;
f4b25e78-4855-4067-b145-8f3b818ff133	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
52674046-e0f2-41b7-a0f7-0e85fd228739	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
1867d37e-187d-45ee-9b04-a85433b572df	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
45c7f60f-38bc-4e3f-87c7-3a307158a2c2	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
9b9fcb61-39cb-4ffc-9346-2d27241c5b7a	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
c717b6b0-07be-47d8-9d0c-1309e773ec97	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
fdc8a3e7-d446-40bb-adbc-92e05171e1cf	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
c37f7fdf-6f9e-40fb-b588-4545f1e87688	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
69861e47-9a12-4d44-a7d7-aaa01a14398a	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
a08592b8-2ad2-448e-ae83-58ac9fcc3079	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
866a510a-355a-433c-835b-a353639370d0	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
bf2681ae-b952-4a87-b66e-d46a6bf10e8c	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
b1373d4a-8662-4389-859a-21153754c104	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
020cac64-6654-47b0-a5b5-7d57da3d3c22	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
eecfd5f9-bbda-43c8-837f-3a0806d17947	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
1b936fa6-d36f-4bcc-a80e-c7b8b3e06f48	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
668e0c51-a8ed-4639-9739-3cdb043a0884	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
7f50e7af-80d6-46cf-84fc-459a13a262e6	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
811c7d8e-4c24-40b5-821e-52f4580b6492	2c1cec49-5c40-433b-b4b6-4ae96e5a8412
ee2b0388-7143-444d-a341-9ce70809b6ed	fe1120c3-215f-4423-a55a-9a5f64fd9f6f
53f269e2-c748-4006-90fd-9e829faa4bcf	fe1120c3-215f-4423-a55a-9a5f64fd9f6f
ee2b0388-7143-444d-a341-9ce70809b6ed	8a6e360a-6196-40ed-ba1f-5aab167332d8
41912857-d211-4326-9c33-beea7a3a4ff4	8a6e360a-6196-40ed-ba1f-5aab167332d8
\.


--
-- Data for Name: user_session; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_session (id, auth_method, ip_address, last_session_refresh, login_username, realm_id, remember_me, started, user_id, user_session_state, broker_session_id, broker_user_id) FROM stdin;
\.


--
-- Data for Name: user_session_note; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.user_session_note (user_session, name, value) FROM stdin;
\.


--
-- Data for Name: username_login_failure; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.username_login_failure (realm_id, username, failed_login_not_before, last_failure, last_ip_failure, num_failures) FROM stdin;
\.


--
-- Data for Name: web_origins; Type: TABLE DATA; Schema: public; Owner: hapi_admin
--

COPY public.web_origins (client_id, value) FROM stdin;
0516f053-3fcc-4ecb-a941-88c67ab3b072	+
af963c75-4cb1-4faf-bc5f-70a66de8fd95	+
d283ddd5-d949-4a07-a847-718fe309c879	https://localhost
\.


--
-- Name: username_login_failure CONSTRAINT_17-2; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.username_login_failure
    ADD CONSTRAINT "CONSTRAINT_17-2" PRIMARY KEY (realm_id, username);


--
-- Name: keycloak_role UK_J3RWUVD56ONTGSUHOGM184WW2-2; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT "UK_J3RWUVD56ONTGSUHOGM184WW2-2" UNIQUE (name, client_realm_constraint);


--
-- Name: client_auth_flow_bindings c_cli_flow_bind; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_auth_flow_bindings
    ADD CONSTRAINT c_cli_flow_bind PRIMARY KEY (client_id, binding_name);


--
-- Name: client_scope_client c_cli_scope_bind; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_scope_client
    ADD CONSTRAINT c_cli_scope_bind PRIMARY KEY (client_id, scope_id);


--
-- Name: client_initial_access cnstr_client_init_acc_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_initial_access
    ADD CONSTRAINT cnstr_client_init_acc_pk PRIMARY KEY (id);


--
-- Name: realm_default_groups con_group_id_def_groups; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT con_group_id_def_groups UNIQUE (group_id);


--
-- Name: broker_link constr_broker_link_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.broker_link
    ADD CONSTRAINT constr_broker_link_pk PRIMARY KEY (identity_provider, user_id);


--
-- Name: client_user_session_note constr_cl_usr_ses_note; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_user_session_note
    ADD CONSTRAINT constr_cl_usr_ses_note PRIMARY KEY (client_session, name);


--
-- Name: component_config constr_component_config_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.component_config
    ADD CONSTRAINT constr_component_config_pk PRIMARY KEY (id);


--
-- Name: component constr_component_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT constr_component_pk PRIMARY KEY (id);


--
-- Name: fed_user_required_action constr_fed_required_action; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.fed_user_required_action
    ADD CONSTRAINT constr_fed_required_action PRIMARY KEY (required_action, user_id);


--
-- Name: fed_user_attribute constr_fed_user_attr_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.fed_user_attribute
    ADD CONSTRAINT constr_fed_user_attr_pk PRIMARY KEY (id);


--
-- Name: fed_user_consent constr_fed_user_consent_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.fed_user_consent
    ADD CONSTRAINT constr_fed_user_consent_pk PRIMARY KEY (id);


--
-- Name: fed_user_credential constr_fed_user_cred_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.fed_user_credential
    ADD CONSTRAINT constr_fed_user_cred_pk PRIMARY KEY (id);


--
-- Name: fed_user_group_membership constr_fed_user_group; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.fed_user_group_membership
    ADD CONSTRAINT constr_fed_user_group PRIMARY KEY (group_id, user_id);


--
-- Name: fed_user_role_mapping constr_fed_user_role; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.fed_user_role_mapping
    ADD CONSTRAINT constr_fed_user_role PRIMARY KEY (role_id, user_id);


--
-- Name: federated_user constr_federated_user; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.federated_user
    ADD CONSTRAINT constr_federated_user PRIMARY KEY (id);


--
-- Name: realm_default_groups constr_realm_default_groups; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT constr_realm_default_groups PRIMARY KEY (realm_id, group_id);


--
-- Name: realm_enabled_event_types constr_realm_enabl_event_types; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_enabled_event_types
    ADD CONSTRAINT constr_realm_enabl_event_types PRIMARY KEY (realm_id, value);


--
-- Name: realm_events_listeners constr_realm_events_listeners; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_events_listeners
    ADD CONSTRAINT constr_realm_events_listeners PRIMARY KEY (realm_id, value);


--
-- Name: realm_supported_locales constr_realm_supported_locales; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_supported_locales
    ADD CONSTRAINT constr_realm_supported_locales PRIMARY KEY (realm_id, value);


--
-- Name: identity_provider constraint_2b; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT constraint_2b PRIMARY KEY (internal_id);


--
-- Name: client_attributes constraint_3c; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_attributes
    ADD CONSTRAINT constraint_3c PRIMARY KEY (client_id, name);


--
-- Name: event_entity constraint_4; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.event_entity
    ADD CONSTRAINT constraint_4 PRIMARY KEY (id);


--
-- Name: federated_identity constraint_40; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.federated_identity
    ADD CONSTRAINT constraint_40 PRIMARY KEY (identity_provider, user_id);


--
-- Name: realm constraint_4a; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm
    ADD CONSTRAINT constraint_4a PRIMARY KEY (id);


--
-- Name: client_session_role constraint_5; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session_role
    ADD CONSTRAINT constraint_5 PRIMARY KEY (client_session, role_id);


--
-- Name: user_session constraint_57; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_session
    ADD CONSTRAINT constraint_57 PRIMARY KEY (id);


--
-- Name: user_federation_provider constraint_5c; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_provider
    ADD CONSTRAINT constraint_5c PRIMARY KEY (id);


--
-- Name: client_session_note constraint_5e; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session_note
    ADD CONSTRAINT constraint_5e PRIMARY KEY (client_session, name);


--
-- Name: client constraint_7; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT constraint_7 PRIMARY KEY (id);


--
-- Name: client_session constraint_8; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session
    ADD CONSTRAINT constraint_8 PRIMARY KEY (id);


--
-- Name: scope_mapping constraint_81; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT constraint_81 PRIMARY KEY (client_id, role_id);


--
-- Name: client_node_registrations constraint_84; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_node_registrations
    ADD CONSTRAINT constraint_84 PRIMARY KEY (client_id, name);


--
-- Name: realm_attribute constraint_9; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_attribute
    ADD CONSTRAINT constraint_9 PRIMARY KEY (name, realm_id);


--
-- Name: realm_required_credential constraint_92; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_required_credential
    ADD CONSTRAINT constraint_92 PRIMARY KEY (realm_id, type);


--
-- Name: keycloak_role constraint_a; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT constraint_a PRIMARY KEY (id);


--
-- Name: admin_event_entity constraint_admin_event_entity; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.admin_event_entity
    ADD CONSTRAINT constraint_admin_event_entity PRIMARY KEY (id);


--
-- Name: authenticator_config_entry constraint_auth_cfg_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.authenticator_config_entry
    ADD CONSTRAINT constraint_auth_cfg_pk PRIMARY KEY (authenticator_id, name);


--
-- Name: authentication_execution constraint_auth_exec_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT constraint_auth_exec_pk PRIMARY KEY (id);


--
-- Name: authentication_flow constraint_auth_flow_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.authentication_flow
    ADD CONSTRAINT constraint_auth_flow_pk PRIMARY KEY (id);


--
-- Name: authenticator_config constraint_auth_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.authenticator_config
    ADD CONSTRAINT constraint_auth_pk PRIMARY KEY (id);


--
-- Name: client_session_auth_status constraint_auth_status_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session_auth_status
    ADD CONSTRAINT constraint_auth_status_pk PRIMARY KEY (client_session, authenticator);


--
-- Name: user_role_mapping constraint_c; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_role_mapping
    ADD CONSTRAINT constraint_c PRIMARY KEY (role_id, user_id);


--
-- Name: composite_role constraint_composite_role; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT constraint_composite_role PRIMARY KEY (composite, child_role);


--
-- Name: client_session_prot_mapper constraint_cs_pmp_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session_prot_mapper
    ADD CONSTRAINT constraint_cs_pmp_pk PRIMARY KEY (client_session, protocol_mapper_id);


--
-- Name: identity_provider_config constraint_d; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.identity_provider_config
    ADD CONSTRAINT constraint_d PRIMARY KEY (identity_provider_id, name);


--
-- Name: policy_config constraint_dpc; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.policy_config
    ADD CONSTRAINT constraint_dpc PRIMARY KEY (policy_id, name);


--
-- Name: realm_smtp_config constraint_e; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_smtp_config
    ADD CONSTRAINT constraint_e PRIMARY KEY (realm_id, name);


--
-- Name: credential constraint_f; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.credential
    ADD CONSTRAINT constraint_f PRIMARY KEY (id);


--
-- Name: user_federation_config constraint_f9; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_config
    ADD CONSTRAINT constraint_f9 PRIMARY KEY (user_federation_provider_id, name);


--
-- Name: resource_server_perm_ticket constraint_fapmt; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT constraint_fapmt PRIMARY KEY (id);


--
-- Name: resource_server_resource constraint_farsr; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT constraint_farsr PRIMARY KEY (id);


--
-- Name: resource_server_policy constraint_farsrp; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT constraint_farsrp PRIMARY KEY (id);


--
-- Name: associated_policy constraint_farsrpap; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT constraint_farsrpap PRIMARY KEY (policy_id, associated_policy_id);


--
-- Name: resource_policy constraint_farsrpp; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT constraint_farsrpp PRIMARY KEY (resource_id, policy_id);


--
-- Name: resource_server_scope constraint_farsrs; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT constraint_farsrs PRIMARY KEY (id);


--
-- Name: resource_scope constraint_farsrsp; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT constraint_farsrsp PRIMARY KEY (resource_id, scope_id);


--
-- Name: scope_policy constraint_farsrsps; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT constraint_farsrsps PRIMARY KEY (scope_id, policy_id);


--
-- Name: user_entity constraint_fb; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT constraint_fb PRIMARY KEY (id);


--
-- Name: user_federation_mapper_config constraint_fedmapper_cfg_pm; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_mapper_config
    ADD CONSTRAINT constraint_fedmapper_cfg_pm PRIMARY KEY (user_federation_mapper_id, name);


--
-- Name: user_federation_mapper constraint_fedmapperpm; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT constraint_fedmapperpm PRIMARY KEY (id);


--
-- Name: fed_user_consent_cl_scope constraint_fgrntcsnt_clsc_pm; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.fed_user_consent_cl_scope
    ADD CONSTRAINT constraint_fgrntcsnt_clsc_pm PRIMARY KEY (user_consent_id, scope_id);


--
-- Name: user_consent_client_scope constraint_grntcsnt_clsc_pm; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_consent_client_scope
    ADD CONSTRAINT constraint_grntcsnt_clsc_pm PRIMARY KEY (user_consent_id, scope_id);


--
-- Name: user_consent constraint_grntcsnt_pm; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT constraint_grntcsnt_pm PRIMARY KEY (id);


--
-- Name: keycloak_group constraint_group; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT constraint_group PRIMARY KEY (id);


--
-- Name: group_attribute constraint_group_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.group_attribute
    ADD CONSTRAINT constraint_group_attribute_pk PRIMARY KEY (id);


--
-- Name: group_role_mapping constraint_group_role; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT constraint_group_role PRIMARY KEY (role_id, group_id);


--
-- Name: identity_provider_mapper constraint_idpm; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.identity_provider_mapper
    ADD CONSTRAINT constraint_idpm PRIMARY KEY (id);


--
-- Name: idp_mapper_config constraint_idpmconfig; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.idp_mapper_config
    ADD CONSTRAINT constraint_idpmconfig PRIMARY KEY (idp_mapper_id, name);


--
-- Name: migration_model constraint_migmod; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.migration_model
    ADD CONSTRAINT constraint_migmod PRIMARY KEY (id);


--
-- Name: offline_client_session constraint_offl_cl_ses_pk3; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.offline_client_session
    ADD CONSTRAINT constraint_offl_cl_ses_pk3 PRIMARY KEY (user_session_id, client_id, client_storage_provider, external_client_id, offline_flag);


--
-- Name: offline_user_session constraint_offl_us_ses_pk2; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.offline_user_session
    ADD CONSTRAINT constraint_offl_us_ses_pk2 PRIMARY KEY (user_session_id, offline_flag);


--
-- Name: protocol_mapper constraint_pcm; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT constraint_pcm PRIMARY KEY (id);


--
-- Name: protocol_mapper_config constraint_pmconfig; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.protocol_mapper_config
    ADD CONSTRAINT constraint_pmconfig PRIMARY KEY (protocol_mapper_id, name);


--
-- Name: redirect_uris constraint_redirect_uris; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.redirect_uris
    ADD CONSTRAINT constraint_redirect_uris PRIMARY KEY (client_id, value);


--
-- Name: required_action_config constraint_req_act_cfg_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.required_action_config
    ADD CONSTRAINT constraint_req_act_cfg_pk PRIMARY KEY (required_action_id, name);


--
-- Name: required_action_provider constraint_req_act_prv_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.required_action_provider
    ADD CONSTRAINT constraint_req_act_prv_pk PRIMARY KEY (id);


--
-- Name: user_required_action constraint_required_action; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_required_action
    ADD CONSTRAINT constraint_required_action PRIMARY KEY (required_action, user_id);


--
-- Name: resource_uris constraint_resour_uris_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_uris
    ADD CONSTRAINT constraint_resour_uris_pk PRIMARY KEY (resource_id, value);


--
-- Name: role_attribute constraint_role_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.role_attribute
    ADD CONSTRAINT constraint_role_attribute_pk PRIMARY KEY (id);


--
-- Name: user_attribute constraint_user_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_attribute
    ADD CONSTRAINT constraint_user_attribute_pk PRIMARY KEY (id);


--
-- Name: user_group_membership constraint_user_group; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_group_membership
    ADD CONSTRAINT constraint_user_group PRIMARY KEY (group_id, user_id);


--
-- Name: user_session_note constraint_usn_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_session_note
    ADD CONSTRAINT constraint_usn_pk PRIMARY KEY (user_session, name);


--
-- Name: web_origins constraint_web_origins; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.web_origins
    ADD CONSTRAINT constraint_web_origins PRIMARY KEY (client_id, value);


--
-- Name: databasechangeloglock databasechangeloglock_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.databasechangeloglock
    ADD CONSTRAINT databasechangeloglock_pkey PRIMARY KEY (id);


--
-- Name: client_scope_attributes pk_cl_tmpl_attr; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_scope_attributes
    ADD CONSTRAINT pk_cl_tmpl_attr PRIMARY KEY (scope_id, name);


--
-- Name: client_scope pk_cli_template; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT pk_cli_template PRIMARY KEY (id);


--
-- Name: resource_server pk_resource_server; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server
    ADD CONSTRAINT pk_resource_server PRIMARY KEY (id);


--
-- Name: client_scope_role_mapping pk_template_scope; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT pk_template_scope PRIMARY KEY (scope_id, role_id);


--
-- Name: default_client_scope r_def_cli_scope_bind; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT r_def_cli_scope_bind PRIMARY KEY (realm_id, scope_id);


--
-- Name: realm_localizations realm_localizations_pkey; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_localizations
    ADD CONSTRAINT realm_localizations_pkey PRIMARY KEY (realm_id, locale);


--
-- Name: resource_attribute res_attr_pk; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_attribute
    ADD CONSTRAINT res_attr_pk PRIMARY KEY (id);


--
-- Name: keycloak_group sibling_names; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT sibling_names UNIQUE (realm_id, parent_group, name);


--
-- Name: identity_provider uk_2daelwnibji49avxsrtuf6xj33; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT uk_2daelwnibji49avxsrtuf6xj33 UNIQUE (provider_alias, realm_id);


--
-- Name: client uk_b71cjlbenv945rb6gcon438at; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT uk_b71cjlbenv945rb6gcon438at UNIQUE (realm_id, client_id);


--
-- Name: client_scope uk_cli_scope; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT uk_cli_scope UNIQUE (realm_id, name);


--
-- Name: user_entity uk_dykn684sl8up1crfei6eckhd7; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT uk_dykn684sl8up1crfei6eckhd7 UNIQUE (realm_id, email_constraint);


--
-- Name: resource_server_resource uk_frsr6t700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT uk_frsr6t700s9v50bu18ws5ha6 UNIQUE (name, owner, resource_server_id);


--
-- Name: resource_server_perm_ticket uk_frsr6t700s9v50bu18ws5pmt; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT uk_frsr6t700s9v50bu18ws5pmt UNIQUE (owner, requester, resource_server_id, resource_id, scope_id);


--
-- Name: resource_server_policy uk_frsrpt700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT uk_frsrpt700s9v50bu18ws5ha6 UNIQUE (name, resource_server_id);


--
-- Name: resource_server_scope uk_frsrst700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT uk_frsrst700s9v50bu18ws5ha6 UNIQUE (name, resource_server_id);


--
-- Name: user_consent uk_jkuwuvd56ontgsuhogm8uewrt; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT uk_jkuwuvd56ontgsuhogm8uewrt UNIQUE (client_id, client_storage_provider, external_client_id, user_id);


--
-- Name: realm uk_orvsdmla56612eaefiq6wl5oi; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm
    ADD CONSTRAINT uk_orvsdmla56612eaefiq6wl5oi UNIQUE (name);


--
-- Name: user_entity uk_ru8tt6t700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT uk_ru8tt6t700s9v50bu18ws5ha6 UNIQUE (realm_id, username);


--
-- Name: idx_admin_event_time; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_admin_event_time ON public.admin_event_entity USING btree (realm_id, admin_event_time);


--
-- Name: idx_assoc_pol_assoc_pol_id; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_assoc_pol_assoc_pol_id ON public.associated_policy USING btree (associated_policy_id);


--
-- Name: idx_auth_config_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_auth_config_realm ON public.authenticator_config USING btree (realm_id);


--
-- Name: idx_auth_exec_flow; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_auth_exec_flow ON public.authentication_execution USING btree (flow_id);


--
-- Name: idx_auth_exec_realm_flow; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_auth_exec_realm_flow ON public.authentication_execution USING btree (realm_id, flow_id);


--
-- Name: idx_auth_flow_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_auth_flow_realm ON public.authentication_flow USING btree (realm_id);


--
-- Name: idx_cl_clscope; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_cl_clscope ON public.client_scope_client USING btree (scope_id);


--
-- Name: idx_client_id; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_client_id ON public.client USING btree (client_id);


--
-- Name: idx_client_init_acc_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_client_init_acc_realm ON public.client_initial_access USING btree (realm_id);


--
-- Name: idx_client_session_session; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_client_session_session ON public.client_session USING btree (session_id);


--
-- Name: idx_clscope_attrs; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_clscope_attrs ON public.client_scope_attributes USING btree (scope_id);


--
-- Name: idx_clscope_cl; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_clscope_cl ON public.client_scope_client USING btree (client_id);


--
-- Name: idx_clscope_protmap; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_clscope_protmap ON public.protocol_mapper USING btree (client_scope_id);


--
-- Name: idx_clscope_role; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_clscope_role ON public.client_scope_role_mapping USING btree (scope_id);


--
-- Name: idx_compo_config_compo; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_compo_config_compo ON public.component_config USING btree (component_id);


--
-- Name: idx_component_provider_type; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_component_provider_type ON public.component USING btree (provider_type);


--
-- Name: idx_component_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_component_realm ON public.component USING btree (realm_id);


--
-- Name: idx_composite; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_composite ON public.composite_role USING btree (composite);


--
-- Name: idx_composite_child; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_composite_child ON public.composite_role USING btree (child_role);


--
-- Name: idx_defcls_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_defcls_realm ON public.default_client_scope USING btree (realm_id);


--
-- Name: idx_defcls_scope; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_defcls_scope ON public.default_client_scope USING btree (scope_id);


--
-- Name: idx_event_time; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_event_time ON public.event_entity USING btree (realm_id, event_time);


--
-- Name: idx_fedidentity_feduser; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fedidentity_feduser ON public.federated_identity USING btree (federated_user_id);


--
-- Name: idx_fedidentity_user; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fedidentity_user ON public.federated_identity USING btree (user_id);


--
-- Name: idx_fu_attribute; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_attribute ON public.fed_user_attribute USING btree (user_id, realm_id, name);


--
-- Name: idx_fu_cnsnt_ext; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_cnsnt_ext ON public.fed_user_consent USING btree (user_id, client_storage_provider, external_client_id);


--
-- Name: idx_fu_consent; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_consent ON public.fed_user_consent USING btree (user_id, client_id);


--
-- Name: idx_fu_consent_ru; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_consent_ru ON public.fed_user_consent USING btree (realm_id, user_id);


--
-- Name: idx_fu_credential; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_credential ON public.fed_user_credential USING btree (user_id, type);


--
-- Name: idx_fu_credential_ru; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_credential_ru ON public.fed_user_credential USING btree (realm_id, user_id);


--
-- Name: idx_fu_group_membership; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_group_membership ON public.fed_user_group_membership USING btree (user_id, group_id);


--
-- Name: idx_fu_group_membership_ru; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_group_membership_ru ON public.fed_user_group_membership USING btree (realm_id, user_id);


--
-- Name: idx_fu_required_action; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_required_action ON public.fed_user_required_action USING btree (user_id, required_action);


--
-- Name: idx_fu_required_action_ru; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_required_action_ru ON public.fed_user_required_action USING btree (realm_id, user_id);


--
-- Name: idx_fu_role_mapping; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_role_mapping ON public.fed_user_role_mapping USING btree (user_id, role_id);


--
-- Name: idx_fu_role_mapping_ru; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_fu_role_mapping_ru ON public.fed_user_role_mapping USING btree (realm_id, user_id);


--
-- Name: idx_group_att_by_name_value; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_group_att_by_name_value ON public.group_attribute USING btree (name, ((value)::character varying(250)));


--
-- Name: idx_group_attr_group; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_group_attr_group ON public.group_attribute USING btree (group_id);


--
-- Name: idx_group_role_mapp_group; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_group_role_mapp_group ON public.group_role_mapping USING btree (group_id);


--
-- Name: idx_id_prov_mapp_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_id_prov_mapp_realm ON public.identity_provider_mapper USING btree (realm_id);


--
-- Name: idx_ident_prov_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_ident_prov_realm ON public.identity_provider USING btree (realm_id);


--
-- Name: idx_keycloak_role_client; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_keycloak_role_client ON public.keycloak_role USING btree (client);


--
-- Name: idx_keycloak_role_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_keycloak_role_realm ON public.keycloak_role USING btree (realm);


--
-- Name: idx_offline_css_preload; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_offline_css_preload ON public.offline_client_session USING btree (client_id, offline_flag);


--
-- Name: idx_offline_uss_by_user; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_offline_uss_by_user ON public.offline_user_session USING btree (user_id, realm_id, offline_flag);


--
-- Name: idx_offline_uss_by_usersess; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_offline_uss_by_usersess ON public.offline_user_session USING btree (realm_id, offline_flag, user_session_id);


--
-- Name: idx_offline_uss_createdon; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_offline_uss_createdon ON public.offline_user_session USING btree (created_on);


--
-- Name: idx_offline_uss_preload; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_offline_uss_preload ON public.offline_user_session USING btree (offline_flag, created_on, user_session_id);


--
-- Name: idx_protocol_mapper_client; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_protocol_mapper_client ON public.protocol_mapper USING btree (client_id);


--
-- Name: idx_realm_attr_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_realm_attr_realm ON public.realm_attribute USING btree (realm_id);


--
-- Name: idx_realm_clscope; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_realm_clscope ON public.client_scope USING btree (realm_id);


--
-- Name: idx_realm_def_grp_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_realm_def_grp_realm ON public.realm_default_groups USING btree (realm_id);


--
-- Name: idx_realm_evt_list_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_realm_evt_list_realm ON public.realm_events_listeners USING btree (realm_id);


--
-- Name: idx_realm_evt_types_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_realm_evt_types_realm ON public.realm_enabled_event_types USING btree (realm_id);


--
-- Name: idx_realm_master_adm_cli; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_realm_master_adm_cli ON public.realm USING btree (master_admin_client);


--
-- Name: idx_realm_supp_local_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_realm_supp_local_realm ON public.realm_supported_locales USING btree (realm_id);


--
-- Name: idx_redir_uri_client; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_redir_uri_client ON public.redirect_uris USING btree (client_id);


--
-- Name: idx_req_act_prov_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_req_act_prov_realm ON public.required_action_provider USING btree (realm_id);


--
-- Name: idx_res_policy_policy; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_res_policy_policy ON public.resource_policy USING btree (policy_id);


--
-- Name: idx_res_scope_scope; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_res_scope_scope ON public.resource_scope USING btree (scope_id);


--
-- Name: idx_res_serv_pol_res_serv; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_res_serv_pol_res_serv ON public.resource_server_policy USING btree (resource_server_id);


--
-- Name: idx_res_srv_res_res_srv; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_res_srv_res_res_srv ON public.resource_server_resource USING btree (resource_server_id);


--
-- Name: idx_res_srv_scope_res_srv; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_res_srv_scope_res_srv ON public.resource_server_scope USING btree (resource_server_id);


--
-- Name: idx_role_attribute; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_role_attribute ON public.role_attribute USING btree (role_id);


--
-- Name: idx_role_clscope; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_role_clscope ON public.client_scope_role_mapping USING btree (role_id);


--
-- Name: idx_scope_mapping_role; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_scope_mapping_role ON public.scope_mapping USING btree (role_id);


--
-- Name: idx_scope_policy_policy; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_scope_policy_policy ON public.scope_policy USING btree (policy_id);


--
-- Name: idx_update_time; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_update_time ON public.migration_model USING btree (update_time);


--
-- Name: idx_us_sess_id_on_cl_sess; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_us_sess_id_on_cl_sess ON public.offline_client_session USING btree (user_session_id);


--
-- Name: idx_usconsent_clscope; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_usconsent_clscope ON public.user_consent_client_scope USING btree (user_consent_id);


--
-- Name: idx_user_attribute; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_attribute ON public.user_attribute USING btree (user_id);


--
-- Name: idx_user_attribute_name; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_attribute_name ON public.user_attribute USING btree (name, value);


--
-- Name: idx_user_consent; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_consent ON public.user_consent USING btree (user_id);


--
-- Name: idx_user_credential; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_credential ON public.credential USING btree (user_id);


--
-- Name: idx_user_email; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_email ON public.user_entity USING btree (email);


--
-- Name: idx_user_group_mapping; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_group_mapping ON public.user_group_membership USING btree (user_id);


--
-- Name: idx_user_reqactions; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_reqactions ON public.user_required_action USING btree (user_id);


--
-- Name: idx_user_role_mapping; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_role_mapping ON public.user_role_mapping USING btree (user_id);


--
-- Name: idx_user_service_account; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_user_service_account ON public.user_entity USING btree (realm_id, service_account_client_link);


--
-- Name: idx_usr_fed_map_fed_prv; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_usr_fed_map_fed_prv ON public.user_federation_mapper USING btree (federation_provider_id);


--
-- Name: idx_usr_fed_map_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_usr_fed_map_realm ON public.user_federation_mapper USING btree (realm_id);


--
-- Name: idx_usr_fed_prv_realm; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_usr_fed_prv_realm ON public.user_federation_provider USING btree (realm_id);


--
-- Name: idx_web_orig_client; Type: INDEX; Schema: public; Owner: hapi_admin
--

CREATE INDEX idx_web_orig_client ON public.web_origins USING btree (client_id);


--
-- Name: client_session_auth_status auth_status_constraint; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session_auth_status
    ADD CONSTRAINT auth_status_constraint FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: identity_provider fk2b4ebc52ae5c3b34; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT fk2b4ebc52ae5c3b34 FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_attributes fk3c47c64beacca966; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_attributes
    ADD CONSTRAINT fk3c47c64beacca966 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: federated_identity fk404288b92ef007a6; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.federated_identity
    ADD CONSTRAINT fk404288b92ef007a6 FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: client_node_registrations fk4129723ba992f594; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_node_registrations
    ADD CONSTRAINT fk4129723ba992f594 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: client_session_note fk5edfb00ff51c2736; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session_note
    ADD CONSTRAINT fk5edfb00ff51c2736 FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: user_session_note fk5edfb00ff51d3472; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_session_note
    ADD CONSTRAINT fk5edfb00ff51d3472 FOREIGN KEY (user_session) REFERENCES public.user_session(id);


--
-- Name: client_session_role fk_11b7sgqw18i532811v7o2dv76; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session_role
    ADD CONSTRAINT fk_11b7sgqw18i532811v7o2dv76 FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: redirect_uris fk_1burs8pb4ouj97h5wuppahv9f; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.redirect_uris
    ADD CONSTRAINT fk_1burs8pb4ouj97h5wuppahv9f FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: user_federation_provider fk_1fj32f6ptolw2qy60cd8n01e8; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_provider
    ADD CONSTRAINT fk_1fj32f6ptolw2qy60cd8n01e8 FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_session_prot_mapper fk_33a8sgqw18i532811v7o2dk89; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session_prot_mapper
    ADD CONSTRAINT fk_33a8sgqw18i532811v7o2dk89 FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: realm_required_credential fk_5hg65lybevavkqfki3kponh9v; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_required_credential
    ADD CONSTRAINT fk_5hg65lybevavkqfki3kponh9v FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: resource_attribute fk_5hrm2vlf9ql5fu022kqepovbr; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_attribute
    ADD CONSTRAINT fk_5hrm2vlf9ql5fu022kqepovbr FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: user_attribute fk_5hrm2vlf9ql5fu043kqepovbr; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_attribute
    ADD CONSTRAINT fk_5hrm2vlf9ql5fu043kqepovbr FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: user_required_action fk_6qj3w1jw9cvafhe19bwsiuvmd; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_required_action
    ADD CONSTRAINT fk_6qj3w1jw9cvafhe19bwsiuvmd FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: keycloak_role fk_6vyqfe4cn4wlq8r6kt5vdsj5c; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT fk_6vyqfe4cn4wlq8r6kt5vdsj5c FOREIGN KEY (realm) REFERENCES public.realm(id);


--
-- Name: realm_smtp_config fk_70ej8xdxgxd0b9hh6180irr0o; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_smtp_config
    ADD CONSTRAINT fk_70ej8xdxgxd0b9hh6180irr0o FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_attribute fk_8shxd6l3e9atqukacxgpffptw; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_attribute
    ADD CONSTRAINT fk_8shxd6l3e9atqukacxgpffptw FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: composite_role fk_a63wvekftu8jo1pnj81e7mce2; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT fk_a63wvekftu8jo1pnj81e7mce2 FOREIGN KEY (composite) REFERENCES public.keycloak_role(id);


--
-- Name: authentication_execution fk_auth_exec_flow; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT fk_auth_exec_flow FOREIGN KEY (flow_id) REFERENCES public.authentication_flow(id);


--
-- Name: authentication_execution fk_auth_exec_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT fk_auth_exec_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: authentication_flow fk_auth_flow_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.authentication_flow
    ADD CONSTRAINT fk_auth_flow_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: authenticator_config fk_auth_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.authenticator_config
    ADD CONSTRAINT fk_auth_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_session fk_b4ao2vcvat6ukau74wbwtfqo1; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_session
    ADD CONSTRAINT fk_b4ao2vcvat6ukau74wbwtfqo1 FOREIGN KEY (session_id) REFERENCES public.user_session(id);


--
-- Name: user_role_mapping fk_c4fqv34p1mbylloxang7b1q3l; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_role_mapping
    ADD CONSTRAINT fk_c4fqv34p1mbylloxang7b1q3l FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: client_scope_attributes fk_cl_scope_attr_scope; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_scope_attributes
    ADD CONSTRAINT fk_cl_scope_attr_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_scope_role_mapping fk_cl_scope_rm_scope; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT fk_cl_scope_rm_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_user_session_note fk_cl_usr_ses_note; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_user_session_note
    ADD CONSTRAINT fk_cl_usr_ses_note FOREIGN KEY (client_session) REFERENCES public.client_session(id);


--
-- Name: protocol_mapper fk_cli_scope_mapper; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT fk_cli_scope_mapper FOREIGN KEY (client_scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_initial_access fk_client_init_acc_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.client_initial_access
    ADD CONSTRAINT fk_client_init_acc_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: component_config fk_component_config; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.component_config
    ADD CONSTRAINT fk_component_config FOREIGN KEY (component_id) REFERENCES public.component(id);


--
-- Name: component fk_component_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT fk_component_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_default_groups fk_def_groups_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT fk_def_groups_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_federation_mapper_config fk_fedmapper_cfg; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_mapper_config
    ADD CONSTRAINT fk_fedmapper_cfg FOREIGN KEY (user_federation_mapper_id) REFERENCES public.user_federation_mapper(id);


--
-- Name: user_federation_mapper fk_fedmapperpm_fedprv; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT fk_fedmapperpm_fedprv FOREIGN KEY (federation_provider_id) REFERENCES public.user_federation_provider(id);


--
-- Name: user_federation_mapper fk_fedmapperpm_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT fk_fedmapperpm_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: associated_policy fk_frsr5s213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT fk_frsr5s213xcx4wnkog82ssrfy FOREIGN KEY (associated_policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: scope_policy fk_frsrasp13xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT fk_frsrasp13xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog82sspmt; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog82sspmt FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_server_resource fk_frsrho213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT fk_frsrho213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog83sspmt; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog83sspmt FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog84sspmt; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog84sspmt FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: associated_policy fk_frsrpas14xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT fk_frsrpas14xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: scope_policy fk_frsrpass3xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT fk_frsrpass3xcx4wnkog82ssrfy FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: resource_server_perm_ticket fk_frsrpo2128cx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrpo2128cx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_server_policy fk_frsrpo213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT fk_frsrpo213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_scope fk_frsrpos13xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT fk_frsrpos13xcx4wnkog82ssrfy FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_policy fk_frsrpos53xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT fk_frsrpos53xcx4wnkog82ssrfy FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_policy fk_frsrpp213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT fk_frsrpp213xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_scope fk_frsrps213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT fk_frsrps213xcx4wnkog82ssrfy FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: resource_server_scope fk_frsrso213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT fk_frsrso213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: composite_role fk_gr7thllb9lu8q4vqa4524jjy8; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT fk_gr7thllb9lu8q4vqa4524jjy8 FOREIGN KEY (child_role) REFERENCES public.keycloak_role(id);


--
-- Name: user_consent_client_scope fk_grntcsnt_clsc_usc; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_consent_client_scope
    ADD CONSTRAINT fk_grntcsnt_clsc_usc FOREIGN KEY (user_consent_id) REFERENCES public.user_consent(id);


--
-- Name: user_consent fk_grntcsnt_user; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT fk_grntcsnt_user FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: group_attribute fk_group_attribute_group; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.group_attribute
    ADD CONSTRAINT fk_group_attribute_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: group_role_mapping fk_group_role_group; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT fk_group_role_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: realm_enabled_event_types fk_h846o4h0w8epx5nwedrf5y69j; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_enabled_event_types
    ADD CONSTRAINT fk_h846o4h0w8epx5nwedrf5y69j FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_events_listeners fk_h846o4h0w8epx5nxev9f5y69j; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_events_listeners
    ADD CONSTRAINT fk_h846o4h0w8epx5nxev9f5y69j FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: identity_provider_mapper fk_idpm_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.identity_provider_mapper
    ADD CONSTRAINT fk_idpm_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: idp_mapper_config fk_idpmconfig; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.idp_mapper_config
    ADD CONSTRAINT fk_idpmconfig FOREIGN KEY (idp_mapper_id) REFERENCES public.identity_provider_mapper(id);


--
-- Name: web_origins fk_lojpho213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.web_origins
    ADD CONSTRAINT fk_lojpho213xcx4wnkog82ssrfy FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: scope_mapping fk_ouse064plmlr732lxjcn1q5f1; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT fk_ouse064plmlr732lxjcn1q5f1 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: protocol_mapper fk_pcm_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT fk_pcm_realm FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: credential fk_pfyr0glasqyl0dei3kl69r6v0; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.credential
    ADD CONSTRAINT fk_pfyr0glasqyl0dei3kl69r6v0 FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: protocol_mapper_config fk_pmconfig; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.protocol_mapper_config
    ADD CONSTRAINT fk_pmconfig FOREIGN KEY (protocol_mapper_id) REFERENCES public.protocol_mapper(id);


--
-- Name: default_client_scope fk_r_def_cli_scope_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT fk_r_def_cli_scope_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: required_action_provider fk_req_act_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.required_action_provider
    ADD CONSTRAINT fk_req_act_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: resource_uris fk_resource_server_uris; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.resource_uris
    ADD CONSTRAINT fk_resource_server_uris FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: role_attribute fk_role_attribute_id; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.role_attribute
    ADD CONSTRAINT fk_role_attribute_id FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: realm_supported_locales fk_supported_locales_realm; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.realm_supported_locales
    ADD CONSTRAINT fk_supported_locales_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_federation_config fk_t13hpu1j94r2ebpekr39x5eu5; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_federation_config
    ADD CONSTRAINT fk_t13hpu1j94r2ebpekr39x5eu5 FOREIGN KEY (user_federation_provider_id) REFERENCES public.user_federation_provider(id);


--
-- Name: user_group_membership fk_user_group_user; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.user_group_membership
    ADD CONSTRAINT fk_user_group_user FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: policy_config fkdc34197cf864c4e43; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.policy_config
    ADD CONSTRAINT fkdc34197cf864c4e43 FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: identity_provider_config fkdc4897cf864c4e43; Type: FK CONSTRAINT; Schema: public; Owner: hapi_admin
--

ALTER TABLE ONLY public.identity_provider_config
    ADD CONSTRAINT fkdc4897cf864c4e43 FOREIGN KEY (identity_provider_id) REFERENCES public.identity_provider(internal_id);


--
-- PostgreSQL database dump complete
--

\unrestrict UwOiWGkH9S8Dua6zUZB3Xjg6ngxBqqKYyQgqqW4LyoeGcXlit7OwdiietWmXtsT

