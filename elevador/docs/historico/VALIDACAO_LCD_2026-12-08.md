# Validação da nova tela do LCD e do ajuste de PWM · 08/12/2026

## O que mudou

- **Tela com símbolos.** A linha de cima ficou fixa: `[andar] seta+destino  P porta  V barras`. A de baixo usa siglas curtas (`PRONTO`, `FECHANDO PORTA`, `OCUPADO`). Legenda completa em [TELA_LCD](../TELA_LCD.md).
- **Falhas com código.** `E1` a `E9`, com `SEGURE 1s=RESET` na segunda linha. O nome longo continua no USB.
- **Caracteres próprios.** O driver do LCD grava seis símbolos na CGRAM ao iniciar: ↑, ↓, porta fechada, porta aberta, ↕ e ↔.
- **“Pedido recusado” mais raro.** Durante referência, fechamento, viagem e chegada, só botões (clique, pressão longa, botões T/1/2) geram o aviso `OCUPADO`. Mover o joystick é ignorado. Antes, um eixo com ruído ou solto podia manter o aviso na tela o tempo todo, escondendo o estado.
- **Ajuste do PWM pelo painel.** Parado, segurar o botão do joystick 1 s abre `AJUSTE V██_  25%`. Para cima/baixo muda 1% o nível mostrado, para os lados troca o nível, clique sai. Limites 10% a 30% (teto `EL_PWM_MAX`), com baixa ≤ média ≤ alta. Os valores ficam na RAM até desligar. O USB ganhou `lv=` (os três níveis em %) e `adj=`.
- **Endereço do LCD automático.** O driver procura o backpack ao ligar: 0x27 e 0x3F primeiro, depois 0x20–0x27 (PCF8574) e 0x38–0x3F (PCF8574A). O endereço encontrado aparece no USB como `lcd=0x27`; `lcd=0x00` quando nenhum módulo responde. Sem módulo, a busca é refeita a cada atualização da tela.

## Resultados

| Verificação | Resultado |
|---|---|
| `make test` e `make sanitize` (GCC, WSL Ubuntu) | 33 grupos do núcleo e o teste do kit passam |
| `test_display` | Linha de cima byte a byte em viagem e parado, `ENTRE  PWM`, andar 1 ao passar pela chave, `!E1 EMERGENCIA` e `SEGURE 1s=RESET`, todas as falhas com 16 caracteres |
| `test_door` | Joystick durante o fechamento não gera aviso; botão de andar gera `OCUPADO` |
| Novo grupo `test_adjust` | Entrada por pressão longa com a porta aberta, passo de 1%, média travada pela alta, alta travada em 30%, baixa travada em 10%, tela do ajuste byte a byte, clique sai sem viajar, a viagem seguinte usa 10%, chamado da IHM sai e é atendido, falha encerra o ajuste |
| Build ARM `kit-bancada` | Compila; HEX de 81.683 bytes, SHA-256 `be7b02a8d08a04fb67d80d4a6dad4b1b85455aeaffc199ef00b1ea328ba5b053` |
| Builds `unconfigured` e `kit-operacao` (com JSON de teste, não publicado) | Compilam |

## Não verificado

Nada foi visto num LCD real, nem a busca de endereço num barramento I²C real. Falta conferir se os seis símbolos aparecem corretos no módulo usado (alguns módulos chineses têm a ROM A02, onde 0x7E e 0xFF são outros caracteres) e se o contraste deixa os símbolos legíveis. Também falta medir em PA8 se cada passo de 1% aparece no PWM. Os roteiros são o TC09 e o TC10 em [testes](../../testes.md).
