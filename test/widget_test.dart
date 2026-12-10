import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:dicas_filmes_cloud/models/filme.dart';
import 'package:dicas_filmes_cloud/widgets/filme_card.dart';

void main() {
  testWidgets('FilmeCard mostra os dados do filme', (WidgetTester tester) async {
    final filme = Filme(
      titulo: 'Filme de Teste',
      sinopse: 'Sinopse de teste.',
      genero: 'Ação',
      avaliacao: 8.5,
      imagemUrl: 'https://example.com/imagem.jpg',
      comentario: 'Comentário de teste.',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: SingleChildScrollView(child: FilmeCard(filme: filme))),
      ),
    );

    expect(find.text('Filme de Teste'), findsOneWidget);
    expect(find.text('8.5'), findsOneWidget);
    expect(find.text('Ação'), findsOneWidget);
    expect(find.text('Nota do público'), findsOneWidget);
    expect(find.textContaining('Comentário de teste.'), findsOneWidget);
  });
}
