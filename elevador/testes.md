<img src="docs/assets/ifsc-logo.png" alt="IFSC" width="30%">

# 4. Testes e montagem

> Página 4 de 4 · [Sumário](README.md)

## No computador

Execute `make -B test` e `make sanitize` a partir da raiz, no Linux ou WSL. Os 32 grupos do núcleo incluem referência, viagens nos dois sentidos, chegada, timeout, sensores incoerentes, reconhecimento de falha, reversão, o intertravamento da porta, os botões de andar da IHM, as três velocidades e o indicador de andar. O teste adicional do kit verifica as polaridades, a validade do ADC, os bits de direção, o comando PWM, IN1/IN2 sempre baixos no perfil de bancada, os pulsos dos dois servos e os botões de andar. [Casos do núcleo](tests/test_elevator.c) · [Casos do kit](tests/test_kit.c)

## Na bancada

1. **TC01 · Entradas.** Identificar a placa e os pinos. Com VM desligada e motor desconectado, conferir pelo USB o centro do joystick, o botão, cada andar e cada contato NF.
2. **TC02 · Viagem.** Referenciar no térreo e representar à mão uma viagem 0→2→0. Conferir o LCD, o estado no USB e o PWM em PA8 (ENA). PB12 e PB13 devem ficar baixos no perfil de bancada.
3. **TC03 · Falhas.** Abrir a parada durante a viagem, abrir cada limite e simular dois sensores de andar simultâneos. Conferir corte e recuperação separada da referência.
4. **TC04 · Acionamento.** Após fechar e registrar o hardware, começar com motor fixado e desacoplado. Só avançar para a cabine com retenção e corte verificados.
5. **TC05 · Porta.** Medir o pulso em PB8: 1,0 ms com a porta fechada e 2,0 ms com a porta aberta, a cada 20 ms. Conferir que o PWM da cabine só aparece 0,8 s depois do clique.
6. **TC06 · Botões de andar.** Com a cabine parada no térreo, apertar o botão 2 da IHM: `calls=4` no USB, porta fecha e a viagem começa. Apertar um botão durante a viagem deve mostrar `OCUPADO`.
7. **TC07 · Velocidades.** Parado no térreo, mover o joystick para a esquerda: o LCD mostra `V█__` e o USB `speed=0`. Viajar e medir o PWM em PA8: 60%. Repetir com `V██_` (80%) e `V███` (100%). Durante a viagem, mover o joystick para o lado não muda nada.
8. **TC08 · Indicador de andar.** Ao ligar, o ponteiro vai para “?” (pulso de 0,6 ms em PA6). Depois da referência, aponta T (1,2 ms). Numa viagem ao 2º andar, passa por 1 (1,8 ms) ao acionar a chave do 1º andar e para em 2 (2,4 ms). Abrir a parada: volta para “?”. Se o ponteiro girar ao contrário do mostrador, recompilar com `-DKIT_INDICATOR_MIRROR`.
9. **TC09 · Tela do LCD.** Ao ligar: `[?]` e `REF: SEGURE 1s`. Parado: setas ↕ e ↔ na segunda linha, seta → com o andar escolhido e porta aberta (moldura vazia). Viagem: ↑ ou ↓ com o destino, porta fechada e `ENTRE` entre andares. Abrir a parada: `!E1 EMERGENCIA`. Se os símbolos aparecerem trocados, anotar o código do módulo LCD (ROM A00 ou A02). Legenda em [docs/TELA_LCD.md](docs/TELA_LCD.md).
10. **TC10 · Ajuste do PWM.** Parado, segurar o botão 1 s: tela `AJUSTE` e `adj=1` no USB. Joystick para baixo três vezes: `77%` e `lv=60/77/100`. Tentar passar de 100% na alta e de 30% na baixa: o valor para no limite. Clique sai; viajar e medir em PA8 o PWM ajustado. Desligar e ligar: volta a `lv=60/80/100`.

O [guia de montagem](docs/KIT_BANCADA.md) traz cada ligação, o arquivo para gravar e o resultado esperado por ação. Registrar medições, instrumento e evidências no [roteiro de bancada](docs/BANCADA.md).

## Evidências

- [Base de 27/10/2026](docs/VALIDACAO.md) e [reprodução de 04/11/2026](docs/historico/VALIDACAO_MAQ_2026-11-04.md).
- [Validação da versão com o kit](docs/historico/VALIDACAO_KIT.md), incluindo alcance dos testes e pendências físicas.
- [Validação da porta com servomotor, 18/11/2026](docs/historico/VALIDACAO_PORTA_2026-11-18.md).
- [Validação da IHM, 25/11/2026](docs/historico/VALIDACAO_IHM_2026-11-25.md).
- [Validação das velocidades e do ventilador, 02/12/2026](docs/historico/VALIDACAO_VELOCIDADE_VENTILADOR_2026-12-02.md).
- [Troca da ponte para a L298N, 08/12/2026](docs/historico/VALIDACAO_L298N_2026-12-08.md).
- [Indicador de andar com servomotor, 08/12/2026](docs/historico/VALIDACAO_INDICADOR_2026-12-08.md).

[← Retroceder](implementacao.md) · [Sumário](README.md) · [Voltar à capa →](README.md)
