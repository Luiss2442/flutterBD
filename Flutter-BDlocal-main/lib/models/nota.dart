class Nota {
  int? id;
  String titulo;
  String conteudo;
  String? imagemPath;
  String dataCriacao;

  Nota({
    this.id,
    required this.titulo,
    required this.conteudo,
    this.imagemPath,
    required this.dataCriacao,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'titulo': titulo,
      'conteudo': conteudo,
      'imagemPath': imagemPath,
      'dataCriacao': dataCriacao,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  factory Nota.fromMap(Map<String, dynamic> map) {
    return Nota(
      id: map['id'] as int?,
      titulo: map['titulo'] as String,
      conteudo: map['conteudo'] as String,
      imagemPath: map['imagemPath'] as String?,
      dataCriacao: map['dataCriacao'] as String,
    );
  }
}
