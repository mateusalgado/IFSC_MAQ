# VERIFICACAO DA QUEDA DE TENSAO — circuitos terminais

A verificação segue o método da queda de tensão unitária admissível (MUSSOI, 2024,
§12, p. 43-45). Para cada circuito calcula-se

$$
QT_{adm}=\frac{QT\%_{max}\cdot V}{0,1\cdot L\cdot I_B} \qquad [V/A\cdot km]
$$

onde QT%max é a queda percentual máxima admitida, V a tensão do circuito, L o
comprimento do ramal em metros e I_B a corrente de projeto. O circuito é aprovado
quando a queda unitária tabelada do condutor adotado satisfaz

$$
QT_{cond} \leq QT_{adm}
$$

sendo QT_cond obtida na Tabela 17 (eletroduto de PVC, material não-magnético). A queda
efetiva resulta de

$$
\Delta V\%=\frac{QT_{cond}\cdot 0,1\cdot L\cdot I_B}{V}
$$

Para o circuito E8, o mais desfavorável da instalação (L = 24,0 m, I_B = 8,18 A,
seção de 2,5 mm², QT_cond = 14,3 V/A·km):

$$
\Delta V\%=\frac{14,3\times 0,1\times 24,0\times 8,18}{220}=1,28\ \%
$$

Limite adotado: **4 %** para circuitos terminais. Tensão de fase: 220 V.

Comprimentos L medidos no tracado real dos eletrodutos da planta, acrescidos de **15 %**
para subidas/descidas de parede e sobras de instalacao.

| Circ. | Descricao | L (m) | I_B (A) | Secao | QT_adm (V/A·km) | QT_cond (V/A·km) | ΔV (%) | Situacao |
|---|---|--:|--:|--:|--:|--:|--:|:-:|
| **E1** | Iluminacao - Dept. Comercial + Circulacao | 35.5 | 2 | 1.5 mm² | 123.94 | 23.3 | 0.75 | OK |
| **E2** | Iluminacao - Dept. Tecnico + Reuniao | 28.1 | 2.27 | 1.5 mm² | 137.96 | 23.3 | 0.68 | OK |
| **E3** | Iluminacao - Copa, Almox. e Banheiros | 22 | 1.82 | 1.5 mm² | 219.78 | 23.3 | 0.42 | OK |
| **E4** | TUG - Dept. Comercial | 19.2 | 6.36 | 2.5 mm² | 72.06 | 14.3 | 0.79 | OK |
| **E5** | TUG - Dept. Tecnico | 16.5 | 7.27 | 2.5 mm² | 73.36 | 14.3 | 0.78 | OK |
| **E6** | TUG - Reuniao + Circulacao | 15.1 | 5.45 | 2.5 mm² | 106.93 | 14.3 | 0.53 | OK |
| **E7** | TUG - Copa (circuito exclusivo) | 11.1 | 8.18 | 2.5 mm² | 96.92 | 14.3 | 0.59 | OK |
| **E8** | TUG - Almoxarifado + Banheiros | 24 | 8.18 | 2.5 mm² | 44.82 | 14.3 | 1.28 | OK |
| **E9** | TUE - Chuveiro eletrico 5000 W (Banheiro 2) | 10.9 | 22.73 | 6 mm² | 35.52 | 7.07 | 0.8 | OK |
| **E10** | TUE - Ar-condicionado Dept. Comercial (18000 BTU) | 10.7 | 8.37 | 2.5 mm² | 98.26 | 16.9 | 0.69 | OK |
| **E11** | TUE - Ar-condicionado Dept. Tecnico (24000 BTU) | 6.8 | 10.53 | 2.5 mm² | 122.9 | 16.9 | 0.55 | OK |
| **E12** | TUE - Ar-condicionado Reuniao (9000 BTU) | 7.9 | 4.3 | 2.5 mm² | 259.05 | 16.9 | 0.26 | OK |
| **E13** | Tomadas altas - iluminacao de emergencia (escritorios) | 45.8 | 3.64 | 2.5 mm² | 52.79 | 14.3 | 1.08 | OK |
| **P1** | Iluminacao - Producao (grupo 1, 3 luminarias) | 14.7 | 2.68 | 1.5 mm² | 223.37 | 23.3 | 0.42 | OK |
| **P2** | Iluminacao - Producao (grupo 2, 3 luminarias) | 16.7 | 2.68 | 1.5 mm² | 196.62 | 23.3 | 0.47 | OK |
| **P3** | TUG - Producao (lado norte) | 25.1 | 6.36 | 4 mm² | 55.13 | 8.96 | 0.65 | OK |
| **P4** | TUG - Producao (lado sul) | 25.5 | 6.36 | 4 mm² | 54.26 | 8.96 | 0.66 | OK |
| **P5** | Tomadas altas - iluminacao de emergencia (producao) | 12 | 0.91 | 2.5 mm² | 805.86 | 14.3 | 0.07 | OK |
| **M1** | Maquina 1 - Motor 1 (1 CV, 3~) | 5.4 | 1.3 | 2.5 mm² | 1253.56 | 14.7 | 0.05 | OK |
| **M2** | Maquina 1 - Motor 2 (1 CV, 3~) | 3.4 | 1.3 | 2.5 mm² | 1990.95 | 14.7 | 0.03 | OK |
| **M3** | Maquina 1 - Motor 3 (1 CV, 3~) | 6 | 1.3 | 2.5 mm² | 1128.21 | 14.7 | 0.05 | OK |
| **M4** | Maquina 1 - Motor 4 (1 CV, 3~) | 4.4 | 1.3 | 2.5 mm² | 1538.46 | 14.7 | 0.04 | OK |
| **M5** | Maquina 2 - Motor 1 (2 CV, 3~) | 3.9 | 2.85 | 2.5 mm² | 791.72 | 12.4 | 0.06 | OK |
| **M6** | Maquina 2 - Motor 2 (2 CV, 3~) | 5.3 | 2.85 | 2.5 mm² | 582.59 | 12.4 | 0.09 | OK |
| **R1** | Maquina 3 - Aquecedor resistivo 3 kW (3~) | 8.1 | 4.55 | 2.5 mm² | 238.77 | 14.7 | 0.25 | OK |

## RESULTADO: todos os 25 circuitos ATENDEM ao criterio da queda de tensao.
A maior queda e de **1.28 %**, abaixo do limite de 4 %.
As secoes definidas pelo criterio da capacidade de corrente permanecem validas.
