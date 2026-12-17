# Firmware de bancada pronto para gravar

Arquivo **[elevador-kit-bancada.hex](elevador-kit-bancada.hex)** · compilado em 10/12/2026, para a ponte L298N, com a porta acionada por servomotor, os botões de andar da IHM, as três velocidades e o indicador de andar com servomotor.

Baixe o repositório por **Code → Download ZIP** e extraia-o. O HEX estará nesta pasta. No STM32CubeProgrammer, selecione esse arquivo na área de gravação e habilite a verificação. O [roteiro do colega](../../docs/INSTRUCOES_COLEGA.md) cobre as peças, ligações, gravação e teste.

Esta imagem usa STM32F411CEU6, cristal externo de 25 MHz, joystick em PA0 (andar), PA1 (velocidade) e PA2 (botão) e LCD 16×2 com backpack I²C PCF8574AT em 0x3F (`lcd=0x3f` no USB). A ponte é uma L298N: o PWM sai em ENA (PA8, 1 kHz), mas IN1 e IN2 ficam sempre baixos, o que deixa o motor freado. **Esta imagem nunca move o motor**: ela serve para conferir sinais, LCD e entradas. Para mover a cabine é preciso o perfil `kit-operacao`, compilado com o registro de hardware preenchido pela equipe ([INTEGRACAO](../../docs/INTEGRACAO.md)). PB8 fornece o sinal do servo da porta, PA6 o do servo do indicador de andar e PB3, PB4 e PB15 leem os botões T, 1 e 2 da IHM. A montagem usa contatos manuais para representar os três andares.

**SHA-256**

```text
7f949b07902d38b2f1fe09dcdc4ec0b730b8f09772d16e11cbfa11ee191742f4
```

Para conferir o arquivo no Windows, execute na pasta `elevador`:

```powershell
Get-FileHash firmware/kit-bancada/elevador-kit-bancada.hex -Algorithm SHA256
```

O HEX contém endereços de Flash a partir de `0x08000000`. Tamanho do arquivo, com os finais de linha originais do compilador, 81.503 bytes. As correções do LCD e da L298N estão no [registro do LCD e do motor](../../docs/historico/VALIDACAO_LCD_MOTOR_2026-12-08.md). A tela nova e o ajuste de PWM estão no [registro da tela](../../docs/historico/VALIDACAO_LCD_2026-12-08.md). O indicador de andar está no [registro do indicador](../../docs/historico/VALIDACAO_INDICADOR_2026-12-08.md). A troca para a L298N está no [registro da L298N](../../docs/historico/VALIDACAO_L298N_2026-12-08.md). A versão com a TB6612 está no [registro das velocidades e do ventilador](../../docs/historico/VALIDACAO_VELOCIDADE_VENTILADOR_2026-12-02.md), e a anterior, sem ventilador, está no [registro da IHM](../../docs/historico/VALIDACAO_IHM_2026-11-25.md). A versão anterior, sem porta, está no [registro da publicação](../../docs/historico/VALIDACAO_PUBLICACAO_2026-11-06.md).

Para compilar e gravar em outro computador, inclusive o firmware de operação que move o motor, siga [COMPILAR_E_GRAVAR](../COMPILAR_E_GRAVAR.md). Para recompilar, execute `python scripts/build_f411.py --profile kit-bancada --cc <compilador>` na pasta `elevador`. A saída fica em `build/f411/kit-bancada/`. Atualize o HEX distribuído e seu hash sempre que publicar uma nova versão das fontes.

Indicador da tampa compacta (10/12/2026): pulsos de 600/1200/1800/2400 µs para ?, T, 1 e 2, abertura nominal de 162°. Conferir com o SG90 real antes de fixar o ponteiro. A tampa compacta mantém LCD, joystick, indicador, três PB-02 e AV19R; os contatos NA dos PB-02 vão a PB3/PB4/PB15 e o NF do AV19R a PB10, todos com comum em GND. O joystick seleciona/confirma, referencia e reseta, mas não para a viagem.
