# Firmware de operação: move a cabine

Arquivo **[elevador-kit-operacao.hex](elevador-kit-operacao.hex)** · compilado em 09/12/2026 a partir do [registro de hardware](registro_hardware.json) desta pasta.

Diferente do [de bancada](../kit-bancada/README.md), este firmware **aciona o motor**: IN1 (PB12) e IN2 (PB13) da L298N dão o sentido e ENA (PA8) recebe o PWM de 1 kHz. Tem tudo do de bancada: LCD PCF8574AT em 0x3F, joystick, botões T/1/2, servo da porta (PB8), indicador de andar (PB9), sensores, emergência e fins de curso.

| Parâmetro | Valor |
|---|---|
| Referência (descida até o térreo) | 50% |
| Velocidades baixa / média / alta | 60 / 80 / 100% (ajustáveis pelo painel de 30 a 100%) |
| Rampa | 100%/s |
| Espera antes de inverter o sentido | 300 ms |

**SHA-256**

```text
52df944d99e6395ec885c6a301acf82e8944d5d4321e1a09e23faba1da710cc2
```

Tamanho 81.548 bytes. Grave pelo STM32CubeProgrammer (ST-LINK ou USB/DFU) como o de bancada.

## Primeiro teste

1. Mão na emergência ou na fonte do motor.
2. Segure o botão do joystick 1 s e solte: a porta fecha e a cabine **desce** até o sensor do térreo. Se **subir**, desligue e troque os fios do motor em OUT1/OUT2.
3. Com `PRONTO` na tela, joystick para cima, volte ao centro e clique: a cabine sobe ao 1º andar. Os botões T, 1 e 2 da IHM fazem o mesmo direto.
4. Se a cabine for rápida demais, baixe o PWM: segure o botão 1 s com a cabine parada, escolha o nível com o joystick para os lados e use cima/baixo.
5. `!E3` logo depois da partida = a cabine não saiu do sensor em 2 s (falta força ou o motor não girou). Veja [COMPILAR_E_GRAVAR](../COMPILAR_E_GRAVAR.md) e a tabela de falhas em [TELA_LCD](../../docs/TELA_LCD.md).

O registro foi criado em 09/12/2026 com autorização do usuário, depois do teste do firmware de bancada (LCD, porta, sensores e lógica funcionando). A retenção da cabine pelo motor ainda deve ser conferida no primeiro teste. Para recompilar, siga [COMPILAR_E_GRAVAR](../COMPILAR_E_GRAVAR.md).
