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
-- Name: players; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.players (
    username character varying(22) NOT NULL,
    games_played integer NOT NULL,
    best_game integer NOT NULL
);


ALTER TABLE public.players OWNER TO freecodecamp;

--
-- Data for Name: players; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.players VALUES ('user_1782645632013', 5, 396);
INSERT INTO public.players VALUES ('user_1782645579270', 2, 53);
INSERT INTO public.players VALUES ('user_1782645579271', 5, 373);
INSERT INTO public.players VALUES ('user_1782645583842', 2, 142);
INSERT INTO public.players VALUES ('user_1782645634909', 2, 217);
INSERT INTO public.players VALUES ('user_1782645843071', 2, 298);
INSERT INTO public.players VALUES ('user_1782645583843', 5, 414);
INSERT INTO public.players VALUES ('user_1782645634910', 5, 2);
INSERT INTO public.players VALUES ('user_1782645588116', 2, 272);
INSERT INTO public.players VALUES ('user_1782645843072', 5, 87);
INSERT INTO public.players VALUES ('user_1782645588117', 5, 128);
INSERT INTO public.players VALUES ('user_1782645637833', 2, 209);
INSERT INTO public.players VALUES ('user_1782645591303', 2, 390);
INSERT INTO public.players VALUES ('user_1782645591304', 5, 97);
INSERT INTO public.players VALUES ('user_1782645637834', 5, 190);
INSERT INTO public.players VALUES ('user_1782645594433', 2, 149);
INSERT INTO public.players VALUES ('user_1782645594434', 5, 279);
INSERT INTO public.players VALUES ('user_1782645846886', 2, 468);
INSERT INTO public.players VALUES ('user_1782645717895', 2, 315);
INSERT INTO public.players VALUES ('user_1782645599699', 2, 68);
INSERT INTO public.players VALUES ('user_1782645717896', 5, 63);
INSERT INTO public.players VALUES ('user_1782645599700', 5, 62);
INSERT INTO public.players VALUES ('user_1782645846887', 5, 88);
INSERT INTO public.players VALUES ('user_1782645602465', 2, 112);
INSERT INTO public.players VALUES ('user_1782645602466', 5, 58);
INSERT INTO public.players VALUES ('user_1782645725172', 2, 171);
INSERT INTO public.players VALUES ('user_1782645605593', 2, 627);
INSERT INTO public.players VALUES ('user_1782645725173', 5, 328);
INSERT INTO public.players VALUES ('user_1782645605594', 5, 535);
INSERT INTO public.players VALUES ('user_1782645850001', 2, 94);
INSERT INTO public.players VALUES ('user_1782645610907', 2, 10);
INSERT INTO public.players VALUES ('user_1782645728089', 2, 290);
INSERT INTO public.players VALUES ('user_1782645610908', 5, 108);
INSERT INTO public.players VALUES ('user_1782645850002', 5, 203);
INSERT INTO public.players VALUES ('user_1782645728090', 5, 137);
INSERT INTO public.players VALUES ('user_1782645614744', 2, 170);
INSERT INTO public.players VALUES ('user_1782645614745', 5, 118);
INSERT INTO public.players VALUES ('user_1782645618869', 2, 737);
INSERT INTO public.players VALUES ('user_1782645730753', 2, 49);
INSERT INTO public.players VALUES ('user_1782645618870', 5, 61);
INSERT INTO public.players VALUES ('user_1782645730754', 5, 25);
INSERT INTO public.players VALUES ('user_1782645624466', 2, 74);
INSERT INTO public.players VALUES ('user_1782645853317', 2, 316);
INSERT INTO public.players VALUES ('user_1782645624467', 5, 137);
INSERT INTO public.players VALUES ('user_1782645733517', 2, 391);
INSERT INTO public.players VALUES ('user_1782645627784', 2, 338);
INSERT INTO public.players VALUES ('user_1782645853318', 5, 347);
INSERT INTO public.players VALUES ('user_1782645627785', 5, 6);
INSERT INTO public.players VALUES ('user_1782645733518', 5, 100);
INSERT INTO public.players VALUES ('user_1782645632012', 2, 886);
INSERT INTO public.players VALUES ('user_1782645736278', 2, 591);
INSERT INTO public.players VALUES ('user_1782645856282', 2, 38);
INSERT INTO public.players VALUES ('user_1782645736279', 5, 41);
INSERT INTO public.players VALUES ('user_1782645856283', 5, 184);
INSERT INTO public.players VALUES ('user_1782645742921', 2, 49);
INSERT INTO public.players VALUES ('user_1782645742922', 5, 61);
INSERT INTO public.players VALUES ('user_1782645859142', 2, 104);
INSERT INTO public.players VALUES ('user_1782645748435', 2, 213);
INSERT INTO public.players VALUES ('user_1782645748436', 5, 54);
INSERT INTO public.players VALUES ('user_1782645859143', 5, 30);


--
-- Name: players players_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

