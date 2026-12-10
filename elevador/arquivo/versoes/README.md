# Versões anteriores de 3D e hardware

Cada vez que a mecânica, a IHM ou o mapa de hardware mudam, a versão substituída é guardada aqui e as pastas principais (`impressao3d/` e `docs/HARDWARE.md`) ficam só com a versão atual.

As pastas guardam os modelos `.scad`, os scripts `gerar.ps1`, as imagens e os documentos de hardware da época. Os STLs ficaram de fora: para obtê-los, rode o `gerar.ps1` da pasta com o OpenSCAD.

| Versão | Data | O que tinha | Por que foi substituída |
|---|---|---|---|
| [v1](v1_2026-11-16_torres-sem-porta/) | 16/11/2026 | Torre com varões e torre toda impressa, motor TT com tambor, microchaves. Sem porta. | Entrou a porta com servomotor. |
| [v2](v2_2026-11-18_porta-com-servo/) | 18/11/2026 | v1 com a porta e o alojamento do servo SG90 na cabine. Pinos com servo em PB8. | Entrou a IHM. A torre toda impressa desta versão é a base da atual. |
| [v3](v3_2026-11-25_botoeiras-nos-andares/) | 25/11/2026 | Botoeira de chamada presa em cada andar (quarto varão na torre de varões) e primeira caixa de eletrônica, sem botões de andar. | **Não adotada.** A equipe preferiu os botões de andar na IHM, não nos andares. |
| [v4](v4_2026-11-25_ihm-separada/) | 25/11/2026 | Torres da v2 com verificação de colisão e IHM numa caixa separada, com calços de inclinação. | A equipe quis a IHM na mesma base da torre e nenhum material estrutural além do impresso. |
| [v5](v5_2026-11-26_base-unica/) | 26/11/2026 | Torre toda impressa e IHM aparafusada na base da torre, numa base única. Manual de montagem. | Na impressão, os terminais da KW12 batiam na haste do grampo das microchaves. |
| [v6](v6_2026-12-01_grampo-novo/) | 01/12/2026 | v5 com o grampo das microchaves refeito (12 mm livres na frente dos terminais). Dois motores. Aqui só o manual, o README e os documentos de hardware: os modelos são os mesmos da versão atual. | O enunciado exige três motores. Entraram o ventilador da cabine e as três velocidades. |

| [v7](v7_2026-12-02_ventilador/) | 02/12/2026 | Ventilador BLDC na cabine e três velocidades, com ponte TB6612FNG (STBY em PB14, PWM de 20 kHz). Aqui só os documentos de hardware e o diagrama: as peças são as mesmas da versão atual. | A equipe trocou a ponte para um módulo L298N. |

| [v8](v8_2026-12-08_l298n-ventilador/) | 08/12/2026 | Ponte L298N (ENA em PA8 a 5 kHz, IN1/IN2 em PB12/PB13) e ventilador BLDC na cabine pelo canal B (ENB em PB9). Modelos, manual e documentos de hardware. | A equipe trocou o ventilador por um indicador de andar com servomotor na IHM. |

| [v9](v9_2026-12-08_indicador-caixa-inteira/) | 08/12/2026 | Indicador de andar com servo SG90 sobre a tampa da IHM e caixa da IHM numa peça só (200 × 170 × 50 mm). Modelos, manual e imagens. | A equipe quis a caixa da IHM em faces separadas para imprimir. |

| [v10](v10_2026-12-09_caixa-em-faces/) | 09/12/2026 | Caixa de 200 × 170 × 50 mm em cinco peças, com indicador elevado sobre a tampa. Modelos, manual, imagens e documentos da época. | Caixa compacta, servo integrado à tampa e escala ampliada do indicador. |

**Versão atual (v11, 10/12/2026):** [impressao3d](../../impressao3d/README.md). Caixa da IHM de 155 × 140 × 50 mm, em fundo e quatro paredes, com LCD, joystick, três PB-02 e AV19R. Servo do indicador por baixo da tampa, escala de 162° nominais e sinal em PA6. A união exige a base da torre atualizada. Ponte L298N no canal A e LCD PCF8574AT em 0x3F.

O firmware não é arquivado aqui: o histórico do Git guarda cada versão, e o HEX publicado sempre corresponde à versão atual.
