<img src="docs/assets/ifsc-logo.png" alt="IFSC" width="30%">

# 3. Implementação em C e FreeRTOS

> Página 3 de 4 · [Sumário](README.md)

## Onde está cada parte

- **Entrada e regras de viagem.** O controlador compõe a leitura filtrada com a máquina de estados. A mudança de estado cancela uma pressão iniciada antes da falha ou da chegada. [Controlador](src/controller.c) · [Entradas](src/inputs.c) · [Estados](src/elevator.c)
- **Comando do motor.** A rampa trabalha em milésimos do comando. Antes de inverter, o comando cai a zero e aguarda o intervalo configurado. Parada por falha zera a saída imediatamente. [Motor](src/motor.c) · [Parâmetros](include/elevator_config.h)
- **Botões de andar da IHM.** Cada botão passa pelo mesmo filtro dos sensores e gera um evento por pressão. Em PARADO, o botão vale como seleção e confirmação daquele andar; nos demais estados é recusado. Um aperto não sobrevive à troca de estado. [Entradas](src/inputs.c) · [Estados](src/elevator.c)
- **Porta.** A máquina de estados guarda o comando da porta e o instante em que mudou. O servo não tem realimentação, então a porta só é considerada fechada depois de 0,8 s do comando. O estado FECHANDO espera esse tempo antes de liberar a viagem. [Estados](src/elevator.c) · [Parâmetros](include/elevator_config.h)
- **Velocidade.** O eixo X do joystick passa pelo mesmo filtro do eixo Y e gera um evento por deflexão. Em PARADO, direita e esquerda sobem e descem o nível entre baixa, média e alta. A viagem usa o comando do nível escolhido; a referência usa sempre o comando mais baixo. [Entradas](src/inputs.c) · [Estados](src/elevator.c) · [Parâmetros](include/elevator_config.h)
- **Ventilador.** O sinal do ventilador (PB9 em PWMB) é calculado junto com os de direção, a partir do mesmo comando do motor da cabine: sobe quando a ponte vai acionar e desce em qualquer parada ou falha. Como os dois canais compartilham STBY, o ventilador nunca gira sem a cabine em viagem. [Sinais do kit](ports/stm32f411/kit/kit_signals.c)
- **STM32 e kit.** O port amostra ADC1 (um eixo do joystick por ciclo, alternando PA0 e PA1) e GPIO, captura abertura dos contatos de segurança por interrupção, atualiza TIM1 para o motor da cabine e TIM10 para o servo da porta (50 Hz em PB8). A tarefa de controle alimenta o watchdog. A tarefa de display envia duas linhas pelo I²C1 e tenta reinicializar o LCD após falha de comunicação. [Port do kit](ports/stm32f411/kit/board_kit.c) · [LCD](ports/stm32f411/kit/lcd_1602.c)
- **Diagnóstico USB.** O registro traz estado, falha, último andar, destino, PWM, porta, velocidade e entradas, incluindo os dois eixos do joystick. Eventos perdidos são contados quando USB ou fila estão ocupadas. [Tarefas](ports/stm32f411/elevator_rtos.c)

## Escolher a imagem

Na raiz do projeto, com Python 3 e o compilador ARM disponível:

```sh
python3 scripts/build_f411.py
python3 scripts/build_f411.py --profile kit-bancada
```

A primeira imagem preserva o port inativo da etapa 1. A segunda configura os periféricos do kit e mantém STBY baixo. Os artefatos têm nomes e diretórios diferentes. O perfil de operação requer um registro explícito do hardware e parâmetros de comando dimensionados. [Dependências, saídas e perfis](docs/INTEGRACAO.md)

[← Retroceder](projeto.md) · [Sumário](README.md) · [Avançar →](testes.md)
