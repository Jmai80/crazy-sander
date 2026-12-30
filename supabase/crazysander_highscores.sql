-- Crazy Surfer: topplistan. Ligger i Supabase-projektet "cityguess",
-- bredvid riksvag7_highscores och doomhighscores. Redan körd i projektet;
-- filen finns här som dokumentation och för att kunna återskapa tabellen.
create table public.crazysander_highscores (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 16),
  score integer not null check (score between 1 and 2000000),
  coins integer not null default 0 check (coins between 0 and 100000),
  seconds integer not null check (seconds between 1 and 7200),
  -- Rimlighetskontroll: högst 36 poäng i sekunden (toppfart med broccoli)
  -- plus 10 per mynt, med lite marginal. Stoppar påhittade jättepoäng.
  constraint crazysander_rimlig check (score <= seconds * 40 + coins * 10 + 50),
  constraint crazysander_mynt_rimligt check (coins <= seconds * 10)
);

create index crazysander_highscores_score_idx
  on public.crazysander_highscores (score desc, created_at asc);

alter table public.crazysander_highscores enable row level security;

create policy "Alla kan läsa topplistan"
  on public.crazysander_highscores for select
  to anon, authenticated
  using (true);

create policy "Alla kan spara ett resultat"
  on public.crazysander_highscores for insert
  to anon, authenticated
  with check (true);

grant select, insert on public.crazysander_highscores to anon, authenticated;

-- Högst 25 resultat: den som inte når topp 25 avvisas och sparas inte.
-- Äldre resultat som trängs ut ligger kvar i tabellen, men spelet visar bara de 25 bästa.
create function public.crazysander_topp25() returns trigger
language plpgsql security invoker set search_path = '' as $$
begin
  if (select count(*) from public.crazysander_highscores h where h.score >= new.score) >= 25 then
    raise exception 'utanfor_topp_25' using errcode = 'P0001';
  end if;
  return new;
end $$;

revoke execute on function public.crazysander_topp25() from public, anon, authenticated;

create trigger crazysander_topp25
  before insert on public.crazysander_highscores
  for each row execute function public.crazysander_topp25();
