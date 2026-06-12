--
-- PostgreSQL database dump
--

-- Dumped from database version 13.20
-- Dumped by pg_dump version 13.20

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

ALTER TABLE IF EXISTS ONLY public.guacamole_user_permission DROP CONSTRAINT IF EXISTS guacamole_user_permission_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_permission DROP CONSTRAINT IF EXISTS guacamole_user_permission_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_password_history DROP CONSTRAINT IF EXISTS guacamole_user_password_history_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_history DROP CONSTRAINT IF EXISTS guacamole_user_history_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group_permission DROP CONSTRAINT IF EXISTS guacamole_user_group_permission_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group_permission DROP CONSTRAINT IF EXISTS guacamole_user_group_permission_affected_user_group;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group_member DROP CONSTRAINT IF EXISTS guacamole_user_group_member_parent;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group_member DROP CONSTRAINT IF EXISTS guacamole_user_group_member_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group DROP CONSTRAINT IF EXISTS guacamole_user_group_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group_attribute DROP CONSTRAINT IF EXISTS guacamole_user_group_attribute_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_user DROP CONSTRAINT IF EXISTS guacamole_user_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_attribute DROP CONSTRAINT IF EXISTS guacamole_user_attribute_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_system_permission DROP CONSTRAINT IF EXISTS guacamole_system_permission_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile_permission DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_permission_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile_permission DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_permission_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile_parameter DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_parameter_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile_attribute DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_attribute_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_permission DROP CONSTRAINT IF EXISTS guacamole_connection_permission_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_permission DROP CONSTRAINT IF EXISTS guacamole_connection_permission_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_parameter DROP CONSTRAINT IF EXISTS guacamole_connection_parameter_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection DROP CONSTRAINT IF EXISTS guacamole_connection_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_history DROP CONSTRAINT IF EXISTS guacamole_connection_history_ibfk_3;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_history DROP CONSTRAINT IF EXISTS guacamole_connection_history_ibfk_2;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_history DROP CONSTRAINT IF EXISTS guacamole_connection_history_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_group_permission DROP CONSTRAINT IF EXISTS guacamole_connection_group_permission_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_group_permission DROP CONSTRAINT IF EXISTS guacamole_connection_group_permission_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_group DROP CONSTRAINT IF EXISTS guacamole_connection_group_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_group_attribute DROP CONSTRAINT IF EXISTS guacamole_connection_group_attribute_ibfk_1;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_attribute DROP CONSTRAINT IF EXISTS guacamole_connection_attribute_ibfk_1;
DROP INDEX IF EXISTS public.guacamole_user_permission_entity_id;
DROP INDEX IF EXISTS public.guacamole_user_permission_affected_user_id;
DROP INDEX IF EXISTS public.guacamole_user_password_history_user_id;
DROP INDEX IF EXISTS public.guacamole_user_history_user_id_start_date;
DROP INDEX IF EXISTS public.guacamole_user_history_user_id;
DROP INDEX IF EXISTS public.guacamole_user_history_start_date;
DROP INDEX IF EXISTS public.guacamole_user_history_end_date;
DROP INDEX IF EXISTS public.guacamole_user_group_permission_entity_id;
DROP INDEX IF EXISTS public.guacamole_user_group_permission_affected_user_group_id;
DROP INDEX IF EXISTS public.guacamole_user_group_attribute_user_group_id;
DROP INDEX IF EXISTS public.guacamole_user_attribute_user_id;
DROP INDEX IF EXISTS public.guacamole_system_permission_entity_id;
DROP INDEX IF EXISTS public.guacamole_sharing_profile_primary_connection_id;
DROP INDEX IF EXISTS public.guacamole_sharing_profile_permission_sharing_profile_id;
DROP INDEX IF EXISTS public.guacamole_sharing_profile_permission_entity_id;
DROP INDEX IF EXISTS public.guacamole_sharing_profile_parameter_sharing_profile_id;
DROP INDEX IF EXISTS public.guacamole_sharing_profile_attribute_sharing_profile_id;
DROP INDEX IF EXISTS public.guacamole_connection_permission_entity_id;
DROP INDEX IF EXISTS public.guacamole_connection_permission_connection_id;
DROP INDEX IF EXISTS public.guacamole_connection_parent_id;
DROP INDEX IF EXISTS public.guacamole_connection_parameter_connection_id;
DROP INDEX IF EXISTS public.guacamole_connection_history_user_id;
DROP INDEX IF EXISTS public.guacamole_connection_history_start_date;
DROP INDEX IF EXISTS public.guacamole_connection_history_sharing_profile_id;
DROP INDEX IF EXISTS public.guacamole_connection_history_end_date;
DROP INDEX IF EXISTS public.guacamole_connection_history_connection_id_start_date;
DROP INDEX IF EXISTS public.guacamole_connection_history_connection_id;
DROP INDEX IF EXISTS public.guacamole_connection_group_permission_entity_id;
DROP INDEX IF EXISTS public.guacamole_connection_group_permission_connection_group_id;
DROP INDEX IF EXISTS public.guacamole_connection_group_parent_id;
DROP INDEX IF EXISTS public.guacamole_connection_group_attribute_connection_group_id;
DROP INDEX IF EXISTS public.guacamole_connection_attribute_connection_id;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile DROP CONSTRAINT IF EXISTS sharing_profile_name_primary;
ALTER TABLE IF EXISTS ONLY public.guacamole_user DROP CONSTRAINT IF EXISTS guacamole_user_single_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_user DROP CONSTRAINT IF EXISTS guacamole_user_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_permission DROP CONSTRAINT IF EXISTS guacamole_user_permission_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_password_history DROP CONSTRAINT IF EXISTS guacamole_user_password_history_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_history DROP CONSTRAINT IF EXISTS guacamole_user_history_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group DROP CONSTRAINT IF EXISTS guacamole_user_group_single_entity;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group DROP CONSTRAINT IF EXISTS guacamole_user_group_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group_permission DROP CONSTRAINT IF EXISTS guacamole_user_group_permission_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group_member DROP CONSTRAINT IF EXISTS guacamole_user_group_member_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_group_attribute DROP CONSTRAINT IF EXISTS guacamole_user_group_attribute_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_user_attribute DROP CONSTRAINT IF EXISTS guacamole_user_attribute_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_system_permission DROP CONSTRAINT IF EXISTS guacamole_system_permission_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile_permission DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_permission_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile_parameter DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_parameter_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_sharing_profile_attribute DROP CONSTRAINT IF EXISTS guacamole_sharing_profile_attribute_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_entity DROP CONSTRAINT IF EXISTS guacamole_entity_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_entity DROP CONSTRAINT IF EXISTS guacamole_entity_name_scope;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection DROP CONSTRAINT IF EXISTS guacamole_connection_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_permission DROP CONSTRAINT IF EXISTS guacamole_connection_permission_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_parameter DROP CONSTRAINT IF EXISTS guacamole_connection_parameter_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_history DROP CONSTRAINT IF EXISTS guacamole_connection_history_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_group DROP CONSTRAINT IF EXISTS guacamole_connection_group_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_group_permission DROP CONSTRAINT IF EXISTS guacamole_connection_group_permission_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_group_attribute DROP CONSTRAINT IF EXISTS guacamole_connection_group_attribute_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_attribute DROP CONSTRAINT IF EXISTS guacamole_connection_attribute_pkey;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection DROP CONSTRAINT IF EXISTS connection_name_parent;
ALTER TABLE IF EXISTS ONLY public.guacamole_connection_group DROP CONSTRAINT IF EXISTS connection_group_name_parent;
ALTER TABLE IF EXISTS public.guacamole_user_password_history ALTER COLUMN password_history_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.guacamole_user_history ALTER COLUMN history_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.guacamole_user_group ALTER COLUMN user_group_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.guacamole_user ALTER COLUMN user_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.guacamole_sharing_profile ALTER COLUMN sharing_profile_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.guacamole_entity ALTER COLUMN entity_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.guacamole_connection_history ALTER COLUMN history_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.guacamole_connection_group ALTER COLUMN connection_group_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.guacamole_connection ALTER COLUMN connection_id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.guacamole_user_user_id_seq;
DROP TABLE IF EXISTS public.guacamole_user_permission;
DROP SEQUENCE IF EXISTS public.guacamole_user_password_history_password_history_id_seq;
DROP TABLE IF EXISTS public.guacamole_user_password_history;
DROP SEQUENCE IF EXISTS public.guacamole_user_history_history_id_seq;
DROP TABLE IF EXISTS public.guacamole_user_history;
DROP SEQUENCE IF EXISTS public.guacamole_user_group_user_group_id_seq;
DROP TABLE IF EXISTS public.guacamole_user_group_permission;
DROP TABLE IF EXISTS public.guacamole_user_group_member;
DROP TABLE IF EXISTS public.guacamole_user_group_attribute;
DROP TABLE IF EXISTS public.guacamole_user_group;
DROP TABLE IF EXISTS public.guacamole_user_attribute;
DROP TABLE IF EXISTS public.guacamole_user;
DROP TABLE IF EXISTS public.guacamole_system_permission;
DROP SEQUENCE IF EXISTS public.guacamole_sharing_profile_sharing_profile_id_seq;
DROP TABLE IF EXISTS public.guacamole_sharing_profile_permission;
DROP TABLE IF EXISTS public.guacamole_sharing_profile_parameter;
DROP TABLE IF EXISTS public.guacamole_sharing_profile_attribute;
DROP TABLE IF EXISTS public.guacamole_sharing_profile;
DROP SEQUENCE IF EXISTS public.guacamole_entity_entity_id_seq;
DROP TABLE IF EXISTS public.guacamole_entity;
DROP TABLE IF EXISTS public.guacamole_connection_permission;
DROP TABLE IF EXISTS public.guacamole_connection_parameter;
DROP SEQUENCE IF EXISTS public.guacamole_connection_history_history_id_seq;
DROP TABLE IF EXISTS public.guacamole_connection_history;
DROP TABLE IF EXISTS public.guacamole_connection_group_permission;
DROP SEQUENCE IF EXISTS public.guacamole_connection_group_connection_group_id_seq;
DROP TABLE IF EXISTS public.guacamole_connection_group_attribute;
DROP TABLE IF EXISTS public.guacamole_connection_group;
DROP SEQUENCE IF EXISTS public.guacamole_connection_connection_id_seq;
DROP TABLE IF EXISTS public.guacamole_connection_attribute;
DROP TABLE IF EXISTS public.guacamole_connection;
DROP TYPE IF EXISTS public.guacamole_system_permission_type;
DROP TYPE IF EXISTS public.guacamole_proxy_encryption_method;
DROP TYPE IF EXISTS public.guacamole_object_permission_type;
DROP TYPE IF EXISTS public.guacamole_entity_type;
DROP TYPE IF EXISTS public.guacamole_connection_group_type;
--
-- Name: guacamole_connection_group_type; Type: TYPE; Schema: public; Owner: guacamole
--

CREATE TYPE public.guacamole_connection_group_type AS ENUM (
    'ORGANIZATIONAL',
    'BALANCING'
);


ALTER TYPE public.guacamole_connection_group_type OWNER TO guacamole;

--
-- Name: guacamole_entity_type; Type: TYPE; Schema: public; Owner: guacamole
--

CREATE TYPE public.guacamole_entity_type AS ENUM (
    'USER',
    'USER_GROUP'
);


ALTER TYPE public.guacamole_entity_type OWNER TO guacamole;

--
-- Name: guacamole_object_permission_type; Type: TYPE; Schema: public; Owner: guacamole
--

CREATE TYPE public.guacamole_object_permission_type AS ENUM (
    'READ',
    'UPDATE',
    'DELETE',
    'ADMINISTER'
);


ALTER TYPE public.guacamole_object_permission_type OWNER TO guacamole;

--
-- Name: guacamole_proxy_encryption_method; Type: TYPE; Schema: public; Owner: guacamole
--

CREATE TYPE public.guacamole_proxy_encryption_method AS ENUM (
    'NONE',
    'SSL'
);


ALTER TYPE public.guacamole_proxy_encryption_method OWNER TO guacamole;

--
-- Name: guacamole_system_permission_type; Type: TYPE; Schema: public; Owner: guacamole
--

CREATE TYPE public.guacamole_system_permission_type AS ENUM (
    'CREATE_CONNECTION',
    'CREATE_CONNECTION_GROUP',
    'CREATE_SHARING_PROFILE',
    'CREATE_USER',
    'CREATE_USER_GROUP',
    'AUDIT',
    'ADMINISTER'
);


ALTER TYPE public.guacamole_system_permission_type OWNER TO guacamole;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: guacamole_connection; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_connection (
    connection_id integer NOT NULL,
    connection_name character varying(128) NOT NULL,
    parent_id integer,
    protocol character varying(32) NOT NULL,
    max_connections integer,
    max_connections_per_user integer,
    connection_weight integer,
    failover_only boolean DEFAULT false NOT NULL,
    proxy_port integer,
    proxy_hostname character varying(512),
    proxy_encryption_method public.guacamole_proxy_encryption_method
);


ALTER TABLE public.guacamole_connection OWNER TO guacamole;

--
-- Name: guacamole_connection_attribute; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_connection_attribute (
    connection_id integer NOT NULL,
    attribute_name character varying(128) NOT NULL,
    attribute_value character varying(4096) NOT NULL
);


ALTER TABLE public.guacamole_connection_attribute OWNER TO guacamole;

--
-- Name: guacamole_connection_connection_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_connection_connection_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_connection_connection_id_seq OWNER TO guacamole;

--
-- Name: guacamole_connection_connection_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_connection_connection_id_seq OWNED BY public.guacamole_connection.connection_id;


--
-- Name: guacamole_connection_group; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_connection_group (
    connection_group_id integer NOT NULL,
    parent_id integer,
    connection_group_name character varying(128) NOT NULL,
    type public.guacamole_connection_group_type DEFAULT 'ORGANIZATIONAL'::public.guacamole_connection_group_type NOT NULL,
    max_connections integer,
    max_connections_per_user integer,
    enable_session_affinity boolean DEFAULT false NOT NULL
);


ALTER TABLE public.guacamole_connection_group OWNER TO guacamole;

--
-- Name: guacamole_connection_group_attribute; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_connection_group_attribute (
    connection_group_id integer NOT NULL,
    attribute_name character varying(128) NOT NULL,
    attribute_value character varying(4096) NOT NULL
);


ALTER TABLE public.guacamole_connection_group_attribute OWNER TO guacamole;

--
-- Name: guacamole_connection_group_connection_group_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_connection_group_connection_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_connection_group_connection_group_id_seq OWNER TO guacamole;

--
-- Name: guacamole_connection_group_connection_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_connection_group_connection_group_id_seq OWNED BY public.guacamole_connection_group.connection_group_id;


--
-- Name: guacamole_connection_group_permission; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_connection_group_permission (
    entity_id integer NOT NULL,
    connection_group_id integer NOT NULL,
    permission public.guacamole_object_permission_type NOT NULL
);


ALTER TABLE public.guacamole_connection_group_permission OWNER TO guacamole;

--
-- Name: guacamole_connection_history; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_connection_history (
    history_id integer NOT NULL,
    user_id integer,
    username character varying(128) NOT NULL,
    remote_host character varying(256) DEFAULT NULL::character varying,
    connection_id integer,
    connection_name character varying(128) NOT NULL,
    sharing_profile_id integer,
    sharing_profile_name character varying(128) DEFAULT NULL::character varying,
    start_date timestamp with time zone NOT NULL,
    end_date timestamp with time zone
);


ALTER TABLE public.guacamole_connection_history OWNER TO guacamole;

--
-- Name: guacamole_connection_history_history_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_connection_history_history_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_connection_history_history_id_seq OWNER TO guacamole;

--
-- Name: guacamole_connection_history_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_connection_history_history_id_seq OWNED BY public.guacamole_connection_history.history_id;


--
-- Name: guacamole_connection_parameter; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_connection_parameter (
    connection_id integer NOT NULL,
    parameter_name character varying(128) NOT NULL,
    parameter_value character varying(4096) NOT NULL
);


ALTER TABLE public.guacamole_connection_parameter OWNER TO guacamole;

--
-- Name: guacamole_connection_permission; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_connection_permission (
    entity_id integer NOT NULL,
    connection_id integer NOT NULL,
    permission public.guacamole_object_permission_type NOT NULL
);


ALTER TABLE public.guacamole_connection_permission OWNER TO guacamole;

--
-- Name: guacamole_entity; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_entity (
    entity_id integer NOT NULL,
    name character varying(128) NOT NULL,
    type public.guacamole_entity_type NOT NULL
);


ALTER TABLE public.guacamole_entity OWNER TO guacamole;

--
-- Name: guacamole_entity_entity_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_entity_entity_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_entity_entity_id_seq OWNER TO guacamole;

--
-- Name: guacamole_entity_entity_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_entity_entity_id_seq OWNED BY public.guacamole_entity.entity_id;


--
-- Name: guacamole_sharing_profile; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_sharing_profile (
    sharing_profile_id integer NOT NULL,
    sharing_profile_name character varying(128) NOT NULL,
    primary_connection_id integer NOT NULL
);


ALTER TABLE public.guacamole_sharing_profile OWNER TO guacamole;

--
-- Name: guacamole_sharing_profile_attribute; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_sharing_profile_attribute (
    sharing_profile_id integer NOT NULL,
    attribute_name character varying(128) NOT NULL,
    attribute_value character varying(4096) NOT NULL
);


ALTER TABLE public.guacamole_sharing_profile_attribute OWNER TO guacamole;

--
-- Name: guacamole_sharing_profile_parameter; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_sharing_profile_parameter (
    sharing_profile_id integer NOT NULL,
    parameter_name character varying(128) NOT NULL,
    parameter_value character varying(4096) NOT NULL
);


ALTER TABLE public.guacamole_sharing_profile_parameter OWNER TO guacamole;

--
-- Name: guacamole_sharing_profile_permission; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_sharing_profile_permission (
    entity_id integer NOT NULL,
    sharing_profile_id integer NOT NULL,
    permission public.guacamole_object_permission_type NOT NULL
);


ALTER TABLE public.guacamole_sharing_profile_permission OWNER TO guacamole;

--
-- Name: guacamole_sharing_profile_sharing_profile_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_sharing_profile_sharing_profile_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_sharing_profile_sharing_profile_id_seq OWNER TO guacamole;

--
-- Name: guacamole_sharing_profile_sharing_profile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_sharing_profile_sharing_profile_id_seq OWNED BY public.guacamole_sharing_profile.sharing_profile_id;


--
-- Name: guacamole_system_permission; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_system_permission (
    entity_id integer NOT NULL,
    permission public.guacamole_system_permission_type NOT NULL
);


ALTER TABLE public.guacamole_system_permission OWNER TO guacamole;

--
-- Name: guacamole_user; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user (
    user_id integer NOT NULL,
    entity_id integer NOT NULL,
    password_hash bytea NOT NULL,
    password_salt bytea,
    password_date timestamp with time zone NOT NULL,
    disabled boolean DEFAULT false NOT NULL,
    expired boolean DEFAULT false NOT NULL,
    access_window_start time without time zone,
    access_window_end time without time zone,
    valid_from date,
    valid_until date,
    timezone character varying(64),
    full_name character varying(256),
    email_address character varying(256),
    organization character varying(256),
    organizational_role character varying(256)
);


ALTER TABLE public.guacamole_user OWNER TO guacamole;

--
-- Name: guacamole_user_attribute; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user_attribute (
    user_id integer NOT NULL,
    attribute_name character varying(128) NOT NULL,
    attribute_value character varying(4096) NOT NULL
);


ALTER TABLE public.guacamole_user_attribute OWNER TO guacamole;

--
-- Name: guacamole_user_group; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user_group (
    user_group_id integer NOT NULL,
    entity_id integer NOT NULL,
    disabled boolean DEFAULT false NOT NULL
);


ALTER TABLE public.guacamole_user_group OWNER TO guacamole;

--
-- Name: guacamole_user_group_attribute; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user_group_attribute (
    user_group_id integer NOT NULL,
    attribute_name character varying(128) NOT NULL,
    attribute_value character varying(4096) NOT NULL
);


ALTER TABLE public.guacamole_user_group_attribute OWNER TO guacamole;

--
-- Name: guacamole_user_group_member; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user_group_member (
    user_group_id integer NOT NULL,
    member_entity_id integer NOT NULL
);


ALTER TABLE public.guacamole_user_group_member OWNER TO guacamole;

--
-- Name: guacamole_user_group_permission; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user_group_permission (
    entity_id integer NOT NULL,
    affected_user_group_id integer NOT NULL,
    permission public.guacamole_object_permission_type NOT NULL
);


ALTER TABLE public.guacamole_user_group_permission OWNER TO guacamole;

--
-- Name: guacamole_user_group_user_group_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_user_group_user_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_user_group_user_group_id_seq OWNER TO guacamole;

--
-- Name: guacamole_user_group_user_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_user_group_user_group_id_seq OWNED BY public.guacamole_user_group.user_group_id;


--
-- Name: guacamole_user_history; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user_history (
    history_id integer NOT NULL,
    user_id integer,
    username character varying(128) NOT NULL,
    remote_host character varying(256) DEFAULT NULL::character varying,
    start_date timestamp with time zone NOT NULL,
    end_date timestamp with time zone
);


ALTER TABLE public.guacamole_user_history OWNER TO guacamole;

--
-- Name: guacamole_user_history_history_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_user_history_history_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_user_history_history_id_seq OWNER TO guacamole;

--
-- Name: guacamole_user_history_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_user_history_history_id_seq OWNED BY public.guacamole_user_history.history_id;


--
-- Name: guacamole_user_password_history; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user_password_history (
    password_history_id integer NOT NULL,
    user_id integer NOT NULL,
    password_hash bytea NOT NULL,
    password_salt bytea,
    password_date timestamp with time zone NOT NULL
);


ALTER TABLE public.guacamole_user_password_history OWNER TO guacamole;

--
-- Name: guacamole_user_password_history_password_history_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_user_password_history_password_history_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_user_password_history_password_history_id_seq OWNER TO guacamole;

--
-- Name: guacamole_user_password_history_password_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_user_password_history_password_history_id_seq OWNED BY public.guacamole_user_password_history.password_history_id;


--
-- Name: guacamole_user_permission; Type: TABLE; Schema: public; Owner: guacamole
--

CREATE TABLE public.guacamole_user_permission (
    entity_id integer NOT NULL,
    affected_user_id integer NOT NULL,
    permission public.guacamole_object_permission_type NOT NULL
);


ALTER TABLE public.guacamole_user_permission OWNER TO guacamole;

--
-- Name: guacamole_user_user_id_seq; Type: SEQUENCE; Schema: public; Owner: guacamole
--

CREATE SEQUENCE public.guacamole_user_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guacamole_user_user_id_seq OWNER TO guacamole;

--
-- Name: guacamole_user_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: guacamole
--

ALTER SEQUENCE public.guacamole_user_user_id_seq OWNED BY public.guacamole_user.user_id;


--
-- Name: guacamole_connection connection_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection ALTER COLUMN connection_id SET DEFAULT nextval('public.guacamole_connection_connection_id_seq'::regclass);


--
-- Name: guacamole_connection_group connection_group_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group ALTER COLUMN connection_group_id SET DEFAULT nextval('public.guacamole_connection_group_connection_group_id_seq'::regclass);


--
-- Name: guacamole_connection_history history_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_history ALTER COLUMN history_id SET DEFAULT nextval('public.guacamole_connection_history_history_id_seq'::regclass);


--
-- Name: guacamole_entity entity_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_entity ALTER COLUMN entity_id SET DEFAULT nextval('public.guacamole_entity_entity_id_seq'::regclass);


--
-- Name: guacamole_sharing_profile sharing_profile_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile ALTER COLUMN sharing_profile_id SET DEFAULT nextval('public.guacamole_sharing_profile_sharing_profile_id_seq'::regclass);


--
-- Name: guacamole_user user_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user ALTER COLUMN user_id SET DEFAULT nextval('public.guacamole_user_user_id_seq'::regclass);


--
-- Name: guacamole_user_group user_group_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group ALTER COLUMN user_group_id SET DEFAULT nextval('public.guacamole_user_group_user_group_id_seq'::regclass);


--
-- Name: guacamole_user_history history_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_history ALTER COLUMN history_id SET DEFAULT nextval('public.guacamole_user_history_history_id_seq'::regclass);


--
-- Name: guacamole_user_password_history password_history_id; Type: DEFAULT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_password_history ALTER COLUMN password_history_id SET DEFAULT nextval('public.guacamole_user_password_history_password_history_id_seq'::regclass);


--
-- Data for Name: guacamole_connection; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_connection (connection_id, connection_name, parent_id, protocol, max_connections, max_connections_per_user, connection_weight, failover_only, proxy_port, proxy_hostname, proxy_encryption_method) FROM stdin;
1	Raspberry Pi SSH	\N	ssh	\N	\N	\N	f	\N	\N	\N
2	Raspberry Pi Desktop	\N	vnc	\N	\N	\N	f	\N	\N	\N
\.


--
-- Data for Name: guacamole_connection_attribute; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_connection_attribute (connection_id, attribute_name, attribute_value) FROM stdin;
\.


--
-- Data for Name: guacamole_connection_group; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_connection_group (connection_group_id, parent_id, connection_group_name, type, max_connections, max_connections_per_user, enable_session_affinity) FROM stdin;
\.


--
-- Data for Name: guacamole_connection_group_attribute; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_connection_group_attribute (connection_group_id, attribute_name, attribute_value) FROM stdin;
\.


--
-- Data for Name: guacamole_connection_group_permission; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_connection_group_permission (entity_id, connection_group_id, permission) FROM stdin;
\.


--
-- Data for Name: guacamole_connection_history; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_connection_history (history_id, user_id, username, remote_host, connection_id, connection_name, sharing_profile_id, sharing_profile_name, start_date, end_date) FROM stdin;
1	1	guacadmin	192.168.178.25	1	He	\N	\N	2026-06-05 18:23:18.639+00	2026-06-05 18:23:22.761+00
2	1	guacadmin	192.168.178.25	1	He	\N	\N	2026-06-05 18:23:31.225+00	2026-06-05 18:23:31.597+00
3	1	guacadmin	192.168.178.25	1	He	\N	\N	2026-06-05 18:23:46.097+00	2026-06-05 18:23:46.373+00
34	1	guacadmin	192.168.178.25	1	He	\N	\N	2026-06-05 18:34:36.382+00	2026-06-05 18:35:06.546+00
35	1	guacadmin	192.168.178.25	1	He	\N	\N	2026-06-05 18:35:16.72+00	2026-06-05 18:36:34.826+00
36	1	guacadmin	192.168.178.25	2	Raspberry Pi	\N	\N	2026-06-05 18:50:32.12+00	2026-06-05 18:50:32.477+00
69	1	guacadmin	192.168.178.25	2	Raspberry Pi	\N	\N	2026-06-05 18:56:47.498+00	2026-06-05 18:56:48.175+00
70	1	guacadmin	192.168.178.25	2	Raspberry Pi	\N	\N	2026-06-05 18:57:05.612+00	2026-06-05 18:57:05.729+00
71	1	guacadmin	192.168.178.25	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:03:25.493+00	2026-06-05 19:03:25.941+00
72	1	guacadmin	192.168.178.25	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:04:03.9+00	2026-06-05 19:04:03.977+00
73	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:13:45.109+00	2026-06-05 19:13:45.182+00
74	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:13:48.922+00	2026-06-05 19:13:48.987+00
75	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:13:50.111+00	2026-06-05 19:13:50.193+00
76	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:13:53.242+00	2026-06-05 19:13:53.303+00
77	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:15:06.17+00	2026-06-05 19:15:06.231+00
78	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:15:30.716+00	2026-06-05 19:15:30.782+00
79	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:15:48.145+00	2026-06-05 19:15:48.212+00
80	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:16:04.565+00	2026-06-05 19:16:04.623+00
81	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:16:20.945+00	2026-06-05 19:16:21.01+00
82	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:16:37.695+00	2026-06-05 19:16:37.789+00
83	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:16:55.349+00	2026-06-05 19:16:55.434+00
84	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:17:11.845+00	2026-06-05 19:17:11.915+00
85	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:17:29.131+00	2026-06-05 19:17:29.208+00
86	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:17:45.831+00	2026-06-05 19:17:45.889+00
87	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:18:03.282+00	2026-06-05 19:18:03.382+00
88	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:18:19.671+00	2026-06-05 19:18:19.736+00
89	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:18:36.276+00	2026-06-05 19:18:36.366+00
90	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:18:52.692+00	2026-06-05 19:18:52.756+00
91	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:19:09.338+00	2026-06-05 19:19:09.399+00
92	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:19:26.774+00	2026-06-05 19:19:26.836+00
93	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:19:43.363+00	2026-06-05 19:19:43.456+00
94	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:20:01.058+00	2026-06-05 19:20:01.112+00
95	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:20:17.693+00	2026-06-05 19:20:17.769+00
96	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:20:34.126+00	2026-06-05 19:20:34.21+00
97	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:20:50.689+00	2026-06-05 19:20:50.772+00
98	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:21:07.163+00	2026-06-05 19:21:07.215+00
99	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:21:24.578+00	2026-06-05 19:21:24.695+00
100	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:21:41.095+00	2026-06-05 19:21:41.166+00
101	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:21:57.646+00	2026-06-05 19:21:57.749+00
102	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:22:13.98+00	2026-06-05 19:22:14.048+00
103	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:22:30.586+00	2026-06-05 19:22:30.65+00
104	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:22:47.022+00	2026-06-05 19:22:47.089+00
105	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:23:03.459+00	2026-06-05 19:23:03.541+00
106	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:23:20.005+00	2026-06-05 19:23:20.067+00
107	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:23:37.264+00	2026-06-05 19:23:37.328+00
108	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:23:53.82+00	2026-06-05 19:23:53.889+00
109	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:24:11.184+00	2026-06-05 19:24:11.288+00
110	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:24:32.354+00	2026-06-05 19:24:32.431+00
111	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:24:48.796+00	2026-06-05 19:24:48.9+00
112	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	1	Raspberry Pi SSH	\N	\N	2026-06-05 19:28:53.518+00	2026-06-05 19:29:06.918+00
113	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:29:10.287+00	2026-06-05 19:29:10.361+00
114	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:29:15.814+00	2026-06-05 19:29:15.88+00
115	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:29:16.71+00	2026-06-05 19:29:16.78+00
116	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:29:18.579+00	2026-06-05 19:29:18.625+00
117	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:29:35.577+00	2026-06-05 19:29:35.645+00
118	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:29:51.931+00	2026-06-05 19:29:51.995+00
119	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:30:09.22+00	2026-06-05 19:30:09.278+00
120	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:30:26.013+00	2026-06-05 19:30:26.073+00
121	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2	Raspberry Pi Desktop	\N	\N	2026-06-05 19:52:08.104+00	2026-06-05 19:52:37.459+00
122	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:01:48.189+00	2026-06-07 05:01:51.832+00
123	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:01:55.116+00	2026-06-07 05:01:55.409+00
124	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:01:59.836+00	2026-06-07 05:02:00.074+00
125	1	guacadmin	10.89.0.239	2	Raspberry Pi Desktop	\N	\N	2026-06-07 05:04:47.485+00	2026-06-07 05:04:49.681+00
126	1	guacadmin	10.89.0.239	2	Raspberry Pi Desktop	\N	\N	2026-06-07 05:04:51.843+00	2026-06-07 05:05:06.943+00
127	1	guacadmin	10.89.0.239	2	Raspberry Pi Desktop	\N	\N	2026-06-07 05:05:22.329+00	2026-06-07 05:05:22.406+00
128	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:05:31.707+00	2026-06-07 05:05:32.863+00
129	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:05:36.138+00	2026-06-07 05:05:36.321+00
130	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:05:37.522+00	2026-06-07 05:05:37.718+00
131	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:05:38.308+00	2026-06-07 05:05:38.521+00
132	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:05:38.925+00	2026-06-07 05:05:39.119+00
133	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:05:39.415+00	2026-06-07 05:05:39.623+00
134	1	guacadmin	10.89.0.239	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:05:40.059+00	2026-06-07 05:05:40.274+00
162	1	guacadmin	10.89.0.6	2	Raspberry Pi Desktop	\N	\N	2026-06-07 05:12:42.445+00	2026-06-07 05:12:54.985+00
163	1	guacadmin	10.89.0.6	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:13:05.862+00	2026-06-07 05:13:07.253+00
164	1	guacadmin	10.89.0.6	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:13:22.745+00	2026-06-07 05:13:22.961+00
165	1	guacadmin	10.89.0.6	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:13:38.427+00	2026-06-07 05:13:38.654+00
166	1	guacadmin	10.89.0.6	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:13:54.049+00	2026-06-07 05:13:54.287+00
167	1	guacadmin	10.89.0.6	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:14:09.726+00	2026-06-07 05:14:09.965+00
168	1	guacadmin	10.89.0.6	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:14:25.356+00	2026-06-07 05:14:25.628+00
195	1	guacadmin	192.168.178.53	1	Raspberry Pi SSH	\N	\N	2026-06-07 05:17:48.862+00	2026-06-07 05:18:04.988+00
196	1	guacadmin	192.168.178.53	2	Raspberry Pi Desktop	\N	\N	2026-06-07 05:18:09.361+00	2026-06-07 05:18:14.707+00
197	1	guacadmin	192.168.178.53	2	Raspberry Pi Desktop	\N	\N	2026-06-07 05:18:19.153+00	2026-06-07 05:18:46.416+00
\.


--
-- Data for Name: guacamole_connection_parameter; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_connection_parameter (connection_id, parameter_name, parameter_value) FROM stdin;
1	hostname	raspberrypi
1	password	Moritzi2002
1	port	22
1	username	pi
2	hostname	localhost
2	port	5900
\.


--
-- Data for Name: guacamole_connection_permission; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_connection_permission (entity_id, connection_id, permission) FROM stdin;
1	1	READ
1	1	UPDATE
1	1	DELETE
1	1	ADMINISTER
1	2	READ
1	2	UPDATE
1	2	DELETE
1	2	ADMINISTER
\.


--
-- Data for Name: guacamole_entity; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_entity (entity_id, name, type) FROM stdin;
1	guacadmin	USER
\.


--
-- Data for Name: guacamole_sharing_profile; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_sharing_profile (sharing_profile_id, sharing_profile_name, primary_connection_id) FROM stdin;
\.


--
-- Data for Name: guacamole_sharing_profile_attribute; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_sharing_profile_attribute (sharing_profile_id, attribute_name, attribute_value) FROM stdin;
\.


--
-- Data for Name: guacamole_sharing_profile_parameter; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_sharing_profile_parameter (sharing_profile_id, parameter_name, parameter_value) FROM stdin;
\.


--
-- Data for Name: guacamole_sharing_profile_permission; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_sharing_profile_permission (entity_id, sharing_profile_id, permission) FROM stdin;
\.


--
-- Data for Name: guacamole_system_permission; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_system_permission (entity_id, permission) FROM stdin;
1	CREATE_CONNECTION
1	CREATE_CONNECTION_GROUP
1	CREATE_SHARING_PROFILE
1	CREATE_USER
1	CREATE_USER_GROUP
1	ADMINISTER
\.


--
-- Data for Name: guacamole_user; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user (user_id, entity_id, password_hash, password_salt, password_date, disabled, expired, access_window_start, access_window_end, valid_from, valid_until, timezone, full_name, email_address, organization, organizational_role) FROM stdin;
1	1	\\xca458a7d494e3be824f5e1e175a1556c0f8eef2c2d7df3633bec4a29c4411960	\\xfe24adc5e11e2b25288d1704abe67a79e342ecc26064ce69c5b3177795a82264	2026-06-05 18:07:38.919299+00	f	f	\N	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: guacamole_user_attribute; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user_attribute (user_id, attribute_name, attribute_value) FROM stdin;
\.


--
-- Data for Name: guacamole_user_group; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user_group (user_group_id, entity_id, disabled) FROM stdin;
\.


--
-- Data for Name: guacamole_user_group_attribute; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user_group_attribute (user_group_id, attribute_name, attribute_value) FROM stdin;
\.


--
-- Data for Name: guacamole_user_group_member; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user_group_member (user_group_id, member_entity_id) FROM stdin;
\.


--
-- Data for Name: guacamole_user_group_permission; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user_group_permission (entity_id, affected_user_group_id, permission) FROM stdin;
\.


--
-- Data for Name: guacamole_user_history; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user_history (history_id, user_id, username, remote_host, start_date, end_date) FROM stdin;
1	1	guacadmin	192.168.178.25	2026-06-05 18:20:46.343+00	\N
2	1	guacadmin	192.168.178.25	2026-06-05 18:20:46.725+00	\N
3	1	guacadmin	192.168.178.25	2026-06-05 18:20:57.607+00	\N
4	1	guacadmin	192.168.178.25	2026-06-05 18:21:01.357+00	\N
5	1	guacadmin	192.168.178.25	2026-06-05 18:21:03.161+00	\N
6	1	guacadmin	192.168.178.25	2026-06-05 18:21:04.262+00	\N
7	1	guacadmin	192.168.178.25	2026-06-05 18:21:08.812+00	\N
8	1	guacadmin	192.168.178.25	2026-06-05 18:21:11.601+00	\N
9	1	guacadmin	192.168.178.25	2026-06-05 18:21:16.486+00	\N
10	1	guacadmin	192.168.178.25	2026-06-05 18:21:17.826+00	\N
11	1	guacadmin	192.168.178.25	2026-06-05 18:22:53.222+00	\N
12	1	guacadmin	192.168.178.25	2026-06-05 18:23:06.917+00	\N
13	1	guacadmin	192.168.178.25	2026-06-05 18:23:09.546+00	\N
14	1	guacadmin	192.168.178.25	2026-06-05 18:23:10.771+00	\N
15	1	guacadmin	192.168.178.25	2026-06-05 18:23:12.347+00	\N
16	1	guacadmin	192.168.178.25	2026-06-05 18:23:16.173+00	\N
17	1	guacadmin	192.168.178.25	2026-06-05 18:23:18.121+00	\N
18	1	guacadmin	192.168.178.25	2026-06-05 18:23:22.761+00	\N
19	1	guacadmin	192.168.178.25	2026-06-05 18:23:29.505+00	\N
20	1	guacadmin	192.168.178.25	2026-06-05 18:23:31.056+00	\N
21	1	guacadmin	192.168.178.25	2026-06-05 18:23:31.632+00	\N
22	1	guacadmin	192.168.178.25	2026-06-05 18:23:32.779+00	\N
23	1	guacadmin	192.168.178.25	2026-06-05 18:23:34.366+00	\N
24	1	guacadmin	192.168.178.25	2026-06-05 18:23:45.914+00	\N
25	1	guacadmin	192.168.178.25	2026-06-05 18:23:46.454+00	\N
26	1	guacadmin	192.168.178.25	2026-06-05 18:23:55.809+00	2026-06-05 18:24:18.405+00
45	1	guacadmin	192.168.178.25	2026-06-05 18:34:31.012+00	\N
46	1	guacadmin	192.168.178.25	2026-06-05 18:34:31.253+00	\N
47	1	guacadmin	192.168.178.25	2026-06-05 18:34:35.89+00	\N
48	1	guacadmin	192.168.178.25	2026-06-05 18:35:06.646+00	\N
49	1	guacadmin	192.168.178.25	2026-06-05 18:35:09.131+00	\N
50	1	guacadmin	192.168.178.25	2026-06-05 18:35:13.891+00	\N
51	1	guacadmin	192.168.178.25	2026-06-05 18:35:16.517+00	\N
52	1	guacadmin	192.168.178.25	2026-06-05 18:36:31.498+00	\N
53	1	guacadmin	192.168.178.25	2026-06-05 18:36:39.879+00	\N
54	1	guacadmin	192.168.178.25	2026-06-05 18:36:44.083+00	\N
55	1	guacadmin	192.168.178.25	2026-06-05 18:36:45.402+00	\N
56	1	guacadmin	192.168.178.25	2026-06-05 18:36:56.839+00	\N
57	1	guacadmin	192.168.178.25	2026-06-05 18:37:01.296+00	\N
58	1	guacadmin	192.168.178.25	2026-06-05 18:50:24.813+00	\N
59	1	guacadmin	192.168.178.25	2026-06-05 18:50:30.363+00	\N
60	1	guacadmin	192.168.178.25	2026-06-05 18:50:31.966+00	\N
61	1	guacadmin	192.168.178.25	2026-06-05 18:50:32.531+00	2026-06-05 18:50:47.508+00
91	1	guacadmin	192.168.178.25	2026-06-05 18:56:45.844+00	\N
92	1	guacadmin	192.168.178.25	2026-06-05 18:56:46.109+00	\N
93	1	guacadmin	192.168.178.25	2026-06-05 18:56:48.202+00	\N
94	1	guacadmin	192.168.178.25	2026-06-05 18:57:05.808+00	\N
95	1	guacadmin	192.168.178.25	2026-06-05 18:57:07.028+00	\N
96	1	guacadmin	192.168.178.25	2026-06-05 18:57:13.912+00	\N
97	1	guacadmin	192.168.178.25	2026-06-05 18:57:15.54+00	\N
98	1	guacadmin	192.168.178.25	2026-06-05 18:57:20.322+00	\N
99	1	guacadmin	192.168.178.25	2026-06-05 18:58:11.541+00	\N
100	1	guacadmin	192.168.178.25	2026-06-05 18:58:19.136+00	\N
101	1	guacadmin	192.168.178.25	2026-06-05 19:03:25.193+00	\N
102	1	guacadmin	192.168.178.25	2026-06-05 19:03:26.012+00	\N
103	1	guacadmin	192.168.178.25	2026-06-05 19:04:04.077+00	2026-06-05 19:04:05.514+00
104	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:09.151+00	\N
105	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:09.225+00	\N
106	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:12.431+00	\N
107	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:14.881+00	\N
108	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:16.034+00	\N
109	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:16.936+00	\N
110	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:17.748+00	\N
111	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:19.693+00	\N
112	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:22.348+00	\N
113	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:04:25.582+00	\N
114	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:13:39.465+00	\N
115	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:13:43.665+00	\N
116	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:13:44.947+00	\N
117	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:13:45.222+00	\N
118	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:13:49.04+00	\N
119	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:13:50.231+00	\N
120	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:13:53.34+00	\N
121	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:13:54.219+00	\N
122	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:15:06.009+00	\N
123	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:15:06.271+00	\N
124	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:15:30.819+00	\N
125	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:15:48.248+00	\N
126	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:16:04.677+00	\N
127	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:16:21.052+00	\N
128	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:16:37.827+00	\N
129	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:16:55.483+00	\N
130	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:17:11.953+00	\N
131	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:17:29.24+00	\N
132	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:17:45.92+00	\N
133	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:18:03.422+00	\N
134	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:18:19.789+00	\N
135	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:18:36.388+00	\N
136	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:18:52.804+00	\N
137	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:19:09.44+00	\N
138	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:19:26.88+00	\N
139	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:19:43.499+00	\N
140	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:20:01.16+00	\N
141	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:20:17.814+00	\N
142	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:20:34.242+00	\N
143	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:20:50.828+00	\N
144	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:21:07.267+00	\N
145	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:21:24.734+00	\N
146	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:21:41.205+00	\N
147	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:21:57.781+00	\N
148	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:22:14.094+00	\N
149	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:22:30.686+00	\N
150	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:22:47.139+00	\N
151	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:23:03.576+00	\N
152	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:23:20.109+00	\N
153	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:23:37.363+00	\N
154	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:23:53.928+00	\N
155	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:24:11.324+00	\N
156	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:24:32.46+00	\N
157	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:24:48.94+00	\N
158	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:24:50.116+00	\N
159	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:28:35.937+00	\N
160	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:28:38.525+00	\N
161	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:28:39.888+00	\N
162	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:28:40.819+00	\N
163	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:28:41.848+00	\N
164	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:28:49.502+00	\N
165	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:28:52.632+00	\N
166	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:28:53.409+00	\N
167	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:07.056+00	\N
168	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:08.516+00	\N
169	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:10.141+00	\N
170	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:10.404+00	\N
171	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:15.919+00	\N
172	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:16.808+00	\N
173	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:17.432+00	\N
174	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:18.489+00	\N
175	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:18.66+00	\N
176	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:35.661+00	\N
177	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:29:52.009+00	\N
178	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:30:09.319+00	\N
179	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:30:26.111+00	2026-06-05 19:30:40.274+00
180	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:51:01.541+00	\N
181	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:51:01.593+00	2026-06-05 19:51:05.402+00
182	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:51:08.205+00	\N
183	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:51:08.256+00	\N
184	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:51:10.331+00	\N
185	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:51:11.682+00	\N
186	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:51:13.106+00	\N
187	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:52:02.188+00	\N
188	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:52:06.302+00	\N
189	1	guacadmin	2a02:810d:4c81:8d00:8616:f9ff:fe8c:a078	2026-06-05 19:52:07.967+00	2026-06-05 20:02:24.04+00
190	1	guacadmin	10.89.0.239	2026-06-07 05:01:38.698+00	\N
191	1	guacadmin	10.89.0.239	2026-06-07 05:01:38.974+00	\N
192	1	guacadmin	10.89.0.239	2026-06-07 05:01:47.641+00	\N
193	1	guacadmin	10.89.0.239	2026-06-07 05:01:51.86+00	\N
194	1	guacadmin	10.89.0.239	2026-06-07 05:01:52.073+00	\N
195	1	guacadmin	10.89.0.239	2026-06-07 05:01:55.465+00	\N
196	1	guacadmin	10.89.0.239	2026-06-07 05:02:00.115+00	2026-06-07 05:02:01.179+00
197	1	guacadmin	10.89.0.239	2026-06-07 05:04:43.007+00	\N
198	1	guacadmin	10.89.0.239	2026-06-07 05:04:43.1+00	\N
199	1	guacadmin	10.89.0.239	2026-06-07 05:04:47.172+00	\N
200	1	guacadmin	10.89.0.239	2026-06-07 05:04:49.779+00	\N
201	1	guacadmin	10.89.0.239	2026-06-07 05:05:06.986+00	\N
202	1	guacadmin	10.89.0.239	2026-06-07 05:05:22.465+00	2026-06-07 05:05:23.794+00
203	1	guacadmin	10.89.0.239	2026-06-07 05:05:28.952+00	\N
204	1	guacadmin	10.89.0.239	2026-06-07 05:05:29.033+00	\N
205	1	guacadmin	10.89.0.239	2026-06-07 05:05:31.342+00	\N
206	1	guacadmin	10.89.0.239	2026-06-07 05:05:32.918+00	\N
207	1	guacadmin	10.89.0.239	2026-06-07 05:05:36.377+00	\N
208	1	guacadmin	10.89.0.239	2026-06-07 05:05:37.775+00	\N
209	1	guacadmin	10.89.0.239	2026-06-07 05:05:38.564+00	\N
210	1	guacadmin	10.89.0.239	2026-06-07 05:05:39.166+00	\N
211	1	guacadmin	10.89.0.239	2026-06-07 05:05:39.678+00	\N
212	1	guacadmin	10.89.0.239	2026-06-07 05:05:40.332+00	2026-06-07 05:05:40.898+00
240	1	guacadmin	10.89.0.6	2026-06-07 05:12:38.611+00	\N
241	1	guacadmin	10.89.0.6	2026-06-07 05:12:38.911+00	\N
242	1	guacadmin	10.89.0.6	2026-06-07 05:12:41.997+00	\N
243	1	guacadmin	10.89.0.6	2026-06-07 05:12:54.938+00	\N
244	1	guacadmin	10.89.0.6	2026-06-07 05:12:55.203+00	2026-06-07 05:12:59.661+00
245	1	guacadmin	10.89.0.6	2026-06-07 05:13:03.724+00	\N
246	1	guacadmin	10.89.0.6	2026-06-07 05:13:03.843+00	\N
247	1	guacadmin	10.89.0.6	2026-06-07 05:13:05.67+00	\N
248	1	guacadmin	10.89.0.6	2026-06-07 05:13:07.309+00	\N
249	1	guacadmin	10.89.0.6	2026-06-07 05:13:23.036+00	\N
250	1	guacadmin	10.89.0.6	2026-06-07 05:13:38.7+00	\N
251	1	guacadmin	10.89.0.6	2026-06-07 05:13:54.355+00	\N
252	1	guacadmin	10.89.0.6	2026-06-07 05:14:10.019+00	\N
253	1	guacadmin	10.89.0.6	2026-06-07 05:14:25.77+00	2026-06-07 05:14:32.571+00
273	1	guacadmin	192.168.178.53	2026-06-07 05:17:44.573+00	\N
274	1	guacadmin	192.168.178.53	2026-06-07 05:17:44.931+00	\N
275	1	guacadmin	192.168.178.53	2026-06-07 05:17:48.402+00	\N
276	1	guacadmin	192.168.178.53	2026-06-07 05:18:05.078+00	\N
277	1	guacadmin	192.168.178.53	2026-06-07 05:18:07.146+00	\N
278	1	guacadmin	192.168.178.53	2026-06-07 05:18:09.151+00	\N
279	1	guacadmin	192.168.178.53	2026-06-07 05:18:14.83+00	2026-06-07 06:19:35.717+00
280	1	guacadmin	192.168.178.53	2026-06-07 09:21:42.254+00	\N
281	1	guacadmin	192.168.178.53	2026-06-07 09:21:42.609+00	\N
282	1	guacadmin	192.168.178.53	2026-06-07 10:19:59.142+00	\N
283	1	guacadmin	192.168.178.53	2026-06-07 10:19:59.437+00	\N
284	1	guacadmin	192.168.178.53	2026-06-07 10:20:04.412+00	\N
285	1	guacadmin	192.168.178.53	2026-06-07 10:20:07.568+00	\N
286	1	guacadmin	192.168.178.53	2026-06-07 10:20:08.381+00	\N
287	1	guacadmin	192.168.178.53	2026-06-07 10:20:09.735+00	\N
288	1	guacadmin	192.168.178.53	2026-06-07 10:20:10.692+00	\N
289	1	guacadmin	192.168.178.53	2026-06-07 10:20:29.073+00	\N
290	1	guacadmin	192.168.178.53	2026-06-07 10:20:29.959+00	\N
291	1	guacadmin	192.168.178.53	2026-06-07 10:20:30.739+00	\N
292	1	guacadmin	192.168.178.53	2026-06-07 10:20:31.278+00	\N
293	1	guacadmin	192.168.178.53	2026-06-07 10:20:32.599+00	\N
\.


--
-- Data for Name: guacamole_user_password_history; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user_password_history (password_history_id, user_id, password_hash, password_salt, password_date) FROM stdin;
\.


--
-- Data for Name: guacamole_user_permission; Type: TABLE DATA; Schema: public; Owner: guacamole
--

COPY public.guacamole_user_permission (entity_id, affected_user_id, permission) FROM stdin;
1	1	READ
1	1	UPDATE
1	1	ADMINISTER
\.


--
-- Name: guacamole_connection_connection_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_connection_connection_id_seq', 34, true);


--
-- Name: guacamole_connection_group_connection_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_connection_group_connection_group_id_seq', 1, false);


--
-- Name: guacamole_connection_history_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_connection_history_history_id_seq', 197, true);


--
-- Name: guacamole_entity_entity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_entity_entity_id_seq', 1, true);


--
-- Name: guacamole_sharing_profile_sharing_profile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_sharing_profile_sharing_profile_id_seq', 1, false);


--
-- Name: guacamole_user_group_user_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_user_group_user_group_id_seq', 1, false);


--
-- Name: guacamole_user_history_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_user_history_history_id_seq', 293, true);


--
-- Name: guacamole_user_password_history_password_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_user_password_history_password_history_id_seq', 1, false);


--
-- Name: guacamole_user_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: guacamole
--

SELECT pg_catalog.setval('public.guacamole_user_user_id_seq', 1, true);


--
-- Name: guacamole_connection_group connection_group_name_parent; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group
    ADD CONSTRAINT connection_group_name_parent UNIQUE (connection_group_name, parent_id);


--
-- Name: guacamole_connection connection_name_parent; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection
    ADD CONSTRAINT connection_name_parent UNIQUE (connection_name, parent_id);


--
-- Name: guacamole_connection_attribute guacamole_connection_attribute_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_attribute
    ADD CONSTRAINT guacamole_connection_attribute_pkey PRIMARY KEY (connection_id, attribute_name);


--
-- Name: guacamole_connection_group_attribute guacamole_connection_group_attribute_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group_attribute
    ADD CONSTRAINT guacamole_connection_group_attribute_pkey PRIMARY KEY (connection_group_id, attribute_name);


--
-- Name: guacamole_connection_group_permission guacamole_connection_group_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group_permission
    ADD CONSTRAINT guacamole_connection_group_permission_pkey PRIMARY KEY (entity_id, connection_group_id, permission);


--
-- Name: guacamole_connection_group guacamole_connection_group_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group
    ADD CONSTRAINT guacamole_connection_group_pkey PRIMARY KEY (connection_group_id);


--
-- Name: guacamole_connection_history guacamole_connection_history_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_history
    ADD CONSTRAINT guacamole_connection_history_pkey PRIMARY KEY (history_id);


--
-- Name: guacamole_connection_parameter guacamole_connection_parameter_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_parameter
    ADD CONSTRAINT guacamole_connection_parameter_pkey PRIMARY KEY (connection_id, parameter_name);


--
-- Name: guacamole_connection_permission guacamole_connection_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_permission
    ADD CONSTRAINT guacamole_connection_permission_pkey PRIMARY KEY (entity_id, connection_id, permission);


--
-- Name: guacamole_connection guacamole_connection_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection
    ADD CONSTRAINT guacamole_connection_pkey PRIMARY KEY (connection_id);


--
-- Name: guacamole_entity guacamole_entity_name_scope; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_entity
    ADD CONSTRAINT guacamole_entity_name_scope UNIQUE (type, name);


--
-- Name: guacamole_entity guacamole_entity_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_entity
    ADD CONSTRAINT guacamole_entity_pkey PRIMARY KEY (entity_id);


--
-- Name: guacamole_sharing_profile_attribute guacamole_sharing_profile_attribute_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile_attribute
    ADD CONSTRAINT guacamole_sharing_profile_attribute_pkey PRIMARY KEY (sharing_profile_id, attribute_name);


--
-- Name: guacamole_sharing_profile_parameter guacamole_sharing_profile_parameter_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile_parameter
    ADD CONSTRAINT guacamole_sharing_profile_parameter_pkey PRIMARY KEY (sharing_profile_id, parameter_name);


--
-- Name: guacamole_sharing_profile_permission guacamole_sharing_profile_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile_permission
    ADD CONSTRAINT guacamole_sharing_profile_permission_pkey PRIMARY KEY (entity_id, sharing_profile_id, permission);


--
-- Name: guacamole_sharing_profile guacamole_sharing_profile_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile
    ADD CONSTRAINT guacamole_sharing_profile_pkey PRIMARY KEY (sharing_profile_id);


--
-- Name: guacamole_system_permission guacamole_system_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_system_permission
    ADD CONSTRAINT guacamole_system_permission_pkey PRIMARY KEY (entity_id, permission);


--
-- Name: guacamole_user_attribute guacamole_user_attribute_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_attribute
    ADD CONSTRAINT guacamole_user_attribute_pkey PRIMARY KEY (user_id, attribute_name);


--
-- Name: guacamole_user_group_attribute guacamole_user_group_attribute_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group_attribute
    ADD CONSTRAINT guacamole_user_group_attribute_pkey PRIMARY KEY (user_group_id, attribute_name);


--
-- Name: guacamole_user_group_member guacamole_user_group_member_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group_member
    ADD CONSTRAINT guacamole_user_group_member_pkey PRIMARY KEY (user_group_id, member_entity_id);


--
-- Name: guacamole_user_group_permission guacamole_user_group_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group_permission
    ADD CONSTRAINT guacamole_user_group_permission_pkey PRIMARY KEY (entity_id, affected_user_group_id, permission);


--
-- Name: guacamole_user_group guacamole_user_group_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group
    ADD CONSTRAINT guacamole_user_group_pkey PRIMARY KEY (user_group_id);


--
-- Name: guacamole_user_group guacamole_user_group_single_entity; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group
    ADD CONSTRAINT guacamole_user_group_single_entity UNIQUE (entity_id);


--
-- Name: guacamole_user_history guacamole_user_history_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_history
    ADD CONSTRAINT guacamole_user_history_pkey PRIMARY KEY (history_id);


--
-- Name: guacamole_user_password_history guacamole_user_password_history_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_password_history
    ADD CONSTRAINT guacamole_user_password_history_pkey PRIMARY KEY (password_history_id);


--
-- Name: guacamole_user_permission guacamole_user_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_permission
    ADD CONSTRAINT guacamole_user_permission_pkey PRIMARY KEY (entity_id, affected_user_id, permission);


--
-- Name: guacamole_user guacamole_user_pkey; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user
    ADD CONSTRAINT guacamole_user_pkey PRIMARY KEY (user_id);


--
-- Name: guacamole_user guacamole_user_single_entity; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user
    ADD CONSTRAINT guacamole_user_single_entity UNIQUE (entity_id);


--
-- Name: guacamole_sharing_profile sharing_profile_name_primary; Type: CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile
    ADD CONSTRAINT sharing_profile_name_primary UNIQUE (sharing_profile_name, primary_connection_id);


--
-- Name: guacamole_connection_attribute_connection_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_attribute_connection_id ON public.guacamole_connection_attribute USING btree (connection_id);


--
-- Name: guacamole_connection_group_attribute_connection_group_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_group_attribute_connection_group_id ON public.guacamole_connection_group_attribute USING btree (connection_group_id);


--
-- Name: guacamole_connection_group_parent_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_group_parent_id ON public.guacamole_connection_group USING btree (parent_id);


--
-- Name: guacamole_connection_group_permission_connection_group_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_group_permission_connection_group_id ON public.guacamole_connection_group_permission USING btree (connection_group_id);


--
-- Name: guacamole_connection_group_permission_entity_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_group_permission_entity_id ON public.guacamole_connection_group_permission USING btree (entity_id);


--
-- Name: guacamole_connection_history_connection_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_history_connection_id ON public.guacamole_connection_history USING btree (connection_id);


--
-- Name: guacamole_connection_history_connection_id_start_date; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_history_connection_id_start_date ON public.guacamole_connection_history USING btree (connection_id, start_date);


--
-- Name: guacamole_connection_history_end_date; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_history_end_date ON public.guacamole_connection_history USING btree (end_date);


--
-- Name: guacamole_connection_history_sharing_profile_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_history_sharing_profile_id ON public.guacamole_connection_history USING btree (sharing_profile_id);


--
-- Name: guacamole_connection_history_start_date; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_history_start_date ON public.guacamole_connection_history USING btree (start_date);


--
-- Name: guacamole_connection_history_user_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_history_user_id ON public.guacamole_connection_history USING btree (user_id);


--
-- Name: guacamole_connection_parameter_connection_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_parameter_connection_id ON public.guacamole_connection_parameter USING btree (connection_id);


--
-- Name: guacamole_connection_parent_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_parent_id ON public.guacamole_connection USING btree (parent_id);


--
-- Name: guacamole_connection_permission_connection_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_permission_connection_id ON public.guacamole_connection_permission USING btree (connection_id);


--
-- Name: guacamole_connection_permission_entity_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_connection_permission_entity_id ON public.guacamole_connection_permission USING btree (entity_id);


--
-- Name: guacamole_sharing_profile_attribute_sharing_profile_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_sharing_profile_attribute_sharing_profile_id ON public.guacamole_sharing_profile_attribute USING btree (sharing_profile_id);


--
-- Name: guacamole_sharing_profile_parameter_sharing_profile_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_sharing_profile_parameter_sharing_profile_id ON public.guacamole_sharing_profile_parameter USING btree (sharing_profile_id);


--
-- Name: guacamole_sharing_profile_permission_entity_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_sharing_profile_permission_entity_id ON public.guacamole_sharing_profile_permission USING btree (entity_id);


--
-- Name: guacamole_sharing_profile_permission_sharing_profile_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_sharing_profile_permission_sharing_profile_id ON public.guacamole_sharing_profile_permission USING btree (sharing_profile_id);


--
-- Name: guacamole_sharing_profile_primary_connection_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_sharing_profile_primary_connection_id ON public.guacamole_sharing_profile USING btree (primary_connection_id);


--
-- Name: guacamole_system_permission_entity_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_system_permission_entity_id ON public.guacamole_system_permission USING btree (entity_id);


--
-- Name: guacamole_user_attribute_user_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_attribute_user_id ON public.guacamole_user_attribute USING btree (user_id);


--
-- Name: guacamole_user_group_attribute_user_group_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_group_attribute_user_group_id ON public.guacamole_user_group_attribute USING btree (user_group_id);


--
-- Name: guacamole_user_group_permission_affected_user_group_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_group_permission_affected_user_group_id ON public.guacamole_user_group_permission USING btree (affected_user_group_id);


--
-- Name: guacamole_user_group_permission_entity_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_group_permission_entity_id ON public.guacamole_user_group_permission USING btree (entity_id);


--
-- Name: guacamole_user_history_end_date; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_history_end_date ON public.guacamole_user_history USING btree (end_date);


--
-- Name: guacamole_user_history_start_date; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_history_start_date ON public.guacamole_user_history USING btree (start_date);


--
-- Name: guacamole_user_history_user_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_history_user_id ON public.guacamole_user_history USING btree (user_id);


--
-- Name: guacamole_user_history_user_id_start_date; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_history_user_id_start_date ON public.guacamole_user_history USING btree (user_id, start_date);


--
-- Name: guacamole_user_password_history_user_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_password_history_user_id ON public.guacamole_user_password_history USING btree (user_id);


--
-- Name: guacamole_user_permission_affected_user_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_permission_affected_user_id ON public.guacamole_user_permission USING btree (affected_user_id);


--
-- Name: guacamole_user_permission_entity_id; Type: INDEX; Schema: public; Owner: guacamole
--

CREATE INDEX guacamole_user_permission_entity_id ON public.guacamole_user_permission USING btree (entity_id);


--
-- Name: guacamole_connection_attribute guacamole_connection_attribute_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_attribute
    ADD CONSTRAINT guacamole_connection_attribute_ibfk_1 FOREIGN KEY (connection_id) REFERENCES public.guacamole_connection(connection_id) ON DELETE CASCADE;


--
-- Name: guacamole_connection_group_attribute guacamole_connection_group_attribute_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group_attribute
    ADD CONSTRAINT guacamole_connection_group_attribute_ibfk_1 FOREIGN KEY (connection_group_id) REFERENCES public.guacamole_connection_group(connection_group_id) ON DELETE CASCADE;


--
-- Name: guacamole_connection_group guacamole_connection_group_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group
    ADD CONSTRAINT guacamole_connection_group_ibfk_1 FOREIGN KEY (parent_id) REFERENCES public.guacamole_connection_group(connection_group_id) ON DELETE CASCADE;


--
-- Name: guacamole_connection_group_permission guacamole_connection_group_permission_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group_permission
    ADD CONSTRAINT guacamole_connection_group_permission_entity FOREIGN KEY (entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_connection_group_permission guacamole_connection_group_permission_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_group_permission
    ADD CONSTRAINT guacamole_connection_group_permission_ibfk_1 FOREIGN KEY (connection_group_id) REFERENCES public.guacamole_connection_group(connection_group_id) ON DELETE CASCADE;


--
-- Name: guacamole_connection_history guacamole_connection_history_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_history
    ADD CONSTRAINT guacamole_connection_history_ibfk_1 FOREIGN KEY (user_id) REFERENCES public.guacamole_user(user_id) ON DELETE SET NULL;


--
-- Name: guacamole_connection_history guacamole_connection_history_ibfk_2; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_history
    ADD CONSTRAINT guacamole_connection_history_ibfk_2 FOREIGN KEY (connection_id) REFERENCES public.guacamole_connection(connection_id) ON DELETE SET NULL;


--
-- Name: guacamole_connection_history guacamole_connection_history_ibfk_3; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_history
    ADD CONSTRAINT guacamole_connection_history_ibfk_3 FOREIGN KEY (sharing_profile_id) REFERENCES public.guacamole_sharing_profile(sharing_profile_id) ON DELETE SET NULL;


--
-- Name: guacamole_connection guacamole_connection_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection
    ADD CONSTRAINT guacamole_connection_ibfk_1 FOREIGN KEY (parent_id) REFERENCES public.guacamole_connection_group(connection_group_id) ON DELETE CASCADE;


--
-- Name: guacamole_connection_parameter guacamole_connection_parameter_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_parameter
    ADD CONSTRAINT guacamole_connection_parameter_ibfk_1 FOREIGN KEY (connection_id) REFERENCES public.guacamole_connection(connection_id) ON DELETE CASCADE;


--
-- Name: guacamole_connection_permission guacamole_connection_permission_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_permission
    ADD CONSTRAINT guacamole_connection_permission_entity FOREIGN KEY (entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_connection_permission guacamole_connection_permission_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_connection_permission
    ADD CONSTRAINT guacamole_connection_permission_ibfk_1 FOREIGN KEY (connection_id) REFERENCES public.guacamole_connection(connection_id) ON DELETE CASCADE;


--
-- Name: guacamole_sharing_profile_attribute guacamole_sharing_profile_attribute_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile_attribute
    ADD CONSTRAINT guacamole_sharing_profile_attribute_ibfk_1 FOREIGN KEY (sharing_profile_id) REFERENCES public.guacamole_sharing_profile(sharing_profile_id) ON DELETE CASCADE;


--
-- Name: guacamole_sharing_profile guacamole_sharing_profile_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile
    ADD CONSTRAINT guacamole_sharing_profile_ibfk_1 FOREIGN KEY (primary_connection_id) REFERENCES public.guacamole_connection(connection_id) ON DELETE CASCADE;


--
-- Name: guacamole_sharing_profile_parameter guacamole_sharing_profile_parameter_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile_parameter
    ADD CONSTRAINT guacamole_sharing_profile_parameter_ibfk_1 FOREIGN KEY (sharing_profile_id) REFERENCES public.guacamole_sharing_profile(sharing_profile_id) ON DELETE CASCADE;


--
-- Name: guacamole_sharing_profile_permission guacamole_sharing_profile_permission_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile_permission
    ADD CONSTRAINT guacamole_sharing_profile_permission_entity FOREIGN KEY (entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_sharing_profile_permission guacamole_sharing_profile_permission_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_sharing_profile_permission
    ADD CONSTRAINT guacamole_sharing_profile_permission_ibfk_1 FOREIGN KEY (sharing_profile_id) REFERENCES public.guacamole_sharing_profile(sharing_profile_id) ON DELETE CASCADE;


--
-- Name: guacamole_system_permission guacamole_system_permission_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_system_permission
    ADD CONSTRAINT guacamole_system_permission_entity FOREIGN KEY (entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_attribute guacamole_user_attribute_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_attribute
    ADD CONSTRAINT guacamole_user_attribute_ibfk_1 FOREIGN KEY (user_id) REFERENCES public.guacamole_user(user_id) ON DELETE CASCADE;


--
-- Name: guacamole_user guacamole_user_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user
    ADD CONSTRAINT guacamole_user_entity FOREIGN KEY (entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_group_attribute guacamole_user_group_attribute_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group_attribute
    ADD CONSTRAINT guacamole_user_group_attribute_ibfk_1 FOREIGN KEY (user_group_id) REFERENCES public.guacamole_user_group(user_group_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_group guacamole_user_group_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group
    ADD CONSTRAINT guacamole_user_group_entity FOREIGN KEY (entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_group_member guacamole_user_group_member_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group_member
    ADD CONSTRAINT guacamole_user_group_member_entity FOREIGN KEY (member_entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_group_member guacamole_user_group_member_parent; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group_member
    ADD CONSTRAINT guacamole_user_group_member_parent FOREIGN KEY (user_group_id) REFERENCES public.guacamole_user_group(user_group_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_group_permission guacamole_user_group_permission_affected_user_group; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group_permission
    ADD CONSTRAINT guacamole_user_group_permission_affected_user_group FOREIGN KEY (affected_user_group_id) REFERENCES public.guacamole_user_group(user_group_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_group_permission guacamole_user_group_permission_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_group_permission
    ADD CONSTRAINT guacamole_user_group_permission_entity FOREIGN KEY (entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_history guacamole_user_history_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_history
    ADD CONSTRAINT guacamole_user_history_ibfk_1 FOREIGN KEY (user_id) REFERENCES public.guacamole_user(user_id) ON DELETE SET NULL;


--
-- Name: guacamole_user_password_history guacamole_user_password_history_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_password_history
    ADD CONSTRAINT guacamole_user_password_history_ibfk_1 FOREIGN KEY (user_id) REFERENCES public.guacamole_user(user_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_permission guacamole_user_permission_entity; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_permission
    ADD CONSTRAINT guacamole_user_permission_entity FOREIGN KEY (entity_id) REFERENCES public.guacamole_entity(entity_id) ON DELETE CASCADE;


--
-- Name: guacamole_user_permission guacamole_user_permission_ibfk_1; Type: FK CONSTRAINT; Schema: public; Owner: guacamole
--

ALTER TABLE ONLY public.guacamole_user_permission
    ADD CONSTRAINT guacamole_user_permission_ibfk_1 FOREIGN KEY (affected_user_id) REFERENCES public.guacamole_user(user_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

