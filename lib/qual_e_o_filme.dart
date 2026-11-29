import 'dart:io';
import 'perguntas.dart';

String pedirNomeJogador() {
  while (true) {
    stdout.write('Digite seu nome: ');
    String? nome = stdin.readLineSync();
    if (nome != null && nome.trim().isNotEmpty) {
      return nome.trim();
    }
    print('Nome inválido! Digite pelo menos uma letra.\n');
  }
}

String lerResposta() {
  const validas = ['A', 'B', 'C', 'D'];

  while (true) {
    stdout.write('Escolha (A, B, C ou D): ');
    String? entrada = stdin.readLineSync();

    if (entrada != null && entrada.trim().isNotEmpty) {
      String letra = entrada.trim().toUpperCase();
      if (validas.contains(letra)) {
        return letra;
      }
    }
    print('Resposta inválida! Digite A, B, C ou D.\n');
  }
}

void mostrarDesempenho(String nome, int acertos, int total) {
  print('\n====================================');
  print('Fim do jogo Qual é o Filme?, $nome!');
  print('Pontuação final: $acertos de $total perguntas corretas.');

  if (acertos == total) {
    print('Desempenho: Incrível! Você acertou tudo!');
  } else if (acertos >= 3) {
    print('Desempenho: Muito bom! Você manda bem nos filmes!');
  } else if (acertos >= 1) {
    print('Desempenho: Bom começo! Dá para melhorar na próxima!');
  } else {
    print('Desempenho: Não desanime! Tente jogar novamente!');
  }
  print('====================================\n');
}

void executarQuiz() {
  print('====================================');
  print('          QUAL É O FILME?           ');
  print('====================================');
  print('Bem-vindo(a) ao quiz Qual é o Filme?!\n');

  String nome = pedirNomeJogador();
  print('\nOlá, $nome! Vamos começar!\n');

  bool jogarDeNovo = true;

  while (jogarDeNovo) {
    var rodadas = List.from(bancoDePerguntas);
    rodadas.shuffle();

    int acertos = 0;

    for (int i = 0; i < rodadas.length; i++) {
      var item = rodadas[i] as Map<String, dynamic>;
      print('------------------------------------');
      print('Pergunta ${i + 1} de ${rodadas.length}:');
      print(item['pergunta']);

      var opcoes = item['alternativas'] as List<String>;
      for (var opcao in opcoes) {
        print('  $opcao');
      }

      String resposta = lerResposta();
      String correta = item['correta'] as String;

      if (resposta == correta) {
        print('Acertou, $nome! Muito bem!\n');
        acertos++;
      } else {
        print('Errou, $nome! A alternativa correta era $correta.\n');
      }
    }

    mostrarDesempenho(nome, acertos, rodadas.length);

    stdout.write('Deseja jogar novamente? (S/N): ');
    String? repetir = stdin.readLineSync();
    if (repetir == null || repetir.trim().toUpperCase() != 'S') {
      jogarDeNovo = false;
      print('\nAté a próxima, $nome!');
    } else {
      print('\nNova rodada começando!\n');
    }
  }
}