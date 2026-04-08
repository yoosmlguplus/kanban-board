create table kanban_cards (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  assignee text,
  status text not null default 'todo',
  due_date date,
  note text,
  position int not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- status 컬럼 인덱스 (상태별 조회 최적화)
create index idx_kanban_cards_status on kanban_cards (status);

-- updated_at 자동 갱신 트리거
create or replace function update_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger trg_kanban_cards_updated_at
  before update on kanban_cards
  for each row
  execute function update_updated_at();
