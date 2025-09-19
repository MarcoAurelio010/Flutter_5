// lib/screens/home/home_screen.dart

import 'package:flutter/material.dart';
import '../form/form_screen.dart';
import '../tasks/task_list_screen.dart';

/// HomeScreen é o widget principal que gerencia a navegação.
/// É um StatefulWidget porque precisa manter o estado do índice
/// da página selecionada (_selectedIndex).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    FormScreen(),
    TaskListScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Função que mostra opções quando o FAB é pressionado.
  void _showFabOptions() {
    // Usando um SnackBar para simplicidade, mas poderia ser um ModalBottomSheet.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opção 1, Opção 2...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Exibe a tela correspondente ao índice selecionado.
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      
      // FloatingActionButton (FAB)
      floatingActionButton: FloatingActionButton(
        onPressed: _showFabOptions,
        tooltip: 'Mais Opções',
        child: const Icon(Icons.add),
        elevation: 2.0,
      ),

      // Posiciona o FAB no centro do BottomAppBar.
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Barra de navegação inferior.
      bottomNavigationBar: BottomAppBar(
        // Adiciona uma "cova" para o FAB se encaixar.
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          // Distribui os ícones de navegação igualmente.
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            IconButton(
              icon: Icon(
                Icons.assignment,
                // Muda a cor do ícone se ele estiver selecionado.
                color: _selectedIndex == 0 ? Theme.of(context).primaryColor : Colors.grey,
              ),
              onPressed: () => _onItemTapped(0),
              tooltip: 'Formulário',
            ),
            // Este SizedBox cria um espaço no meio, onde o FAB está "ancorado".
            const SizedBox(width: 40),
            IconButton(
              icon: Icon(
                Icons.check_circle_outline,
                color: _selectedIndex == 1 ? Theme.of(context).primaryColor : Colors.grey,
              ),
              onPressed: () => _onItemTapped(1),
              tooltip: 'Tarefas',
            ),
          ],
        ),
      ),
    );
  }
}