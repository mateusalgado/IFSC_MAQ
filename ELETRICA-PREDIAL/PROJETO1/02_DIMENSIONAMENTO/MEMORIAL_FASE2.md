
**Projeto Elétrico Industrial Básico** — galpão 15,00 × 12,00 m (180 m² externos / 165 m² úteis)
Fornecimento **BT 380/220 V, trifásico 4 fios (3F+N)**, 60 Hz, esquema **TN-S**
Metodologia: MUSSOI (2024), *Instalações Elétricas*, 5ª ed. · ABNT NBR-5410:2004 · Celesc N-321.0001

---

# 4. PREVISÃO DE CARGAS

## 4.1 Iluminação — potência declarada (mínimo NBR-5410, item 9.5.2.1.2)

A potência de iluminação atribuída a cada ambiente obedece ao mínimo da NBR-5410,
item 9.5.2.1.2 (MUSSOI, 2024, p. 22-23):

$$
P_{ilum}=100\ VA \qquad (A \leq 6\ m^2)
$$

$$
P_{ilum}=100+60\cdot int\left[\frac{A-6}{4}\right]\ VA \qquad (A > 6\ m^2)
$$

Aplicando à Produção, de maior área:

$$
P_{ilum,prod}=100+60\cdot int\left[\frac{79,38-6}{4}\right]=100+60\times 18=1180\ VA
$$

sendo A a área do ambiente, em m², e int[ ] a parte inteira do quociente.

| Ambiente | Área (m²) | Conta | **P_ilum declarada (VA)** |
|---|--:|---|--:|
| Produção | 79,38 | 100 + 60·⌊73,38/4⌋ = 100 + 60·18 | **1180** |
| Dept. Comercial | 24,10 | 100 + 60·⌊18,10/4⌋ = 100 + 60·4 | **340** |
| Dept. Técnico | 28,37 | 100 + 60·⌊22,37/4⌋ = 100 + 60·5 | **400** |
| Reunião | 9,32 | 100 + 60·⌊3,32/4⌋ = 100 + 0 | **100** |
| Copa | 5,41 | ≤ 6 m² | **100** |
| Almoxarifado | 3,70 | ≤ 6 m² | **100** |
| Banheiro 1 | 2,70 | ≤ 6 m² | **100** |
| Banheiro 2 | 4,00 | ≤ 6 m² | **100** |
| Circulação | 8,00 | 100 + 60·⌊2,00/4⌋ = 100 + 0 | **100** |
| | | **TOTAL** | **2520 VA** |

> **Nota normativa (Mussoi p. 23 / NBR-5410, nota do item 9.5.2.1.2):** estes valores correspondem
> à potência destinada à iluminação **para efeito de dimensionamento dos circuitos**, e não
> necessariamente à potência nominal das lâmpadas.

## 4.2 Luminárias reais adotadas (verificação luminotécnica)

Iluminâncias-alvo conforme **ABNT NBR ISO/CIE 8995-1:2013** (sucessora da NBR-5413 citada pela apostila).
Método dos lúmens: `Φ_total = E · A / (η · F_m)`, com `F_m = 0,80`.

| Ambiente | E alvo (lux) | Luminária adotada | Qtd | P real (W) | E obtida (lux) | P real ≤ P declarada? |
|---|--:|---|--:|--:|--:|:-:|
| Produção | 300 | LED highbay 70 W / 9 100 lm, IP65 | 6 | 420 | ≈ 330 | 420 ≤ 1180 ✔ |
| Dept. Comercial | 500 | Painel LED embutir 36 W / 4 000 lm | 6 | 216 | ≈ 438 | 216 ≤ 340 ✔ |
| Dept. Técnico | 500 | Painel LED embutir 36 W / 4 000 lm | 8 | 288 | ≈ 514 | 288 ≤ 400 ✔ |
| Reunião | 500 | Painel LED 24 W / 2 600 lm | 4 | 96 | ≈ 446 | 96 ≤ 100 ✔ |
| Copa | 200 | Plafon LED 18 W / 1 800 lm | 2 | 36 | ≈ 240 | 36 ≤ 100 ✔ |
| Almoxarifado | 100 | Plafon LED 18 W / 1 800 lm | 1 | 18 | ≈ 175 | 18 ≤ 100 ✔ |
| Banheiro 1 | 200 | Plafon LED 18 W / 1 800 lm | 1 | 18 | ≈ 240 | 18 ≤ 100 ✔ |
| Banheiro 2 | 200 | Plafon LED 18 W / 1 800 lm (1 un. IP44 no boxe) | 2 | 36 | ≈ 324 | 36 ≤ 100 ✔ |
| Circulação | 100 | Plafon LED 18 W / 1 800 lm | 2 | 36 | ≈ 162 | 36 ≤ 100 ✔ |
| | | **TOTAL** | **32** | **1 164 W** | | **1 164 ≤ 2 520 ✔** |

> Como a potência real instalada é **inferior** ao mínimo normativo em **todos** os ambientes,
> adota-se o **mínimo normativo** como potência declarada dos circuitos — a favor da segurança.

## 4.3 TUG — Tomadas de Uso Geral

| Ambiente | A (m²) | P (m) | Critério aplicado | **Qtd** | VA/tomada | **P_TUG (VA)** |
|---|--:|--:|---|--:|---|--:|
| Produção | 79,38 | 40,20 | 10 TUG nos 1ºs 40 m² + 1/10 m² excedente (§20.14.3) | **14** | 200 | **2800** |
| Dept. Comercial | 24,10 | 20,10 | máx(⌈P/3⌉;⌈A/4⌉) = máx(7;7) | **7** | 200 | **1400** |
| Dept. Técnico | 28,37 | 21,50 | máx(⌈P/3⌉;⌈A/4⌉) = máx(8;8) | **8** | 200 | **1600** |
| Reunião | 9,32 | 12,30 | máx(⌈P/3⌉;⌈A/4⌉) = máx(5;3) | **5** | 200 | **1000** |
| Copa | 5,41 | 9,34 | 1 a cada 3,5 m de perímetro; mín. 2 sobre bancada | **3** | 600·3 | **1800** |
| Almoxarifado | 3,70 | 8,00 | máx(⌈P/3⌉;⌈A/4⌉) = máx(3;1) | **3** | 200 | **600** |
| Banheiro 1 | 2,70 | 6,70 | mín. 1 junto ao lavatório, altura média, ≥ 60 cm do boxe | **1** | 600 | **600** |
| Banheiro 2 | 4,00 | 8,00 | idem | **1** | 600 | **600** |
| Circulação | 8,00 | 17,90 | mín. 1 (hall/corredor) | **1** | 200 | **200** |
| | | | **TOTAL** | **43** | | **10 600 VA** |

## 4.4 TUE — Tomadas de Uso Específico

| TUE | Ambiente | Equipamento | P (W) | cos φ | S (VA) | Altura |
|---|---|---|--:|--:|--:|--:|
| TUE-1 | Banheiro 2 | **Chuveiro elétrico 5000 W** | 5000 | 1,00 | 5000 | 2,20 m |
| TUE-2 | Dept. Comercial | Ar-condicionado split 18 000 BTU/h | 1750 | 0,95 | 1842 | 2,20 m |
| TUE-3 | Dept. Técnico | Ar-condicionado split 24 000 BTU/h | 2200 | 0,95 | 2316 | 2,20 m |
| TUE-4 | Reunião | Ar-condicionado split 9 000 BTU/h | 900 | 0,95 | 947 | 2,20 m |
| | | **TOTAL** | **9 850** | | **10 105** | |

## 4.5 Tomadas altas para iluminação de emergência
Tomadas altas destinadas à alimentação de luminárias autônomas de emergência, previstas
em todos os ambientes.

**10 tomadas 2P+T a 2,25 m do piso**, 100 VA cada = **1000 VA** — uma em cada um dos 9 ambientes,
mais uma adicional na Produção (área de 79 m², atendida por 2 pontos).

## 4.6 Cargas do processo produtivo (CCM)

A potência absorvida da rede por motor de indução e a respectiva corrente nominal são
obtidas por (MUSSOI, 2024, p. 69-70), adotando-se 1 CV = 736 W:

$$
P_{abs}=\frac{736\cdot cv}{\eta} \qquad\qquad I_n=\frac{P_{abs}}{3\cdot V_f\cdot \cos\,\varphi}
$$

Para o motor de 1 CV, com rendimento de 95 % e fator de potência 0,90:

$$
P_{abs}=\frac{736\times 1}{0,95}=774,74\ W \qquad I_n=\frac{774,74}{3\times 220\times 0,90}=1,30\ A
$$

$$
P_{abs}=\frac{736\times 1}{0,95}=774,74\ W \qquad I_n=\frac{774,74}{3\times 220\times 0,90}=1,30\ A
$$

onde *cv* é a potência mecânica de eixo em cavalos-vapor, *η* o rendimento do motor,
*cos φ* o fator de potência e *V_f* = 220 V a tensão de fase.

| Máq. | Equipamento | Qtd | P_mec (W) | **P_absorvida (W)** | cos φ | **S (VA)** | **I_n (A)** | I_p ≈ 6·I_n (A) |
|---|---|--:|--:|--:|--:|--:|--:|--:|
| 1 | Motor 3~ 1 CV, η = 95 % | 4 | 736 | 736/0,95 = **774,74** | 0,90 | 860,82 | **1,30** | 7,8 |
| 2 | Motor 3~ 2 CV, η = 92 % | 2 | 1472 | 1472/0,92 = **1600,00** | 0,85 | 1882,35 | **2,85** | 17,1 |
| 3 | Aquecedor resistivo 3~ 3 kW, η = 100 % | 1 | 3000 | **3000,00** | 1,00 | 3000,00 | **4,55** | — |
| | **TOTAL CCM** | **7** | | **9 298,96 W** | | **10 208 VA** | **Σ 15,45 A** | |

## 4.7 CARGA INSTALADA TOTAL

| Grupo | S (VA) | cos φ | **P (W)** |
|---|--:|--:|--:|
| Iluminação | 2 520 | 0,70 | 1 764 |
| TUG | 10 600 | 0,80 | 8 480 |
| Tomadas altas de emergência | 1 000 | 0,80 | 800 |
| TUE (chuveiro + 3 ar-condicionados) | 10 105 | — | 9 850 |
| CCM (7 cargas do processo) | 10 208 | — | 9 299 |
| **CARGA INSTALADA TOTAL** | **34 433 VA** | | **30 193 W ≈ 30,19 kW** |

---

# 5. DIVISÃO EM CIRCUITOS TERMINAIS

**Critérios aplicados** (Mussoi 2024, §8, p. 30–31):
- iluminação separada de tomadas; máximo **8 pontos** por circuito;
- **circuito exclusivo** para cada TUE e para as tomadas da **Copa**;
- máximo **3 circuitos por eletroduto** (adotado) → `f_a = 0,70`;
- circuitos de motor: um circuito terminal por motor, saindo do CCM.

**25 circuitos terminais**, distribuídos em 3 quadros:

| Quadro | Local | Circuitos | S instalada | P instalada |
|---|---|--:|--:|--:|
| **QDT-E** | Dept. Técnico (junto ao vão de circulação) | 13 | 20 045 VA | 17 668 W |
| **QDT-P** | Produção, parede norte | 5 | 4 180 VA | 3 226 W |
| **CCM** | Produção, área das máquinas | 7 | 10 208 VA | 9 300 W |

---

# 6. QUADRO DE CARGAS — DIMENSIONAMENTO DOS CIRCUITOS TERMINAIS

Tabela completa no documento **Quadro de Cargas**.

**Parâmetros:** cobre / isolação PVC 70 °C · método de instalação **B1** (eletroduto embutido em
alvenaria nos escritórios; eletroduto aparente/eletrocalha na produção) ·
`f_t` = **1,00** (escritórios, 30 °C) e **0,87** (produção, 40 °C) · `f_a` = **0,70** (3 circuitos/eletroduto).

**Roteiro de cálculo.** A corrente de projeto de cada circuito resulta de

$$
I_B=\frac{S}{N_F\cdot V_f}
$$

onde *S* é a potência aparente do circuito, *N_F* o número de fases e *V_f* a tensão de
fase. A corrente de referência para entrada na tabela de capacidade de condução corrige
os efeitos de temperatura e de agrupamento:

$$
I_{ref}=\frac{I_B}{f_t\cdot f_a}
$$

A seção é a maior entre a obtida na NBR-5410, Tabela 36 (método B1) para I_ref e a
seção mínima normativa do tipo de circuito (1,5 mm² para iluminação, 2,5 mm² para
tomadas e 4,0 mm² para o chuveiro). A capacidade de condução efetiva do condutor
adotado vale

$$
I_Z=I_{tab}\cdot f_t\cdot f_a
$$

e o dispositivo de proteção é escolhido de modo a satisfazer simultaneamente

$$
I_B \leq I_N \leq I_Z
$$

A título de exemplo, o circuito E4 (TUG do Dept. Comercial, 1 400 VA, monofásico, em
ambiente a 30 °C, com três circuitos no mesmo eletroduto):

$$
I_B=\frac{1\,400}{1\times 220}=6,36\ A \qquad I_{ref}=\frac{6,36}{1,00\times 0,70}=9,09\ A
$$

### Resumo por circuito

| Circ. | Descrição | S (VA) | I_B (A) | **Seção** | I_Z (A) | **Disj.** | Curva |
|---|---|--:|--:|--:|--:|--:|:-:|
| E1 | Ilum. Comercial + Circulação | 440 | 2,00 | 1,5 mm² | 12,2 | 10 A | C |
| E2 | Ilum. Técnico + Reunião | 500 | 2,27 | 1,5 mm² | 12,2 | 10 A | C |
| E3 | Ilum. Copa, Almox. e Banheiros | 400 | 1,82 | 1,5 mm² | 12,2 | 10 A | C |
| E4 | TUG Dept. Comercial | 1400 | 6,36 | 2,5 mm² | 16,8 | 16 A | C |
| E5 | TUG Dept. Técnico | 1600 | 7,27 | 2,5 mm² | 16,8 | 16 A | C |
| E6 | TUG Reunião + Circulação | 1200 | 5,45 | 2,5 mm² | 16,8 | 16 A | C |
| E7 | **TUG Copa (exclusivo)** | 1800 | 8,18 | 2,5 mm² | 16,8 | 16 A | C |
| E8 | TUG Almoxarifado + Banheiros | 1800 | 8,18 | 2,5 mm² | 16,8 | 16 A | C |
| **E9** | **TUE Chuveiro 5000 W** | 5000 | 22,73 | **6 mm²** | 28,7 | **25 A** | **B** |
| E10 | TUE Ar-cond. Comercial 18 000 BTU | 1842 | 8,37 | 2,5 mm² | 16,8 | 16 A | C |
| E11 | TUE Ar-cond. Técnico 24 000 BTU | 2316 | 10,53 | 2,5 mm² | 16,8 | 16 A | C |
| E12 | TUE Ar-cond. Reunião 9 000 BTU | 947 | 4,30 | 2,5 mm² | 16,8 | 10 A | C |
| E13 | Tomadas altas emergência (escritórios) | 800 | 3,64 | 2,5 mm² | 16,8 | 10 A | C |
| P1 | Ilum. Produção — grupo 1 | 590 | 2,68 | 1,5 mm² | 10,7 | 10 A | C |
| P2 | Ilum. Produção — grupo 2 | 590 | 2,68 | 1,5 mm² | 10,7 | 10 A | C |
| P3 | TUG Produção — norte | 1400 | 6,36 | **4 mm²** | 19,5 | 16 A | C |
| P4 | TUG Produção — sul | 1400 | 6,36 | **4 mm²** | 19,5 | 16 A | C |
| P5 | Tomadas altas emergência (produção) | 200 | 0,91 | 2,5 mm² | 14,6 | 10 A | C |
| M1–M4 | Motores 1 CV 3~ (Máquina 1) | 861 ea | 1,30 | 2,5 mm² | 12,8 | 6 A | C |
| M5–M6 | Motores 2 CV 3~ (Máquina 2) | 1882 ea | 2,85 | 2,5 mm² | 12,8 | 6 A | C |
| R1 | Aquecedor resistivo 3 kW 3~ (Máquina 3) | 3000 | 4,55 | 2,5 mm² | 12,8 | 6 A | **B** |

> ✔ **Verificação `I_B ≤ I_N ≤ I_Z` atendida nos 25 circuitos.**

**Notas de dimensionamento:**
1. **P3 e P4 em 4 mm²** (e não 2,5 mm²): na produção, `f_t · f_a = 0,87 · 0,70 = 0,609`; com 2,5 mm²
   o `I_Z` cairia a 14,6 A, incompatível com o disjuntor de 16 A adotado para TUG de área
   industrial (onde se ligam ferramentas). A seção sobe para 4 mm² → `I_Z = 19,5 A` ✔.
2. **E9 (chuveiro) em 6 mm²**: o critério da capacidade de corrente exige `I_ref = 32,47 A`, que
   4 mm² (I_Z = 22,4 A) não atende. Adotado 6 mm², acima do mínimo de 4,0 mm² da apostila.
3. **Curva B** apenas para as cargas **puramente resistivas** (chuveiro E9 e aquecedor R1);
   **curva C** para iluminação LED (inrush capacitivo dos drivers), TUG e motores
   (Mussoi 2024, p. 51–52).
4. **Motores:** o disjuntor de 6 A é a proteção de **curto-circuito**; a proteção de **sobrecarga**
   é feita por **relé térmico** regulado em `I_n` (1,3 A nos de 1 CV; 2,9 A nos de 2 CV),
   conforme Mussoi p. 51.

---

# 7. EQUILÍBRIO DE FASES

Os 18 circuitos monofásicos são distribuídos entre R, S e T de modo a equilibrar as correntes.

**QDT-E** (Σ I_B = 91,10 A → ideal 30,37 A/fase):

| Fase | Circuitos | Σ I_B (A) | Desvio |
|---|---|--:|--:|
| **R** | E9 (22,73) + E1 (2,00) + E3 (1,82) + E12 (4,30) | **30,85** | +1,6 % |
| **S** | E11 (10,53) + E7 (8,18) + E5 (7,27) + E2 (2,27) | **28,25** | −7,0 % |
| **T** | E10 (8,37) + E8 (8,18) + E4 (6,36) + E6 (5,45) + E13 (3,64) | **32,00** | +5,4 % |

**QDT-P** (Σ I_B = 18,99 A → ideal 6,33 A/fase):

| Fase | Circuitos | Σ I_B (A) |
|---|---|--:|
| **R** | P3 | **6,36** |
| **S** | P4 | **6,36** |
| **T** | P1 (2,68) + P2 (2,68) + P5 (0,91) | **6,27** |

**CCM:** todos os 7 circuitos são trifásicos → equilíbrio automático.

---

# 8. CÁLCULO DA DEMANDA

A demanda é calculada pelo método composto (MUSSOI, 2024, §20.14): o setor
administrativo pelo método básico de fatores de demanda (§7.5) e o setor produtivo pelo
método industrial de fatores de utilização e simultaneidade (§20.9, §20.12 e §20.13).

Setor administrativo:

$$
D_{adm}=\sum (P_i\cdot FD_i)
$$

Setor produtivo (cargas do processo):

$$
D_{CCM}=\sum (P_{abs,i}\cdot F_{ut,i}\cdot F_{sim,i})
$$

Demanda total, potência aparente e corrente de dimensionamento da entrada:

$$
S_D=\frac{D_{total}}{\cos\,\varphi} \qquad I_D=\frac{S_D}{N_F\cdot V_f} \qquad I_{dim}=1,25\cdot I_D
$$

Com a demanda total de 25 169 W e fator de potência resultante de 0,95:

$$
S_D=\frac{25\,169}{0,95}=26\,494\ VA \qquad I_D=\frac{26\,494}{3\times 220}=40,14\ A \qquad I_{dim}=1,25\times 40,14=50,18\ A
$$

onde FD é o fator de demanda, F_ut o fator de utilização, F_sim o fator de
simultaneidade e 1,25 a margem de reserva adotada para o ramal de entrada.

## 8.1 Demanda do QDT-E (escritórios)

| Parcela | P instalada (W) | Fator | Fonte | **P demandada (W)** |
|---|--:|--:|---|--:|
| Iluminação | 938 | FD₁ = 1,00 | Mussoi p. 27 (comercial, ≤ 20 kW) | 938 |
| TUG | 6 240 | FD₁ = 1,00 | idem | 6 240 |
| Tomadas altas de emergência | 640 | FD₁ = 1,00 | idem | 640 |
| TUE (4 unidades) | 9 850 | **FD₂ = 0,76** | Mussoi Tab. 8, p. 27 (4 TUE) | 7 486 |
| | | | **D(QDT-E)** | **15 304 W** |

## 8.2 Demanda do QDT-P (produção)

| Parcela | P instalada (W) | Fator | Fonte | **P demandada (W)** |
|---|--:|--:|---|--:|
| Iluminação | 826 | F_ut = 1,00 | Mussoi Tab. 31, p. 84 | 826 |
| TUG | 2 240 | FD = 1,00 | Mussoi p. 27 (industrial) | 2 240 |
| Tomadas altas de emergência | 160 | FD = 1,00 | idem | 160 |
| | | | **D(QDT-P)** | **3 226 W** |

## 8.3 Demanda do CCM

`D = Σ (P_absorvida · F_ut · F_sim)` — F_ut da Tabela 31 (p. 84), F_sim da Tabela 30 (p. 84).

| Carga | Qtd | P_abs unit. (W) | F_ut | F_sim | **D (W)** | **Q (var)** |
|---|--:|--:|--:|--:|--:|--:|
| Motor 1 CV (3/4 a 2,5 cv) | 4 | 774,74 | 0,70 | 0,80 | **1 735,42** | 840,4 |
| Motor 2 CV (3/4 a 2,5 cv) | 2 | 1 600,00 | 0,70 | 0,85 | **1 904,00** | 1 179,8 |
| Aquecedor resistivo 3 kW | 1 | 3 000,00 | 1,00 | 1,00 | **3 000,00** | 0 |
| | | | | **D(CCM)** | **6 639,42 W** | **2 020,2** |

`S(CCM) = √(6639,4² + 2020,2²) = 6 940 VA` → **fp resultante = 0,957**
**Verificação cruzada:** FD do CCM = 6 639/9 299 = **0,714**, dentro da faixa **0,7–0,8** que a
Tabela 29 (p. 81) indica para grupos de 1 a 10 motores ✔ — os dois métodos convergem.

## 8.4 DEMANDA TOTAL DA INSTALAÇÃO

```
P_D = D(QDT-E) + D(QDT-P) + D(CCM)
    = 15 304 + 3 226 + 6 639          =  25 169 W  ≈  25,17 kW

S_D = P_D / cos φ = 25 169 / 0,95     =  26 494 VA ≈  26,49 kVA

I_D = S_D / (N_F · V_f) = 26 494/660  =  40,14 A

I_dim = 1,25 · I_D                    =  50,18 A
```

## 8.5 Verificação da restrição de demanda

| Grandeza | Valor | Limite | Situação |
|---|--:|--:|:-:|
| **Demanda de potência** | **25,17 kW** | ≤ 75 kW | ✔ **34 % do teto** |
| Carga instalada | 30,19 kW | ≤ 75 kW (Celesc 5.3.1 p/ BT) | ✔ |
| Tipo de fornecimento | Trifásico 4 fios, BT 220/380 V | 25–75 kW → trifásico BT | ✔ (Mussoi Tab. 9, p. 28) |

> Sobram **≈ 50 kW** de margem sob o teto — a instalação está folgada e poderia receber
> ampliações futuras sem mudar a categoria de fornecimento.

---

# 9. ALIMENTADORES (CIRCUITOS DE DISTRIBUIÇÃO)

`cos φ = 0,95` (Mussoi p. 41) · `f_a = 1,00` (cada alimentador em eletroduto próprio).

| Alimentador | P_D (W) | S_D (VA) | I_B (A) | I_dim (A) | f_t | I_ref (A) | **Seção** | I_Z (A) | **Disjuntor** |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| QGBT → **QDT-E** | 15 304 | 16 109 | 24,41 | 30,51 | 1,00 | 30,51 | **6 mm²** (3F+N+PE) | 36,0 | **32 A tripolar, curva C** |
| QGBT → **QDT-P** | 3 226 | 3 396 | 5,15 | 6,43 | 0,87 | 7,39 | **4 mm²** (3F+N+PE) | 24,4 | **20 A tripolar, curva C** |
| QGBT → **CCM** | — | — | **15,45** ⁽¹⁾ | 19,31 | 0,87 | 22,20 | **4 mm²** (3F+PE) | 24,4 | **20 A tripolar, curva C** |
| QM → **QGBT** | 25 169 | 26 494 | 40,14 | 50,18 | 1,00 | 50,18 | **16 mm²** (3F+N+PE) | 68,0 | **50 A tripolar, curva C** |

⁽¹⁾ **O alimentador do CCM é dimensionado SEM diversidade** — `Σ I_n = 4×1,30 + 2×2,85 + 4,55 = 15,45 A`,
com `F_s = 1,0` conforme Mussoi §20.15 (p. 92) — porque todas as máquinas podem operar
simultaneamente. A demanda diversificada (6,64 kW) é usada apenas no cálculo da **demanda total**
para a concessionária (§20.14).

**Condutor de proteção (PE)** — NBR-5410, tab. 58: S ≤ 16 mm² → PE = S.
**Condutor neutro** — igual à fase em todos os circuitos (S ≤ 25 mm², e há iluminação LED com
3ª harmônica > 15 % → NBR-5410, 6.2.6.2.3).

---

# 10. PADRÃO DE ENTRADA — CELESC N-321.0001

**Entrada na Tabela 01** (FL. 54/154), bloco *Trifásico 220/380 V*, pelas **duas** colunas:

| Grandeza do projeto | Valor | Categoria correspondente |
|---|--:|---|
| Carga total instalada | **30,19 kW** | 30 < C ≤ 42 → **C2** |
| Demanda | **26,49 kVA** | D ≤ 30 → C1 |

> **Adota-se a categoria mais exigente: C2** (regra da própria norma — entrar pelas duas colunas
> e adotar a maior). A carga instalada ultrapassa o limite de 30 kW da C1 por apenas 0,19 kW.

## Especificação do padrão de entrada — **CATEGORIA C2**

| Componente | Especificação |
|---|---|
| **Disjuntor geral do QM** | **63 A tripolar**, curva C, Icu ≥ 4,5 kA |
| **Ramal de entrada** | **16 mm² Cu** (3F+N) — neutro de mesma seção das fases (item 5.4.3.2 c) |
| **Ramal de conexão (aéreo, Celesc)** | 10 mm² Cu / 25 mm² Al — multiplexado |
| **Eletroduto de entrada** | **1 ½″ (DN 40)** aparente ou embutido |
| **Condutor de aterramento** | **16 mm² Cu** |
| **Eletrodo** | 1 haste Copperweld **5/8″ × 2400 mm** |
| **Caixa de medição** | **Kit postinho** — poste com caixa incorporada, caixa polifásica **CPP** (policarbonato) ou **CAP** (alumínio), 520 × 260 × 180 mm |
| **DPS no QM** | Classe II, **Uc = 275 V**, In = 20 kA (8/20 µs), condutor **6 mm²** *(sem SPDA)* |
| **Separação N/PE** | Na **barra de terra do QM** → a jusante o esquema é **TN-S** |
| **Altura de instalação** | Face superior da caixa **≤ 180 cm** do piso (item 5.4.8.3 g) |

**Localização do posto de medição.** O QM é posicionado na face externa da parede norte,
conforme a planta arquitetônica. A Celesc N-321.0001, item 5.4.8.4 c), exige que o posto
de medição situe-se no limite do terreno com a via pública, admitindo recuo de até 5 m
para unidades industriais com pátio frontal. Adota-se como condição de contorno que a
fachada norte confronta a via pública, ou que o recuo é inferior a 5 m. Eventual
alteração dessa condição implica apenas o reposicionamento do QM, sem reflexo no
dimensionamento dos condutores, das proteções ou da demanda.

---

# 11. PROTEÇÕES ESPECIAIS

## 11.1 DDR — proteção diferencial-residual do setor administrativo

| Parâmetro | Especificação | Fonte |
|---|---|---|
| Dispositivo | **DDR** (disjuntor diferencial-residual), não IDR | NBR-5410, 5.1.3.2.2; Mussoi p. 53 |
| Sensibilidade | **I_Δn = 30 mA** (alta sensibilidade) | NBR-5410, 5.1.3.2.1.1 |
| Corrente nominal | **40 A** (≥ I_B = 24,28 A do QDT-E) | Mussoi p. 53 |
| Polos | **4 polos (3F+N)** | NBR-5410, 6.3.3.2.5 |
| Tipo de onda | **Tipo A** (cargas eletrônicas de escritório) | Mussoi p. 55 |
| Posição | Na origem do QDT-E, **a jusante do disjuntor geral e do DPS** | Mussoi p. 54 |

**Ordem física no QDT-E:** alimentação 3F+N → disjuntor geral 32 A → DPS classe II → **DDR 4P 40 A 30 mA tipo A** → barramentos → circuitos terminais.

> **Verificação obrigatória:** a corrente de fuga total do quadro deve ser **< 15 mA** (50 % de I_Δn —
> Mussoi p. 56). Com muitos computadores, migrar para o arranjo em dois níveis: DR geral **300 mA
> tipo S** + DRs **30 mA** por grupo de circuitos (seletividade 300 ≥ 3 × 30 ✔).

## 11.2 DPS — proteção contra surtos do setor administrativo

| Parâmetro | Especificação | Fonte |
|---|---|---|
| Classe | **II** no QDT-E (edificação sem SPDA) | NBR-5410, 6.3.5.2.1 a); Celesc 5.4.10 a) |
| **U_c** | **275 V** | NBR-5410 tab. 49; Celesc 5.4.10 |
| **I_n** | **20 kA** (8/20 µs) | NBR-5410, 6.3.5.2.4 d); Celesc |
| **U_p** | **≤ 2,5 kV** | NBR-5410, 6.3.5.2.4 a), nota 1 |
| Esquema de ligação | **Conexão 2** — 4 DPS: L1-PE, L2-PE, L3-PE e N-PE | NBR-5410, 6.3.5.2.3 a) |
| Condutores | **6 mm² Cu**, comprimento total **a + b ≤ 0,5 m**, sem laços | Celesc 5.4.10; NBR-5410, 6.3.5.2.9 |
| Retaguarda | Disjuntor dedicado no ramal do DPS, conforme fabricante | NBR-5410, 6.3.5.2.5 |

## 11.3 Seletividade

| Nível | Disjuntor | Razão para o de jusante | Situação |
|---|--:|--:|---|
| QM (Celesc) | 63 A | 63/50 = 1,26 | parcial |
| QGBT geral | 50 A | 50/32 = 1,56 | parcial |
| QDT-E geral | 32 A | 32/25 (chuveiro) = 1,28 | parcial |
| QDT-P geral | 20 A | 20/16 = 1,25 | parcial |
| CCM geral | 20 A | 20/6 = 3,33 | ✔ **total** |

> **Declaração honesta:** a instalação apresenta **seletividade parcial** entre os níveis a montante,
> o que é o comportamento normal e esperado de cadeias com disjuntores termomagnéticos —
> a própria apostila intitula a Tabela 24 como *"Seletividade **parcial** entre disjuntores
> termomagnéticos usuais"* (p. 59). Obter seletividade total exigiria disjuntores de montante
> muito superdimensionados frente às correntes de projeto (ex.: 63 A a montante de um chuveiro
> de 25 A num quadro cuja corrente de projeto é 24 A), o que penalizaria a proteção contra
> sobrecarga dos próprios alimentadores. Onde a continuidade de serviço for crítica, a solução
> prescrita é o **disjuntor em caixa moldada com retardo de curto-circuito ajustável** no QGBT
> (Mussoi p. 95).

## 11.4 Aterramento

- Esquema **TN-C-S globalmente**: o condutor **PEN** chega ao QM, onde é **separado em N e PE**;
  a jusante do QM toda a instalação é **TN-S** (NBR-5410, 5.4.3.6).
- **BEP** (barramento de equipotencialização principal) no QM, ligado ao eletrodo de aterramento.
- **Eletrodo:** 1 haste Copperweld 5/8″ × 2400 mm (Celesc 5.4.11.1); condutor de aterramento **16 mm² Cu**.
- **Ligação equipotencial suplementar** nos Banheiros 1 e 2, interligando tubulações metálicas,
  estrutura do boxe e os condutores PE das tomadas e do chuveiro (NBR-5410, 5.1.2.2.3).

## 11.5 Circuitos de reserva (Mussoi §9, p. 32)

| Quadro | Circuitos usados | **Reserva mínima** |
|---|--:|--:|
| QDT-E | 13 | **4** (faixa 13–30 circuitos) |
| QDT-P | 5 | **2** |
| CCM | 7 | **3** (faixa 7–12 circuitos) |

---

# 12. COMANDOS E DISPOSITIVOS DE MANOBRA

| Exigência | Solução adotada | Local |
|---|---|---|
| **Interruptor paralelo** (mín. 1) | Par de interruptores **paralelos (three-way)** comandando as 6 luminárias da Produção, um junto à parede oeste e outro junto ao vão de passagem para os escritórios | Produção |
| **Sensor de presença** (mín. na circulação) | **2 sensores de presença** de teto, um em cada trecho da Circulação em "L" | Circulação |
| Demais comandos | Interruptor de 2 seções (Comercial, Técnico, Banheiro 2); interruptor simples (Reunião, Copa, Almoxarifado, Banheiro 1) | — |
| **Tomadas altas de emergência** | 10 tomadas 2P+T a 2,25 m, circuito próprio (E13 + P5) | todos os 9 ambientes |
| **DDR** | 4P, 40 A, 30 mA, tipo A | QDT-E |
| **DPS** | Classe II, 275 V, 20 kA | QDT-E (e classe II no QM) |
| **QM na parede externa** | Face externa da parede norte, x ≈ 4,0 m | conforme planta |
| **Um QDT para escritórios e outro para produção** | QDT-E e QDT-P | ✔ |
| **CCM na área de produção** | CCM junto às máquinas, IP54 | Produção |

---
