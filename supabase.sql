-- ============================================================
-- Placar de líderes — O Último Herói
-- Cole este arquivo inteiro no SQL Editor do Supabase e clique
-- em "Run". Só precisa fazer isso uma vez.
-- ============================================================

create table if not exists public.leaderboard (
  id bigint generated always as identity primary key,
  nick text not null check (char_length(trim(nick)) between 1 and 14),
  classe text not null check (classe in ('Guerreiro','Mago','Assassino','Berserk')),
  raca text not null check (raca in ('Humano','Demônio','Anjo','Semideus')),
  tempo_ms bigint not null check (tempo_ms > 1000 and tempo_ms < 86400000),
  criado_em timestamptz not null default now()
);

create index if not exists leaderboard_tempo_idx
  on public.leaderboard (tempo_ms asc);

alter table public.leaderboard enable row level security;

grant select, insert on public.leaderboard to anon, authenticated;
grant usage, select on sequence public.leaderboard_id_seq to anon, authenticated;

-- Todo mundo pode VER o placar
drop policy if exists "placar leitura publica" on public.leaderboard;
create policy "placar leitura publica"
  on public.leaderboard
  for select
  to anon, authenticated
  using (true);

-- Todo mundo pode ENVIAR um tempo (só inserir; nunca apagar/editar)
drop policy if exists "placar insercao publica" on public.leaderboard;
create policy "placar insercao publica"
  on public.leaderboard
  for insert
  to anon, authenticated
  with check (
    char_length(trim(nick)) between 1 and 14
    and tempo_ms > 1000
    and tempo_ms < 86400000
  );
