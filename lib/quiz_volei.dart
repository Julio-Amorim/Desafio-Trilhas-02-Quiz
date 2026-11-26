import 'dart:io';

// Letras das alternativas, na mesma ordem da lista 'alternativas'.
List<String> letras = ['A', 'B', 'C', 'D'];

// Mostra o nome do quiz e a mensagem de boas-vindas.
void mostrarBoasVindas() {
  print('=====================================');
  print('   🏐 SAQUE INICIAL: O QUIZ DO VÔLEI 🏐');
  print('=====================================');
  print('Bem-vindo(a) à quadra! São 9 perguntas, 4 alternativas');
  print('cada. Responda com A, B, C ou D. Bola em jogo!');
  print('');
}

// Pergunta o nome do jogador. Se ele não digitar nada, pergunta de novo.
String lerNome() {
  String nome = '';
  while (nome == '') {
    stdout.write('Qual é o seu nome? ');
    nome = (stdin.readLineSync() ?? '').trim();
    if (nome == '') {
      print('Digite pelo menos uma letra! 😉');
    }
  }
  return nome;
}

// Mostra a pergunta e as quatro alternativas.
void mostrarPergunta(int numero, Map<String, dynamic> pergunta) {
  print('');
  print('Pergunta $numero: ${pergunta['pergunta']}');
  List<String> alternativas = pergunta['alternativas'];
  for (int i = 0; i < alternativas.length; i++) {
    print('  ${letras[i]}) ${alternativas[i]}');
  }
}

// Confere se o que o jogador digitou é A, B, C ou D.
bool respostaValida(String resposta) {
  return letras.contains(resposta);
}

// Lê a resposta do jogador. Aceita maiúscula ou minúscula e
// pede de novo se a resposta for inválida ou vazia.
String lerResposta() {
  while (true) {
    stdout.write('Sua resposta: ');
    String resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();
    if (respostaValida(resposta)) {
      return resposta;
    }
    print('Resposta inválida! Digite apenas A, B, C ou D.');
  }
}

// Calcula a porcentagem de acertos (de 0 a 100).
double calcularPorcentagem(int acertos, int total) {
  return acertos / total * 100;
}

// Escolhe a mensagem final de acordo com o desempenho do jogador.
String mensagemFinal(String nome, int acertos, int total) {
  double porcentagem = calcularPorcentagem(acertos, total);

  if (porcentagem == 100) {
    return 'MVP da partida, $nome! Gabaritou, nível seleção! 🏆';
  } else if (porcentagem >= 70) {
    return 'Ótimo jogo, $nome! Você está pronto(a) pra entrar em quadra.';
  } else if (porcentagem >= 40) {
    return 'Jogo equilibrado, $nome! Dá pra melhorar no próximo set.';
  } else {
    return 'Hoje o time perdeu, $nome, mas toda grande equipe começa no banco. Tente de novo!';
  }
}

// Pergunta se o jogador quer jogar de novo. Só aceita S ou N.
bool querJogarNovamente() {
  while (true) {
    stdout.write('Quer jogar novamente? (S/N): ');
    String resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();
    if (resposta == 'S') {
      return true;
    } else if (resposta == 'N') {
      return false;
    }
    print('Digite apenas S para sim ou N para não.');
  }
}

// Coloca o jogador no ranking e deixa a lista do maior para o menor placar.
void adicionarNoRanking(
    List<Map<String, dynamic>> ranking, String nome, int acertos) {
  ranking.add({'nome': nome, 'acertos': acertos});
  ranking.sort((a, b) => b['acertos'].compareTo(a['acertos']));
}

// Mostra o ranking de todos que jogaram enquanto o programa estava aberto.
void mostrarRanking(List<Map<String, dynamic>> ranking, int total) {
  print('');
  print('🏆 RANKING DA QUADRA 🏆');
  for (int i = 0; i < ranking.length; i++) {
    print('${i + 1}º lugar: ${ranking[i]['nome']} - '
        '${ranking[i]['acertos']} de $total');
  }
  print('');
}

// Devolve o texto completo da alternativa correta, ex: "B) 6".
String alternativaCorreta(Map<String, dynamic> pergunta) {
  String letra = pergunta['resposta'];
  List<String> alternativas = pergunta['alternativas'];
  int posicao = letras.indexOf(letra);
  return '$letra) ${alternativas[posicao]}';
}
