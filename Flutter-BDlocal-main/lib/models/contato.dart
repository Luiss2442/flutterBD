class Contato {
  int? id;
  String nome;
  String telefone;

  Contato({this.id, required this.nome, required this.telefone});

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'nome': nome,
      'telefone': telefone,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  factory Contato.fromMap(Map<String, dynamic> map) {
    return Contato(
      id: map['id'] as int?,
      nome: map['nome'] as String,
      telefone: map['telefone'] as String,
    );
  }
}
