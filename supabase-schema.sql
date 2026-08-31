-- 在 Supabase 的 SQL Editor 中完整执行本文件。
-- 访问者：只能查看和新增投稿；不能修改或删除任何投稿。
-- 网站代码与部署：只在你的 Supabase / 托管平台账号中管理。

create table if not exists public.dish_submissions (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  canteen text not null check (canteen in ('松涛园食堂','春晖园食堂','学一食堂','学五食堂','南草坪食堂','中大学人馆','蒲园食堂','康乐园餐厅')),
  floor text check (floor in ('','1楼','2楼','3楼','4楼','5楼')),
  shop text,
  dish text not null,
  price numeric check (price is null or (price >= 0 and price <= 999)),
  rating numeric not null check (rating >= 0.5 and rating <= 5 and mod(rating * 2, 1) = 0),
  review text,
  image text
);

alter table public.dish_submissions enable row level security;

drop policy if exists "任何人可查看菜品" on public.dish_submissions;
drop policy if exists "任何人可提交菜品" on public.dish_submissions;
create policy "任何人可查看菜品" on public.dish_submissions for select using (true);
create policy "任何人可提交菜品" on public.dish_submissions for insert with check (true);

-- 刻意不创建 update / delete 策略：公开访问者无法篡改既有数据。
