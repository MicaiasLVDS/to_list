import 'package:tolist/models/alunos_models.dart';
import 'package:tolist/repository/repository.dart';

class AlunoService {
  List<Aluno> listarAluno() {
    return dados.entries.map((e) => Aluno(e.key, e.value)).toList();
  }
}
