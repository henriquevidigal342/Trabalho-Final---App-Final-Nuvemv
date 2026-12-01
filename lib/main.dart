import 'package:material_ui/material_ui.dart';

import 'config/supabase_config.dart';
import 'models/filme.dart';
import 'widgets/filme_card.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SupabaseConfig.initialize();

  runApp(const MeuApp());
}

final List<Filme> filmesMockados = [
  Filme(
    titulo: 'A Viagem de Chihiro',
    sinopse:
        'Uma menina entra em um mundo de espíritos e precisa trabalhar para voltar para casa.',
    avaliacao: 9.2,
    imagemUrl: 'https://picsum.photos/seed/chihiro/800/400',
    comentario: 'Animação linda e muito emocionante.',
  ),
  Filme(
    titulo: 'Cidade de Deus',
    sinopse: 'A vida em uma favela do Rio de Janeiro entre os anos 60 e 80.',
    avaliacao: 9.0,
    imagemUrl: 'https://picsum.photos/seed/cidade/800/400',
    comentario: 'Um clássico do cinema brasileiro.',
  ),
  Filme(
    titulo: 'Interestelar',
    sinopse:
        'Uma equipe viaja pelo espaço para encontrar um novo lar para a humanidade.',
    avaliacao: 8.8,
    imagemUrl: 'https://picsum.photos/seed/interestelar/800/400',
    comentario: 'Ficção científica com muita emoção.',
  ),
];

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    final temaEscuro = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      title: 'Dicas de Filmes',
      debugShowCheckedModeBanner: false,
      theme: temaEscuro,
      darkTheme: temaEscuro,
      themeMode: ThemeMode.dark,
      home: const TelaInicial(),
    );
  }
}

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dicas de Filmes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filmesMockados.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                'Dicas da comunidade',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            );
          }
          return FilmeCard(filme: filmesMockados[index - 1]);
        },
      ),
    );
  }
}
