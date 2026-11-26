import 'package:quiz_volei/perguntas.dart';
import 'package:quiz_volei/quiz_volei.dart';
import 'package:test/test.dart';

void main() {
  test('todas as perguntas têm 4 alternativas e uma resposta válida', () {
    expect(perguntas.length, greaterThanOrEqualTo(5));
    for (Map<String, dynamic> pergunta in perguntas) {
      List<String> alternativas = pergunta['alternativas'];
      expect(alternativas.length, 4);
      expect(respostaValida(pergunta['resposta']), true);
    }
  });

  test('só aceita A, B, C ou D', () {
    expect(respostaValida('A'), true);
    expect(respostaValida('D'), true);
    expect(respostaValida('E'), false);
    expect(respostaValida(''), false);
  });

  test('mostra a alternativa correta completa', () {
    expect(alternativaCorreta(perguntas[0]), 'B) 6');
  });

  test('mensagem final muda conforme o desempenho', () {
    expect(mensagemFinal('Ana', 9, 9), contains('MVP'));
    expect(mensagemFinal('Ana', 7, 9), contains('Ótimo jogo'));
    expect(mensagemFinal('Ana', 4, 9), contains('equilibrado'));
    expect(mensagemFinal('Ana', 3, 9), contains('perdeu'));
  });

  test('ranking fica do maior para o menor placar', () {
    List<Map<String, dynamic>> ranking = [];
    adicionarNoRanking(ranking, 'Ana', 3);
    adicionarNoRanking(ranking, 'Beto', 8);
    adicionarNoRanking(ranking, 'Caio', 5);
    expect(ranking[0]['nome'], 'Beto');
    expect(ranking[2]['nome'], 'Ana');
  });
}
