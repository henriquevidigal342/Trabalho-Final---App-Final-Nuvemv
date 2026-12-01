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
- Validações executadas: `flutter analyze` e `flutter test`.

Status: etapa preparada, aguardando autorização para gravar o commit.
