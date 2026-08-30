class Deputado {
  final int id;
  final String nome;
  final String siglaPartido;
  final String siglaUf;
  final String urlFoto;

  Deputado({
    required this.id,
    required this.nome,
    required this.siglaPartido,
    required this.siglaUf,
    required this.urlFoto,
  });

  factory Deputado.fromJson(Map<String, dynamic> json) {
    return Deputado(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      nome: json['nome']?.toString() ?? 'Sem Nome',
      siglaPartido: json['siglaPartido']?.toString() ?? 'S/P',
      siglaUf: json['siglaUf']?.toString() ?? 'UF',
      urlFoto: json['urlFoto']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'siglaPartido': siglaPartido,
      'siglaUf': siglaUf,
      'urlFoto': urlFoto,
    };
  }
}