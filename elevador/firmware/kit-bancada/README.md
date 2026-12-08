# Firmware de bancada pronto para gravar

Arquivo **[elevador-kit-bancada.hex](elevador-kit-bancada.hex)** · compilado em 08/12/2026, para a ponte L298N, com a porta acionada por servomotor, os botões de andar da IHM, as três velocidades e o indicador de andar com servomotor.

Baixe o repositório por **Code → Download ZIP** e extraia-o. O HEX estará nesta pasta. No STM32CubeProgrammer, selecione esse arquivo na área de gravação e habilite a verificação. O [roteiro do colega](../../docs/INSTRUCOES_COLEGA.md) cobre as peças, ligações, gravação e teste.

Esta imagem usa STM32F411CEU6, cristal externo de 25 MHz, joystick em PA0 (andar), PA1 (velocidade) e PA2 (botão) e LCD 16×2 com backpack I²C PCF8574 ou PCF8574A, com endereço detectado ao ligar (`lcd=` no USB). A ponte é uma L298N: o PWM sai em ENA (PA8, 5 kHz), mas IN1 e IN2 ficam sempre baixos, o que deixa o motor freado. PB8 fornece o sinal do servo da porta, PB9 o do servo do indicador de andar e PB3, PB4 e PB15 leem os botões T, 1 e 2 da IHM. A montagem usa contatos manuais para representar os três andares.

**SHA-256**

```text
be7b02a8d08a04fb67d80d4a6dad4b1b85455aeaffc199ef00b1ea328ba5b053
```

Para conferir o arquivo no Windows, execute na pasta `elevador`:

```powershell
Get-FileHash firmware/kit-bancada/elevador-kit-bancada.hex -Algorithm SHA256
```

O HEX contém endereços de Flash a partir de `0x08000000`. Tamanho do arquivo, com os finais de linha originais do compilador, 81.683 bytes. Os resultados de testes e compilação desta versão estão no [registro da nova tela do LCD e do ajuste de PWM](../../docs/VALIDACAO_LCD_2026-12-08.md). O indicador de andar está no [registro do indicador](../../docs/VALIDACAO_INDICADOR_2026-12-08.md). A troca para a L298N está no [registro da L298N](../../docs/VALIDACAO_L298N_2026-12-08.md). A versão com a TB6612 está no [registro das velocidades e do ventilador](../../docs/VALIDACAO_VELOCIDADE_VENTILADOR_2026-12-02.md), e a anterior, sem ventilador, está no [registro da IHM](../../docs/VALIDACAO_IHM_2026-11-25.md). A versão anterior, sem porta, está no [registro da publicação](../../docs/VALIDACAO_PUBLICACAO_2026-11-06.md).

Para recompilar, execute `python scripts/build_f411.py --profile kit-bancada --cc <compilador>` na pasta `elevador`. A saída fica em `build/f411/kit-bancada/`. Atualize o HEX distribuído e seu hash sempre que publicar uma nova versão das fontes.
