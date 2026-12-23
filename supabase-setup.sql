-- 在 Supabase 控制台 → 左侧 SQL Editor → New query 中粘贴执行（只需执行一次）

create table if not exists public.flap_launches (
  tx_hash text primary key,
  created_at timestamptz not null default now(),
  mode text not null default '',
  name text,
  symbol text,
  token text,
  block bigint,
  creator text,
  factory text,
  quote text,
  meta text
);

create index if not exists flap_launches_created_at_idx
  on public.flap_launches (created_at desc);

alter table public.flap_launches enable row level security;

-- 允许所有人读取公开代币列表
drop policy if exists "flap_launches_public_read" on public.flap_launches;
create policy "flap_launches_public_read"
  on public.flap_launches for select to anon, authenticated
  using (true);

-- 允许发射成功后写入记录；tx_hash 为主键，重复提交自动忽略
drop policy if exists "flap_launches_public_insert" on public.flap_launches;
create policy "flap_launches_public_insert"
  on public.flap_launches for insert to anon, authenticated
  with check (tx_hash ~ '^0x[0-9a-fA-F]{64}$');

-- 不开放 anon 的 UPDATE / DELETE，保证公开列表不被任意访客篡改
