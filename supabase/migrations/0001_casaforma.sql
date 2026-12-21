-- casaforma: definições, produtos, encomendas, clientes, chat
create table if not exists settings (id int primary key default 1, data jsonb not null default '{}');
create table if not exists products (id bigint generated always as identity primary key, name text, category text, price int, image_url text, description text, material text, colors text, dimensions text, active boolean default true, created_at timestamptz default now());
create table if not exists orders (id bigint generated always as identity primary key, nome text, telefone text, endereco text, modo text, items jsonb, total int, estado text default 'novo', created_at timestamptz default now());
create table if not exists clients (id bigint generated always as identity primary key, nome text, telefone text unique, endereco text, created_at timestamptz default now());
create table if not exists chat_messages (id bigint generated always as identity primary key, de text, texto text, created_at timestamptz default now());
alter table settings enable row level security;
alter table products enable row level security;
alter table orders enable row level security;
alter table clients enable row level security;
alter table chat_messages enable row level security;
create policy "leitura publica" on products for select using (true);
create policy "leitura publica settings" on settings for select using (true);
create policy "criar encomenda" on orders for insert with check (true);
create policy "criar cliente" on clients for insert with check (true);
create policy "chat publico" on chat_messages for select using (true);
create policy "chat enviar" on chat_messages for insert with check (true);
insert into storage.buckets (id, name, public) values ('casaforma-media','casaforma-media',true) on conflict (id) do nothing;
