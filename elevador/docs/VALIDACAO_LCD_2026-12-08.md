# Validação da nova tela do LCD · 08/12/2026

## O que mudou

- **Tela com símbolos.** A linha de cima ficou fixa: `[andar] seta+destino  P porta  V barras`. A de baixo usa siglas curtas (`PRONTO`, `FECHANDO PORTA`, `OCUPADO`). Legenda completa em [TELA_LCD](TELA_LCD.md).
- **Falhas com código.** `E1` a `E9`, com `SEGURE 1s=RESET` na segunda linha. O nome longo continua no USB.
- **Caracteres próprios.** O driver do LCD grava seis símbolos na CGRAM ao iniciar: ↑, ↓, porta fechada, porta aberta, ↕ e ↔.
- **“Pedido recusado” mais raro.** Durante referência, fechamento, viagem e chegada, só botões (clique, pressão longa, botões T/1/2) geram o aviso `OCUPADO`. Mover o joystick é ignorado. Antes, um eixo com ruído ou solto podia manter o aviso na tela o tempo todo, escondendo o estado.

## Resultados

| Verificação | Resultado |
|---|---|
| `make test` e `make sanitize` (GCC, WSL Ubuntu) | 32 grupos do núcleo e o teste do kit passam |
| `test_display` | Linha de cima byte a byte em viagem e parado, `ENTRE  PWM`, andar 1 ao passar pela chave, `!E1 EMERGENCIA` e `SEGURE 1s=RESET`, todas as falhas com 16 caracteres |
| `test_door` | Joystick durante o fechamento não gera aviso; botão de andar gera `OCUPADO` |
| Build ARM `kit-bancada` | Compila; HEX de 79.920 bytes, SHA-256 `236d6924cca23ea9fd07bfdff5f5f2ec3b68583e801c013ca87bd7a7d0fcb904` |
| Builds `unconfigured` e `kit-operacao` (com JSON de teste, não publicado) | Compilam |

## Não verificado

Nada foi visto num LCD real. Falta conferir se os seis símbolos aparecem corretos no módulo usado (alguns módulos chineses têm a ROM A02, onde 0x7E e 0xFF são outros caracteres) e se o contraste deixa os símbolos legíveis. O roteiro é o TC09 em [testes](../testes.md).
