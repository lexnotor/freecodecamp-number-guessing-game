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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL,
    secret_number integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 2, 1);
INSERT INTO public.games VALUES (2, 1, 3, 1);
INSERT INTO public.games VALUES (3, 1, 1, 1);
INSERT INTO public.games VALUES (4, 1, 3, 802);
INSERT INTO public.games VALUES (5, 2, 311, 310);
INSERT INTO public.games VALUES (6, 2, 829, 828);
INSERT INTO public.games VALUES (7, 3, 199, 198);
INSERT INTO public.games VALUES (8, 3, 777, 776);
INSERT INTO public.games VALUES (9, 2, 115, 112);
INSERT INTO public.games VALUES (10, 2, 932, 930);
INSERT INTO public.games VALUES (11, 2, 534, 533);
INSERT INTO public.games VALUES (12, 4, 272, 271);
INSERT INTO public.games VALUES (13, 4, 384, 383);
INSERT INTO public.games VALUES (14, 5, 718, 717);
INSERT INTO public.games VALUES (15, 5, 445, 444);
INSERT INTO public.games VALUES (16, 4, 700, 697);
INSERT INTO public.games VALUES (17, 4, 79, 77);
INSERT INTO public.games VALUES (18, 4, 56, 55);
INSERT INTO public.games VALUES (19, 1, 3, 546);
INSERT INTO public.games VALUES (20, 1, 13, 449);
INSERT INTO public.games VALUES (21, 6, 127, 126);
INSERT INTO public.games VALUES (22, 6, 821, 820);
INSERT INTO public.games VALUES (23, 7, 482, 481);
INSERT INTO public.games VALUES (24, 7, 402, 401);
INSERT INTO public.games VALUES (25, 6, 966, 963);
INSERT INTO public.games VALUES (26, 6, 40, 38);
INSERT INTO public.games VALUES (27, 6, 306, 305);
INSERT INTO public.games VALUES (28, 8, 837, 836);
INSERT INTO public.games VALUES (29, 8, 363, 362);
INSERT INTO public.games VALUES (30, 9, 52, 51);
INSERT INTO public.games VALUES (31, 9, 762, 761);
INSERT INTO public.games VALUES (32, 8, 77, 74);
INSERT INTO public.games VALUES (33, 8, 240, 238);
INSERT INTO public.games VALUES (34, 8, 506, 505);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'lexnotor');
INSERT INTO public.users VALUES (2, 'user_1765737852036');
INSERT INTO public.users VALUES (3, 'user_1765737852035');
INSERT INTO public.users VALUES (4, 'user_1765737968750');
INSERT INTO public.users VALUES (5, 'user_1765737968749');
INSERT INTO public.users VALUES (6, 'user_1765738315848');
INSERT INTO public.users VALUES (7, 'user_1765738315847');
INSERT INTO public.users VALUES (8, 'user_1765738358202');
INSERT INTO public.users VALUES (9, 'user_1765738358201');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 34, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 9, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

