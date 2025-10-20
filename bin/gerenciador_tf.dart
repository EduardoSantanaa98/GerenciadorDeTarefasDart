import 'dart:io';
import '../lib/gerenciador_de_tarefas.dart';

void main() {
  final gm = GerenciadorDeTarefas();

  while (true) {
    print('\n=== GERENCIADOR DE TAREFAS ===');
    print('1 - Criar tarefa');
    print('2 - Listar tarefas');
    print('3 - Editar tarefa');
    print('4 - Excluir tarefa');
    print('5 - Marcar/desmarcar concluída');
    print('0 - Sair');
    stdout.write('Escolha: ');

    var opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        stdout.write('Título: ');
        var titulo = stdin.readLineSync() ?? '';
        gm.criar(titulo);
        break;
      case '2':
        gm.listar();
        break;
      case '3':
        stdout.write('ID: ');
        var id = int.parse(stdin.readLineSync()!);
        stdout.write('Novo título: ');
        var novoTitulo = stdin.readLineSync() ?? '';
        gm.editar(id, novoTitulo);
        break;
      case '4':
        stdout.write('ID: ');
        var id = int.parse(stdin.readLineSync()!);
        gm.excluir(id);
        break;
      case '5':
        stdout.write('ID: ');
        var id = int.parse(stdin.readLineSync()!);
        gm.alternarConcluida(id);
        break;
      case '0':
        print('Saindo...');
        exit(0);
      default:
        print('Opção inválida.');
    }
  }
}
