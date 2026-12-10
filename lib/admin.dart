import 'package:material_ui/material_ui.dart';

import 'config/supabase_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    final temaEscuro = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      title: 'Administração - Dicas de Filmes',
      debugShowCheckedModeBanner: false,
      theme: temaEscuro,
      darkTheme: temaEscuro,
      themeMode: ThemeMode.dark,
      home: const TelaCadastroFilme(),
    );
  }
}

class TelaCadastroFilme extends StatefulWidget {
  const TelaCadastroFilme({super.key});

  @override
  State<TelaCadastroFilme> createState() => _TelaCadastroFilmeState();
}

class _TelaCadastroFilmeState extends State<TelaCadastroFilme> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _sinopseController = TextEditingController();
  final _imagemController = TextEditingController();
  final _comentarioController = TextEditingController();

  final List<String> _generos = const [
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

  String? _generoSelecionado;
  bool _destaque = false;

  bool get _temDadosPreenchidos {
    return _tituloController.text.trim().isNotEmpty ||
        _sinopseController.text.trim().isNotEmpty ||
        _imagemController.text.trim().isNotEmpty ||
        _comentarioController.text.trim().isNotEmpty ||
        _generoSelecionado != null ||
        _destaque;
  }

  Future<bool> _confirmarSaida() async {
    if (!_temDadosPreenchidos) return true;

    final sair = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Sair do cadastro?'),
          content: const Text(
            'Você já preencheu alguns campos. Se sair agora, os dados serão perdidos.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Continuar editando'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Sair'),
            ),
          ],
        );
      },
    );

    return sair ?? false;
  }

  void _salvar() {
    final valido = _formKey.currentState?.validate() ?? false;
    if (!valido) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Dados válidos. O salvamento no Supabase será conectado no próximo commit.',
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _sinopseController.dispose();
    _imagemController.dispose();
    _comentarioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_temDadosPreenchidos,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final podeSair = await _confirmarSaida();
        if (podeSair && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cadastrar filme'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _tituloController,
                decoration: const InputDecoration(
                  labelText: 'Título *',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe o título do filme.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _sinopseController,
                decoration: const InputDecoration(
                  labelText: 'Sinopse *',
                  border: OutlineInputBorder(),
                ),
                minLines: 3,
                maxLines: 5,
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Informe a sinopse.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _generoSelecionado,
                decoration: const InputDecoration(
                  labelText: 'Gênero *',
                  border: OutlineInputBorder(),
                ),
                items: _generos
                    .map(
                      (g) => DropdownMenuItem<String>(
                        value: g,
                        child: Text(g),
                      ),
                    )
                    .toList(),
                onChanged: (valor) {
                  setState(() {
                    _generoSelecionado = valor;
                  });
                },
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Selecione um gênero.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _imagemController,
                decoration: const InputDecoration(
                  labelText: 'URL da imagem *',
                  hintText: 'https://...',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                validator: (valor) {
                  final texto = valor?.trim() ?? '';
                  if (texto.isEmpty) {
                    return 'Informe a URL da imagem.';
                  }
                  final uri = Uri.tryParse(texto);
                  if (uri == null || !uri.hasScheme) {
                    return 'Informe uma URL válida.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _comentarioController,
                decoration: const InputDecoration(
                  labelText: 'Comentário (opcional)',
                  border: OutlineInputBorder(),
                ),
                minLines: 2,
                maxLines: 4,
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _destaque,
                title: const Text('Destacar como Dica da semana'),
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (valor) {
                  setState(() {
                    _destaque = valor ?? false;
                  });
                },
              ),
              const SizedBox(height: 8),
              const Text(
                'A nota exibida no app é a do público. Você não precisa avaliar o filme.',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _salvar,
                icon: const Icon(Icons.save),
                label: const Text('Salvar filme'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
