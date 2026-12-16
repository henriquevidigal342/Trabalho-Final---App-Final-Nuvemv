# Dicas de Filmes

Aplicativo Flutter de curadoria de filmes, com dados salvos na nuvem usando Supabase.

## Ideia do projeto

O app mostra uma lista de filmes recomendados (curadoria). A nota exibida é a nota do público, o comentário é opcional e um filme pode ser marcado como **Dica da semana**.

- **Usuário:** vê a timeline, busca por título, filtra por gênero e abre os detalhes.
- **Administrador:** cadastra filmes, envia imagem para o Storage, lista em tempo real e exclui.

## Tecnologias

- Flutter / Dart
- Supabase (PostgreSQL, API, Realtime e Storage)

## Como o app funciona

```text
Tela (Flutter)
   ↓
FilmeCard / Telas
   ↓
FilmeService
   ↓
Supabase (API + Banco + Storage + Realtime)
   ↓
Atualiza a tela em tempo real
```

## Estrutura principal

- `lib/main.dart` — timeline do usuário (busca, filtro por gênero e destaque)
- `lib/admin.dart` — cadastro e administração dos filmes
- `lib/screens/filme_detalhes_page.dart` — detalhes do filme
- `lib/widgets/filme_card.dart` — card do filme
- `lib/services/filme_service.dart` — acesso ao Supabase
- `lib/models/filme.dart` — modelo de dados
- `lib/config/supabase_config.dart` — configuração do Supabase
- `supabase/seed.sql` — SQL do catálogo inicial

## Como rodar

1. Instale as dependências:

```bash
flutter pub get
```

2. Configure o Supabase (URL e chave) em `lib/config/supabase_config.dart`.

3. No Supabase SQL Editor, execute o arquivo `supabase/seed.sql`.

4. Rode o app do usuário:

```bash
flutter run
```

5. Rode o admin:

```bash
flutter run -t lib/admin.dart
```

## Observações

- O catálogo inicial é carregado pelo `supabase/seed.sql`.
- O upload de imagens usa o bucket `filmes` no Supabase Storage.
- O comentário do filme é opcional.
