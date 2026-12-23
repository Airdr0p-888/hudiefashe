-- 增量升级：给已有 flap_launches 表增加发射详情字段（不删数据，只需执行一次）
-- 在 Supabase 控制台 → SQL Editor → New query 中粘贴执行

alter table public.flap_launches
  add column if not exists info jsonb not null default '{}'::jsonb;

-- 现有 RLS 策略无需改动：anon 仍可 SELECT + INSERT（仅校验 tx_hash 格式）
