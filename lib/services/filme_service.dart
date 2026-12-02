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
}
