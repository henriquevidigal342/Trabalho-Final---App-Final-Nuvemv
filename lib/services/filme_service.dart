import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_config.dart';
import '../models/filme.dart';

class FilmeService {
  FilmeService({SupabaseClient? client})
    : _client = client ?? SupabaseConfig.client;

  final SupabaseClient _client;

  Stream<List<Filme>> listarFilmes() {
    return _client
        .from('filmes')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .map((linhas) => linhas.map(Filme.fromMap).toList());
  }

  Future<String> enviarImagem({
    required Uint8List bytes,
    required String nomeArquivo,
  }) async {
    final nomeLimpo = nomeArquivo.replaceAll(' ', '_');
    final caminho =
        'capas/${DateTime.now().millisecondsSinceEpoch}_$nomeLimpo';

    await _client.storage.from('filmes').uploadBinary(
          caminho,
          bytes,
          fileOptions: const FileOptions(upsert: true),
        );

    return _client.storage.from('filmes').getPublicUrl(caminho);
  }

  Future<void> adicionarFilme(Filme filme) async {
    if (filme.destaque) {
      await _client.from('filmes').update({'destaque': false}).eq('destaque', true);
    }
    await _client.from('filmes').insert(filme.toMap());
  }

  Future<void> removerFilme(String id) async {
    await _client.from('filmes').delete().eq('id', id);
  }

  Future<void> definirDestaque(Filme filme) async {
    final novoValor = !filme.destaque;
    await _client.from('filmes').update({'destaque': false}).eq('destaque', true);
    if (novoValor && filme.id != null) {
      await _client.from('filmes').update({'destaque': true}).eq('id', filme.id!);
    }
  }
}
