# Relatório de evolução do projeto

## Commit 1 — Estrutura inicial do Dicas de Filmes

- Projeto Flutter `dicas_filmes_cloud` criado.
- Tela inicial simples em português.
- Modelo de dados `lib/models/filme.dart` com título, sinopse, nota, imagem e comentário.
- Dependência `supabase_flutter` adicionada.
- README com instruções básicas.
- Estrutura padrão do Flutter para Android, iOS, web, Windows, Linux e macOS.

## Commit 2 — Configuração do Supabase

- Criado `lib/config/supabase_config.dart` com URL, chave publishable, método `initialize()` e acesso ao `client`.
- `lib/main.dart` passou a chamar `SupabaseConfig.initialize()`.
- URL e chave reais do projeto Supabase configuradas.

## Commit 3 — Timeline visual com dados mockados

- Criado o widget `lib/widgets/filme_card.dart` com pôster, nota em estrelas, sinopse e comentário.
- `lib/main.dart` transformado em uma timeline com tema escuro.
- Três filmes mockados usados apenas para validação visual.
- Teste do widget atualizado para conferir a nova tela.
- Commit gravado e enviado ao GitHub.

## Commit 4 — Timeline conectada ao Supabase

- Criado `lib/services/filme_service.dart` com um stream em tempo real da tabela `filmes`.
- `lib/main.dart` passou a usar `StreamBuilder` para carregar os filmes da nuvem.
- Dados mockados removidos.
- Adicionados estados de carregamento, erro e lista vazia.
- Teste ajustado para validar o `FilmeCard` sem depender do Supabase.
- Validações executadas: `flutter analyze` e `flutter test`.
- Observação: a permissão de leitura para `anon` foi corrigida no painel do Supabase.

Status: commit 4 validado e enviado ao GitHub.

## Commit 5 — Formulário administrativo e melhorias no card

- Modelo `Filme` atualizado com `genero`, `destaque` e `comentario` opcional.
- `FilmeCard` passou a mostrar estrelas visuais, rótulo "Nota do público", chip de gênero e comentário só quando existir.
- Criado `lib/admin.dart` com formulário de cadastro (título, sinopse, gênero, URL da imagem, comentário opcional e opção de Dica da semana).
- Adicionadas validações de campos e confirmação ao sair com dados preenchidos.
- O botão de salvar valida os dados (a gravação no Supabase seria conectada no Commit 6).
- Validações executadas: `flutter analyze` e `flutter test`.

## Commit 6 — Salvamento no Supabase e catálogo inicial

- `FilmeService` ganhou `adicionarFilme()` e `enviarImagem()` para upload no Supabase Storage.
- `lib/admin.dart` passou a salvar filmes no banco, com upload de imagem, indicador de carregamento e mensagens de sucesso/erro.
- Criado `supabase/seed.sql` com ajustes de colunas/policies e um catálogo inicial de filmes.
- Validações executadas: `flutter analyze` e `flutter test`.

## Commit 7 — Administração com listagem e exclusão

- `lib/admin.dart` reorganizado em abas: **Cadastrar** e **Filmes publicados**.
- Aba de filmes publicados usa `StreamBuilder` para listar em tempo real.
- Adicionada exclusão com diálogo de confirmação e SnackBar de feedback.
- Adicionado controle para marcar/desmarcar a "Dica da semana" (`destaque`).
- `FilmeService` recebeu `removerFilme()` e `definirDestaque()`.
- Validações executadas: `flutter analyze` e `flutter test`.

## Commit 8 — Detalhes, busca e revisão final

- Criada a tela `lib/screens/filme_detalhes_page.dart` com pôster, nota, gênero, sinopse e comentário.
- `lib/main.dart` ganhou busca por título, filtro por gênero (chips), seção de "Dica da semana" e navegação para detalhes.
- Adicionados Hero no pôster, estado vazio com ação de cadastro e botão "Tentar novamente" em erro.
- `README.md` revisado com diagrama, estrutura e instruções de execução.
- Validações executadas: `flutter analyze` e `flutter test`.

## Estado final

- App do usuário: timeline em tempo real, busca, filtro por gênero, destaque da semana e detalhes.
- Admin: cadastro com validação/upload, listagem em tempo real, exclusão e destaque.
- Nuvem: Supabase (banco, API, realtime e storage).
- Commits oficiais do projeto: 1 a 8.
