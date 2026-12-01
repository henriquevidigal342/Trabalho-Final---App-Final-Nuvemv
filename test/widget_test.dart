import 'package:flutter_test/flutter_test.dart';

import 'package:dicas_filmes_cloud/main.dart';

void main() {
  testWidgets('Timeline mostra os filmes mockados', (WidgetTester tester) async {
    await tester.pumpWidget(const MeuApp());

    expect(find.text('Dicas de Filmes'), findsOneWidget);
    expect(find.text('Dicas da comunidade'), findsOneWidget);
    expect(find.textContaining('A Viagem de Chihiro'), findsOneWidget);
  });
}
