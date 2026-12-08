# 1. CARACTERIZAÇÃO DA OBRA E PREMISSAS DE PROJETO

## 1.1 Identificação

| Campo | Descrição |
|---|---|
| Obra | Galpão industrial de pequeno porte — 15,00 × 12,00 m |
| Área | 180,0 m² externos / 165,0 m² úteis |
| Fornecimento | Baixa tensão 220/380 V, trifásico 4 fios (3F+N+PE), 60 Hz |
| Esquema de aterramento | TN-S |
| Norma de instalação | ABNT NBR-5410:2004 |
| Norma da concessionária | Celesc N-321.0001 |
| Metodologia de cálculo | MUSSOI, F. L. R. *Instalações Elétricas*. 5. ed., 2024 |

## 1.2 Escopo do projeto

O projeto contempla a totalidade das instalações elétricas de baixa tensão da
edificação: previsão de cargas, divisão em circuitos terminais, dimensionamento de
condutores e dispositivos de proteção, cálculo de demanda, definição do padrão de
entrada e representação gráfica em planta e em diagramas unifilares.

Além das cargas mínimas estabelecidas pela NBR-5410, foram previstas cargas
compatíveis com o uso efetivo de cada ambiente: três condicionadores de ar no setor
administrativo e dez tomadas altas destinadas à iluminação de emergência, uma por
ambiente e duas na Produção, em razão de sua área de 79,38 m².

A documentação gráfica é apresentada em prancha única no formato A2 (594 × 420 mm),
escala 1:40, reunindo planta baixa, diagramas unifilares, quadro dos circuitos
terminais, legenda, detalhes e rótulo.

## 1.3 Condições de contorno adotadas

| # | Condição | Justificativa |
|---|---|---|
| 1 | Quadro de medição (QM) na face externa da parede norte, a x ≈ 4,00 m da extremidade oeste | Posição indicada na planta arquitetônica. Atende à Celesc N-321.0001, item 5.4.8.4 c), considerando a fachada norte como limite com a via pública |
| 2 | Circulação computada como ambiente autônomo no quadro de cargas | Consta na planta arquitetônica e recebe ponto de iluminação, TUG e sensor de presença |
| 3 | Copa e Almoxarifado com fechamento virtual em y = 8,25 m para efeito de cálculo de área | As divisórias desses ambientes são parciais e descem apenas até y = 7,20 m |
| 4 | Potência de iluminação dos circuitos tomada pelo mínimo normativo, superior à potência real instalada em LED | Critério a favor da segurança (ver item 3.2) |
| 5 | Seletividade parcial entre QM, QGBT e QDT | Condição usual em instalação de pequeno porte protegida por disjuntores termomagnéticos (ver item 8.3) |
## 1.4 Premissas elétricas

| Item | Adotado | Justificativa |
|---|---|---|
| Tensão de fornecimento | **380/220 V, 3F+N+PE, 60 Hz** | Fornecimento da concessionária, Celesc N-321.0001 |
| Tensão de fase | 220 V | Circuitos de iluminação, TUG e TUE monofásicos |
| Tensão de linha | 380 V | Motores e cargas trifásicas |
| Esquema de aterramento | **TN-S** | Padrão Celesc para entrada em BT; separa N e PE a partir do QM |
| Condutores | **Cobre, isolação EPR/XLPE 90 °C** nos circuitos de força e **PVC 70 °C** nos terminais | Conforme apostila §10 |
| Temperatura ambiente | 30 °C (escritórios) / 40 °C (produção) | Fator de correção conforme NBR-5410 tab. 40 |
| Maneira de instalação | Eletroduto de PVC rígido embutido em alvenaria/laje (métodos B1/A1) nos escritórios; eletroduto aparente/eletrocalha na produção | Conforme planta e apostila §10.2 |
| Queda de tensão máxima | **4 % total** (2 % ramal de entrada + 2 % circuitos terminais) | NBR-5410 §6.2.7 |
| Seção mínima — iluminação | 1,5 mm² | NBR-5410 tab. 47 |
| Seção mínima — TUG/TUE | 2,5 mm² | NBR-5410 tab. 47 |
| Seção mínima — força/motores | 2,5 mm² | NBR-5410 tab. 47 |
| Fator de potência das cargas | Conforme dados de placa de cada equipamento; 0,92 global adotado para iluminação/TUG | — |

## 1.5 Restrição de demanda

A demanda de potência da instalação está limitada a **75 kW**. A verificação desse
limite é apresentada no item 4.4, e a demanda calculada é de 25,17 kW, equivalente a
34 % do teto.

## 1.6 Cargas do processo produtivo (dados de entrada)

| Máquina | Equipamento | Qtd | Potência unitária | cos φ | η |
|---|---|---:|---|---:|---:|
| 1 | Motor de indução trifásico | 4 | 1 CV (736 W) | 0,90 | 95 % |
| 2 | Motor de indução trifásico | 2 | 2 CV (1 472 W) | 0,85 | 92 % |
| 3 | Aquecedor resistivo trifásico | 1 | 3 000 W | 1,00 | 100 % |

As três máquinas localizam-se na área de Produção e são alimentadas por Centro de
Controle de Motores (CCM) instalado nesse mesmo setor. O dimensionamento das cargas
do processo é desenvolvido no item 3.6.

## 1.7 Demais cargas e dispositivos previstos

| Item | Previsão adotada | Localização |
|---|---|---|
| Condicionadores de ar | 3 unidades (18 000, 24 000 e 9 000 BTU/h) | Dept. Comercial, Dept. Técnico e Reunião |
| Chuveiro elétrico | 1 unidade, 5 000 W | Banheiro 2 |
| Tomadas altas para iluminação de emergência | 10 unidades a 2,25 m do piso, 100 VA cada | Todos os ambientes (2 na Produção) |
| Sensor de presença | 2 unidades | Circulação, um por trecho do "L" |
| Interruptor paralelo | 1 par (S01/S02) | Iluminação da Produção |
| Dispositivo diferencial-residual (DDR) | 4P, 40 A, 30 mA, tipo A | QDT-E, setor administrativo |
| Dispositivo de proteção contra surtos (DPS) | Classe II, Uc 275 V, In 20 kA | QDT-E, setor administrativo |
| Quadros de distribuição | QDT-E (escritórios) e QDT-P (produção) | Dept. Técnico e Produção |

## 1.8 Documentação gráfica

Prancha única A2 (594 × 420 mm), escala 1:40, contendo:

1. Planta baixa com o traçado das instalações elétricas
2. Diagramas unifilares do QM, QGBT, QDT-E, QDT-P, CCM e ramais terminais
3. Quadro dos circuitos terminais, com cargas, condutores e proteções
4. Legenda, detalhes construtivos e rótulo no canto inferior direito
## 1.9 Referências normativas
- NBR-5410 (2004) — Instalações elétricas de baixa tensão
- NBR-5444 (1989) — Símbolos gráficos para instalações prediais
- NBR-10068 — Folha de desenho: leiaute e dimensões
- NBR-10582 — Apresentação da folha para desenho
- NBR-13142 — Dobramento de cópia
- Celesc N-321.0001 — Fornecimento de energia em baixa tensão
- Manual simplificado padrão de entrada de energia elétrica (Celesc)
- Dimensionamento de Circuitos BT Industriais — Eletricidade Moderna
