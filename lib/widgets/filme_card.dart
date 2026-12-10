import 'package:material_ui/material_ui.dart';

import '../models/filme.dart';

class FilmeCard extends StatelessWidget {
  const FilmeCard({super.key, required this.filme});

  final Filme filme;

  Widget _estrelinhas(double nota) {
    final quantidade = (nota / 2).round().clamp(0, 5);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Icon(
          i < quantidade ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 16,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final comentario = filme.comentario?.trim() ?? '';

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
            child: Image.network(
              filme.imagemUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 150,
                color: tema.colorScheme.surface,
                child: const Icon(Icons.image_not_supported, size: 48),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  filme.titulo,
                  style: tema.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    _estrelinhas(filme.avaliacao),
                    Text(
                      filme.avaliacao.toStringAsFixed(1),
                      style: tema.textTheme.bodyMedium,
                    ),
                    Text(
                      'Nota do público',
                      style: tema.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: tema.colorScheme.outline),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    filme.genero,
                    style: tema.textTheme.bodySmall,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  filme.sinopse,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: tema.textTheme.bodyMedium,
                ),
                if (comentario.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: tema.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Comentário: $comentario',
                      style: tema.textTheme.bodySmall,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
