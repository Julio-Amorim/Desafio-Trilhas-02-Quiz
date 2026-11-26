# 🏐 Saque Inicial: O Quiz do Vôlei

**Integrantes:** Júlio César Amorim da Rocha e Victor Hugo Moraes Santos
**Trilha:** Desenvolvimento Mobile

## Sobre o quiz

Jogo de perguntas e respostas no terminal, feito em Dart, sobre
regras, história e curiosidades do vôlei. O jogador informa o nome,
responde a 9 perguntas de múltipla escolha (A, B, C, D) e recebe a
pontuação final com uma mensagem de acordo com o desempenho.

**Exemplo de pergunta:**

```
Quantos sets uma equipe precisa vencer numa partida melhor de 5 sets?
  A) 2
  B) 4
  C) 3
  D) 5
```

## Como executar

Precisa ter o [Dart SDK](https://dart.dev/get-dart) instalado. Dentro da pasta do projeto:

```bash
dart pub get
dart run
```

Para rodar os testes:

```bash
dart test
```

## Como funciona

- O jogo pergunta o nome do jogador e usa o nome nas mensagens.
- As perguntas ficam guardadas em uma **lista** (`lib/perguntas.dart`), e um laço `for` mostra uma de cada vez.
- A resposta é lida com `stdin.readLineSync()` e aceita letra maiúscula ou minúscula (`A` ou `a`).
- Se o jogador digitar algo diferente de A, B, C ou D, ou só apertar Enter, o jogo pede a resposta de novo.
- Quando o jogador erra, o jogo mostra a alternativa correta.
- No final aparece o placar (ex: **7 de 9 perguntas corretas**) e uma mensagem que muda com o desempenho:

| Acertos | Mensagem |
|---|---|
| 100% | MVP da partida! Gabaritou, nível seleção! 🏆 |
| 70% a 99% | Ótimo jogo! Você está pronto(a) pra entrar em quadra. |
| 40% a 69% | Jogo equilibrado! Dá pra melhorar no próximo set. |
| Abaixo de 40% | Hoje o time perdeu, mas toda grande equipe começa no banco. |

### Extras

- **Perguntas embaralhadas:** a cada partida a ordem muda (`shuffle()`).
- **Jogar novamente:** no final o jogo pergunta se quer jogar de novo (S/N).
- **Ranking:** mostra os placares de todos que jogaram enquanto o programa estava aberto, do maior para o menor.

## Organização dos arquivos

```
bin/quiz_volei.dart     -> programa principal (o laço do jogo)
lib/perguntas.dart      -> lista com as perguntas, alternativas e respostas
lib/quiz_volei.dart     -> funções (ler nome, ler resposta, mensagem final, ranking...)
test/quiz_volei_test.dart -> testes das funções
```

## Uso de IA

Usamos IA (Claude) como apoio no desenvolvimento:

- **Como ajudou:** Auxiliou na definição da lógica do fluxo da aplicação e apoiou na escrita da validação das respostas e dos testes.
- **O que adaptamos:** Algumas perguntas e respostas sugeridas.
- **Como verificamos:** rodamos o quiz várias vezes testando respostas certas, erradas, minúsculas, letras inválidas e Enter vazio, conferimos se o placar batia com os acertos e rodamos `dart test`.
