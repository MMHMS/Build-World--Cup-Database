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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
    year integer NOT NULL,
    round character varying NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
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
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (393, 2018, 'Final', 685, 686, 4, 2);
INSERT INTO public.games VALUES (394, 2018, 'Third Place', 687, 688, 2, 0);
INSERT INTO public.games VALUES (395, 2018, 'Semi-Final', 686, 688, 2, 1);
INSERT INTO public.games VALUES (396, 2018, 'Semi-Final', 685, 687, 1, 0);
INSERT INTO public.games VALUES (397, 2018, 'Quarter-Final', 686, 689, 3, 2);
INSERT INTO public.games VALUES (398, 2018, 'Quarter-Final', 688, 690, 2, 0);
INSERT INTO public.games VALUES (399, 2018, 'Quarter-Final', 687, 691, 2, 1);
INSERT INTO public.games VALUES (400, 2018, 'Quarter-Final', 685, 692, 2, 0);
INSERT INTO public.games VALUES (401, 2018, 'Eighth-Final', 688, 693, 2, 1);
INSERT INTO public.games VALUES (402, 2018, 'Eighth-Final', 690, 694, 1, 0);
INSERT INTO public.games VALUES (403, 2018, 'Eighth-Final', 687, 695, 3, 2);
INSERT INTO public.games VALUES (404, 2018, 'Eighth-Final', 691, 696, 2, 0);
INSERT INTO public.games VALUES (405, 2018, 'Eighth-Final', 686, 697, 2, 1);
INSERT INTO public.games VALUES (406, 2018, 'Eighth-Final', 689, 698, 2, 1);
INSERT INTO public.games VALUES (407, 2018, 'Eighth-Final', 692, 699, 2, 1);
INSERT INTO public.games VALUES (408, 2018, 'Eighth-Final', 685, 700, 4, 3);
INSERT INTO public.games VALUES (409, 2014, 'Final', 701, 700, 1, 0);
INSERT INTO public.games VALUES (410, 2014, 'Third Place', 702, 691, 3, 0);
INSERT INTO public.games VALUES (411, 2014, 'Semi-Final', 700, 702, 1, 0);
INSERT INTO public.games VALUES (412, 2014, 'Semi-Final', 701, 691, 7, 1);
INSERT INTO public.games VALUES (413, 2014, 'Quarter-Final', 702, 703, 1, 0);
INSERT INTO public.games VALUES (414, 2014, 'Quarter-Final', 700, 687, 1, 0);
INSERT INTO public.games VALUES (415, 2014, 'Quarter-Final', 691, 693, 2, 1);
INSERT INTO public.games VALUES (416, 2014, 'Quarter-Final', 701, 685, 1, 0);
INSERT INTO public.games VALUES (417, 2014, 'Eighth-Final', 691, 704, 2, 1);
INSERT INTO public.games VALUES (418, 2014, 'Eighth-Final', 693, 692, 2, 0);
INSERT INTO public.games VALUES (419, 2014, 'Eighth-Final', 685, 705, 2, 0);
INSERT INTO public.games VALUES (420, 2014, 'Eighth-Final', 701, 706, 2, 1);
INSERT INTO public.games VALUES (421, 2014, 'Eighth-Final', 702, 696, 2, 1);
INSERT INTO public.games VALUES (422, 2014, 'Eighth-Final', 703, 707, 2, 1);
INSERT INTO public.games VALUES (423, 2014, 'Eighth-Final', 700, 694, 1, 0);
INSERT INTO public.games VALUES (424, 2014, 'Eighth-Final', 687, 708, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (685, 'France');
INSERT INTO public.teams VALUES (686, 'Croatia');
INSERT INTO public.teams VALUES (687, 'Belgium');
INSERT INTO public.teams VALUES (688, 'England');
INSERT INTO public.teams VALUES (689, 'Russia');
INSERT INTO public.teams VALUES (690, 'Sweden');
INSERT INTO public.teams VALUES (691, 'Brazil');
INSERT INTO public.teams VALUES (692, 'Uruguay');
INSERT INTO public.teams VALUES (693, 'Colombia');
INSERT INTO public.teams VALUES (694, 'Switzerland');
INSERT INTO public.teams VALUES (695, 'Japan');
INSERT INTO public.teams VALUES (696, 'Mexico');
INSERT INTO public.teams VALUES (697, 'Denmark');
INSERT INTO public.teams VALUES (698, 'Spain');
INSERT INTO public.teams VALUES (699, 'Portugal');
INSERT INTO public.teams VALUES (700, 'Argentina');
INSERT INTO public.teams VALUES (701, 'Germany');
INSERT INTO public.teams VALUES (702, 'Netherlands');
INSERT INTO public.teams VALUES (703, 'Costa Rica');
INSERT INTO public.teams VALUES (704, 'Chile');
INSERT INTO public.teams VALUES (705, 'Nigeria');
INSERT INTO public.teams VALUES (706, 'Algeria');
INSERT INTO public.teams VALUES (707, 'Greece');
INSERT INTO public.teams VALUES (708, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 424, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 708, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

