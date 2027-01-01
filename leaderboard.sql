-- Run once in the Supabase SQL editor to set up the Lily hop leaderboard.
create table public.scores (
  id bigint generated always as identity primary key,
  name text not null check (name = btrim(name) and char_length(name) between 2 and 14 and name !~ '[[:cntrl:]]'),
  hops integer not null check (hops between 1 and 2000),
  score integer not null check (score >= 1),
  created_at timestamptz not null default now(),
  -- The most the game can give: 3 per hop, plus a flower bonus that grows by 1 each hop.
  constraint possible_score check (score <= 3 * hops + hops * (hops + 1) / 2)
);

-- Anyone can read scores and add one. Nobody can edit or delete them through the game.
alter table public.scores enable row level security;
revoke all on public.scores from anon, authenticated;
grant select on public.scores to anon;
grant insert (name, score, hops) on public.scores to anon;
create policy "Anyone can read scores" on public.scores for select to anon using (true);
create policy "Anyone can add a score" on public.scores for insert to anon with check (true);

-- One row per username, with their best score.
create view public.leaderboard with (security_invoker = true) as
  select distinct on (lower(name)) name, score, hops, created_at
  from public.scores
  order by lower(name), score desc, created_at;
revoke all on public.leaderboard from anon, authenticated;
grant select on public.leaderboard to anon;
