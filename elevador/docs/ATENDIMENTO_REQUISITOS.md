# Atendimento aos requisitos do enunciado

Projeto de acionamento eletrônico de motores CC e motores especiais, MAQ. Data final: 16/12/2026, 20h30. Situação em 08/12/2026, conferida contra o firmware e o modelo 3D deste repositório.

| Requisito do enunciado | Como o elevador atende | Onde está |
|---|---|---|
| **≥ 3 motores, ≥ 2 tipos** | Três motores de dois tipos: motor CC de ímã permanente com redução (TT 1:48) na cabine e dois micro servomotores SG90, um na porta e outro no indicador de andar da IHM. | [Hardware](HARDWARE.md) |
| **Partida e parada (todos)** | Motor da cabine: parte ao confirmar o destino, para no sensor do andar. Servo: abre ao chegar, fecha antes de partir. Indicador: o ponteiro parte para cada novo andar confirmado e para nele. | [Estados](../src/elevator.c) · [Sinais do kit](../ports/stm32f411/kit/kit_signals.c) |
| **Reversão** | Motor da cabine sobe e desce pela ponte L298N, com rampa até zero e espera de 300 ms antes de inverter. | [Motor](../src/motor.c) |
| **Velocidade contínua ou ≥ 3 níveis** | Três velocidades da cabine (baixa, média e alta), escolhidas pelo eixo X do joystick e mostradas no LCD. O PWM de cada nível pode ser ajustado pelo painel, de 1 em 1%, entre 10% e 100%. Rampa de aceleração contínua. | [Validação](historico/VALIDACAO_VELOCIDADE_VENTILADOR_2026-12-02.md) |
| **≥ 4 posicionamentos** | Nove: três posições lineares da cabine (térreo, 1º e 2º andar), dois ângulos da porta (fechada a 1,0 ms e aberta a 2,0 ms, 90°) e quatro ângulos do ponteiro do indicador (“?”, T, 1 e 2, a cada 54° nominais). | [Arquitetura](ARQUITETURA.md) |
| **≥ 1 temporização e/ou ≥ 2 opções** | Temporizações: 0,8 s de fechamento da porta antes da partida, 0,3 s de confirmação na chegada, 1 s de pressão longa e tempos-limite de viagem e referência. Opções: chamada pelo joystick ou pelos botões T/1/2; três velocidades. | [Parâmetros](../include/elevator_config.h) |
| **Sensor de função e de posição inicial/reset** | Três microchaves de andar e dois fins de curso. A referência inicial busca o sensor do térreo; a pressão longa reconhece a falha e solicita nova referência. | [Análise](../analise.md) |
| **Acionamento/parada, emergência e reset** | Botões de andar e joystick iniciam a viagem; botão de emergência com trava corta o comando; pressão longa faz o reset. | [IHM](../impressao3d/README.md) |
| **≥ 3 informações sinalizadas** | LCD com símbolos: último andar, seta com destino ou seleção, porta, barras de velocidade, estado, PWM e código de falha E1–E9. Indicador de andar com ponteiro. LED de falha e LED da placa em PARADO. | [Display](../src/display.c), [legenda do LCD](TELA_LCD.md) |
| **Microcontrolador, drivers, protoboard** | STM32F411 com FreeRTOS, ponte L298N (canal A, motor da cabine), protoboards de 400 e 170 pontos. | [Kit de bancada](KIT_BANCADA.md) |
| **Prototipagem mecânica** | Estrutura toda impressa em 3D: base com IHM, coluna com trilhos, cabine com porta, grampos das chaves. | [Peças e manual](../impressao3d/MANUAL_MONTAGEM.md) |

## O que ainda depende da montagem

- **Funcionamento real.** Os requisitos estão implementados e testados no computador, mas o motor da cabine ainda não girou. O perfil de operação depende do registro de hardware (fonte, retenção e corte independente), descrito na [integração](INTEGRACAO.md).
- **Aprovação do conceito.** O enunciado pede que o professor aprove a ideia antes da execução. Apresentar este quadro junto com a proposta.
- **Apresentação antecipada.** Apresentar antes de 16/12 dá direito a uma reapresentação.
