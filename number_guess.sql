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
    num_of_guesses integer DEFAULT 0 NOT NULL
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

INSERT INTO public.games VALUES (1, 1, 5);
INSERT INTO public.games VALUES (2, 1, 15);
INSERT INTO public.games VALUES (3, 1, 12);
INSERT INTO public.games VALUES (4, 2, 622);
INSERT INTO public.games VALUES (5, 2, 696);
INSERT INTO public.games VALUES (6, 3, 198);
INSERT INTO public.games VALUES (7, 3, 751);
INSERT INTO public.games VALUES (8, 2, 782);
INSERT INTO public.games VALUES (9, 2, 42);
INSERT INTO public.games VALUES (10, 2, 282);
INSERT INTO public.games VALUES (11, 1, 7);
INSERT INTO public.games VALUES (12, 4, 206);
INSERT INTO public.games VALUES (13, 4, 472);
INSERT INTO public.games VALUES (14, 5, 537);
INSERT INTO public.games VALUES (15, 5, 327);
INSERT INTO public.games VALUES (16, 4, 62);
INSERT INTO public.games VALUES (17, 4, 683);
INSERT INTO public.games VALUES (18, 4, 557);
INSERT INTO public.games VALUES (19, 6, 195);
INSERT INTO public.games VALUES (20, 6, 889);
INSERT INTO public.games VALUES (21, 7, 951);
INSERT INTO public.games VALUES (22, 7, 92);
INSERT INTO public.games VALUES (23, 6, 134);
INSERT INTO public.games VALUES (24, 6, 864);
INSERT INTO public.games VALUES (25, 6, 436);
INSERT INTO public.games VALUES (26, 8, 913);
INSERT INTO public.games VALUES (27, 8, 697);
INSERT INTO public.games VALUES (28, 9, 309);
INSERT INTO public.games VALUES (29, 9, 700);
INSERT INTO public.games VALUES (30, 8, 241);
INSERT INTO public.games VALUES (31, 8, 443);
INSERT INTO public.games VALUES (32, 8, 579);
INSERT INTO public.games VALUES (33, 10, 360);
INSERT INTO public.games VALUES (34, 10, 534);
INSERT INTO public.games VALUES (35, 11, 493);
INSERT INTO public.games VALUES (36, 11, 226);
INSERT INTO public.games VALUES (37, 10, 628);
INSERT INTO public.games VALUES (38, 10, 522);
INSERT INTO public.games VALUES (39, 10, 792);
INSERT INTO public.games VALUES (40, 12, 48);
INSERT INTO public.games VALUES (41, 12, 114);
INSERT INTO public.games VALUES (42, 13, 115);
INSERT INTO public.games VALUES (43, 13, 240);
INSERT INTO public.games VALUES (44, 12, 480);
INSERT INTO public.games VALUES (45, 12, 859);
INSERT INTO public.games VALUES (46, 12, 316);
INSERT INTO public.games VALUES (47, 14, 957);
INSERT INTO public.games VALUES (48, 14, 605);
INSERT INTO public.games VALUES (49, 15, 991);
INSERT INTO public.games VALUES (50, 15, 463);
INSERT INTO public.games VALUES (51, 14, 354);
INSERT INTO public.games VALUES (52, 14, 134);
INSERT INTO public.games VALUES (53, 14, 939);
INSERT INTO public.games VALUES (54, 16, 755);
INSERT INTO public.games VALUES (55, 16, 474);
INSERT INTO public.games VALUES (56, 17, 48);
INSERT INTO public.games VALUES (57, 17, 485);
INSERT INTO public.games VALUES (58, 16, 217);
INSERT INTO public.games VALUES (59, 16, 913);
INSERT INTO public.games VALUES (60, 16, 597);
INSERT INTO public.games VALUES (61, 18, 22);
INSERT INTO public.games VALUES (62, 18, 178);
INSERT INTO public.games VALUES (63, 19, 491);
INSERT INTO public.games VALUES (64, 19, 662);
INSERT INTO public.games VALUES (65, 18, 309);
INSERT INTO public.games VALUES (66, 18, 109);
INSERT INTO public.games VALUES (67, 18, 236);
INSERT INTO public.games VALUES (68, 20, 184);
INSERT INTO public.games VALUES (69, 20, 34);
INSERT INTO public.games VALUES (70, 21, 536);
INSERT INTO public.games VALUES (71, 21, 378);
INSERT INTO public.games VALUES (72, 20, 300);
INSERT INTO public.games VALUES (73, 20, 750);
INSERT INTO public.games VALUES (74, 20, 41);
INSERT INTO public.games VALUES (75, 22, 107);
INSERT INTO public.games VALUES (76, 22, 276);
INSERT INTO public.games VALUES (77, 23, 74);
INSERT INTO public.games VALUES (78, 23, 222);
INSERT INTO public.games VALUES (79, 22, 984);
INSERT INTO public.games VALUES (80, 22, 436);
INSERT INTO public.games VALUES (81, 22, 923);
INSERT INTO public.games VALUES (82, 24, 9);
INSERT INTO public.games VALUES (83, 24, 621);
INSERT INTO public.games VALUES (84, 25, 237);
INSERT INTO public.games VALUES (85, 25, 606);
INSERT INTO public.games VALUES (86, 24, 458);
INSERT INTO public.games VALUES (87, 24, 680);
INSERT INTO public.games VALUES (88, 24, 915);
INSERT INTO public.games VALUES (89, 26, 651);
INSERT INTO public.games VALUES (90, 26, 741);
INSERT INTO public.games VALUES (91, 27, 31);
INSERT INTO public.games VALUES (92, 27, 359);
INSERT INTO public.games VALUES (93, 26, 265);
INSERT INTO public.games VALUES (94, 26, 622);
INSERT INTO public.games VALUES (95, 26, 287);
INSERT INTO public.games VALUES (96, 28, 218);
INSERT INTO public.games VALUES (97, 28, 973);
INSERT INTO public.games VALUES (98, 29, 247);
INSERT INTO public.games VALUES (99, 29, 798);
INSERT INTO public.games VALUES (100, 28, 160);
INSERT INTO public.games VALUES (101, 28, 12);
INSERT INTO public.games VALUES (102, 28, 95);
INSERT INTO public.games VALUES (103, 30, 170);
INSERT INTO public.games VALUES (104, 30, 719);
INSERT INTO public.games VALUES (105, 31, 404);
INSERT INTO public.games VALUES (106, 31, 57);
INSERT INTO public.games VALUES (107, 30, 234);
INSERT INTO public.games VALUES (108, 30, 425);
INSERT INTO public.games VALUES (109, 30, 946);
INSERT INTO public.games VALUES (110, 32, 135);
INSERT INTO public.games VALUES (111, 32, 630);
INSERT INTO public.games VALUES (112, 33, 275);
INSERT INTO public.games VALUES (113, 33, 338);
INSERT INTO public.games VALUES (114, 32, 737);
INSERT INTO public.games VALUES (115, 32, 863);
INSERT INTO public.games VALUES (116, 32, 211);
INSERT INTO public.games VALUES (117, 34, 370);
INSERT INTO public.games VALUES (118, 34, 444);
INSERT INTO public.games VALUES (119, 35, 800);
INSERT INTO public.games VALUES (120, 35, 803);
INSERT INTO public.games VALUES (121, 34, 967);
INSERT INTO public.games VALUES (122, 34, 46);
INSERT INTO public.games VALUES (123, 34, 910);
INSERT INTO public.games VALUES (124, 36, 71);
INSERT INTO public.games VALUES (125, 36, 558);
INSERT INTO public.games VALUES (126, 37, 529);
INSERT INTO public.games VALUES (127, 37, 735);
INSERT INTO public.games VALUES (128, 36, 101);
INSERT INTO public.games VALUES (129, 36, 966);
INSERT INTO public.games VALUES (130, 36, 366);
INSERT INTO public.games VALUES (131, 1, 11);
INSERT INTO public.games VALUES (132, 38, 703);
INSERT INTO public.games VALUES (133, 38, 287);
INSERT INTO public.games VALUES (134, 39, 127);
INSERT INTO public.games VALUES (135, 39, 638);
INSERT INTO public.games VALUES (136, 38, 526);
INSERT INTO public.games VALUES (137, 38, 546);
INSERT INTO public.games VALUES (138, 38, 669);
INSERT INTO public.games VALUES (139, 40, 99);
INSERT INTO public.games VALUES (140, 40, 227);
INSERT INTO public.games VALUES (141, 41, 913);
INSERT INTO public.games VALUES (142, 41, 432);
INSERT INTO public.games VALUES (143, 40, 268);
INSERT INTO public.games VALUES (144, 40, 931);
INSERT INTO public.games VALUES (145, 40, 197);
INSERT INTO public.games VALUES (146, 1, 10);
INSERT INTO public.games VALUES (147, 42, 72);
INSERT INTO public.games VALUES (148, 42, 446);
INSERT INTO public.games VALUES (149, 43, 329);
INSERT INTO public.games VALUES (150, 43, 960);
INSERT INTO public.games VALUES (151, 42, 857);
INSERT INTO public.games VALUES (152, 42, 531);
INSERT INTO public.games VALUES (153, 42, 85);
INSERT INTO public.games VALUES (154, 44, 497);
INSERT INTO public.games VALUES (155, 44, 548);
INSERT INTO public.games VALUES (156, 45, 723);
INSERT INTO public.games VALUES (157, 44, 115);
INSERT INTO public.games VALUES (158, 46, 241);
INSERT INTO public.games VALUES (159, 47, 231);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Ghassen');
INSERT INTO public.users VALUES (2, 'User_1775558666417');
INSERT INTO public.users VALUES (3, 'User_1775558666416');
INSERT INTO public.users VALUES (4, 'User_1775558834931');
INSERT INTO public.users VALUES (5, 'User_1775558834930');
INSERT INTO public.users VALUES (6, 'User_1775558860706');
INSERT INTO public.users VALUES (7, 'User_1775558860705');
INSERT INTO public.users VALUES (8, 'User_1775558916359');
INSERT INTO public.users VALUES (9, 'User_1775558916358');
INSERT INTO public.users VALUES (10, 'User_1775558933818');
INSERT INTO public.users VALUES (11, 'User_1775558933817');
INSERT INTO public.users VALUES (12, 'User_1775558957170');
INSERT INTO public.users VALUES (13, 'User_1775558957169');
INSERT INTO public.users VALUES (14, 'User_1775558979710');
INSERT INTO public.users VALUES (15, 'User_1775558979709');
INSERT INTO public.users VALUES (16, 'User_1775559125457');
INSERT INTO public.users VALUES (17, 'User_1775559125456');
INSERT INTO public.users VALUES (18, 'User_1775559263326');
INSERT INTO public.users VALUES (19, 'User_1775559263325');
INSERT INTO public.users VALUES (20, 'User_1775559457557');
INSERT INTO public.users VALUES (21, 'User_1775559457556');
INSERT INTO public.users VALUES (22, 'User_1775559507214');
INSERT INTO public.users VALUES (23, 'User_1775559507213');
INSERT INTO public.users VALUES (24, 'User_1775559585119');
INSERT INTO public.users VALUES (25, 'User_1775559585118');
INSERT INTO public.users VALUES (26, 'User_1775559620429');
INSERT INTO public.users VALUES (27, 'User_1775559620428');
INSERT INTO public.users VALUES (28, 'User_1775559658162');
INSERT INTO public.users VALUES (29, 'User_1775559658161');
INSERT INTO public.users VALUES (30, 'User_1775559669242');
INSERT INTO public.users VALUES (31, 'User_1775559669241');
INSERT INTO public.users VALUES (32, 'User_1775559679901');
INSERT INTO public.users VALUES (33, 'User_1775559679900');
INSERT INTO public.users VALUES (34, 'User_1775559724344');
INSERT INTO public.users VALUES (35, 'User_1775559724343');
INSERT INTO public.users VALUES (36, 'User_1775559746103');
INSERT INTO public.users VALUES (37, 'User_1775559746102');
INSERT INTO public.users VALUES (38, 'User_1775559800743');
INSERT INTO public.users VALUES (39, 'User_1775559800742');
INSERT INTO public.users VALUES (40, 'User_1775559831528');
INSERT INTO public.users VALUES (41, 'User_1775559831527');
INSERT INTO public.users VALUES (42, 'User_1775559877556');
INSERT INTO public.users VALUES (43, 'User_1775559877555');
INSERT INTO public.users VALUES (44, 'user_1775559980344');
INSERT INTO public.users VALUES (45, 'user_1775559980343');
INSERT INTO public.users VALUES (46, 'user_1775560048755');
INSERT INTO public.users VALUES (47, 'user_1775560048754');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 159, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 47, true);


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

