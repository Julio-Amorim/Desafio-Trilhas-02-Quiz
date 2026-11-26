import 'package:quiz_volei/perguntas.dart';
import 'package:quiz_volei/quiz_volei.dart';

void main() {
  // Guarda o nome e o placar de cada partida jogada.
  List<Map<String, dynamic>> ranking = [];
  bool jogarDeNovo = true;

  while (jogarDeNovo) {
    mostrarBoasVindas();

    String nome = lerNome();
    print('Boa, $nome! Vamos começar!');

    // Faz uma cópia da lista e embaralha, para cada partida ter uma ordem diferente.
    List<Map<String, dynamic>> perguntasDaPartida = List.from(perguntas);
    perguntasDaPartida.shuffle();

    int acertos = 0;

    for (int i = 0; i < perguntasDaPartida.length; i++) {
      Map<String, dynamic> pergunta = perguntasDaPartida[i];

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
    print('=====================================');
    print('           FIM DE PARTIDA!');
    print('=====================================');
    print('Placar: $acertos de ${perguntas.length} perguntas corretas.');
    print(mensagemFinal(nome, acertos, perguntas.length));

    adicionarNoRanking(ranking, nome, acertos);
    mostrarRanking(ranking, perguntas.length);

    jogarDeNovo = querJogarNovamente();
    print('');
  }

  print('Valeu por jogar! Até o próximo saque! 🏐');
}
