-- Replace HER_ID and MY_ID (all places) with the two User UIDs.
create table public.letters (
  id bigint generated always as identity primary key,
  sender uuid not null default auth.uid(),
  body text not null check (char_length(body) between 1 and 10000),
  created_at timestamptz not null default now()
);

alter table public.letters enable row level security;
revoke all on public.letters from anon, authenticated;
grant select, insert on public.letters to authenticated;

create policy "only us can read" on public.letters
  for select to authenticated
  using (auth.uid() in ('d2d5bf4c-f1ba-45dc-aa2d-e2513598de67', 'bd746f05-f1d3-4d84-b457-509abe388548'));

create policy "only us can send" on public.letters
  for insert to authenticated
  with check (auth.uid() in ('d2d5bf4c-f1ba-45dc-aa2d-e2513598de67', 'bd746f05-f1d3-4d84-b457-509abe388548') and sender = auth.uid());