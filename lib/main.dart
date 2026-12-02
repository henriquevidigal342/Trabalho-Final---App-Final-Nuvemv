import 'package:material_ui/material_ui.dart';

import 'config/supabase_config.dart';
import 'models/filme.dart';
import 'services/filme_service.dart';
import 'widgets/filme_card.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SupabaseConfig.initialize();

  runApp(const MeuApp());
}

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

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  final FilmeService _filmeService = FilmeService();
  late final Stream<List<Filme>> _filmesStream;

  @override
  void initState() {
    super.initState();
    _filmesStream = _filmeService.listarFilmes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dicas de Filmes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: StreamBuilder<List<Filme>>(
        stream: _filmesStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Não foi possível carregar os filmes. Tente novamente mais tarde.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final filmes = snapshot.data ?? [];

          if (filmes.isEmpty) {
            return const Center(
              child: Text('Nenhum filme cadastrado ainda.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filmes.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: Text(
                    'Dicas da comunidade',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }
              return FilmeCard(filme: filmes[index - 1]);
            },
          );
        },
      ),
    );
  }
}
