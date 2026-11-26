import 'package:quiz_volei/perguntas.dart';
import 'package:quiz_volei/quiz_volei.dart';

void main() {
  mostrarBoasVindas();

  String nome = lerNome();
  print('Boa, $nome! Vamos começar!');

  int acertos = 0;

  for (int i = 0; i < perguntas.length; i++) {
    Map<String, dynamic> pergunta = perguntas[i];

    mostrarPergunta(i + 1, pergunta);
    String resposta = lerResposta();

    if (resposta == pergunta['resposta']) {
      print('✅ Ponto! Você acertou, $nome!');
      acertos++;
    } else {
      print('❌ Bola fora! A resposta certa era ${alternativaCorreta(pergunta)}');
    }
  }

  print('');
  print('Você acertou $acertos de ${perguntas.length} perguntas.');
}
