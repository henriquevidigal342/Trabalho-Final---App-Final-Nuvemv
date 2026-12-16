import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'admin.dart';
import 'config/supabase_config.dart';
import 'models/filme.dart';
import 'screens/filme_detalhes_page.dart';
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
  late Stream<List<Filme>> _filmesStream;
  final TextEditingController _buscaController = TextEditingController();
  Timer? _debounce;

  final List<String> _generos = const [
    'Todos',
    'Ação',
    'Animação',
    'Aventura',
    'Comédia',
    'Drama',
    'Ficção',
    'Terror',
    'Romance',
    'Suspense',
  ];

  String _generoSelecionado = 'Todos';
  String _busca = '';

  @override
  void initState() {
    super.initState();
    _filmesStream = _filmeService.listarFilmes();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _buscaController.dispose();
    super.dispose();
  }

  void _aoBuscar(String valor) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      setState(() {
        _busca = valor.trim().toLowerCase();
      });
    });
  }

  void _recarregar() {
    setState(() {
      _filmesStream = _filmeService.listarFilmes();
    });
  }

  void _abrirDetalhes(Filme filme) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FilmeDetalhesPage(filme: filme),
      ),
    );
  }

  void _abrirAdmin() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const TelaAdmin()),
    );
  }

  List<Filme> _filtrar(List<Filme> filmes) {
    return filmes.where((filme) {
      final bateGenero =
          _generoSelecionado == 'Todos' || filme.genero == _generoSelecionado;
      final bateBusca =
          _busca.isEmpty || filme.titulo.toLowerCase().contains(_busca);
      return bateGenero && bateBusca;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dicas de Filmes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            tooltip: 'Administração',
            onPressed: _abrirAdmin,
            icon: const Icon(Icons.admin_panel_settings),
          ),
        ],
      ),
      body: StreamBuilder<List<Filme>>(
        stream: _filmesStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Não foi possível carregar os filmes. Tente novamente mais tarde.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: _recarregar,
                      child: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            );
          }

          final filmes = snapshot.data ?? [];
          if (filmes.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.movie_outlined, size: 56),
                    const SizedBox(height: 12),
                    const Text(
                      'Nenhum filme por aqui ainda',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Cadastre a primeira dica para começar a curadoria.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _abrirAdmin,
                      icon: const Icon(Icons.add),
                      label: const Text('Cadastrar filme'),
                    ),
                  ],
                ),
              ),
            );
          }

          final filtrados = _filtrar(filmes);
          final destaques = filtrados.where((f) => f.destaque).toList();
          final demais = filtrados.where((f) => !f.destaque).toList();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: _buscaController,
                onChanged: _aoBuscar,
                decoration: InputDecoration(
                  hintText: 'Buscar filme por título...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _generos.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final genero = _generos[index];
                    final selecionado = genero == _generoSelecionado;
                    return ChoiceChip(
                      label: Text(genero),
                      selected: selecionado,
                      onSelected: (_) {
                        setState(() {
                          _generoSelecionado = genero;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              if (filtrados.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 32),
                  child: Center(
                    child: Text(
                      'Nenhum filme encontrado para "$_generoSelecionado".',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              if (destaques.isNotEmpty) ...[
                const Text(
                  'Dica da semana',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ...destaques.map(
                  (filme) => FilmeCard(
                    filme: filme,
                    destacado: true,
                    onTap: () => _abrirDetalhes(filme),
                  ),
                ),
                const SizedBox(height: 8),
              ],
              if (demais.isNotEmpty) ...[
                const Text(
                  'Curadoria de filmes',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ...demais.map(
                  (filme) => FilmeCard(
                    filme: filme,
                    onTap: () => _abrirDetalhes(filme),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
