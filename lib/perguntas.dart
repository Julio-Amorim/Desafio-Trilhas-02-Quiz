// Banco de perguntas do quiz.
// Cada pergunta é um Map com:
//   'pergunta'     -> o texto da pergunta
//   'alternativas' -> lista com as 4 opções (na ordem A, B, C, D)
//   'resposta'     -> a letra da alternativa correta

List<Map<String, dynamic>> perguntas = [
  {
    'pergunta': 'Quantos jogadores de cada equipe ficam em quadra ao mesmo tempo?',
    'alternativas': ['5', '6', '7', '8'],
    'resposta': 'B',
  },
  {
    'pergunta': 'Quantos sets uma equipe precisa vencer numa partida melhor de 5 sets?',
    'alternativas': ['2', '4', '3', '5'],
    'resposta': 'C',
  },
  {
    'pergunta': 'Quantos pontos vale um set normal (com 2 de diferença)?',
    'alternativas': ['15', '25', '21', '30'],
    'resposta': 'B',
  },
  {
    'pergunta':
        'Qual jogador usa uniforme de cor diferente e é especialista em defesa?',
    'alternativas': ['Levantador', 'Oposto', 'Líbero', 'Ponteiro'],
    'resposta': 'C',
  },
  {
    'pergunta':
        'Quantos toques, no máximo, uma equipe pode dar na bola antes de devolvê-la (sem contar o bloqueio)?',
    'alternativas': ['2', '4', '5', '3'],
    'resposta': 'D',
  },
  {
    'pergunta': 'O que é um "ace"?',
    'alternativas': [
      'Bloqueio que toca na rede',
      'Bola que sai da quadra',
      'Passe perfeito do levantador',
      'Saque que gera ponto direto',
    ],
    'resposta': 'D',
  },
  {
    'pergunta': 'Em que ano o vôlei se tornou esporte olímpico?',
    'alternativas': ['1964', '1952', '1980', '1992'],
    'resposta': 'A',
  },
  {
    'pergunta': 'Quem inventou o vôlei, em 1895?',
    'alternativas': [
      'James Naismith',
      'Walter Camp',
      'William G. Morgan',
      'Pierre de Coubertin',
    ],
    'resposta': 'C',
  },
  {
    'pergunta': 'Qual a altura oficial da rede no vôlei masculino?',
    'alternativas': ['2,24 m', '2,43 m', '2,50 m', '2,00 m'],
    'resposta': 'B',
  },
];
