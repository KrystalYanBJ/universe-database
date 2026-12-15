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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_id integer,
    orbital_period_years numeric(12,3),
    nucleus_diameter_km numeric(6,3),
    is_periodic boolean,
    description text
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    type character varying(100),
    diameter_kly integer,
    est_star_count_m integer,
    dist_from_mw_mly numeric(8,2),
    is_dwarf boolean,
    is_mem_of_lg boolean,
    description text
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    moon_type character varying(100),
    description text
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    mass_earth numeric(12,3),
    diameter_earth numeric(10,3),
    description text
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(20),
    mass_solar numeric(10,3),
    is_visible_to_naked_eye boolean,
    description text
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 1, 76.100, 11.000, true, 'A famous periodic comet visible from Earth approximately every 76 years.');
INSERT INTO public.comet VALUES (2, 'Encke', 1, 3.307, 4.720, true, 'A comet with a remarkably short orbital period.');
INSERT INTO public.comet VALUES (3, 'Hale-Bopp', 1, 2534.000, 60.000, false, 'A large, exceptionally bright long-period comet.');
INSERT INTO public.comet VALUES (4, 'Churyumov-Gerasimenko', 1, 6.433, 3.400, true, 'A comet explored by the Rosetta spacecraft.');
INSERT INTO public.comet VALUES (5, 'Tempel 1', 1, 5.560, 6.000, true, 'A comet studied by NASA''s Deep Impact mission.');
INSERT INTO public.comet VALUES (6, '2I/Borisov', NULL, NULL, 0.975, false, 'First confirmed interstellar comet, discovered in 2019.');
INSERT INTO public.comet VALUES (7, '3I/ATLAS', NULL, NULL, NULL, false, 'Second confirmed interstellar comet, discovered in 2025.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 100, 200000, 0.00, false, true, 'The barred spiral galaxy that contains our Solar System.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', 'Spiral', 152, 1000000, 2.50, false, true, 'The nearest major galaxy to teh Milky Way.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy', 'Spiral', 60, 40000, 2.73, false, true, 'The third-largest galaxy in the Local Group, known for its loosely wound spiral arms.');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'Dwarf Irregular', 32, 30000, 0.16, true, true, 'A nearby satellite dwarf galaxy of the Milky Way, rich in gas and active star formation.');
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 'Dwarf Irregular', 19, 3000, 0.20, true, true, 'A nearby satellite dwarf galaxy of the Milky Way, rich in gas and young stars.');
INSERT INTO public.galaxy VALUES (6, 'Whirlpool Galaxy', 'Grand Design Spiral', 60, 100000, 31.00, false, false, 'A grand-design spiral galaxy interacting with its smaller companion NGC 5195.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Rocky', 'Earth''s only natural satellite.');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Irregular', 'Small irregular moon gradually spiraling inward toward Mars.');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Irregular', 'Small irregular moon in a distant orbit around Mars.');
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Volcanic', 'Most volcanically active world in the Solar System.');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Icy', 'Icy surface with a likely subsurface ocean.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Icy-rocky', 'Largest moon in the Solar System; has its own magnetic field.');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Icy-rocky', 'Ancient surface densely covered with impact craters.');
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 'Irregular', 'Small inner moon with an irregular shape.');
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 'Irregular', 'Largest member of the Himalia group of moons.');
INSERT INTO public.moon VALUES (11, 'Enceladus', 6, 'Icy', 'Water-rich plumes and a subsurface ocean.');
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 'Icy', 'Heavily cratered surface dominated by the Herschel crater.');
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 'Icy', 'Second-largest moon of Saturn.');
INSERT INTO public.moon VALUES (14, 'Dione', 6, 'Icy', 'Icy surface with fractures and bright wispy terrain.');
INSERT INTO public.moon VALUES (15, 'Tethys', 6, 'Icy', 'Icy moon with the large Odysseus impact basin.');
INSERT INTO public.moon VALUES (16, 'Iapetus', 6, 'Icy', 'Contrasting bright and dark hemispheres.');
INSERT INTO public.moon VALUES (17, 'Titania', 7, 'Icy-rocky', 'Largest moon of Uranus; surface has large canyons.');
INSERT INTO public.moon VALUES (18, 'Oberon', 7, 'Icy-rocky', 'Outer major moon of Uranus with a heavily cratered surface.');
INSERT INTO public.moon VALUES (19, 'Ariel', 7, 'Icy', 'Bright surface marked by valleys and tectonic grooves.');
INSERT INTO public.moon VALUES (20, 'Umbriel', 7, 'Icy', 'Dark, heavily cratered moon of Uranus.');
INSERT INTO public.moon VALUES (21, 'Miranda', 7, 'Icy', 'Unusual terrain with cliffs and deep canyons.');
INSERT INTO public.moon VALUES (22, 'Triton', 8, 'Icy', 'Large moon orbiting Neptune in a retrograde direction.');
INSERT INTO public.moon VALUES (23, 'Nereid', 8, 'Irregular', 'Moon with an unusually eccentric orbit.');
INSERT INTO public.moon VALUES (24, 'Proteus', 8, 'Irregular', 'Large, dark moon with a heavily cratered surface.');
INSERT INTO public.moon VALUES (10, 'Titan', 6, 'Icy', 'Thick nitrogen atmosphere; lakes of methane and ethane.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 0.055, 0.383, 'Smallest planet; heavily cratered surface.');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 0.815, 0.949, 'Dense CO2 atmosphere; hottest planetary surface.');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 1.000, 1.000, 'Known world with surface liquid water and life.');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 0.107, 0.532, 'Rocky planet with two small moons.');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas giant', 317.800, 11.210, 'Largest planet in the Solar System.');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas giant', 95.200, 9.450, 'Gas giant with prominent rings.');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant', 14.500, 4.010, 'Ice giant with a highly tilted rotation axis.');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice giant', 17.100, 3.880, 'Distant ice giant with powerful winds.');
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 2, 'Super-Earth', 1.055, 1.020, 'A super-Earth in the star''s habitable zone.');
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1 b', 4, 'Super-Earth', 1.374, 1.116, 'A rocky planet in an extremely close orbit.');
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1 c', 4, 'Super-Earth', 1.308, 1.097, 'A rocky planet in the TRAPPIST-1 system.');
INSERT INTO public.planet VALUES (12, '51 Pegasi b', 7, 'Gas giant', 194.000, 14.123, 'The first confirmed exoplanet orbiting a Sun-like star.');
INSERT INTO public.planet VALUES (13, 'Kepler-186 b', 8, 'Super-Earth', 1.240, 1.070, 'An inner planet in the Kepler-186 system.');
INSERT INTO public.planet VALUES (14, 'HD209458 b', 9, 'Gas giant', 232.000, 15.580, 'A hot Jupiter with an extended atmosphere.');
INSERT INTO public.planet VALUES (15, 'Kepler-22 b', 10, 'Super-Earth', 9.100, 2.100, 'A planet in its star''s habitable zone.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2 V', 1.000, true, 'The star at the center of the Solar System and the primary source of energy for Earth.');
INSERT INTO public.star VALUES (3, 'AE And', 2, 'LBV', NULL, false, 'A luminous blue variable star in the Andromeda Galaxy with significant changes in brightness.');
INSERT INTO public.star VALUES (5, 'Var A', 3, 'F8 Ia', NULL, false, 'A luminous variable hypergiant in the Triangulum Galaxy, surrounded by substantial circumstellar dust.');
INSERT INTO public.star VALUES (6, 'R136a1', 4, 'WN5h', 237.000, false, 'An extremely massive Wolf-Rayet star in the R136 cluster of the Large Magellanic Cloud.');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5 V', 0.122, false, 'A red dwarf in the Alpha Centauri system, hosting Proxima b.');
INSERT INTO public.star VALUES (4, 'TRAPPIST-1', 1, 'M8 V', 0.089, false, 'An ultracool red dwarf with seven confirmed planets.');
INSERT INTO public.star VALUES (7, '51 Pegasi', 1, 'G2 IV', 1.069, true, 'A subgiant star hosting the exoplanet 51 Pegasi b.');
INSERT INTO public.star VALUES (8, 'Kepler-186', 1, 'M1 V', 0.478, false, 'A red dwarf hosting a planetary system including Kepler-186f.');
INSERT INTO public.star VALUES (9, 'HD 209458', 1, 'G0 V', 1.119, false, 'A Sun-like star hosting the hot Jupiter HD 209458b.');
INSERT INTO public.star VALUES (10, 'Kepler-22', 1, 'G5 V', 0.970, false, 'A Sun-like star hosting the confirmed planet Kepler-22b.');


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 7, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 10, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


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
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: comet comet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

