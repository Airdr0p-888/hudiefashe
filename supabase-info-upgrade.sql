-- 增量升级：给已有 flap_launches 表增加发射详情字段（不删数据，只需执行一次）
-- 在 Supabase 控制台 → SQL Editor → New query 中粘贴执行

alter table public.flap_launches
  add column if not exists info jsonb not null default '{}'::jsonb;

-- 现有 RLS 策略无需改动：anon 仍可 SELECT + INSERT（仅校验 tx_hash 格式）

-- 可选：如需手动给某条旧记录补头像 / 税收 / 社交链接，填好图片地址后取消下面注释执行
-- update public.flap_launches set info = jsonb_build_object(
--   'image', 'https://你的图片地址.png',
--   'buyTax', '3', 'sellTax', '3',
--   'mkt', '100', 'deflation', '0', 'dividend', '0', 'lp', '0',
--   'telegram', 'https://t.me/xxx', 'website', 'https://xxx.com'
-- ) where tx_hash = '0x你的交易哈希';
