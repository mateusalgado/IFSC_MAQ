# Validação das velocidades e do ventilador · 02/12/2026

## O que mudou

- **Três velocidades.** O eixo X do joystick (PA1, ADC1 canal 1) escolhe a velocidade com a cabine parada: baixa 20%, média 25% (a de partida) e alta 30% de comando PWM. São valores provisórios de simulação, como os anteriores. O LCD mostra `P:aberta V:media` em PARADO. O USB ganhou `speed=` e `adc_x=`.
- **Ventilador da cabine.** Terceiro motor, BLDC de 5 V, no canal B da ponte (na época, TB6612FNG; desde 08/12/2026, L298N). PB9 vai ao enable do canal B. PB9 sobe exatamente quando o motor da cabine recebe direção e PWM, e desce em qualquer parada ou falha. O canal B compartilha STBY com o canal A, então o ventilador só gira com a cabine em viagem. No perfil de bancada STBY fica baixo e PB9 só pode ser medido.
- **ADC.** Cada ciclo de 10 ms converte um eixo, alternando PA0 e PA1. A amostra só é válida depois que os dois eixos foram convertidos sem erro; uma conversão perdida invalida a amostra até os dois serem lidos de novo.
- **Perfil de operação.** O JSON de hardware passa a exigir `baixa_pct` e `alta_pct`, com `baixa_pct` ≤ `viagem_pct` ≤ `alta_pct` ≤ `teto_pct`.

## Resultados

| Verificação | Resultado |
|---|---|
| `make test` (GCC, WSL Ubuntu) | 31 grupos do núcleo e o teste do kit passam |
| `make sanitize` (ASan e UBSan) | Passa, sem relatos |
| Novos grupos | `test_speed`: nível inicial médio, limites, LCD, PWM de viagem por nível e recusa durante a viagem. `test_speed_inputs`: um evento por deflexão do eixo X e amostra inválida acima de 4095 |
| Teste do kit | PB9 alto exatamente quando há direção e PWM; baixo e no meio-registro de limpeza em todos os outros casos. Dois eixos decodificados |
| Build ARM `kit-bancada` (GCC 14.3 do STM32CubeIDE 2.2.0) | Compila sem avisos nas fontes do projeto; HEX de 77.956 bytes |
| Build ARM `unconfigured` | Compila |
| Build ARM `kit-operacao` com JSON de teste | Compila; o JSON de teste não é registro de hardware e não foi publicado |

SHA-256 do HEX publicado: `eca7227a66fa98d76a39af39b47ce1028e6fb2ff7a2263f7c0c9af4b58c1e96a`.

## Não verificado

Nada disto foi medido em placa. Falta conferir na bancada (TC07 e TC08 em [testes](../../testes.md)): o sentido do eixo X do joystick montado na tampa, os 20/25/30% em PA8, PB9 acompanhando a viagem e o ventilador real girando com a potência liberada. Os percentuais das velocidades precisam ser recalibrados com o motor TT e a carga reais.
