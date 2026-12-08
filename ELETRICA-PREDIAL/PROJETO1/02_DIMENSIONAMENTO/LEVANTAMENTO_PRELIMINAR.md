# 3. LEVANTAMENTO PRELIMINAR DO QUADRO DE CARGAS

Quadro-resumo da previsão de cargas por ambiente, elaborado conforme a NBR-5410, item
9.5.2. Constitui documento de projeto independente da prancha.

**Unidade consumidora:** galpão industrial de pequeno porte · 15,00 × 12,00 m · 180 m² externos · 165 m² úteis
**Fornecimento:** baixa tensão **220/380 V**, trifásico 4 fios (3F+N+PE), 60 Hz

---

## 3.1 Tabela de levantamento por ambiente
| Ambiente | Área (m²) | Perím. (m) | **Ilum.** Pot. Mínima* (VA) | **Ilum.** Pot. Atribuída (VA) | **TUG** Quant. Mínima* | **TUG** Quant. Atribuída | **TUG** Potência (VA) | **TUE/CCM** Quant. | **TUE/CCM** Identificação | **TUE/CCM** Potência (W) |
|---|--:|--:|--:|--:|--:|--:|--:|--:|---|--:|
| **Dept. Comercial** | 24,10 | 20,10 | 340 | 340 | 7 | 8 | 1500 | 1 | Ar-condicionado 18 000 BTU/h | 1750 |
| **Dept. Técnico** | 28,37 | 21,50 | 400 | 400 | 8 | 9 | 1700 | 1 | Ar-condicionado 24 000 BTU/h | 2200 |
| **Reunião** | 9,32 | 12,30 | 100 | 100 | 5 | 6 | 1100 | 1 | Ar-condicionado 9 000 BTU/h | 900 |
| **Copa** | 5,41 | 9,34 | 100 | 100 | 3 | 4 | 1900 | — | — | — |
| **Banheiro 1** | 2,70 | 6,70 | 100 | 100 | 1 | 2 | 700 | — | — | — |
| **Banheiro 2** | 4,00 | 8,00 | 100 | 100 | 1 | 2 | 700 | 1 | Chuveiro elétrico | 5000 |
| **Almoxarifado** | 3,70 | 8,00 | 100 | 100 | 3 | 4 | 700 | — | — | — |
| **Produção** | 79,38 | 40,20 | 1180 | 1180 | 14 | 16 | 3000 | 7 | **CCM:** 4 × motor 3~ 1 CV + 2 × motor 3~ 2 CV + aquecedor resistivo 3~ 3 kW | 9299 |
| **Circulação** ⁽¹⁾ | 8,00 | 17,90 | 100 | 100 | 1 | 2 | 300 | — | — | — |
| **TOTAL** | **165,0** | — | **2520** | **2520** | **43** | **53** | **11 600** | **11** | — | **19 149** |

`(*)` mínima pela norma **NBR-5410**
`(1)` A **Circulação** consta na planta arquitetônica e recebe ponto de iluminação, TUG e
sensor de presença, razão pela qual é computada como ambiente autônomo.

**Observações sobre a coluna TUG "Quant. Atribuída":** inclui, além do mínimo normativo, as
**10 tomadas altas (2,25 m) para iluminação de emergência**, previstas em todas as áreas
(1 por ambiente; 2 na Produção, por ter 79 m²). Cada uma foi computada com **100 VA**.

---

## 3.2 Totalizações e dimensionamento da entrada

| Campo | Valor | Memória |
|---|--:|---|
| **Potência Ativa Total (W)** | **30 193** | Ilum 2520 VA × 0,70 = 1764 W · TUG 11 600 VA × 0,80 = 9280 W · TUE/CCM = 19 149 W |
| **Fator de Demanda — Iluminação + TUG** | **1,00** | Mussoi 2024, p. 27: FD = 1 para instalação industrial; para escritório, FD = 1 até 20 kW (temos 11,0 kW) |
| **Fator de Demanda — TUE** | **0,76** | Mussoi 2024, Tabela 8, p. 27 — 4 TUE (chuveiro + 3 ar-condicionados) |
| **Fator de Demanda — CCM** | **0,714** | Σ(P_abs · F_ut · F_sim) / P_inst = 6 639 / 9 299 · F_ut = 0,70 (Tab. 31, p. 84) · F_sim = 0,80 (4 motores) e 0,85 (2 motores) (Tab. 30, p. 84) · aquecedor F_ut = F_sim = 1,00 |
| **Potência Ativa Total Demandada (W)** | **25 169** | (1764 + 9280) × 1,00 + 19 149ᵃ … detalhado abaixo |
| **Tensão de Alimentação (V)** | **220/380** | Celesc: 25–75 kW → trifásico BT (Mussoi Tab. 9, p. 28) |
| **Número de Fases** | **3** (4 fios: 3F + N) | — |
| **Potência Aparente Total Demandada (VA)** | **26 494** | S_D = P_D / cos φ = 25 169 / 0,95 |
| **Corrente Total Demandada (A)** | **40,14** | I_D = S_D / (N_F · V_f) = 26 494 / (3 × 220) |
| **Corrente para dimensionamento (A)** | **50,18** | I_dim = 1,25 × I_D |
| **Tipo de instalação do ramal de entrada** | **Aérea**, com poste e caixa de medição incorporada (*kit postinho*) | Celesc N-321.0001, 5.4.8.1 d) — permitido até 63 A |
| **Padrão Mínimo Celesc** ** | **Categoria C2** — trifásico 220/380 V | Tabela 01, FL. 54/154: carga instalada 30,19 kW → faixa 30 < C ≤ 42 kW |
| **Condutor do ramal de entrada (tipo e mm²)** | **Cobre isolado, 16 mm²** (3F + N de 16 mm²) + aterramento 16 mm² | Tabela 01, categoria C2 |
| **Disjuntor do ramal de entrada (A)** | **63 A tripolar**, curva C, Icu ≥ 4,5 kA | Tabela 01, categoria C2 |

`(**)` Norma Técnica **Celesc N-321.0001**

### 3.3 Detalhamento da Potência Ativa Total Demandada

```
SETOR ADMINISTRATIVO (método básico, Mussoi §7.5)
  Iluminação ......... 1 340 VA × 0,70 =    938 W  × FD 1,00 =    938 W
  TUG ................ 7 800 VA × 0,80 =  6 240 W  × FD 1,00 =  6 240 W
  Tomadas altas ......   800 VA × 0,80 =    640 W  × FD 1,00 =    640 W
  TUE (4 unidades) ...                     9 850 W  × FD 0,76 =  7 486 W
                                                    D(QDT-E) = 15 304 W

SETOR PRODUÇÃO — iluminação e tomadas (método industrial, Mussoi §20.14)
  Iluminação ......... 1 180 VA × 0,70 =    826 W  × F_ut 1,00 =   826 W
  TUG ................ 2 800 VA × 0,80 =  2 240 W  × FD  1,00 = 2 240 W
  Tomadas altas ......   200 VA × 0,80 =    160 W  × FD  1,00 =   160 W
                                                    D(QDT-P) =  3 226 W

SETOR PRODUÇÃO — CCM (F_ut × F_sim, Mussoi Tab. 30 e 31)
  4 × motor 1 CV .. 4 × 774,74 W × 0,70 × 0,80 =  1 735,42 W
  2 × motor 2 CV .. 2 × 1 600,00 W × 0,70 × 0,85 = 1 904,00 W
  1 × aquecedor 3 kW ... 3 000 W × 1,00 × 1,00 =  3 000,00 W
                                                    D(CCM)   =  6 639 W
  ─────────────────────────────────────────────────────────────────────
  POTÊNCIA ATIVA TOTAL DEMANDADA = 15 304 + 3 226 + 6 639 =  25 169 W
```

---

## 3.4 Verificação da restrição de demanda
> *"Atenção: carga instalada deve apresentar demanda de potência limitada a **75 kW**."*

| Grandeza | Valor | Limite | |
|---|--:|--:|:-:|
| **Demanda de potência** | **25,17 kW** | 75 kW | ✔ **34 % do teto** |
| Carga instalada | 30,19 kW | 75 kW (limite Celesc para BT) | ✔ |

---

## 3.5 Verificação do atendimento ao programa de necessidades

| # | Requisito | Solução adotada |
|---|---|:-:|
| 1 | Máquina 1: 4 motores 3~ de 1 CV; fp 0,90; η 95 % | ✔ M1–M4, no CCM |
| 2 | Máquina 2: 2 motores 3~ de 2 CV; fp 0,85; η 92 % | ✔ M5–M6, no CCM |
| 3 | Máquina 3: aquecedor resistivo 3~ de 3 kW; η 100 % | ✔ R1, no CCM |
| 4 | Localizar as máquinas na planta industrial | ✔ MÁQ. 1, 2 e 3 na Produção |
| 5 | Dimensionar e localizar o CCM na área de produção | ✔ CCM na parede norte da Produção, IP54 |
| 6 | Condicionadores de ar na área administrativa | ✔ 3 unidades (Comercial, Técnico, Reunião) |
| 7 | Chuveiro elétrico no banheiro | ✔ 5000 W no Banheiro 2, circuito E9 |
| 8 | Tomadas altas p/ iluminação de emergência em **todas** as áreas | ✔ 10 tomadas a 2,25 m (circuitos E13 e P5) |
| 9 | Sensor de presença na circulação (mín.) | ✔ 2 sensores (um por trecho do "L") |
| 10 | Interruptor paralelo (mín. um) | ✔ par S01/S02 comandando a iluminação da Produção |
| 11 | DDR para a área de escritórios | ✔ DDR 4P, 40 A, 30 mA, tipo A, no QDT-E |
| 12 | DPS para a área de escritórios | ✔ Classe II, Uc 275 V, In 20 kA, no QDT-E |
| 13 | QM na parede externa (conforme planta) | ✔ face externa da parede norte, x ≈ 4,0 m |
| 14 | Um QDT para escritórios e outro para produção | ✔ QDT-E e QDT-P |
| 15 | Demanda ≤ 75 kW | ✔ 25,17 kW |
