# Correção do LCD e do acionamento da L298N · 08/12/2026

## Sintomas na bancada

- O LCD (backpack **PCF8574AT, A0–A2 abertos, 0x3F**) acendia com a linha de cima toda em blocos: o HD44780 não estava sendo iniciado.
- O motor não subia com a ponte **L298N**.

## Causas e correções

- **I²C travado depois do primeiro endereço.** A busca começa em 0x27. O PCF8574AT não responde ali, o STM32 marca o erro de NACK (AF) e esse bit não era apagado. Todas as tentativas seguintes, inclusive 0x3F, falhavam na hora. Agora os bits de erro do I²C são limpos antes de cada transmissão.
- **Iniciação do LCD.** Segue a sequência do exemplo LiquidCrystal_I2C: três vezes 0x3, 0x2 (modo 4 bits), 0x28, 0x0C, limpar a tela (0x01, com 3 ms de espera) e 0x06.
- **HEX de bancada não move o motor.** Por projeto, `kit-bancada` mantém IN1 e IN2 baixos. Para mover a cabine é preciso o perfil `kit-operacao`.
- **PWM baixo demais para a L298N.** A L298N é bipolar e perde cerca de 2–3 V. Com 7 V na VM e 15–30% de comando, o motor TT recebia perto de 1 V e não vencia o peso da cabine. Os valores padrão passam a: referência 50%, baixa 60%, média 80%, alta 100%. O ajuste pelo painel vai de 30% a 100% (de 15% a 100% desde 09/12, ver abaixo).
- **Frequência.** O PWM caiu de 5 kHz para 1 kHz (TIM1 com prescaler 5), próximo dos exemplos de `analogWrite` usados com a L298N.
- **Rampa.** Passou de 20%/s para 100%/s. Com 20%/s a cabine levava mais de 2 s para sair do sensor do andar e caía na falha E3.
- **Perfil verificado.** O registro de hardware exige `perfil_verificado` = `F411CEU6-25MHz-L298N-1kHz`.
- **09/12/2026 · endereço fixo.** A pedido da equipe, o endereço do LCD ficou fixo em 0x3F (`LCD_ADDR`), sem busca. Outro módulo: compilar com `-DLCD_ADDR=0x27u`.

- **09/12/2026 · primeiro teste com o motor.** Com 60–100% a cabine subiu rápido demais e passou pelo sensor do 1º andar sem acioná-lo. O registro de operação passou a referência 20%, baixa 15%, média 20% e alta 30%, e o ajuste pelo painel desce até 15% (`EL_PWM_ADJ_MIN` = 150). Teto continua 100%.

- **09/12/2026 · indicador em PA6 e ajuste a partir de 10%.** O sinal do servo do indicador saiu de PB9 e foi para PA6 (TIM3_CH1, AF2, 50 Hz, PWM por hardware), do mesmo lado da placa que PB2. PB9 ficou livre. O ajuste pelo painel desce até 10% (`EL_PWM_ADJ_MIN` = 100).

## Resultados

| Verificação | Resultado |
|---|---|
| `make test` e `make sanitize` (GCC, WSL Ubuntu) | 33 grupos do núcleo e o teste do kit passam |
| Teste do kit | Comparação do PWM chega a 19200 contagens em 100% (ENA alto o período inteiro) |
| Build ARM `kit-bancada` | Compila; HEX de 81.548 bytes, SHA-256 `a5e3dd04b072c6eb6bfe84585757c948ab17a17bdb56d54a15defae7a329cc80` (com o endereço fixo) |
| Build `unconfigured` | Compila |
| Build `kit-operacao` | Depende do registro de hardware preenchido pela equipe; não publicado |

## Não verificado

Nada foi medido na placa depois da correção. Falta ver o LCD iniciar com `lcd=0x3f` no USB e medir o movimento da cabine com o HEX de operação.
