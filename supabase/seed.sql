-- Catálogo inicial - Dicas de Filmes
-- Cole TODO este conteúdo no SQL Editor do Supabase e clique em RUN.

-- 1) Garante as colunas usadas pelo app
alter table public.filmes add column if not exists genero text;
alter table public.filmes add column if not exists destaque boolean default false;
alter table public.filmes alter column comentario drop not null;

-- 2) Permissões de leitura para o app
grant usage on schema public to anon;
grant select on public.filmes to anon;

alter table public.filmes enable row level security;

drop policy if exists "Leitura publica de filmes" on public.filmes;
create policy "Leitura publica de filmes"
on public.filmes
for select
to anon
using (true);

-- 3) Permitir cadastro pelo app (chave publishable)
drop policy if exists "Cadastro publico de filmes" on public.filmes;
create policy "Cadastro publico de filmes"
on public.filmes
for insert
to anon
with check (true);

-- 4) Bucket para imagens
insert into storage.buckets (id, name, public)
values ('filmes', 'filmes', true)
on conflict (id) do nothing;

drop policy if exists "Imagens publicas" on storage.objects;
create policy "Imagens publicas"
on storage.objects
for select
to public
using (bucket_id = 'filmes');

drop policy if exists "Upload publico de imagens" on storage.objects;
create policy "Upload publico de imagens"
on storage.objects
for insert
to anon
with check (bucket_id = 'filmes');

-- 5) Catálogo inicial (nota do público)
insert into public.filmes (titulo, sinopse, genero, avaliacao, imagem_url, comentario, destaque)
values
('A Viagem de Chihiro', 'Uma menina entra em um mundo de espíritos e precisa encontrar coragem para salvar seus pais.', 'Animação', 8.8, 'https://image.tmdb.org/t/p/w500/39wmItIWsg5sZMyRUHLkWBcuVCM.jpg', 'Visual lindo e história marcante.', true),
('Toy Story', 'Brinquedos ganham vida quando os humanos não estão por perto e vivem uma grande aventura.', 'Animação', 8.3, 'https://image.tmdb.org/t/p/w500/uXDfjJbdP4ijW5hWSBrPrlKpxab.jpg', null, false),
('O Rei Leão', 'Um jovem leão precisa enfrentar seu passado para assumir seu lugar como rei.', 'Animação', 8.5, 'https://image.tmdb.org/t/p/w500/sKCr78MXSLixwmZ8DyJLrpMsd15.jpg', null, false),
('Homem-Aranha: No Aranhaverso', 'Miles Morales descobre o multiverso e conhece outros Homens-Aranha.', 'Ação', 8.4, 'https://image.tmdb.org/t/p/w500/iiZZdoQBEYBv6id8su7ImL0oCbD.jpg', 'Animação estilosa e cheia de energia.', false),
('Vingadores: Ultimato', 'Os heróis se unem para desfazer o estrago causado por Thanos.', 'Ação', 8.3, 'https://image.tmdb.org/t/p/w500/ulzhLuWrPK07P1YkdWQLZnQh1JL.jpg', null, false),
('Batman: O Cavaleiro das Trevas', 'Batman enfrenta o Coringa em uma batalha pelo futuro de Gotham.', 'Ação', 9.0, 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg', null, false),
('Matrix', 'Um programador descobre que a realidade pode não ser o que parece.', 'Ficção', 8.7, 'https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg', null, false),
('Interestelar', 'Astronautas viajam pelo espaço em busca de um novo lar para a humanidade.', 'Ficção', 8.7, 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg', null, false),
('De Volta para o Futuro', 'Um jovem viaja acidentalmente ao passado e precisa garantir seu próprio futuro.', 'Ficção', 8.5, 'https://image.tmdb.org/t/p/w500/fNOH9f1aA7XRTzl1sAOx9iF553Q.jpg', null, false),
('Duna: Parte 2', 'Paul Atreides se une aos Fremen em uma jornada de vingança e destino.', 'Ficção', 8.6, 'https://image.tmdb.org/t/p/w500/8b8R8l88Qje9dn9OE8PY05Nxl1X.jpg', null, false),
('O Senhor dos Anéis: A Sociedade do Anel', 'Uma jornada épica começa para destruir um anel poderoso.', 'Aventura', 8.9, 'https://image.tmdb.org/t/p/w500/6oom5QYQ2yQTMJIbnvbkBL9cHo6.jpg', null, false),
('Harry Potter e a Pedra Filosofal', 'Um garoto descobre que é bruxo e começa seus estudos em Hogwarts.', 'Aventura', 7.9, 'https://image.tmdb.org/t/p/w500/ctownKpf3GbZVK8d0kzH2S8pP0z.jpg', null, false),
('Jurassic Park', 'Um parque com dinossauros clonados sai do controle.', 'Aventura', 8.2, 'https://image.tmdb.org/t/p/w500/oU7Oq2kFAAlGqbU4VoAE36g4hoI.jpg', null, false),
('As Branquelas', 'Dois agentes do FBI se disfarçam para resolver um caso inusitado.', 'Comédia', 7.2, 'https://image.tmdb.org/t/p/w500/aJQ9lA7h3pRkW0b4n0y2J0lQk5h.jpg', null, false),
('Gente Grande', 'Amigos de infância se reencontram e revivem momentos engraçados.', 'Comédia', 6.4, 'https://image.tmdb.org/t/p/w500/4eQ6bQYzj0pLZ9q8k4kZx8YJp9b.jpg', null, false),
('Jumanji: Bem-vindo à Selva', 'Quatro jovens são transportados para dentro de um jogo perigoso.', 'Comédia', 6.9, 'https://image.tmdb.org/t/p/w500/pSgXKPU5h6U89ipF7HBYajvYt7j.jpg', null, false),
('Forrest Gump', 'A vida simples e extraordinária de Forrest cruza grandes momentos da história.', 'Drama', 8.8, 'https://image.tmdb.org/t/p/w500/arw2vcBveWOVZr6pxd9XTd1TdQa.jpg', null, false),
('O Poderoso Chefão', 'A história da família Corleone no mundo do crime organizado.', 'Drama', 9.2, 'https://image.tmdb.org/t/p/w500/3bhkrj58Vtu7enYsRolD1fZdja1.jpg', null, false),
('A Procura da Felicidade', 'Um pai luta para dar uma vida melhor ao filho em meio a dificuldades.', 'Drama', 8.0, 'https://image.tmdb.org/t/p/w500/lBYOKAMcxIvuk9s9hMuecB9dPBV.jpg', null, false),
('Cidade de Deus', 'A vida em uma favela do Rio de Janeiro entre os anos 60 e 80.', 'Drama', 8.6, 'https://image.tmdb.org/t/p/w500/fZGeEgn6W8PE2Xqaa1R0Dx3dZzG.jpg', null, false),
('Oppenheimer', 'A história do cientista por trás da criação da bomba atômica.', 'Drama', 8.1, 'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg', null, false),
('Pantera Negra', 'T''Challa retorna a Wakanda para assumir o trono e proteger seu povo.', 'Ação', 7.6, 'https://image.tmdb.org/t/p/w500/uxzzxijgPIY7slzFvMotPv8wjKA.jpg', null, false),
('Coringa', 'A origem sombria de Arthur Fleck na cidade de Gotham.', 'Suspense', 8.3, 'https://image.tmdb.org/t/p/w500/xLxgVxFWvb9hhUyCDDXxRPPnFck.jpg', null, false),
('Um Lugar Silencioso', 'Uma família precisa viver em silêncio para sobreviver a criaturas perigosas.', 'Terror', 7.5, 'https://image.tmdb.org/t/p/w500/nAU74GmpUk7t5iklEp3bufwDq4n.jpg', null, false),
('Invocação do Mal', 'Investigadores paranormais ajudam uma família aterrorizada por uma presença sombria.', 'Terror', 7.5, 'https://image.tmdb.org/t/p/w500/8e2y6o3gHqjA1x9F9wN4Y8n1q1v.jpg', null, false),
('It: A Coisa', 'Um grupo de amigos enfrenta uma criatura que assume a forma de seus medos.', 'Terror', 7.2, 'https://image.tmdb.org/t/p/w500/9E2y5Q7WlCVNEhP5GiVTjhEhx1o.jpg', null, false),
('Titanic', 'Um romance nasce a bordo do navio Titanic antes da tragédia.', 'Romance', 7.9, 'https://image.tmdb.org/t/p/w500/9xjZS2rlVxm8SFx8kPC3aIGCOYQ.jpg', null, false),
('Diário de uma Paixão', 'Um casal vive uma história de amor intensa marcada por lembranças.', 'Romance', 7.9, 'https://image.tmdb.org/t/p/w500/rNzQyW4f8B8cQeg7Dgj3n6eT5k9.jpg', null, false),
('La La Land', 'Um músico e uma atriz tentam equilibrar amor e sonhos em Los Angeles.', 'Romance', 7.9, 'https://image.tmdb.org/t/p/w500/uDO8zWDhfWwoFdKS4fzkUJt0Rf0.jpg', null, false),
('Parasita', 'Uma família pobre se infiltra na vida de uma família rica com consequências inesperadas.', 'Suspense', 8.5, 'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg', null, false);
