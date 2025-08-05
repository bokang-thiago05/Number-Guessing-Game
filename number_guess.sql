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

INSERT INTO public.games VALUES (1, 1, 658, 657);
INSERT INTO public.games VALUES (2, 1, 933, 932);
INSERT INTO public.games VALUES (3, 2, 302, 301);
INSERT INTO public.games VALUES (4, 2, 839, 838);
INSERT INTO public.games VALUES (5, 1, 383, 380);
INSERT INTO public.games VALUES (6, 1, 446, 445);
INSERT INTO public.games VALUES (7, 1, 292, 291);
INSERT INTO public.games VALUES (8, 3, 392, 391);
INSERT INTO public.games VALUES (9, 3, 842, 841);
INSERT INTO public.games VALUES (10, 4, 235, 234);
INSERT INTO public.games VALUES (11, 4, 727, 726);
INSERT INTO public.games VALUES (12, 3, 680, 677);
INSERT INTO public.games VALUES (13, 3, 815, 814);
INSERT INTO public.games VALUES (14, 3, 473, 472);
INSERT INTO public.games VALUES (15, 5, 302, 301);
INSERT INTO public.games VALUES (16, 5, 655, 654);
INSERT INTO public.games VALUES (17, 6, 51, 50);
INSERT INTO public.games VALUES (18, 6, 41, 40);
INSERT INTO public.games VALUES (19, 5, 83, 80);
INSERT INTO public.games VALUES (20, 5, 523, 522);
INSERT INTO public.games VALUES (21, 5, 788, 787);
INSERT INTO public.games VALUES (22, 7, 923, 922);
INSERT INTO public.games VALUES (23, 7, 834, 833);
INSERT INTO public.games VALUES (24, 8, 760, 759);
INSERT INTO public.games VALUES (25, 8, 255, 254);
INSERT INTO public.games VALUES (26, 7, 127, 124);
INSERT INTO public.games VALUES (27, 7, 77, 76);
INSERT INTO public.games VALUES (28, 7, 464, 463);
INSERT INTO public.games VALUES (29, 9, 262, 261);
INSERT INTO public.games VALUES (30, 9, 585, 584);
INSERT INTO public.games VALUES (31, 10, 260, 259);
INSERT INTO public.games VALUES (32, 10, 308, 307);
INSERT INTO public.games VALUES (33, 9, 712, 709);
INSERT INTO public.games VALUES (34, 9, 574, 573);
INSERT INTO public.games VALUES (35, 9, 31, 30);
INSERT INTO public.games VALUES (36, 11, 576, 575);
INSERT INTO public.games VALUES (37, 11, 687, 686);
INSERT INTO public.games VALUES (38, 12, 268, 267);
INSERT INTO public.games VALUES (39, 12, 807, 806);
INSERT INTO public.games VALUES (40, 11, 232, 229);
INSERT INTO public.games VALUES (41, 11, 374, 373);
INSERT INTO public.games VALUES (42, 11, 583, 582);
INSERT INTO public.games VALUES (43, 13, 142, 141);
INSERT INTO public.games VALUES (44, 13, 652, 651);
INSERT INTO public.games VALUES (45, 14, 278, 277);
INSERT INTO public.games VALUES (46, 14, 282, 281);
INSERT INTO public.games VALUES (47, 13, 1001, 998);
INSERT INTO public.games VALUES (48, 13, 698, 697);
INSERT INTO public.games VALUES (49, 13, 238, 237);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1754421612333');
INSERT INTO public.users VALUES (2, 'user_1754421612332');
INSERT INTO public.users VALUES (3, 'user_1754421707840');
INSERT INTO public.users VALUES (4, 'user_1754421707839');
INSERT INTO public.users VALUES (5, 'user_1754421752403');
INSERT INTO public.users VALUES (6, 'user_1754421752402');
INSERT INTO public.users VALUES (7, 'user_1754421769911');
INSERT INTO public.users VALUES (8, 'user_1754421769910');
INSERT INTO public.users VALUES (9, 'user_1754421859575');
INSERT INTO public.users VALUES (10, 'user_1754421859574');
INSERT INTO public.users VALUES (11, 'user_1754421930286');
INSERT INTO public.users VALUES (12, 'user_1754421930285');
INSERT INTO public.users VALUES (13, 'user_1754422132725');
INSERT INTO public.users VALUES (14, 'user_1754422132724');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 49, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 14, true);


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

