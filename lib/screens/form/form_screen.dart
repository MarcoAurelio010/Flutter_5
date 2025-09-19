// lib/screens/form/form_screen.dart

import 'package:flutter/material.dart';

/// A tela do formulário.
/// É um StatefulWidget para poder gerenciar os controllers dos campos de texto.
class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  // Chave global para identificar e validar o formulário.
  final _formKey = GlobalKey<FormState>();

  // Controllers para capturar o texto dos campos.
  // É fundamental usar controllers para acessar os valores dos TextFields.
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  final _countryController = TextEditingController();

  // É uma boa prática liberar os recursos dos controllers quando o widget
  // é removido da árvore de widgets para evitar vazamentos de memória.
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _submitForm() {
    // Monta a mensagem com os dados inseridos.
    final String data = 
        'Nome: ${_nameController.text}\n'
        'Email: ${_emailController.text}\n'
        'Idade: ${_ageController.text}\n'
        'País: ${_countryController.text}';

    // Mostra um SnackBar com os dados.
    // Usamos `ScaffoldMessenger.of(context)` para exibir o SnackBar
    // na "casca" principal do Scaffold da HomeScreen.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(data),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Usamos um Scaffold aqui para ter uma AppBar específica para esta tela.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercício de Formulário'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        // Padding para dar um respiro nas bordas.
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            // Alinha os filhos à esquerda.
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Campo de Nome
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16), // Espaçamento vertical

              // Campo de Email
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // Linha (Row) para Idade e País
              Row(
                children: <Widget>[
                  // O widget Expanded faz com que seu filho (TextFormField)
                  // ocupe todo o espaço disponível na Row.
                  Expanded(
                    child: TextFormField(
                      controller: _ageController,
                      decoration: const InputDecoration(
                        labelText: 'Age',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16), // Espaçamento horizontal
                  Expanded(
                    child: TextFormField(
                      controller: _countryController,
                      decoration: const InputDecoration(
                        labelText: 'Country',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Botão de Submit
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('SUBMIT'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}