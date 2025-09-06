import 'dart:io';

import 'package:my_app/exception/nome_invalido_exception.dart';
import 'package:my_app/models/aluno.dart';
import 'package:my_app/models/Console_utils.dart';
void execute(){
  

  print('**Sistema de Notas**');
  String nome = ConsoleUtils.lerStringComTexto('Digite o nome do aluno: ');
  
  try {
    if(nome.trim() == ""){
    throw NomeInvalidoException();
    }
  }on NomeInvalidoException {
    nome = "Nome Padrão";
    print(NomeInvalidoException);
    exit(0);
  } catch (e) {
    print(e);
    exit(0);
  }
    
  
  var aluno = Aluno(nome);

  double? nota;
  
  do{
    nota = ConsoleUtils.lerDoubleComTexto("Digite a nota ou S para sair ");
    if(nota != null){
      aluno.adicionarNota(nota);
    }
  }while (nota != null);
  print("As notas do $nome foram: ${aluno.getNotas()} e a média é: ${aluno.retornaMedia()}");
  if(aluno.aprovado(7)){
    print("O Aluno ${aluno.getNome()} foi aprovado");
  }else{
    print("O Aluno ${aluno.getNome()} foi reprovado");
  }

}
