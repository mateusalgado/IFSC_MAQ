# Tela do LCD 16×2 · legenda

A tela usa símbolos e siglas curtas para ser lida de longe. A linha de cima tem sempre o mesmo formato. A linha de baixo mostra o estado, uma dica de operação ou o código da falha.

## Linha de cima

```
[T] ↑2   P▮ V██_
 │   ││   │   └── velocidade: █__ baixa, ██_ média, ███ alta
 │   ││   └────── porta: ▯ aberta (moldura vazia), ▮ fechada (duas folhas)
 │   │└───────── andar de destino, ou o andar escolhido quando parado
 │   └────────── ↑ subindo, ↓ descendo, → escolhendo (parado)
 └────────────── andar confirmado: T, 1, 2 ou ? sem referência
```

Exemplos:

| Tela | Significado |
|---|---|
| `[T] →2   P▯ V██_` | Parado no térreo, porta aberta, andar 2 escolhido, velocidade média |
| `[T] ↑2   P▮ V██_` | Porta fechada, subindo do térreo para o 2 |
| `[1] ↑2   P▮ V███` | Passou pelo 1º andar a caminho do 2, velocidade alta |
| `[?] ↓T   P▮ V██_` | Fazendo a referência, descendo até o térreo |

## Linha de baixo

| Texto | Quando aparece |
|---|---|
| `REF: SEGURE 1s` | Ao ligar ou depois de reconhecer uma falha. Segurar o botão do joystick por 1 s inicia a referência |
| `REF    PWM  50%` | Referência em andamento |
| `PRONTO ↕AND ↔VEL` | Parado e pronto. Joystick para cima/baixo escolhe o andar, para os lados escolhe a velocidade, clique confirma. Segurar 1 s abre o ajuste do PWM |
| `FECHANDO PORTA` | 0,8 s entre o clique e a partida |
| `ANDAR  PWM  80%` | Viajando, com a cabine sobre um sensor de andar |
| `ENTRE  PWM  80%` | Viajando entre dois andares |
| `CHEGOU` | Confirmação de chegada, 0,3 s |
| `OCUPADO` | Um botão foi apertado durante a referência ou a viagem; o pedido foi descartado. Some em 1,5 s |
| `JA ESTA AQUI` | Pedido para o andar onde a cabine já está |
| `SEM REF:SEGURE1s` | Comando antes da referência |

Mexer o joystick durante a viagem não mostra `OCUPADO`: só os botões contam como pedido.

## Ajuste do PWM pelo painel

Com a cabine parada e a tela em `PRONTO`, segurar o botão do joystick por 1 s e soltar abre o ajuste:

```
AJUSTE V██_  80%
↕PWM ↔NIV CLQ=OK
```

| Comando | Efeito |
|---|---|
| Joystick para cima / baixo | Sobe / desce 1% o PWM do nível mostrado |
| Joystick para os lados | Troca o nível: baixa (█__), média (██_), alta (███) |
| Clique curto ou nova pressão longa | Sai do ajuste, sem mover a cabine |
| Botão T, 1 ou 2 da IHM | Sai do ajuste e atende o chamado |

Limites: mínimo 15%, máximo 100% e sempre baixa ≤ média ≤ alta. O nível que estiver na tela ao sair passa a ser a velocidade da próxima viagem. Os valores valem até desligar a placa; ao ligar voltam aos valores do firmware: 15, 20 e 30% no de operação (60, 80 e 100% no de bancada). Qualquer falha encerra o ajuste. A referência (20% no de operação) não muda pelo painel. O USB mostra os três valores em `lv=15/20/30` e `adj=1` enquanto o ajuste está aberto.

## Falhas

Em falha a linha de cima mostra `!E` e o número, seguido do nome curto. A de baixo mostra `SEGURE 1s=RESET`: corrigir a causa, segurar o botão do joystick por 1 s e soltar.

| Código | Tela | Causa |
|---|---|---|
| E1 | `!E1 EMERGENCIA` | Botão de parada aberto |
| E2 | `!E2 FIM DE CURSO` | Fim de curso inferior ou superior acionado |
| E3 | `!E3 SENSOR` | Dois sensores de andar ao mesmo tempo, andar fora de ordem ou cabine que não saiu do sensor em 2 s |
| E4 | `!E4 TEMPO REF` | A referência passou de 15 s sem chegar ao térreo |
| E5 | `!E5 TEMPO VIAGEM` | A viagem passou de 20 s |
| E6 | `!E6 POSICAO` | Sensor do andar perdido com a cabine parada |
| E7 | `!E7 ENTRADA` | Leitura inválida do ADC ou das entradas |
| E8 | `!E8 PRAZO CTRL` | O ciclo de controle atrasou mais que o permitido |
| E9 | `!E9 PORTA` | Porta comandada aberta com o motor em movimento |

O nome completo da falha continua no registro USB (`fault=`).

## Caracteres especiais

As setas ↑ ↓ ↕ ↔ e os dois símbolos de porta são desenhados na CGRAM do LCD (códigos 1 a 6) quando o display é iniciado. A seta → (0x7E) e o bloco cheio █ (0xFF) já existem na ROM do HD44780. Os desenhos ficam em `display_glyphs`, em [src/display.c](../src/display.c).
