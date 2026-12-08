# A2 — DIMENSIONAMENTO DE CONDUTORES E ELETRODUTOS
## Metodologia do Prof. Fernando Luiz Rosa Mussoi (IFSC)

Fontes: MUSSOI (2024), *Instalações Elétricas*, 5ª ed. — §10 a §13 (p. 35–49);
ABNT NBR-5410:2004 — §6.2.5, §6.2.6, §6.2.7.

> **Nota sobre a extração:** a Tabela 16 da apostila (capacidade de condução de corrente) é
> uma imagem digitalizada e não pôde ser lida como texto. Ela é declaradamente uma cópia da
> **Tabela 36 da NBR-5410:2004** ("Fonte: Tabela 36 da NBR-5410:2004", p. 42), que **foi**
> transcrita diretamente da norma e conferida contra o exemplo resolvido da própria apostila
> (p. 42: 16 mm², PVC, B1, 2 condutores → 76 A ✔).

---

# 1. TIPOS DE CONDUTORES

## 1.1 Isolação e temperaturas características (NBR-5410, tab. 35)

| Isolação | Temp. máxima em **regime** | Temp. máxima em **sobrecarga** | Temp. máxima em **curto-circuito** |
|---|---|---|---|
| PVC (≤ 300 mm²) | 70 °C | 100 °C | 160 °C |
| PVC (> 300 mm²) | 70 °C | 100 °C | 140 °C |
| EPR | 90 °C | 130 °C | 250 °C |
| XLPE | 90 °C | 130 °C | 250 °C |

Temperaturas de referência das tabelas de corrente: **30 °C no ar** (linhas não subterrâneas)
e **20 °C no solo** (linhas subterrâneas) (Mussoi 2024, p. 36).

## 1.2 Material
- **Instalações residenciais:** só cobre (Mussoi 2024, p. 36).
- **Instalações comerciais:** alumínio permitido com S ≥ 50 mm², em locais de baixa densidade
  de ocupação e fácil fuga, com instalação por profissional qualificado. Proibido em locais
  de grande afluência de público (hotéis, casas de show, hospitais).
- **Instalações industriais:** alumínio permitido se, simultaneamente: S ≥ 16 mm²; instalação
  alimentada por transformador ou gerador próprio; instalação e manutenção qualificadas.

> **DECISÃO ADOTADA:** cobre em toda a instalação. O galpão não é alimentado por
> transformador próprio (entrada em BT pela Celesc), o que já elimina o alumínio pela regra
> industrial acima.

## 1.3 Tabela 11 — Padrão de cores dos condutores (Mussoi 2024, p. 36 / NBR-5410)

| Condutor | Cor padrão |
|---|---|
| **Neutro (N)** | **Azul-claro** |
| **Proteção PE (terra)** | **Verde** ou **verde-amarelo** |
| **Fase (F)** | Vermelho, preto, branco ou cinza |
| **Retorno** | Cor diferente da fase |

---

# 2. MANEIRAS DE INSTALAÇÃO — Tabela 12 (Mussoi 2024, p. 37–38)

| Nº | Descrição | Método de referência |
|---|---|---|
| 1 | Condutores isolados ou cabos unipolares em eletroduto de seção circular **embutido em parede termicamente isolante** | **A1** |
| 2 | Cabo multipolar em eletroduto de seção circular embutido em parede termicamente isolante | **A2** |
| 3 | Condutores isolados ou cabos unipolares em **eletroduto aparente** de seção circular sobre parede (ou espaçado dela menos de 30 % do diâmetro) | **B1** |
| 4 | Cabo multipolar em eletroduto aparente de seção circular sobre parede | **B2** |
| **7** | **Condutores isolados ou cabos unipolares em eletroduto de seção circular embutido em alvenaria** | **B1** |
| 8 | Cabo multipolar em eletroduto de seção circular embutido em alvenaria | B2 |
| 11 | Cabos unipolares ou multipolar **sobre parede** ou espaçado dela menos de 30 % do diâmetro | **C** |
| 11A | Cabos unipolares ou multipolar fixado diretamente no teto | C |
| 11B | Cabos unipolares ou multipolar afastado do teto mais de 30 % do diâmetro | C |
| 12 | Cabos unipolares ou multipolar em bandeja não-perfurada, perfilado ou prateleira | C |
| 13 / 14 | Cabos unipolares ou multipolar em **bandeja perfurada**, horizontal ou vertical | **E** (multipolar) / **F** (unipolares) |
| 16 / 21 / 23 | Cabos sobre suportes horizontais, **eletrocalha aramada** ou tela | E (multipolar) / F (unipolares) |
| 31–32 / 31A–32A | Condutores isolados ou cabos unipolares em **eletrocalha sobre parede** (percurso horizontal ou vertical) | **B1** (condutores isolados / unipolares) · **B2** (cabo multipolar) |
| 33 | Condutores isolados ou cabos unipolares em canaleta fechada embutida no piso | B1 |
| 34 | Cabo multipolar em canaleta fechada embutida no piso | B2 |

> **DECISÃO ADOTADA:**
> - **Escritórios** (Comercial, Técnico, Reunião, Copa, Almox, Banheiros, Circulação):
>   maneira **7 → método B1** (condutores isolados em eletroduto de PVC embutido em alvenaria/laje).
> - **Produção:** maneira **31 → método B1** (condutores isolados em eletrocalha/eletroduto
>   aparente sobre parede). Mantém-se **B1** também aqui, o que simplifica a consulta às tabelas.
> - **Ramal de entrada** (poste/QM → QGBT): eletroduto embutido, método **B1**.

---

# 3. CAPACIDADE DE CONDUÇÃO DE CORRENTE

## 3.1 Condutores de COBRE com isolação de **PVC** (70 °C)
NBR-5410:2004, Tabela 36 = Tabela 16 da apostila (p. 42).
Temperatura de referência: 30 °C no ar / 20 °C no solo.
`2` = 2 condutores carregados (circuito monofásico/bifásico) · `3` = 3 condutores carregados (trifásico).

| Seção (mm²) | A1-2 | A1-3 | A2-2 | A2-3 | **B1-2** | **B1-3** | B2-2 | B2-3 | C-2 | C-3 | D-2 | D-3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0,5 | 7 | 7 | 7 | 7 | 9 | 8 | 9 | 8 | 10 | 9 | 12 | 10 |
| 0,75 | 9 | 9 | 9 | 9 | 11 | 10 | 11 | 10 | 13 | 11 | 15 | 12 |
| 1 | 11 | 10 | 11 | 10 | 14 | 12 | 13 | 12 | 15 | 14 | 18 | 15 |
| **1,5** | 14,5 | 13,5 | 14 | 13 | **17,5** | **15,5** | 16,5 | 15 | 19,5 | 17,5 | 22 | 18 |
| **2,5** | 19,5 | 18 | 18,5 | 17,5 | **24** | **21** | 23 | 20 | 27 | 24 | 29 | 24 |
| **4** | 26 | 24 | 25 | 23 | **32** | **28** | 30 | 27 | 36 | 32 | 38 | 31 |
| **6** | 34 | 31 | 32 | 29 | **41** | **36** | 38 | 34 | 46 | 41 | 47 | 39 |
| **10** | 46 | 42 | 43 | 39 | **57** | **50** | 52 | 46 | 63 | 57 | 63 | 52 |
| **16** | 61 | 56 | 57 | 52 | **76** | **68** | 69 | 62 | 85 | 76 | 81 | 67 |
| **25** | 80 | 73 | 75 | 68 | **101** | **89** | 90 | 80 | 112 | 96 | 104 | 86 |
| **35** | 99 | 89 | 92 | 83 | **125** | **110** | 111 | 99 | 138 | 119 | 125 | 103 |
| **50** | 119 | 108 | 110 | 99 | **151** | **134** | 133 | 118 | 168 | 144 | 148 | 122 |
| **70** | 151 | 136 | 139 | 125 | **192** | **171** | 168 | 149 | 213 | 184 | 183 | 151 |
| **95** | 182 | 164 | 167 | 150 | **232** | **207** | 201 | 179 | 258 | 223 | 216 | 179 |
| **120** | 210 | 188 | 192 | 172 | **269** | **239** | 232 | 206 | 299 | 259 | 246 | 203 |
| **150** | 240 | 216 | 219 | 196 | **309** | **275** | 265 | 236 | 344 | 299 | 278 | 230 |
| **185** | 273 | 245 | 248 | 223 | **353** | **314** | 300 | 268 | 392 | 341 | 312 | 258 |
| **240** | 321 | 286 | 291 | 261 | **415** | **370** | 351 | 313 | 461 | 403 | 361 | 297 |

## 3.2 Condutores de COBRE com isolação de **EPR ou XLPE** (90 °C)
NBR-5410:2004, Tabela 37. Mesmas temperaturas de referência.

| Seção (mm²) | A1-2 | A1-3 | A2-2 | A2-3 | **B1-2** | **B1-3** | B2-2 | B2-3 | C-2 | C-3 | D-2 | D-3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0,5 | 10 | 9 | 10 | 9 | 12 | 10 | 11 | 10 | 12 | 11 | 14 | 12 |
| 0,75 | 12 | 11 | 12 | 11 | 15 | 13 | 15 | 13 | 16 | 14 | 18 | 15 |
| 1 | 15 | 13 | 14 | 13 | 18 | 16 | 17 | 15 | 19 | 17 | 21 | 17 |
| **1,5** | 19 | 17 | 18,5 | 16,5 | **23** | **20** | 22 | 19,5 | 24 | 22 | 26 | 22 |
| **2,5** | 26 | 23 | 25 | 22 | **31** | **28** | 30 | 26 | 33 | 30 | 34 | 29 |
| **4** | 35 | 31 | 33 | 30 | **42** | **37** | 40 | 35 | 45 | 40 | 44 | 37 |
| **6** | 45 | 40 | 42 | 38 | **54** | **48** | 51 | 44 | 58 | 52 | 56 | 46 |
| **10** | 61 | 54 | 57 | 51 | **75** | **66** | 69 | 60 | 80 | 71 | 73 | 61 |
| **16** | 81 | 73 | 76 | 68 | **100** | **88** | 91 | 80 | 107 | 96 | 95 | 79 |
| **25** | 106 | 95 | 99 | 89 | **133** | **117** | 119 | 105 | 138 | 119 | 121 | 101 |
| **35** | 131 | 117 | 121 | 109 | **164** | **144** | 146 | 128 | 171 | 147 | 146 | 122 |
| **50** | 158 | 141 | 145 | 130 | **198** | **175** | 175 | 154 | 209 | 179 | 173 | 144 |
| **70** | 200 | 179 | 183 | 164 | **253** | **222** | 221 | 194 | 269 | 229 | 213 | 178 |
| **95** | 241 | 216 | 220 | 197 | **306** | **269** | 265 | 233 | 328 | 278 | 252 | 211 |
| **120** | 278 | 249 | 253 | 227 | **354** | **312** | 305 | 268 | 382 | 322 | 287 | 240 |
| **150** | 318 | 285 | 290 | 259 | **407** | **358** | 349 | 307 | 441 | 371 | 324 | 271 |
| **185** | 362 | 324 | 329 | 295 | **464** | **408** | 395 | 348 | 506 | 424 | 363 | 304 |
| **240** | 424 | 380 | 386 | 346 | **546** | **481** | 462 | 407 | 599 | 500 | 419 | 351 |

---

# 4. FATOR DE TEMPERATURA (f_t)
Tabela 13 (Mussoi 2024, p. 40) — adaptada da Tabela 40 da NBR-5410:2004.

| Temp. **ambiente** (°C) | PVC | EPR/XLPE | | Temp. do **solo** (°C) | PVC | EPR/XLPE |
|---|---|---|---|---|---|---|
| 10 | 1,22 | 1,15 | | 10 | 1,10 | 1,07 |
| 15 | 1,17 | 1,12 | | 15 | 1,05 | 1,04 |
| 20 | 1,12 | 1,08 | | 20 | 1,00 | 1,00 |
| 25 | 1,06 | 1,04 | | 25 | 0,95 | 0,96 |
| **30** | **1,00** | **1,00** | | 30 | 0,89 | 0,93 |
| **35** | **0,94** | **0,96** | | 35 | 0,84 | 0,89 |
| **40** | **0,87** | **0,91** | | 40 | 0,77 | 0,85 |
| 45 | 0,79 | 0,87 | | 45 | 0,71 | 0,80 |
| 50 | 0,71 | 0,82 | | 50 | 0,63 | 0,76 |
| 55 | 0,61 | 0,76 | | 55 | 0,55 | 0,71 |
| 60 | 0,50 | 0,71 | | 60 | 0,45 | 0,65 |
| 65 | – | 0,65 | | 65 | – | 0,60 |
| 70 | – | 0,58 | | 70 | – | 0,53 |
| 75 | – | 0,50 | | 75 | – | 0,46 |
| 80 | – | 0,41 | | 80 | – | 0,38 |

> **ESTE PROJETO:** escritórios a 30 °C → **f_t = 1,00**. Produção a 40 °C → **f_t = 0,87 (PVC)**.

---

# 5. FATOR DE AGRUPAMENTO (f_a)
Tabela 14 (Mussoi 2024, p. 40) — adaptada da Tabela 42 da NBR-5410:2004.

| Conduto elétrico | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9–11 | 12–15 | 16–19 | ≥20 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **Em eletrodutos, ao ar livre ou sobre superfície** | 1,00 | **0,80** | **0,70** | **0,65** | 0,60 | 0,57 | 0,54 | 0,52 | 0,50 | 0,45 | 0,41 | 0,38 |
| Camada única sobre parede, piso, bandeja não perfurada ou prateleira | 1,00 | 0,85 | 0,79 | 0,75 | 0,73 | 0,72 | 0,72 | 0,71 | 0,70 | 0,70 | 0,70 | 0,70 |
| Camada única em bandeja perfurada | 1,00 | 0,88 | 0,82 | 0,77 | 0,75 | 0,73 | 0,73 | 0,72 | 0,72 | 0,72 | 0,72 | 0,72 |

**Notas (Mussoi, p. 40):**
- O nº de circuitos é lido **na planta elétrica**, contando o **máximo** de circuitos que
  compartilham o mesmo conduto em qualquer trecho.
- Podem-se **omitir do agrupamento** os circuitos carregados com correntes inferiores a **30 %**
  da capacidade do condutor (COTRIM, 2009).
- Se a distância horizontal entre cabos adjacentes for maior que o dobro do diâmetro externo,
  **não se aplica** fator de redução (NBR-5410, tab. 42, nota 2).

---

# 6. ROTEIRO — CRITÉRIO DA CAPACIDADE DE CORRENTE (§11.3, p. 41–42)

**Para CADA circuito (terminal, de distribuição ou de alimentação):**

1. **Identificar a maneira de instalação** (Tabela 12) → obter o método de referência (A1, B1, C…).
2. **Definir tipo de condutor e isolação** (cobre / PVC ou EPR-XLPE).
3. **Calcular a potência ativa total do circuito** `P_circ` (W), somando as potências ativas dos pontos.
4. **Calcular a corrente nominal do circuito** — fórmula literal da apostila (Mussoi 2024, p. 41):

   > **I_circ = S_circ / (N_F · V) = P_circ / (N_F · V · cos φ)**

   onde `N_F` é o **número de fases** do circuito e `V` é a **tensão de fase** (220 V neste projeto):
   - Monofásico (F+N): `N_F = 1` → `I_circ = S_circ / 220`
   - Bifásico (F+F): `N_F = 2` → `I_circ = S_circ / 440`
   - Trifásico (3F ou 3F+N): `N_F = 3` → `I_circ = S_circ / 660`

   > **Nota:** para o caso trifásico, `3 · V_fase = 3 · 220 = 660` é numericamente equivalente
   > (diferença de 0,3 %) à forma clássica `√3 · V_linha = 1,732 · 380 = 658,2`. **Adota-se a
   > forma da apostila (N_F · V_fase)** em todo o projeto, por coerência com o professor.

   Fatores de potência a adotar quando não conhecidos (Mussoi 2024, p. 41 e p. 25):
   - **Circuitos de iluminação LED ou fluorescente: `cos φ = 0,5 ~ 0,7`** → **adotado 0,7**
   - Lâmpadas incandescentes / mistas: `cos φ = 1,0` (Tabela 6, p. 26)
   - **Circuitos TUG: `cos φ = 0,8`**
   - **Circuitos TUE: fator de potência do próprio equipamento** exclusivo do circuito
   - **Circuitos de alimentação/distribuição: `cos φ = 0,95`** ou a critério do projetista

5. **Fator de temperatura** `f_t` (Tabela 13), se T ≠ 30 °C no ar ou ≠ 20 °C no solo.
6. **Fator de agrupamento** `f_a` (Tabela 14), se houver circuitos agrupados no mesmo conduto.
7. **Corrente de referência:**

   > **I_ref = I_circ / (f_t · f_a)**

   (Se não houver fatores de correção, `I_ref = I_circ`.)

8. **Escolher a seção** na tabela do item 3 deste documento, de modo que:

   > **I_condutor > I_ref**  (capacidade **imediatamente superior**)

9. **Verificar a seção mínima** normativa (item 8 abaixo). Se a seção obtida for menor, **adotar a mínima**.
10. **Repetir para cada circuito da instalação.**

### Exemplo resolvido da apostila (p. 42) — gabarito
> Circuito terminal monofásico, 220 V, S = 9900 VA, cos φ = 0,8, agrupado a **outros dois**
> circuitos (→ 3 circuitos), eletroduto de PVC embutido em alvenaria, ambiente a 35 °C, cobre/PVC.
>
> - `I_circ = 9900 / 220 = 45 A`
> - `f_t = 0,94` (35 °C, PVC) ; `f_a = 0,70` (3 circuitos)
> - `I_ref = 45 / (0,94 · 0,70) = 68,34 A`
> - Cobre/PVC, **B1**, 2 condutores carregados → **16 mm² (76 A)**, pois 76 > 68,34 ✔

---

# 7. CRITÉRIO DA QUEDA DE TENSÃO (§12, p. 43–45)

## 7.1 Limites da NBR-5410 (Mussoi 2024, p. 43)
- **Alimentação em Baixa Tensão: 5 %** (do ponto de entrega até qualquer ponto de utilização)
- **Circuitos terminais**, do quadro de distribuição terminal até os pontos de utilização: **≤ 4 %**
- **Partida de motores: ≤ 10 %** da tensão nominal
- Alimentação em Alta Tensão: 7 % (a partir dos terminais de BT do transformador)

## 7.2 Método
Calcula-se a **queda de tensão unitária admissível** do circuito:

> **QT_adm = (QT%max · V) / (0,1 · ℓ · I_circ)**   [V/A·km]

onde `QT%max` = limite percentual (4 ou 5); `V` = tensão nominal eficaz **de fase** (V);
`ℓ` = comprimento do trecho (m); `I_circ` = corrente do circuito (A).

Escolhe-se na Tabela 17 a seção cujo **QT_cond** seja o valor **imediatamente inferior** a QT_adm:

> **QT_cond < QT_adm**

## 7.3 Tabela 17 — Queda de tensão dos condutores (QT_cond), em **V/A·km**
(Mussoi 2024, p. 44–45. Fonte: Pirelli)

| Seção (mm²) | Eletroduto/eletrocalha **MAGNÉTICO** mono e trifásico, FP 0,8 | idem, FP 0,95 | **NÃO-MAGNÉTICO** monofásico, FP 0,8 | mono, FP 0,95 | **NÃO-MAGNÉTICO** trifásico, FP 0,8 | trif., FP 0,95 |
|---|---|---|---|---|---|---|
| **1,5** | 23 | 27,4 | 23,3 | 27,6 | **20,2** | 23,9 |
| **2,5** | 14 | 16,8 | 14,3 | 16,9 | **12,4** | 14,7 |
| **4** | 9,0 | 10,5 | 8,96 | 10,6 | **7,79** | 9,15 |
| **6** | 5,87 | 7,00 | 6,03 | 7,07 | **5,25** | 6,14 |
| **10** | 3,54 | 4,20 | 3,63 | 4,23 | **3,17** | 3,67 |
| **16** | 2,27 | 2,70 | 2,32 | 2,68 | **2,03** | 2,33 |
| **25** | 1,50 | 1,72 | **1,51** | 1,71 | **1,33** | 1,49 |
| **35** | 1,12 | 1,25 | 1,12 | 1,25 | **0,98** | 1,09 |
| **50** | 0,86 | 0,95 | 0,85 | 0,94 | **0,76** | 0,82 |
| **70** | 0,64 | 0,67 | 0,62 | 0,67 | **0,55** | 0,59 |
| **95** | 0,50 | 0,51 | 0,48 | 0,50 | **0,43** | 0,44 |
| **120** | 0,42 | 0,42 | 0,40 | 0,41 | **0,36** | 0,36 |
| **150** | 0,37 | 0,35 | 0,35 | 0,34 | **0,31** | 0,30 |
| **185** | 0,32 | 0,30 | 0,30 | 0,29 | **0,27** | 0,25 |
| **240** | 0,29 | 0,25 | 0,26 | 0,24 | **0,23** | 0,21 |
| 300 | 0,27 | 0,22 | 0,23 | 0,20 | 0,21 | 0,18 |
| 400 | 0,24 | 0,20 | 0,21 | 0,17 | 0,19 | 0,15 |
| 500 | 0,23 | 0,19 | 0,19 | 0,16 | 0,17 | 0,14 |

> **Eletroduto de PVC = material NÃO-MAGNÉTICO** → usar as 4 colunas da direita.
> Eletroduto de aço = material magnético → usar as 2 colunas da esquerda.

### Exemplo resolvido da apostila (p. 45) — gabarito
> Mesmo circuito do exemplo anterior (mono, 220 V, 9900 VA, FP 0,8), agora a **90 m** do quadro.
> - `I_circ = 45 A`; circuito terminal → `QT%max = 4 %`
> - `QT_adm = (4 · 220) / (0,1 · 90 · 45) = 880 / 405 = 2,17 V/A·km`
> - Tabela 17, coluna PVC (não-magnético) / monofásico / FP 0,8 → **25 mm²** (1,51 V/A·km),
>   valor imediatamente inferior a 2,17 ✔
> - **Conclusão:** o critério de capacidade de corrente dava 16 mm², mas a queda de tensão
>   exige **25 mm²**. **Adota-se sempre a MAIOR das duas seções.**

---

# 8. SEÇÕES MÍNIMAS, NEUTRO E CONDUTOR DE PROTEÇÃO

## 8.1 Tabela 15 — Seção mínima dos condutores de cobre isolados (Mussoi 2024, p. 42 / NBR-5410 tab. 47)

| Tipo de circuito | Seção mínima (mm²) |
|---|---|
| **Iluminação** | **1,5** |
| **Tomadas (TUG e TUE)** | **2,5** |
| **Chuveiros** | **4,0** |
| Alimentação de equipamentos com cabos flexíveis | 0,75 |
| Sinalização e controle | 0,5 |
| Sinalização e controle em equipamentos eletrônicos | 0,1 |

> Pela NBR-5410 (tab. 47) os **circuitos de tomadas são considerados circuitos de força**,
> logo 2,5 mm² Cu. Note que a apostila destaca **4,0 mm² para chuveiros** — é uma exigência
> adicional do professor e **será respeitada** no circuito do chuveiro de 5000 W.

## 8.2 Condutor NEUTRO (NBR-5410 §6.2.6.2 / Mussoi p. 41)
- **Até 25 mm² → S_neutro = S_fase.**
- Acima de 25 mm², em circuito trifásico presumivelmente equilibrado, com 3ª harmônica ≤ 15 %
  e neutro protegido contra sobrecorrentes, o neutro pode ser reduzido (tab. 48).
- **O condutor neutro não pode ser comum a mais de um circuito** (§6.2.6.2.1).
- Se a taxa de 3ª harmônica e múltiplos for **> 15 %**, o neutro **não pode** ser menor que a fase.
  → Relevante aqui: circuitos de **iluminação a descarga/LED** geram 3ª harmônica.
  **DECISÃO: neutro = fase em todos os circuitos do projeto.**

## 8.3 Condutor de PROTEÇÃO — PE (NBR-5410 tab. 58)

| Seção da fase S (mm²) | Seção mínima do PE (mm²) |
|---|---|
| S ≤ 16 | **S** |
| 16 < S ≤ 35 | **16** |
| S > 35 | **S / 2** |

- PE que **não** esteja no mesmo conduto que as fases: mínimo **2,5 mm² Cu** com proteção
  mecânica, ou **4 mm² Cu** sem proteção mecânica (§6.4.3.1.4).
- Um PE pode ser comum a vários circuitos, desde que instalado no mesmo conduto e dimensionado
  pela **maior** seção de fase desses circuitos (§6.4.3.1.5).

---

# 9. PROTEÇÃO CONTRA SOBRECARGA — condição de coordenação

Para todo circuito deve valer simultaneamente:

> **I_B ≤ I_N ≤ I_Z**   e   **I_2 ≤ 1,45 · I_Z**

- `I_B` — corrente de projeto do circuito (= I_circ)
- `I_N` — corrente nominal do dispositivo de proteção (disjuntor)
- `I_Z` — capacidade de condução de corrente do condutor **já corrigida** por f_t e f_a
- `I_2` — corrente convencional de atuação do dispositivo (para disjuntores termomagnéticos
  conforme IEC 60898, `I_2 = 1,45 · I_N`, de modo que a segunda condição fica automaticamente
  satisfeita quando `I_N ≤ I_Z`)

> **Atenção:** `I_Z` a comparar é o valor da tabela **multiplicado** por `f_t · f_a`,
> e não o valor bruto de tabela.

---

# 10. DIMENSIONAMENTO DOS ELETRODUTOS (§13, p. 46–49)

## 10.1 Tabela 18 — Limite de ocupação dos eletrodutos (NBR-5410)

| Nº de condutores | 1 | 2 | 3 ou mais |
|---|---|---|---|
| **Limite de ocupação** | **53 %** | **31 %** | **40 %** |

## 10.2 Área ocupada por condutor
> **A_cond = π · (D_cond)² / 4**
onde `D_cond` é o diâmetro **externo** do condutor, incluindo a isolação (mm).

## 10.3 Tabela 19 — Área total e útil dos eletrodutos de PVC rígido (Mussoi 2024, p. 48)

| Bitola nominal (mm) | Diâmetro interno (mm) | Área total (mm²) | Útil 1 condutor 53 % (mm²) | Útil 2 condutores 31 % (mm²) | Útil 3+ condutores 40 % (mm²) |
|---|---|---|---|---|---|
| **20** | 16,0 | 201,1 | 106,6 | 62,3 | **80,4** |
| **25** | 21,0 | 346,4 | 183,6 | 107,4 | **138,6** |
| **32** | 26,8 | 564,1 | 299,0 | 174,9 | **225,6** |
| **40** | 35,0 | 962,1 | 509,9 | 298,3 | **384,8** |
| **50** | 39,8 | 1244,1 | 659,4 | 385,7 | **497,6** |
| **60** | 50,2 | 1979,2 | 1049,0 | 613,6 | **791,7** |

## 10.4 Tabela 20 — Área de ocupação de cada condutor com isolação de PVC (p. 48, fonte foxlux)

**Cabo flexível — isolação PVC**

| Seção (mm²) | Ø externo (mm) | Área (mm²) | | Seção (mm²) | Ø externo (mm) | Área (mm²) | | Seção (mm²) | Ø externo (mm) | Área (mm²) |
|---|---|---|---|---|---|---|---|---|---|---|
| 1,5 | 3,0 | 7,1 | | 16 | 6,9 | 37,4 | | 95 | 15,0 | 177,0 |
| 2,5 | 3,7 | 10,7 | | 25 | 8,5 | 56,4 | | 120 | 16,5 | 214,0 |
| 4 | 4,2 | 13,8 | | 35 | 9,5 | 71,0 | | 150 | 18,5 | 269,0 |
| 6 | 4,8 | 18,1 | | 50 | 11,5 | 104,0 | | 185 | 20,5 | 330,0 |
| 10 | 5,9 | 27,3 | | 70 | 13,5 | 133,0 | | 240 | 23,5 | 434,0 |

**Condutor rígido — isolação PVC**

| Seção (mm²) | Ø externo (mm) | Área (mm²) |
|---|---|---|
| 1,5 | 2,8 | 6,2 |
| 2,5 | 3,4 | 9,1 |
| 4 | 3,9 | 11,9 |
| 6 | 4,4 | 15,2 |
| 10 | 5,6 | 24,6 |

## 10.5 Tabela 21 — Nº máximo de condutores de MESMA seção em eletroduto de PVC
(Mussoi 2024, p. 49. Fonte: Niskier, 1992) — **método prático, o que usaremos.**
Valores = **bitola nominal do eletroduto (mm)**.

| Seção do condutor (mm²) | 2 cond. | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|
| **1,5** | 16 | 16 | 16 | 16 | 16 | 16 | 20 | 20 | 20 |
| **2,5** | 16 | 16 | 16 | 20 | 20 | 20 | 20 | 25 | 25 |
| **4** | 16 | 16 | 20 | 20 | 20 | 25 | 25 | 25 | 25 |
| **6** | 16 | 20 | 20 | 25 | 25 | 25 | 25 | 32 | 32 |
| **10** | 20 | 20 | 25 | 25 | 32 | 32 | 32 | 40 | 40 |
| **16** | 20 | 25 | 25 | 32 | 32 | 40 | 40 | 40 | 40 |
| **25** | 25 | 32 | 32 | 40 | 40 | 40 | 50 | 50 | 50 |
| **35** | 25 | 32 | 40 | 40 | 50 | 50 | 50 | 50 | 60 |
| **50** | 32 | 40 | 40 | 50 | 50 | 60 | 60 | 60 | 70 |
| **70** | 40 | 40 | 50 | 50 | 60 | 60 | 75 | 75 | 75 |
| **95** | 40 | 50 | 60 | 60 | 75 | 75 | 75 | 85 | 85 |
| **120** | 50 | 50 | 60 | 75 | 75 | 75 | 85 | 85 | — |
| **150** | 50 | 60 | 75 | 75 | 85 | 85 | — | — | — |
| **185** | 50 | 75 | 75 | 85 | 85 | — | — | — | — |
| **240** | 60 | 75 | 85 | — | — | — | — | — | — |

> **Observação da apostila (p. 48):** quando todos os condutores do eletroduto tiverem a mesma
> bitola, usar a Tabela 21 diretamente. **Se não tiverem a mesma bitola, considerar todos com a
> MAIOR bitola.**
>
> **Diâmetro mínimo de eletroduto adotado no projeto: 20 mm (½")** — embora a Tabela 21 admita
> 16 mm, a prática de obra e a maioria das normas de concessionária adotam 20 mm como mínimo.

## 10.6 Tabela 22 — Equivalência de eletrodutos em polegadas (p. 49)

| mm | 16 | 20 | 25 | 32 | 40 | 50 | 60 | 75 | 85 |
|---|---|---|---|---|---|---|---|---|---|
| pol | 3/8" | 1/2" | 3/4" | 1" | 1 1/4" | 1 1/2" | 2" | 2 1/2" | 3" |

---

# RESUMO OPERACIONAL — fluxograma de 8 passos para dimensionar qualquer circuito

```
 [1] Levantar P_circ (W) do circuito e o cos φ
     (ilum. LED 0,7 | TUG 0,8 | TUE = do equipamento | distribuição 0,95)
      ↓
 [2] S_circ = P_circ / cos φ   →   I_B (=I_circ) = S_circ / (N_F · V_fase):
        mono   (N_F=1):  I_B = S/220
        bifás. (N_F=2):  I_B = S/440
        trif.  (N_F=3):  I_B = S/660
      ↓
 [3] Método de instalação (Tab. 12) → B1 neste projeto
     f_t (Tab. 13): escritório 30 °C=1,00 | produção 40 °C=0,87
     f_a (Tab. 14): contar circuitos no mesmo eletroduto
      ↓
 [4] I_ref = I_B / (f_t · f_a)
      ↓
 [5] CRITÉRIO DA CORRENTE: na tabela do item 3, coluna B1-2 (mono)
     ou B1-3 (trif), achar S1 com I_condutor > I_ref
      ↓
 [6] CRITÉRIO DA QUEDA DE TENSÃO:
     QT_adm = (QT%max · V)/(0,1 · ℓ · I_B)
     na Tabela 17 achar S2 com QT_cond < QT_adm
      ↓
 [7] S3 = seção mínima normativa (ilum. 1,5 | tomadas 2,5 | chuveiro 4,0)
     S_ADOTADA = MAIOR(S1, S2, S3)
      ↓
 [8] Proteção: I_Z = I_tabela(S_adotada) · f_t · f_a
     escolher disjuntor com  I_B ≤ I_N ≤ I_Z
     Neutro = fase (até 25 mm²) | PE pela Tab. 58
     Eletroduto pela Tabela 21 (nº de condutores × maior bitola)
```

---

## PENDÊNCIAS / CONFERÊNCIAS
1. A Tabela 16 da apostila é imagem; os valores aqui vêm da **NBR-5410 tab. 36 e 37**
   (fonte declarada pela própria apostila) e foram conferidos contra os dois exemplos
   resolvidos das p. 42 e 45 — ambos batem.
2. Diâmetro externo do condutor rígido de 1,5 mm² (Tab. 20) foi inferido da área (6,2 mm²
   → Ø 2,8 mm), pois o texto extraído estava embaralhado nessa célula. Não afeta o projeto,
   porque usaremos a **Tabela 21** (método prático) para os eletrodutos.
3. Comprimentos `ℓ` de cada circuito só poderão ser medidos após o traçado dos eletrodutos
   na planta (Fase 3) — a verificação de queda de tensão será refeita ao final.
