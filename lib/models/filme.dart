class Filme {
  final String? id;
  final String titulo;
  final String sinopse;
  final String genero;
  final double avaliacao;
  final String imagemUrl;
  final String? comentario;
  final bool destaque;
  final DateTime? criadoEm;

  Filme({
    this.id,
    required this.titulo,
    required this.sinopse,
    required this.genero,
    required this.avaliacao,
    required this.imagemUrl,
    this.comentario,
    this.destaque = false,
    this.criadoEm,
  });

  factory Filme.fromMap(Map<String, dynamic> map) {
    return Filme(
      id: map['id']?.toString(),
      titulo: map['titulo'] ?? '',
      sinopse: map['sinopse'] ?? '',
      genero: map['genero'] ?? 'Sem gênero',
      avaliacao: (map['avaliacao'] as num?)?.toDouble() ?? 0.0,
      imagemUrl: map['imagem_url'] ?? '',
      comentario: map['comentario']?.toString(),
      destaque: map['destaque'] == true,
      criadoEm: map['created_at'] != null
          ? DateTime.parse(map['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'sinopse': sinopse,
      'genero': genero,
      'avaliacao': avaliacao,
      'imagem_url': imagemUrl,
      'comentario': comentario,
      'destaque': destaque,
    };
  }
}
