
class Hospedagem {
  final String id;
  final String titulo;
  final String local;
  final double precoPorNoite;
  final String urlImagem;
  final String descricao;
  final List<String> facilidades;

  Hospedagem({
    required this.id,
    required this.titulo,
    required this.local,
    required this.precoPorNoite,
    required this.urlImagem,
    required this.descricao,
    required this.facilidades,
  });
}
