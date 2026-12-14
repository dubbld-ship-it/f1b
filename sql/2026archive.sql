-- 0. Clean up any empty tables created before the previous error stopped execution
DROP TABLE IF EXISTS public.leaderboard_2026;
DROP TABLE IF EXISTS public.player_boards_history_2026;
DROP TABLE IF EXISTS public.race_event_history_2026;

-- 1. Create exact archive copies of your 2026 tables (including indexes & data)
CREATE TABLE public.leaderboard_2026 (LIKE public.leaderboard INCLUDING ALL);
INSERT INTO public.leaderboard_2026 OVERRIDING SYSTEM VALUE SELECT * FROM public.leaderboard;

CREATE TABLE public.player_boards_history_2026 (LIKE public.player_boards_history INCLUDING ALL);
INSERT INTO public.player_boards_history_2026 OVERRIDING SYSTEM VALUE SELECT * FROM public.player_boards_history;

CREATE TABLE public.race_event_history_2026 (LIKE public.race_event_history INCLUDING ALL);
INSERT INTO public.race_event_history_2026 OVERRIDING SYSTEM VALUE SELECT * FROM public.race_event_history;

-- 2. Lock down the 2026 archive tables with RLS (read-only for everyone, zero writes allowed)
ALTER TABLE public.leaderboard_2026 ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read access for 2026 leaderboard archive"
  ON public.leaderboard_2026 FOR SELECT
  USING (true);

ALTER TABLE public.player_boards_history_2026 ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read access for 2026 history archive"
  ON public.player_boards_history_2026 FOR SELECT
  USING (true);

ALTER TABLE public.race_event_history_2026 ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read access for 2026 race event archive"
  ON public.race_event_history_2026 FOR SELECT
  USING (true);
