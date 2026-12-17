# Validação do indicador de andar com servomotor · 08/12/2026

Registro histórico. A revisão de 10/12/2026 integra o servo por baixo da tampa e amplia a escala para 162° nominais, com pulsos de 600/1200/1800/2400 µs em PA6. O modelo atual e a montagem estão no [guia mecânico](../../impressao3d/README.md); os valores e peças abaixo descrevem a versão anterior.

## O que mudou

- **Saiu o ventilador da cabine, entrou o indicador de andar.** O terceiro motor passa a ser um segundo servo SG90, montado sobre a tampa da IHM. Ele gira um ponteiro sobre um mostrador com as posições “?”, T, 1 e 2. O projeto fica com três motores de dois tipos: CC na cabine e dois servos.
- **Lógica.** `elevator_indicator()` devolve o último andar confirmado com a cabine referenciada. Devolve −1 (“?”) antes da referência e em falha. O ponteiro acompanha a passagem pelo 1º andar durante uma viagem 0→2.
- **Sinal.** PB9 deixa de ser o enable do ventilador e passa a ser o TIM11_CH1, com 50 Hz e tique de 1 µs, igual ao servo da porta. Pulsos: 0,7 ms para “?”, 1,1 ms para T, 1,5 ms para 1 e 1,9 ms para 2, a cada 400 µs (cerca de 36° num SG90). A compilação com `-DKIT_INDICATOR_MIRROR` espelha os pulsos em torno de 1,5 ms, para o caso de o servo girar ao contrário do mostrador.
- **Ponte.** O canal B da L298N fica livre. Só o ENA precisa do resistor de 10 kΩ para GND.
- **USB.** O registro ganhou o campo `ind=`, com o andar mostrado ou −1.
- **3D.** Duas peças novas, `indicador.stl` (caixa com mostrador, 72 × 37 × 16 mm) e `ponteiro.stl`. A `ihm_tampa.stl` ganhou dois furos de 3,4 mm e um de 8 mm. Quem já imprimiu a tampa fura usando o indicador como gabarito, conforme o passo 12 do manual.

## Resultados

| Verificação | Resultado |
|---|---|
| `make test` e `make sanitize` (GCC, WSL Ubuntu) | 32 grupos do núcleo e o teste do kit passam |
| Novo grupo `test_indicator` | “?” ao ligar e durante a referência, T na chegada, 1 ao passar pela chave do 1º andar, 2 na chegada e “?” na parada de emergência |
| Teste do kit | Pulsos de 0,7, 1,1, 1,5 e 1,9 ms; andar inválido mostra “?”. PB9 e PB14 nunca são escritos pelos sinais da ponte |
| Build ARM `kit-bancada` | Compila; HEX de 78.570 bytes, SHA-256 `fbfaba0b61eaee1f753eb1f28a2bcd24e5dca2b83d6187f3bafc7d48995e0542` |
| Builds `unconfigured` e `kit-operacao` (com JSON de teste, não publicado) | Compilam |
| OpenSCAD 2021.01 | `indicador.stl` e `ponteiro.stl` são sólidos únicos. O indicador cabe na tampa sem tocar o LCD, a legenda “ANDAR” nem os pilares dos cantos. As porcas por baixo ficam fora do módulo L298N |

## Não verificado

Nada foi medido em placa. Falta conferir o sentido de giro do SG90 real, o ângulo de cada pulso contra as marcas do mostrador e a folga do ponteiro sobre o corpo do servo. O roteiro é o TC08 em [testes](../../testes.md).
