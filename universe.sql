--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    age integer,
    has_life boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    far_from_earth numeric(9,0),
    age integer,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    far_from_earth numeric(9,0),
    age integer,
    has_life boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    h character varying(20) NOT NULL,
    hh character varying(20) NOT NULL,
    hhh character varying(20) NOT NULL,
    planet_type_id integer NOT NULL,
    name character varying(20)
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    far_from_earth numeric(9,0),
    age integer,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'derb', 'nadia', 34, true);
INSERT INTO public.galaxy VALUES (2, 'derkkkb', 'nadi777a', 3774, true);
INSERT INTO public.galaxy VALUES (3, 'degjhjrb', 'nadilhjla', 9934, true);
INSERT INTO public.galaxy VALUES (4, 'de4545rb', 'nadifdgha', 3674, true);
INSERT INTO public.galaxy VALUES (5, 'deffgfgrb', 'nadiadsf', 344, true);
INSERT INTO public.galaxy VALUES (6, 'dedfdrb', 'nadiaaa', 34, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'd77erb', 'nad44ia', 646, 344, 1);
INSERT INTO public.moon VALUES (2, 'der4kkkb', 'nadi7777a', 54656, 36774, 1);
INSERT INTO public.moon VALUES (3, 'deg5jhjrb', 'nad3ilhjla', 5554, 99434, 2);
INSERT INTO public.moon VALUES (4, 'de4545rgb', 'nadifdg5ha', 869, 36774, 2);
INSERT INTO public.moon VALUES (5, 'degffgfgrb', 'nadiadhsf', 7566, 3444, 2);
INSERT INTO public.moon VALUES (6, 'hhdedfdrb', 'nadiafhfaa', 66567, 834, 2);
INSERT INTO public.moon VALUES (7, 'derb', 'nadia', 66, 34, 2);
INSERT INTO public.moon VALUES (8, 'derkkkb', 'nadi777a', 5656, 3774, 2);
INSERT INTO public.moon VALUES (9, 'degjhjrb', 'nadilhjla', 54, 9934, 2);
INSERT INTO public.moon VALUES (10, 'de4545rb', 'nadifdgha', 89, 3674, 5);
INSERT INTO public.moon VALUES (14, 'drkkb', 'ndi77a', 566, 374, 5);
INSERT INTO public.moon VALUES (15, 'dejhjb', 'nailhla', 4, 934, 5);
INSERT INTO public.moon VALUES (16, 'de55rb', 'nadifga', 9, 374, 5);
INSERT INTO public.moon VALUES (17, 'dffgfb', 'nadisf', 76, 44, 5);
INSERT INTO public.moon VALUES (18, 'dedb', 'naaaa', 666347, 4, 5);
INSERT INTO public.moon VALUES (19, 'd4erb', 'nia', 68, 3, 5);
INSERT INTO public.moon VALUES (11, 'deffgfgrb', 'nadiadsf', 766, 344, 3);
INSERT INTO public.moon VALUES (12, 'dedfdrb', 'nadiaaa', 6667, 34, 3);
INSERT INTO public.moon VALUES (13, 'd4ferb', 'ndia', 6, 34, 3);
INSERT INTO public.moon VALUES (20, 'dkkb', 'ndi7a', 56, 74, 3);
INSERT INTO public.moon VALUES (21, 'djjb', 'nalla', 40, 94, 3);
INSERT INTO public.moon VALUES (22, 'd5rb', 'naifa', 99, 34, 3);
INSERT INTO public.moon VALUES (23, 'dfffb', 'naisf', 6, 44, 3);
INSERT INTO public.moon VALUES (24, 'ddb', 'naa', 667, 4, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'derb', 'nadia', 66, 34, true, 1);
INSERT INTO public.planet VALUES (2, 'derkkkb', 'nadi777a', 5656, 3774, true, 1);
INSERT INTO public.planet VALUES (3, 'degjhjrb', 'nadilhjla', 54, 9934, true, 2);
INSERT INTO public.planet VALUES (4, 'de4545rb', 'nadifdgha', 89, 3674, true, 2);
INSERT INTO public.planet VALUES (5, 'deffgfgrb', 'nadiadsf', 766, 344, true, 3);
INSERT INTO public.planet VALUES (6, 'dedfdrb', 'nadiaaa', 6667, 34, true, 3);
INSERT INTO public.planet VALUES (7, 'd77erb', 'nad44ia', 646, 344, true, 1);
INSERT INTO public.planet VALUES (8, 'der4kkkb', 'nadi7777a', 54656, 36774, true, 1);
INSERT INTO public.planet VALUES (9, 'deg5jhjrb', 'nad3ilhjla', 5554, 99434, true, 1);
INSERT INTO public.planet VALUES (10, 'de4545rgb', 'nadifdg5ha', 869, 36774, true, 1);
INSERT INTO public.planet VALUES (11, 'degffgfgrb', 'nadiadhsf', 7566, 3444, true, 2);
INSERT INTO public.planet VALUES (12, 'hhdedfdrb', 'nadiafhfaa', 66567, 834, true, 2);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES ('ddd', 'gggg', 'kkkk', 1, NULL);
INSERT INTO public.planet_type VALUES ('dfgdd', 'ggfgfgg', 'khhkkk', 2, NULL);
INSERT INTO public.planet_type VALUES ('dfdgdgdd', 'ggfgfdgdgg', 'khdghkkk', 3, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (6, 'dkkkedfdrb', 'nadiajhjhaa', 454545, 35554, 1);
INSERT INTO public.star VALUES (5, 'deffgfgkkrb', 'nadiadkksf', 8888, 34774, 2);
INSERT INTO public.star VALUES (4, 'de4545jrb', 'nadifdghga', 98, 36774, 3);
INSERT INTO public.star VALUES (3, 'deg gdgfgjhjrb', 'naddgfilhjla', 897, 39934, 4);
INSERT INTO public.star VALUES (2, 'desfsfrkkkb', 'nadifg777a', 4535353, 345774, 5);
INSERT INTO public.star VALUES (1, 'desfsfsrb', 'nasdgsgsgia', 565656, 343434, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet_type planet_type_hh_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_hh_key UNIQUE (hh);


--
-- Name: planet_type planet_type_hhh_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_hhh_key UNIQUE (hhh);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

