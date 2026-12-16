import 'package:material_ui/material_ui.dart';

import '../models/filme.dart';

class FilmeDetalhesPage extends StatelessWidget {
  const FilmeDetalhesPage({super.key, required this.filme});

  final Filme filme;

  Widget _estrelinhas(double nota) {
    final quantidade = (nota / 2).round().clamp(0, 5);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Icon(
          i < quantidade ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 20,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final comentario = filme.comentario?.trim() ?? '';
    final heroTag = filme.id ?? 'filme-${filme.titulo}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do filme'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: heroTag,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                filme.imagemUrl,
                height: 260,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 260,
                  color: tema.colorScheme.surface,
                  child: const Icon(Icons.image_not_supported, size: 56),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            filme.titulo,
            style: tema.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              _estrelinhas(filme.avaliacao),
              Text(filme.avaliacao.toStringAsFixed(1)),
              Text('Nota do público', style: tema.textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: tema.colorScheme.outline),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(filme.genero),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Sinopse',
            style: tema.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(filme.sinopse, style: tema.textTheme.bodyMedium),
          const SizedBox(height: 20),
          Text(
            'Comentário da curadoria',
            style: tema.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: tema.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              comentario.isEmpty
                  ? 'Nenhum comentário adicionado para este filme.'
                  : comentario,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Voltar para a lista'),
          ),
        ],
      ),
    );
  }
}
