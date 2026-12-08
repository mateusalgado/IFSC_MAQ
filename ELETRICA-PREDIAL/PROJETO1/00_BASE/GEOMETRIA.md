# 2. LEVANTAMENTO GEOMÉTRICO

## 2.1 Determinação da escala

A planta arquitetônica fornecida não é cotada, dispondo apenas de barra gráfica de
escala rotulada "2 m". A escala foi estabelecida por aferição dessa barra contra a
imagem vetorial original do documento, obtendo-se:

$$
k = 2,00 m / 961 707 EMU  =>  480 853,5 EMU/m  =  86,62 px/m
$$

onde EMU (*English Metric Unit*) é a unidade interna de medida do documento, com
914 400 EMU por polegada. As dimensões da edificação foram então obtidas por varredura
de projeção dos pixels de parede, conforme item 2.2.
## 2.2 Aferição das paredes

| Parede | x ou y (px) | Contagem |
|---|---|---|
| Parede externa esquerda | x = 31 … 44 | 1035 |
| Parede externa direita | x = 1303 … 1317 | 1034 |
| Parede externa superior | y = 58 … 73 | 1291 |
| Parede externa inferior | y = 1077 … 1091 | 1295 |
| Parede intermediária (produção/escritórios) | y = 537 … 550 | 1192 |

- Largura externa: 1317 − 31 = **1286 px → 15,00 m**
- Altura externa: 1091 − 58 = **1033 px → 12,00 m**
- Espessura de parede: 13 px → **0,15 m**

Os valores caem a menos de 1 % de 15,00 × 12,00 m — dimensões evidentemente pretendidas
pelo autor da planta. **Adotado: galpão de 15,00 m × 12,00 m (180 m² externos).**

Fatores de conversão finais calibrados:
- kx = 15,00 / 1286 = 0,0116641 m/px
- ky = 12,00 / 1033 = 0,0116166 m/px

## 2.3 Coordenadas das paredes (m, origem na face externa superior-esquerda)

**Eixo X:** 0,00 (ext. esq.) · 0,15 (int. esq.) · 4,09 / 4,25 (divisória Comercial|Técnico)
· 7,69 (pilar central) · 8,90 / 9,04 (divisória Técnico|Reunião) · 9,35–10,37 (vão de passagem
produção↔escritórios) · 11,00 / 11,13 (parede esq. Copa) · 11,75 / 11,89 (parede dir. Reunião)
· 12,73 / 12,83 (parede esq. Banheiros) · 13,25 / 13,39 (divisória Copa|Almox)
· 14,02 (divisória do boxe do chuveiro) · 14,84 (int. dir.) · 15,00 (ext. dir.)

**Eixo Y:** 0,00 (ext. sup.) · 0,17 (int. sup.) · 5,56 / 5,71 (parede intermediária)
· 6,70 (início da divisória Comercial|Técnico) · 7,20 (fim das divisórias Copa/Almox)
· 8,25 / 8,39 (parede sup. dos banheiros e da Reunião) · 9,71 / 9,84 (divisória Banh.1|Banh.2)
· 11,83 (int. inf.) · 12,00 (ext. inf.)

## 2.4 QUADRO DE AMBIENTES — dimensões internas, áreas e perímetros

| # | Ambiente | Dimensões (m) | Área (m²) | Perímetro (m) |
|---|---|---|---|---|
| 1 | Produção | 14,70 × 5,40 | 79,38 | 40,20 |
| 2 | Dept. Comercial | 3,95 × 6,10 | 24,10 | 20,10 |
| 3 | Dept. Técnico | 4,65 × 6,10 | 28,37 | 21,50 |
| 4 | Reunião | 2,70 × 3,45 | 9,32 | 12,30 |
| 5 | Copa | 2,12 × 2,55 | 5,41 | 9,34 |
| 6 | Almoxarifado | 1,45 × 2,55 | 3,70 | 8,00 |
| 7 | Banheiro 1 | 2,00 × 1,35 | 2,70 | 6,70 |
| 8 | Banheiro 2 (com chuveiro) | 2,00 × 2,00 | 4,00 | 8,00 |
| 9 | Circulação (em "L") | 1,96 × 2,54 + 0,84 × 3,59 | 8,00 | ~17,9 |
| | **TOTAL ÚTIL** | | **165,0** | |

Área externa 180,0 m² − 165,0 m² úteis = 15,0 m² de paredes (8,3 %) — coerente.

## 2.5 Observações de projeto

1. **Chuveiro:** o Banheiro 2 possui um boxe delimitado por divisória em x = 14,02 m com
   símbolo circular em (14,00 ; 10,90) — é o ponto de chuveiro. O chuveiro elétrico de
   5000 W é alocado neste ponto.
2. **Circulação:** a planta é esquemática; Copa e Almoxarifado têm divisórias parciais
   (descem apenas até y = 7,20 m) e abrem para a circulação. Adotou-se fechamento virtual
   em y = 8,25 m para efeito de cálculo de área. O sensor de presença exigido pelo
   projeto vai na circulação.
3. **Vão produção↔escritórios:** x = 9,35 a 10,37 m na parede intermediária (1,02 m) —
   única passagem entre as duas zonas. Define o trajeto dos eletrodutos entre QDT-Escritório
   e QD geral.
4. **Divisória Comercial|Técnico:** só existe de y = 6,70 m para baixo; acima é vão aberto
   de 0,99 m — passagem direta entre os dois departamentos.
5. **QM:** indicado na planta sobre a face **externa da parede norte (superior)**, a
   aproximadamente x = 4,00 m da extremidade oeste, posição mantida no projeto elétrico.
6. **Pilares:** pilares estruturais nas quatro quinas, no meio da parede norte (x = 7,69 m),
   no meio da parede intermediária (x = 7,69 m) e nas quinas do eixo intermediário.
