class Tarefa {
  int id;
  String titulo;
  String? descricao;
  bool concluida;

  Tarefa({
    required this.id,
    required this.titulo,
    this.descricao,
    this.concluida = false,
  });

  @override
  String toString() {
    String status = concluida ? 'Concluída' : 'Pendente';
    return '[$id] $titulo - $status${descricao != null ? ' (${descricao!})' : ''}';
  }
}
