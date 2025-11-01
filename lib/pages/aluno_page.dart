import 'package:flutter/material.dart';
import 'package:tolist/models/alunos_models.dart';
import 'package:tolist/services/aluno_service.dart';

class AlunoPage extends StatelessWidget {
  const AlunoPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final service = AlunoService();
    List<Aluno> alunos = service.listarAluno();
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Alunos'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      
      body: ListView.builder(
      itemCount: alunos.length,
      itemBuilder: (context, index) {
      final aluno = alunos[index];
          return ListTile(
            title: Text(aluno.nome),
            subtitle: Text(aluno.nota.toString()),
          );
          
        },
      ),
    );
  }
}
