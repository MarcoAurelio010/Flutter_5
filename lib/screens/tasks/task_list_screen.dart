// lib/screens/tasks/task_list_screen.dart

import 'package:flutter/material.dart';
import '../../models/task_model.dart'; // Importando o modelo de dados.

/// A tela da lista de tarefas.
/// É um StatefulWidget para que possamos alterar o estado de 'concluído' das tarefas.
class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  // Lista de tarefas. Em um app real, isso viria de um banco de dados ou API.
  final List<Task> _tasks = [
    Task(title: 'Estudar Flutter'),
    Task(title: 'Fazer o exercício 1', isDone: true),
    Task(title: 'Implementar a navegação (Exercício 2)', isDone: true),
    Task(title: 'Criar a lista de tarefas (Exercício 3)'),
    Task(title: 'Enviar para o GitHub'),
  ];

  // Função para exibir o AlertDialog quando o FAB for pressionado.
  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Informação'),
          content: const Text('Você está no App de Notas de Tarefas.'),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                // Fecha o diálogo.
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tarefas'),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Checkbox(
                value: task.isDone,
                onChanged: (bool? value) {
                  setState(() {
                    task.isDone = value!;
                  });
                },
              ),
              title: Text(
                task.title,
                style: TextStyle(
                  // Adiciona um efeito de "riscado" se a tarefa estiver concluída.
                  decoration: task.isDone
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: task.isDone ? Colors.grey : Colors.black,
                ),
              ),
              trailing: const Icon(Icons.drag_handle),
            ),
          );
        },
      ),
      // Este FAB é específico para a tela de tarefas.
      floatingActionButton: FloatingActionButton(
        onPressed: _showInfoDialog,
        tooltip: 'Adicionar Tarefa',
        backgroundColor: Colors.purple,
        child: const Icon(Icons.add),
      ),
    );
  }
}