import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import 'config/supabase_config.dart';
import 'models/filme.dart';
import 'services/filme_service.dart';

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
  final _notaController = TextEditingController(text: '0');
  final _filmeService = FilmeService();
  final _picker = ImagePicker();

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
  bool _salvando = false;
  Uint8List? _imagemBytes;
  String? _nomeImagem;

  bool get _temDadosPreenchidos {
    return _tituloController.text.trim().isNotEmpty ||
        _sinopseController.text.trim().isNotEmpty ||
        _imagemController.text.trim().isNotEmpty ||
        _comentarioController.text.trim().isNotEmpty ||
        _notaController.text.trim() != '0' ||
        _generoSelecionado != null ||
        _destaque ||
        _imagemBytes != null;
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

  Future<void> _escolherImagem() async {
    final arquivo = await _picker.pickImage(source: ImageSource.gallery);
    if (arquivo == null) return;

    final bytes = await arquivo.readAsBytes();
    setState(() {
      _imagemBytes = bytes;
      _nomeImagem = arquivo.name;
    });
  }

  Future<void> _salvar() async {
    final valido = _formKey.currentState?.validate() ?? false;
    if (!valido) return;

    if (_imagemBytes == null && _imagemController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escolha uma imagem ou informe a URL.')),
      );
      return;
    }

    setState(() {
      _salvando = true;
    });

    try {
      var imagemUrl = _imagemController.text.trim();
      if (_imagemBytes != null) {
        imagemUrl = await _filmeService.enviarImagem(
          bytes: _imagemBytes!,
          nomeArquivo: _nomeImagem ?? 'filme.jpg',
        );
      }

      final nota = double.tryParse(_notaController.text.trim().replaceAll(',', '.')) ?? 0.0;

      final filme = Filme(
        titulo: _tituloController.text.trim(),
        sinopse: _sinopseController.text.trim(),
        genero: _generoSelecionado ?? 'Sem gênero',
        avaliacao: nota.clamp(0, 10),
        imagemUrl: imagemUrl,
        comentario: _comentarioController.text.trim().isEmpty
            ? null
            : _comentarioController.text.trim(),
        destaque: _destaque,
      );

      await _filmeService.adicionarFilme(filme);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Filme salvo com sucesso!')),
      );

      _formKey.currentState?.reset();
      _tituloController.clear();
      _sinopseController.clear();
      _imagemController.clear();
      _comentarioController.clear();
      _notaController.text = '0';
      setState(() {
        _generoSelecionado = null;
        _destaque = false;
        _imagemBytes = null;
        _nomeImagem = null;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao salvar filme: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _salvando = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _sinopseController.dispose();
    _imagemController.dispose();
    _comentarioController.dispose();
    _notaController.dispose();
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
              OutlinedButton.icon(
                onPressed: _salvando ? null : _escolherImagem,
                icon: const Icon(Icons.photo_library),
                label: Text(
                  _nomeImagem == null
                      ? 'Escolher imagem do dispositivo'
                      : 'Imagem selecionada: $_nomeImagem',
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _imagemController,
                decoration: const InputDecoration(
                  labelText: 'URL da imagem (opcional se enviar arquivo)',
                  hintText: 'https://...',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notaController,
                decoration: const InputDecoration(
                  labelText: 'Nota do público (0 a 10)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
                onPressed: _salvando ? null : _salvar,
                icon: _salvando
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save),
                label: Text(_salvando ? 'Salvando...' : 'Salvar filme'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
