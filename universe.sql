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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(30) NOT NULL,
    abbreviation character varying(5) NOT NULL,
    visible_stars integer,
    description text
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.constellation ALTER COLUMN constellation_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.constellation_constellation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    description text,
    is_spherical boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    description text,
    is_spherical boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    description text,
    is_spherical boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    description text,
    is_spherical boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation OVERRIDING SYSTEM VALUE VALUES (1, 'Orion', 'Ori', 81, 'The Hunter, contains Betelgeuse');
INSERT INTO public.constellation OVERRIDING SYSTEM VALUE VALUES (2, 'Ursa Minor', 'UMi', 39, 'Little Dipper, contains Polaris');
INSERT INTO public.constellation OVERRIDING SYSTEM VALUE VALUES (3, 'Lyra', 'Lyr', 73, 'The Lyre, contains Vega');
INSERT INTO public.constellation OVERRIDING SYSTEM VALUE VALUES (4, 'Andromeda', 'And', 152, 'Named after the princess');
INSERT INTO public.constellation OVERRIDING SYSTEM VALUE VALUES (5, 'Canis Major', 'CMa', 147, 'Great Dog, contains Sirius');
INSERT INTO public.constellation OVERRIDING SYSTEM VALUE VALUES (6, 'Cassiopeia', 'Cas', 157, 'W-shaped constellation');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 13600, 'Our galaxy', false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, 10000, 'Nearest spiral galaxy', false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 2730000, 10000, 'Third largest in Local Group', false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 29350000, 13250, 'Bright nucleus', false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 23000000, 400, 'Interacting galaxy', false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 53490000, 13240, 'Giant elliptical', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 0, 4500, 'Earth''s satellite', true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 78, 4500, 'Larger moon of Mars', false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 78, 4500, 'Smaller moon of Mars', false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 628, 4500, 'Volcanic moon', true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 628, 4500, 'Icy surface, ocean below', true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 628, 4500, 'Largest moon', true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 628, 4500, 'Heavily cratered', true, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 628, 4500, 'Irregular inner moon', false, 5);
INSERT INTO public.moon VALUES (9, 'Titan', 1275, 4500, 'Thick atmosphere', true, 6);
INSERT INTO public.moon VALUES (10, 'Enceladus', 1275, 4500, 'Ice geysers', true, 6);
INSERT INTO public.moon VALUES (11, 'Mimas', 1275, 4500, 'Huge crater', true, 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 1275, 4500, 'Second largest of Saturn', true, 6);
INSERT INTO public.moon VALUES (13, 'Iapetus', 1275, 4500, 'Two-toned surface', true, 6);
INSERT INTO public.moon VALUES (14, 'Dione', 1275, 4500, 'Icy moon', true, 6);
INSERT INTO public.moon VALUES (15, 'Titania', 2724, 4500, 'Largest moon of Uranus', true, 7);
INSERT INTO public.moon VALUES (16, 'Oberon', 2724, 4500, 'Outermost major moon', true, 7);
INSERT INTO public.moon VALUES (17, 'Miranda', 2724, 4500, 'Patchwork surface', true, 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 2724, 4500, 'Brightest moon of Uranus', true, 7);
INSERT INTO public.moon VALUES (19, 'Triton', 4351, 4500, 'Orbits backwards', true, 8);
INSERT INTO public.moon VALUES (20, 'Nereid', 4351, 4500, 'Very eccentric orbit', false, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 77, 4500, 'Closest to the Sun', true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 41, 4500, 'Hottest planet', true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 0, 4500, 'Our home', true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 78, 4500, 'Red planet', true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 628, 4500, 'Largest planet', true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 2724, 4500, 'Rotates on its side', true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4351, 4500, 'Windiest planet', true, 1);
INSERT INTO public.planet VALUES (9, 'Sirius Prime', 9, 200, 'Hypothetical planet', true, 2);
INSERT INTO public.planet VALUES (10, 'Betelgeuse I', 548, 8, 'Hypothetical planet', true, 3);
INSERT INTO public.planet VALUES (11, 'Vega b', 25, 400, 'Hot gas giant', true, 5);
INSERT INTO public.planet VALUES (12, 'Polaris b', 433, 60, 'Hypothetical planet', true, 6);
INSERT INTO public.planet VALUES (6, 'Saturn', 1275, 4500, 'Famous for its rings', true, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 0, 4600, 'Our star', true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 9, 242, 'Brightest star in night sky', true, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 548, 10, 'Red supergiant', true, 1);
INSERT INTO public.star VALUES (4, 'Alpheratz', 97, 60, 'Visible toward Andromeda', true, 2);
INSERT INTO public.star VALUES (5, 'Vega', 25, 455, 'Bright blue-white star', true, 1);
INSERT INTO public.star VALUES (6, 'Polaris', 433, 70, 'North star', true, 1);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 6, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 12, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


--
-- Name: constellation constellation_abbreviation_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_abbreviation_key UNIQUE (abbreviation);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key1 UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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

