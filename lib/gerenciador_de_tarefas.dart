import 'tarefa.dart';

class GerenciadorDeTarefas {
  List<Tarefa> tarefas = [];
  int _proximoId = 1;

  void criar(String titulo, [String? descricao]) {
    tarefas.add(Tarefa(id: _proximoId++, titulo: titulo, descricao: descricao));
    print('Tarefa criada!');
  }

  void listar() {
    if (tarefas.isEmpty) {
      print('Nenhuma tarefa cadastrada.');
    } else {
      for (var t in tarefas) {
        print(t);
      }
    }
  }

  void editar(int id, String novoTitulo) {
    var t = tarefas.firstWhere(
      (t) => t.id == id,
      orElse: () => Tarefa(id: 0, titulo: ''),
    );
    if (t.id == 0) {
      print('Tarefa não encontrada.');
    } else {
      t.titulo = novoTitulo;
      print('Tarefa atualizada.');
    }
  }

  void excluir(int id) {
    tarefas.removeWhere((t) => t.id == id);
    print('Tarefa removida.');
  }

  void alternarConcluida(int id) {
    var t = tarefas.firstWhere(
      (t) => t.id == id,
      orElse: () => Tarefa(id: 0, titulo: ''),
    );
    if (t.id == 0) {
      print('Tarefa não encontrada.');
    } else {
      t.concluida = !t.concluida;
      print(t.concluida ? 'Marcada como concluída.' : 'Marcada como pendente.');
    }
  }
}
