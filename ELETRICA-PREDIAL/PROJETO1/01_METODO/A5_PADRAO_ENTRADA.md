# A5 — PADRÃO DE ENTRADA DA CONCESSIONÁRIA (CELESC)

**Projeto:** Galpão industrial de 180 m², Santa Catarina — atendimento BT 380/220 V trifásico a 4 fios.

**Fonte principal:** CELESC D — Norma Técnica **N-321.0001 — Fornecimento de Energia Elétrica em Baixa Tensão**, revisão de **dezembro de 2025** (aprovada pela RES. DCL nº 143/2025 – 12/11/2025), 154 folhas.
**Fontes secundárias:** CELESC — *Manual Simplificado do Padrão de Entrada de Energia Elétrica* (26 p.); MUSSOI, F. L. R. *Projetos de Instalações Elétricas Prediais*, 5ª ed. (em elaboração), 2024.

> **Convenção de citação:** as páginas da N-321.0001 são citadas como "FL. XX/154", que é exatamente o número da folha impressa no rodapé de cada página e coincide com a página do PDF.

> **AVISO DE VERSÃO:** o Mussoi (2024) cita a norma como "**E**-321.0001" e reproduz no Anexo C uma versão **anterior** da tabela. A norma vigente é **N**-321.0001 (rev. dez/2025). **Onde houver divergência, prevalecem os números da N-321.0001 transcritos neste documento.**

---

## 1. CLASSIFICAÇÃO DO FORNECIMENTO

### 1.1 Limite de fornecimento em BT (crítico para o projeto)

> "É conectada em baixa tensão de distribuição a unidade consumidora com **carga e potência de geração instaladas iguais ou menores que 75 kW**."
> — (N-321.0001, item **5.3.1**, FL. 26/154)

O critério pode ser excepcionado por conveniência técnica e econômica do subsistema (item **5.3.1.1**, FL. 26/154).

**Exceção que permite BT acima de 75 kW** (item **5.2.2.8** — "Carga Instalada Superior a 75 kW", FL. 25/154):
a unidade consumidora com carga instalada **> 75 kW pode ser atendida em BT** desde que, cumulativamente:
- a) a corrente da proteção geral **não ultrapasse 175 A**;
- b) haja conveniência técnica para a Celesc D;
- c) haja solicitação ou anuência do interessado.
*Nota do item:* devem ser preenchidos os documentos da I-321.0027, e o interessado deve apresentar **estudo de cálculo da demanda por profissional habilitado + Documento de Responsabilidade Técnica**.

**Acima de 75 kW sem enquadrar na exceção → média/alta tensão**, com transformador exclusivo, regida pela **N-321.0002 – Fornecimento de Energia Elétrica em Tensão Primária** (N-321.0001, item **6.1 Consultas**, FL. 51/154). O Mussoi cita a norma "NT-01AT da CELESC" para AT (Mussoi 2024, §4, p. 14) — nomenclatura antiga; a norma vigente de MT é a **N-321.0002**.

> **CONCLUSÃO PARA O PROJETO:** manter **carga instalada ≤ 75 kW** garante o enquadramento em BT sem necessidade de justificativa. Com demanda de 30 a 75 kW, o projeto fica confortavelmente em BT trifásica 220/380 V.

### 1.2 Tipos de fornecimento (item 5.3.2, FL. 26–27/154)

| Item | Tipo | Tensão | Faixa de **carga instalada** | Observação |
|---|---|---|---|---|
| 5.3.2.1 | Monofásico a 2 fios | 220 V | até **13 kW** | — |
| 5.3.2.2 | Bifásico a 3 fios | 220/380 V | **> 13 e ≤ 25 kW** | ou que possua equipamento bifásico |
| **5.3.2.3** | **Trifásico a 4 fios** | **220/380 V** | **> 25 e ≤ 75 kW** | **ou desde que possua equipamento trifásico, independentemente do valor da carga instalada** |
| 5.3.2.4 | Monofásico a 3 fios | 220/440 V | até 50 kW ou que necessite 440 V | limitado a 50 kVA de transformação e disjuntor geral máx. 100 A |
| 5.3.2.5 | Trifásico a 3 fios | 220 V sem neutro | apenas reforma de instalações existentes | usar Tabela 2 e já instalar o neutro |

> **APLICAÇÃO DIRETA:** nosso galpão tem **motores trifásicos (1 CV e 2 CV)**. Pelo item 5.3.2.3, isso **por si só já justifica o fornecimento trifásico a 4 fios em 220/380 V**, independentemente da carga — não é preciso "chegar" aos 25 kW para pedir trifásico.

### 1.3 Considerações sobre o fornecimento (item 5.3.3, FL. 27–28/154)

- **5.3.3.1** — a classificação do tipo de fornecimento é avaliada na solicitação de conexão nova, **conforme carga instalada declarada, em kW**.
- **5.3.3.2** — se o consumidor pedir bi/trifásico sem carga ou equipamento que comprove a necessidade, arca com a diferença do custo do medidor e da adequação da rede.
- **5.3.3.4** — condutores, eletrodutos, proteção geral, postes e conectores **devem ser dimensionados pelas tabelas dos Anexos desta Norma** (Tabelas 1 e 2).
- **5.3.3.5** — as seções foram dimensionadas pela capacidade de corrente do disjuntor geral e pelos limites de tensão no ponto de conexão, **considerando a soma dos ramais de conexão e de carga de até 70 m**. Após o ponto de conexão, a queda de tensão segue a NBR 5410, sob responsabilidade do interessado.
- **5.3.3.6** — em função da queda de tensão, **o dimensionamento do ramal de carga pode ser distinto do valor tabelado, desde que devidamente justificado**.
- **5.3.3.7** — **conexão com carga instalada acima de 65 kW, com disjuntor a partir de 125 A, deve ser justificada com apresentação de projeto com cálculo da demanda, por profissional habilitado, e do Documento de Responsabilidade Técnica de projeto, via Agência WEB.**

### 1.4 Tabela 9 da apostila do Mussoi (p. 28)

> **Tabela 9. Tipo de fornecimento e nível de tensão das unidades consumidoras da CELESC (Santa Catarina)** — Fonte: Celesc, 2025.

| Potência Demandada | Tipo de Fornecimento | Nível de tensão |
|---|---|---|
| Até 13 kW | Monofásico (2 fios) | BT 220 V |
| De 13 a 25 kW | Bifásico (3 fios) | BT 220/380 V |
| **De 25 a 75 kW** | **Trifásico (4 fios)** | **BT 220/380 V** |
| Acima de 75 kW | Trifásico | AT (transformador exclusivo) |

*(Mussoi 2024, Tabela 9, p. 28)*

> **ATENÇÃO — divergência de grandeza:** a Tabela 9 do Mussoi rotula a coluna como "**Potência Demandada**", enquanto a N-321.0001 item 5.3.2 usa "**carga instalada**" (soma das potências nominais — item 4.7, FL. 16/154). Na Tabela 01 da norma as duas grandezas aparecem em colunas separadas ("Carga Total Instalada, kW" e "Demanda, kVA"). **No projeto, entrar na Tabela 01 pelas DUAS colunas e adotar a categoria mais exigente.**

### 1.5 Tensões padronizadas em BT (Tabela 07, FL. 61/154)

| Tipo de fornecimento | Nº fios | Nº fases | Nº neutros | Tensão Fase×Fase | Tensão Fase×Neutro |
|---|---|---|---|---|---|
| Monofásico (MO) | 2 | 1 | 1 | — | 220 V |
| Bifásico (BI) | 3 | 2 | 1 | 380 V | 220 V |
| **Trifásico (TR)** | **4** | **3** | **1** | **380 V** | **220 V** |
| Monofásico a 3 fios (MR) | 3 | 1 | 1 | 440 V | 220 V |
| Monofásico (MO) — sem neutro | 2 | 2 | 0 | 220 V | — |
| Trifásico (TR) — sem neutro | 3 | 3 | 0 | 220 V | — |

Notas da Tabela 07: (1) sistema trifásico convencional padronizado; (2) sistema monofásico a três fios 220/440 V, típico de área rural (MRT); (3) trifásico 220 V sem neutro, existente em poucos circuitos — consultar antes de solicitar a conexão.

> **CONFERE COM O PROJETO:** trifásico a 4 fios, 380 V entre fases / 220 V fase-neutro. É o padrão convencional da Celesc.

---

## 2. TABELA DE DIMENSIONAMENTO DO PADRÃO DE ENTRADA — **TABELA 01** (a tabela central)

**Fonte:** N-321.0001, Anexo **7.1**, **Tabela 01 – Dimensionamento de Componentes da Entrada de Energia Elétrica – Tensão de Fornecimento 220/380 V e 220/440 V**, **FL. 54/154**.
*(É esta a tabela reproduzida como imagem no Mussoi 2024, Anexo C, p. 108 — em versão anterior.)*

### 2.1 Tabela 01 — Parte A: enquadramento e proteção

| Tipo e Tensão | Categoria | Carga Total Instalada (kW) | Demanda (kVA) | **Disjuntor Proteção Geral (A)** | Nº Fases | Nº Fios |
|---|---|---|---|---|---|---|
| Monofásico 220 V | **A1** | C ≤ 11 | — | **50** | 1 | 2 |
| Monofásico 220 V | **A2** | 11 < C ≤ 13 | — | **63** | 1 | 2 |
| Monofásico 220/440 V | **M1** | C ≤ 22 | — | **50** | 2 | 3 |
| Monofásico 220/440 V | **M2** | 22 < C ≤ 28 | — | **63** | 2 | 3 |
| Monofásico 220/440 V | **M3** | 28 < C ≤ 37 | — | **90** | 2 | 3 |
| Monofásico 220/440 V | **M4** | 37 < C ≤ 50 | — | **100** | 2 | 3 |
| Bifásico 220/380 V | **B1** | 13 < C ≤ 20 | — | **50** | 2 | 3 |
| Bifásico 220/380 V | **B2** | 20 < C ≤ 25 | — | **63** | 2 | 3 |
| **Trifásico 220/380 V** | **C1** | 25 < C ≤ 30 | D ≤ 30 | **50** | 3 | 4 |
| **Trifásico 220/380 V** | **C2** | 30 < C ≤ 42 | 30 < D ≤ 40 | **63** | 3 | 4 |
| **Trifásico 220/380 V** | **C3** | 42 < C ≤ 50 | 40 < D ≤ 45 | **80** | 3 | 4 |
| **Trifásico 220/380 V** | **C4** | 50 < C ≤ 65 | 45 < D ≤ 60 | **100** | 3 | 4 |
| **Trifásico 220/380 V** | **C5** | 65 < C ≤ 75 | 60 < D ≤ 75 | **125** ⁽¹⁾ | 3 | 4 |

### 2.2 Tabela 01 — Parte B: condutores, eletroduto, aterramento e pontalete

Legenda das colunas:
- **RC-aéreo**: Condutor do **Ramal de Conexão aéreo** — cabo **multiplexado XLPE 90 °C** (mm²), Cu / Al.
- **RE/RS/RCg-unipolar**: Condutor do **Ramal de Entrada, Saída e Carga** — cabo **unipolar HEPR/EPR/XLPE 90 °C** (mm²), método de instalação **embutido/aparente (B1)** ou **subterrâneo (D)**, Cu / Aço-Cobre.
- **Eletroduto RE/RS/RCg**: Diâmetro Nominal (pol) — coluna "Aparente/embutido em alvenaria" e coluna "Subterrâneo" ⁽³⁾.
- **Ramal de Carga aéreo**: multiplexado (Cu/Al) e unipolar (Cu), em mm².
- **Condutor de aterramento**: unipolar HEPR/EPR/XLPE 90 °C (mm²), Cu / Aço-Cobre.
- **Pontalete**: aço galvanizado, DN (pol).

| Cat. | Disj. (A) | RC-aéreo Cu | RC-aéreo Al | RE/RS/RCg Cu | RE/RS/RCg Aço-Cu | **Eletroduto aparente/embutido (pol)** | **Eletroduto subterrâneo (pol)** | R.Carga aéreo mux Cu | R.Carga aéreo mux Al | R.Carga unipolar Cu | **Aterr. Cu** | Aterr. Aço-Cu | Pontalete (pol) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| A1 | 50 | 10 | 10 | 10 | 16 | 1 | 1 | 10 | 10 | 10 | 10 | 16 | 1 1/2 |
| A2 | 63 | 10 | 10 | 10 | 25 | 1 1/4 | 1 1/4 | 10 | 10 | 10 | 10 | 16 | 2 |
| M1 | 50 | 10 | 10 | 10 | 16 | 1 1/4 | 1 1/4 | 10 | 10 | 10 | 10 | 16 | 2 |
| M2 | 63 | 10 | 10 | 10 | 25 | 1 1/4 | 1 1/4 | 10 | 10 | 10 | 10 | 16 | Não |
| M3 | 90 | 16 | 25 | 16 | 35 | 1 1/2 | 1 1/2 | 16 | 25 | 16 | 16 | 16 | Não |
| M4 | 100 | 16 | 25 | 25 | 50 | 1 1/2 | 1 1/2 | 25 | 25 | 25 | 16 | 25 | Não |
| B1 | 50 | 10 | 10 | 10 | 16 | 1 1/4 | 1 1/4 | 10 | 10 | 10 | 10 | 16 | 2 |
| B2 | 63 | 10 | 10 | 10 | 25 | 1 1/4 | 1 1/4 | 10 | 10 | 10 | 10 | 16 | 2 |
| **C1** | **50** | 10 | 10 | **10** | 25 | **1 1/2** | **1 1/2** | 10 | 10 | 10 | **10** | 16 | 2 |
| **C2** | **63** | 10 | 25 | **16** | 25 | **1 1/2** | **1 1/2** | 16 | 25 | 16 | **16** | 16 | Não |
| **C3** | **80** | 16 | 25 | **16** | 35 | **1 1/2** | **2** | 16 | 25 | 16 | **16** | 16 | Não |
| **C4** | **100** | 25 | 35 | **25** | 50 | **2** | **2** | 25 | 35 | 25 | **16** | 25 | Não |
| **C5** | **125** ⁽¹⁾ | 35 | 50 | **50** | 70 | **2** | **3** | 35 | 50 | 35 | **16** | 35 | Não |

**NOTAS DA TABELA 01 (FL. 54/154), transcritas:**
1. Para a conexão trifásica com **proteção geral de 125 A** deve ser **calculada a demanda** para o dimensionamento do padrão de entrada da unidade consumidora, a critério do projetista.
2. Temperatura de referência do ambiente: **30 °C (ar)**.
3. No caso de **eletroduto PEAD** o diâmetro de referência é o **interno**.

> **SEÇÃO DO NEUTRO:** a Tabela 01 **não traz coluna separada para o neutro** porque a regra é textual e categórica:
> — "o condutor **neutro deve ter a mesma seção e característica dos condutores de fase**" (item **5.4.3.2 c**, FL. 31/154, para o ramal de entrada e saída) e item **5.4.12 l** (FL. 49/154, para o ramal de carga).
> — "o condutor neutro **não pode conter nenhum dispositivo de chaveamento** capaz de causar sua interrupção" (item 5.4.3.2 d, FL. 32/154).

> **ATENDIMENTO AÉREO × SUBTERRÂNEO:** a norma **não separa em duas tabelas**. Usa a mesma Tabela 01, com colunas distintas: o **ramal de conexão aéreo** usa cabo **multiplexado**; o **ramal de entrada/saída/carga** (embutido, aparente ou subterrâneo) usa cabo **unipolar**; e o **eletroduto** tem coluna própria para "aparente ou embutido em alvenaria" e para "subterrâneo". Note que **para C3 e C5 o eletroduto subterrâneo é maior** que o aparente (2" vs 1 1/2" e 3" vs 2").

### 2.3 Tabela 02 — Fornecimento 220 V (sem neutro) — FL. 55/154

Transcrita por completude (**não se aplica a este projeto**, que é 220/380 V a 4 fios). É a única tabela que chega a **175 A**, permitindo o atendimento em BT acima de 75 kW do item 5.2.2.8.

| Cat. | Tipo | Carga (kW) | Demanda (kVA) | Disj. (A) | Fases | Fios | RC Cu | RC Al | RE Cu | RE Aço-Cu | Eletrod. apar. | Eletrod. subt. | R.Carga mux Cu | R.Carga mux Al | R.Carga uni Cu | Aterr. Cu | Aterr. Aço-Cu | Pontalete |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| A3 | Monofásico⁽⁴⁾ 220 V | C ≤ 11 | — | 50 | 2 | 2 | 10 | 10 | 10 | 16 | 1 | 1 | 10 | 10 | 10 | 10 | 16 | 1 1/2 |
| A4 | Monofásico⁽⁴⁾ 220 V | 11 < C ≤ 13 | — | 63 | 2 | 2 | 10 | 10 | 10 | 25 | 1 1/4 | 1 1/4 | 10 | 10 | 10 | 10 | 16 | 1 1/2 |
| C5 | Trifásico 220 V | 13 < C ≤ 19 | D ≤ 19 | 50 | 3 | 3 | 10 | 10 | 10 | 25 | 1 1/2 | 1 1/2 | 10 | 10 | 10 | 10 | 16 | 2 |
| C6 | Trifásico 220 V | 19 < C ≤ 25 | 19 < D ≤ 23 | 63 | 3 | 3 | 10 | 25 | 16 | 25 | 1 1/2 | 1 1/2 | 10 | 16 | 10 | 16 | 16 | Não |
| C7 | Trifásico 220 V | 25 < C ≤ 33 | 23 < D ≤ 30 | 80 | 3 | 3 | 16 | 25 | 25 | 35 | 1 1/2 | 2 | 10 | 25 | 16 | 16 | 16 | Não |
| C8 | Trifásico 220 V | 33 < C ≤ 38 | 30 < D ≤ 35 | 100 | 3 | 3 | 25 | 35 | 25 | 50 | 2 | 2 | 16 | 35 | 25 | 16 | 25 | Não |
| C9 | Trifásico 220 V | 38 < C ≤ 50 | 35 < D ≤ 45 | 125 | 3 | 3 | 25 | 50 | 50 | 70 | 2 | 3 | 25 | 50 | 35 | 25 | 35 | Não |
| C10 | Trifásico 220 V | 50 < C ≤ 60 | 45 < D ≤ 56 | 150⁽¹⁾ | 3 | 3 | 35 | 70 | 70 | 120 | 3 | 3 | 35 | 70 | 50 | 35 | 50 | Não |
| C11 | Trifásico 220 V | 60 < C ≤ 75 | 56 < D ≤ 66 | 175⁽¹⁾ | 3 | 3 | 50 | 70 | 70 | 120 | 3 | 3 | 50 | 120 | 50 | 35 | 50 | Não |

Notas da Tabela 02: (1) para proteção geral ≥ 150 A deve ser calculada a demanda, a critério do projetista; (2) temperatura de referência 30 °C (ar); (3) para eletroduto PEAD o diâmetro de referência é o interno; (4) para a ligação monofásica em 220 V (sem neutro) deve ser utilizado **disjuntor bifásico e cabo Triplex**.

### 2.4 Tabela 05 — Equivalência DN × polegada para eletrodutos (FL. 58/154)

| Eletroduto de **aço-carbono** (NBR 5597/5598) | | | | | | | | |
|---|---|---|---|---|---|---|---|---|
| Designação da rosca | 3/4" | 1" | 1 1/4" | 1 1/2" | 2" | 2 1/2" | 3" | 4" |
| **Diâmetro Nominal (DN, mm)** | 20 | 25 | 32 | 40 | 50 | 65 | 80 | 100 |

| Eletroduto de **PVC** (NBR 15465) | | | | | | | | |
|---|---|---|---|---|---|---|---|---|
| Polegada (aprox.) | 3/4" | 1" | 1 1/4" | 1 1/2" | 2" | 2 1/2" | 3" | 4" |
| **DN externo (mm)** | 25 | 32 | 40 | 50 | 60 | 75 | 85 | 110 |

| **Duto corrugado PEAD** (NBR 15715) | | | | | | | | |
|---|---|---|---|---|---|---|---|---|
| Polegada (aprox.) | 1 1/4" | 1 1/2" | 2" | 3" | 4" | 5" | 6" | 8" |
| Diâmetro externo nominal (DE, mm) | 50 | 55 | 63 | 90 | 125 | 155 | 190 | 250 |
| **Diâmetro interno médio (mm)** | 37 | 40 | 49 | 72 | 103 | 125 | 150 | 200 |

> **CONVERSÃO PARA O PROJETO (categorias C2–C5, eletroduto aparente/embutido):**
> - 1 1/2" → **DN 40** em aço-carbono / **DN 50** externo em PVC (C2, C3)
> - 2" → **DN 50** em aço-carbono / **DN 60** externo em PVC (C4, C5)

### 2.5 Tabela 04 — Demanda em kVA de motores (FL. 57/154) — necessária para entrar na coluna "Demanda"

**Motores TRIFÁSICOS — demanda em kVA em função da potência e quantidade**

| Motor (CV) | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| 1/3 | 0,65 | 0,98 | 1,24 | 1,50 | 1,76 | 1,95 | 2,15 | 2,34 | 2,53 | 2,73 |
| 1/2 | 0,87 | 1,31 | 1,65 | 2,00 | 2,35 | 2,61 | 2,87 | 3,13 | 3,39 | 3,65 |
| 3/4 | 1,26 | 1,89 | 2,39 | 2,90 | 3,40 | 3,78 | 4,16 | 4,54 | 4,91 | 5,29 |
| **1** | **1,52** | **2,28** | 2,89 | 3,50 | 4,10 | 4,56 | 5,02 | 5,47 | 5,93 | 6,38 |
| 1,5 | 2,17 | 3,26 | 4,12 | 4,99 | 5,86 | 6,51 | 7,16 | 7,81 | 8,46 | 9,11 |
| **2** | **2,70** | **4,05** | 5,13 | 6,21 | 7,29 | 8,10 | 8,91 | 9,72 | 10,53 | 11,34 |
| 3 | 4,04 | 6,06 | 7,68 | 9,29 | 10,91 | 12,12 | 13,33 | 14,54 | 15,76 | 16,97 |
| 4 | 5,03 | 7,55 | 9,56 | 11,57 | 13,58 | 15,09 | 16,60 | 18,11 | 19,62 | 21,13 |
| 5 | 6,02 | 9,03 | 11,44 | 13,85 | 16,25 | 18,06 | 19,87 | 21,67 | 23,48 | 25,28 |
| 7,5 | 8,65 | 12,98 | 16,44 | 19,90 | 23,36 | 25,95 | 28,55 | 31,14 | 33,74 | 36,33 |
| 10 | 11,54 | 17,31 | 21,93 | 26,54 | 31,16 | 34,62 | 38,03 | 41,54 | 45,01 | 48,47 |
| 12,5 | 14,09 | 21,14 | 26,77 | 32,41 | 38,04 | 42,27 | 46,50 | 50,72 | 54,95 | 59,18 |
| 15 | 16,65 | 24,98 | 31,63 | 33,29 | 44,96 | 49,95 | 54,95 | 59,94 | 64,93 | 69,93 |
| 20 | 22,10 | 33,15 | 41,99 | 50,83 | 59,67 | 66,30 | 72,93 | 79,56 | 86,19 | 92,82 |
| 25 | 25,83 | 38,75 | 49,08 | 59,41 | 69,74 | 77,49 | 85,24 | 92,99 | 100,74 | 103,49 |
| 30 | 30,52 | 45,78 | 57,99 | 70,20 | 82,40 | 91,56 | 100,72 | 109,87 | 119,03 | 128,18 |
| **Fator de Demanda** | 1 | 0,750 | 0,633 | 0,575 | 0,540 | 0,500 | 0,471 | 0,450 | 0,433 | 0,420 |

**Motores MONOFÁSICOS — demanda em kVA**

| Motor (CV) | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| 1/4 | 0,660 | 0,990 | 1,254 | 1,518 | 1,782 | 1,980 | 2,178 | 2,376 | 2,574 | 2,772 |
| 1/3 | 0,770 | 1,155 | 1,463 | 1,771 | 2,079 | 2,310 | 2,541 | 2,772 | 3,003 | 3,234 |
| 1/2 | 1,180 | 1,770 | 2,242 | 2,714 | 3,186 | 3,540 | 3,894 | 4,248 | 4,602 | 4,956 |
| 3/4 | 1,340 | 2,010 | 2,246 | 3,032 | 3,618 | 4,020 | 4,422 | 4,824 | 5,226 | 5,628 |
| 1 | 1,560 | 2,340 | 2,964 | 3,588 | 4,212 | 4,680 | 5,148 | 5,616 | 6,084 | 6,552 |
| 1,5 | 2,350 | 3,525 | 4,465 | 5,405 | 6,345 | 7,050 | 7,755 | 8,460 | 9,165 | 9,870 |
| 2 | 2,970 | 4,455 | 5,643 | 6,831 | 8,019 | 8,910 | 9,801 | 10,692 | 11,583 | 12,474 |
| 3 | 4,070 | 6,105 | 7,733 | 9,361 | 10,989 | 12,210 | 13,431 | 14,652 | 15,873 | 17,094 |
| 5 | 6,160 | 9,240 | 11,704 | 14,168 | 16,632 | 18,480 | 20,328 | 22,176 | 24,024 | 25,872 |
| **Fator de Demanda** | 1 | 0,750 | 0,633 | 0,575 | 0,540 | 0,500 | 0,471 | 0,450 | 0,433 | 0,420 |

*Nota da Tabela 04:* a coluna 1 é a média dos valores em kVA fornecidos por fabricantes nacionais em pesquisa do CODI (ABRADEE) para o relatório SCSC 24.01 (RTD 27 – Critérios para Cálculo da Demanda em Edificações de Uso Coletivo).

> **USO NO PROJETO:** para os motores de 1 CV e 2 CV trifásicos, a demanda vem direto desta tabela: **1 CV → 1,52 kVA** (1 unidade) e **2 CV → 2,70 kVA** (1 unidade). Se houver 2 motores iguais, usar a coluna "2".

---

## 3. CAIXA DE MEDIÇÃO / QUADRO DE MEDIÇÃO (QM)

### 3.1 Definições

- **Caixa de Medição** (item 4.5, FL. 16/154): "compartimento individual destinado a acomodar e proteger o medidor de energia elétrica, demais equipamentos de medição e seus acessórios."
- **Posto de Medição** (item 4.28, FL. 19/154): "local reservado à instalação do sistema de medição de energia elétrica."
- **Padrão de Entrada de Energia Elétrica** (item 4.24, FL. 19/154): "instalação padronizada pela Celesc D composta pelo ramal de entrada, equipamentos, eletrodutos, dispositivos de proteção, caixas e acessórios, montados de forma padronizada para instalação da medição."

### 3.2 Requisito normativo geral das caixas (item 5.4.8.5, FL. 44/154)

A caixa de medição deve atender a **ABNT NBR 15820**, ser de **fabricante certificado** e estar de acordo com os **modelos homologados publicados no site da Celesc**:
- a) caixa metálica de **alumínio** → Especificação **E-321.0037**;
- b) caixa de **policarbonato** → Especificação **E-321.0038**.

### 3.3 Tipos e códigos padronizados — **caixas em POLICARBONATO** (Especificação 05 / Tabela 06.1, FL. 119–122/154)

| Código | Descrição | **Dimensões mínimas (A × L × P), mm** |
|---|---|---|
| **CPM** | Caixa em policarbonato **monofásica** | **420 × 260 × 140** |
| **CPP** | Caixa em policarbonato **polifásica** | **520 × 260 × 180** |
| **CML** | Caixa em policarbonato para medidor monofásico **provida de lente** | **420 × 260 × 140** |
| **CPL** | Caixa em policarbonato para medidor polifásico **provida de lente** | **520 × 260 × 180** |
| **CPQ** | Caixa em policarbonato para medidor polifásico **quadrada** | **520 × 520 × 180** |

Notas relevantes (Especificação 05, FL. 122/154):
1. Corpo em policarbonato resistente a UV e antichama; tampa em policarbonato incolor polido (cristal) totalmente transparente, resistente a UV e antichama.
3. A tampa deve possuir **visor de 120 × 100 mm (A × L)**, com vidro transparente de **4 mm**.
4. As caixas **CPM, CPP, CML e CPL devem apresentar suporte para o disjuntor, o DPS e o medidor** (E-321.0038).
5. A caixa **CPQ apresenta suporte apenas para o medidor**.
8. Deve possuir plaquetas de advertência e alerta (Especificação 21) — placa "ATENÇÃO! CUIDADO! DISJUNTOR APÓS O MEDIDOR!" e "RISCO DE CHOQUE".
9. Deve possuir dispositivo de **lacre** (E-321.0038).
13. A caixa pré-fabricada deve ser de fabricante certificado e modelo homologado pela Celesc D.

### 3.4 Tipos e códigos padronizados — **caixas em ALUMÍNIO** (Especificação 06 / Tabela 06.2, FL. 123–126/154)

| Código | Descrição | **Dimensões mínimas (A × L × P), mm** |
|---|---|---|
| **CAM** | Caixa em alumínio — **monofásica** | **420 × 260 × 140** |
| **CAP** | Caixa em alumínio — **polifásica** | **520 × 260 × 180** |
| **MEE** | Caixa em alumínio — **Medidor Eletrônico Especial** | **680 × 550 × 250** |

Notas (Especificação 06, FL. 125/154):
1. Chapas de alumínio com **espessura mínima de 1,5 mm**;
2. Tampa em chapa de alumínio ≥ 1,5 mm com **visor para o medidor e para o DPS**, vidro transparente de 4 mm (E-321.0037);
3. A caixa deve apresentar **suporte para o disjuntor, DPS e medidor** (E-321.0037).

> **NÃO EXISTEM, na N-321.0001 rev. dez/2025, os códigos "CM-1", "CM-2" ou "N"** citados no enunciado — esses são de normas de outras concessionárias. Os códigos vigentes da Celesc são **CPM / CPP / CML / CPL / CPQ** (policarbonato) e **CAM / CAP / MEE** (alumínio).

### 3.5 **Qual caixa usar em função do disjuntor** (item 5.4.8.1, FL. 40–41/154) — REGRA DECISIVA PARA O PROJETO

| Situação | Exigência |
|---|---|
| **d)** Conexão **aérea**, medição individual ou agrupada, **proteção geral individual até 63 A** | **deve ser utilizado o poste com caixa de medição incorporada ("kit postinho")** |
| **e)** Padrão de entrada com **disjuntor trifásico de 80 e 100 A** (e monofásico a três fios de 90/100 A) | **caixa de medição tipo MEE** (Desenhos 30, 31 e 44) **ou** 3 caixas de policarbonato polifásicas instaladas em **muro, mureta ou parede**, conforme a **Montagem de Medição Direta (MMD)** do Desenho 46 |
| **f)** Padrão de entrada com **disjuntor trifásico de 125 A** | **caixa de medição tipo MEE** (Desenhos 30, 32 e 45) **ou** a **MMD** do Desenho 47 |

Complementos:
- **g)** os condutores internos à caixa de medição (medidor ↔ disjuntor) seguem as especificações do ramal de entrada (5.4.3.2) e são dimensionados pela **Tabela 1 ou Tabela 2**.
- **h)** o eletroduto conectado à caixa de medição deve ser **atarraxado por bucha e arruela ou flange** e obstruído com massa de calafetar, espuma expansiva classe B1 ou tampa de borracha.
- **Kit postinho**: só é padronizado **para disjuntor de proteção geral de até 63 A** (item 5.4.4.2 a, FL. 34/154). O fabricante deve fornecer o kit completo montado — caixa do medidor, condutores, disjuntor, **DPS**, armação secundária, roldana, curva de 90°, além da **haste e caixa de inspeção de aterramento** (item 5.4.4.2 b).
- **Mureta pré-fabricada** de concreto armado: só **para disjuntor até 63 A** (item 5.4.5 a, FL. 35/154).

### 3.6 Instalação em **muro, mureta e parede** (item 5.4.5, FL. 35/154) — o caso do nosso QM

> "Na **entrada subterrânea**, a caixa de medição ou a MMD pode ser embutida ou aparente em muro, mureta ou parede de alvenaria, conforme desenhos desta Norma."

- a) mureta pré-fabricada em concreto armado permitida **para disjuntor até 63 A** (Desenhos 22 e 25), fabricante certificado e modelo homologado;
- b) **muro e mureta de alvenaria** para instalação do posto de medição devem ter **espessura mínima de 35 cm** (Desenhos 20, 21, 23, 24, 26 a 30);
- c) no caso de **caixa MEE ou MMD**, devem ser instaladas em **muro ou mureta de alvenaria** — Desenho 6 se com **ramal de conexão aéreo**, Desenho 7 se com **ramal de entrada subterrâneo**;
- d) a caixa de medição deve ser instalada com a **face frontal projetada de 1 a 2 cm** da face frontal do muro, mureta ou parede;
- e) quando **embutida na parede da edificação**, a espessura da parede deve ter **a profundidade da caixa acrescida de 5 cm (mínimo)**.

> **CÁLCULO PARA O PROJETO:** caixa **MEE** tem profundidade **250 mm** → parede de embutimento com **≥ 30 cm**. Caixa **CPP/CAP** tem 180 mm → parede **≥ 23 cm**. E o muro/mureta de alvenaria que suporta o posto exige **35 cm** (item b).

Também aplicável (Desenho 21, notas, FL. 83/154): a caixa de medição **não pode avançar sobre a calçada, via pública ou privada**; os eletrodutos de aço-carbono zincado, quando aparentes, **devem ser aterrados na barra PE** utilizando **bucha de aterramento**.

E do item 5.4.3.3 (FL. 33/154), alíneas i, j, k:
- i) quando instalado **na fachada da edificação**, o ramal de entrada deve ser **aparente**, podendo ser embutido somente no trecho de entrada, **até no máximo 30 cm da caixa de medição**;
- j) quando o eletroduto for aparente, **o trecho até o solo/piso deve ser de aço-carbono zincado por imersão a quente tipo pesado** (NBR 5597/5598);
- k) **o eletroduto do ramal de entrada fica no lado ESQUERDO da caixa de medição; o do ramal de saída/carga, à DIREITA.**

### 3.7 **ALTURA DE INSTALAÇÃO**

> "**g) a face superior da caixa de medição** incorporada no poste, em muro, mureta ou parede **deve estar na altura máxima de 180 cm do piso ou solo**;"
> — (N-321.0001, item **5.4.8.3 g**, FL. 42/154)

⚠️ **Observações importantes:**
1. Esta é **a única cota de altura da caixa de medição expressa em texto** em toda a N-321.0001 rev. dez/2025. O texto está topicamente inserido no item 5.4.8.3 ("Medição Agrupada sem Barramento"), mas é redigido de forma genérica ("em poste, muro, mureta ou parede").
2. **A altura do CENTRO DO MEDIDOR em relação ao piso: NÃO LOCALIZADO em texto.** A norma fixa essa cota apenas **graficamente**, nos Desenhos 20, 21, 22 e 11 (FL. 82, 83, 84 e 73/154), cujas cotas estão em elementos vetoriais (medidas em centímetros) e não são extraíveis como texto. **Para o projeto, consultar visualmente esses desenhos no PDF da norma antes de cotar o QM na prancha.**
3. Critério prático seguro decorrente do item 5.4.8.3 g: com caixa **CPP/CAP** (altura 520 mm), a face superior a 180 cm coloca a base a **128 cm** e o centro a ≈ **154 cm**. Com caixa **MEE** (altura 680 mm), base a **112 cm** e centro a ≈ **146 cm**. *(Este é um cálculo derivado do limite normativo, não uma cota transcrita da norma.)*

### 3.8 **Localização do posto de medição** (item 5.4.8.4, FL. 43–44/154) — TRANSCRIÇÃO INTEGRAL DOS CRITÉRIOS

- **a)** o posto de medição deve ser instalado **no limite do terreno com a via pública**, ou em **local de livre e fácil acesso junto à via pública**, observando os desenhos desta Norma;
- **b)** se uma modificação na unidade consumidora tornar tecnicamente insatisfatório o local do posto de medição, **o consumidor deve preparar uma nova instalação** em local adequado;
- **c)** ⭐ "em se tratando de **edificação comercial ou industrial**, em que a sua área frontal seja **estacionamento**, o posto de medição pode ser posicionado no espaço entre a via pública e a edificação, **desde que seja inviável o seu posicionamento no limite da via pública**. O **afastamento entre o posto de medição e o limite da via pública deve ser de no máximo 5 metros**";
- **d)** em caso de **muro ou cerca com grade**, nova ou existente, o poste pode ser instalado do lado de dentro do terreno **com recuo máximo de 10 cm** (Desenhos 15, 17 e 18), desde que haja livre e fácil acesso para leitura, fiscalização, instalação e retirada do medidor;
- **e)** na **área rural**, se o local de consumo estiver a até **35 m** da rede de distribuição (meio do vão) ou **40 m** (final de rede), o posto pode ser instalado no terreno da UC, desde que com livre e fácil acesso;
- **f)** ⭐ "o comprimento **máximo admissível para a soma dos ramais de conexão e carga** é de **100 metros na área urbana** e **200 metros na área rural**, desde que respeitado o limite de queda de tensão da NBR 5410, sob total responsabilidade do interessado. **Para os casos em que o ramal de conexão exceder 40 metros na área urbana ou rural, deve ser solicitada extensão de rede**";
- **g)** a caixa de medição deve estar afastada **no mínimo 50 cm de raio** da caixa para hidrômetro e da lixeira, e **não pode ser instalada no mesmo alinhamento vertical que instalações hidráulicas** aparentes ou embutidas em alvenaria;
- **h)** afastamento mínimo de **1,8 m** entre o posto de medição e as bordas de áreas classificadas como instalações de **gás e combustíveis líquidos**;
- **i)** quando o posto de medição **não se localiza frontalmente à via pública**, deve haver **espaço livre para serviços de no mínimo 1 metro**, com piso nivelado, sem depósito de materiais;
- **j)** ⭐ "caso o posto de medição, de **unidade consumidora comercial e/ou industrial**, esteja localizado em **área sujeita a passagem ou estacionamento de veículos**, deve ser construída uma **proteção**, com no mínimo o mesmo comprimento do posto de medição, **afastada de 1 metro da parte frontal**, com **no mínimo 70 cm de altura**, sob a forma de **mureta de concreto com espessura mínima de 10 cm** ou **duto de aço-carbono zincado com diâmetro mínimo de 2½″, chumbado em concreto**."

Do **Manual Simplificado** (p. 2), reforçando a alínea a):
> "A medição deve estar localizada no **limite do terreno com a via pública**, para possibilitar **livre acesso ao leiturista**, sendo permitida uma **distância máxima de um metro**, desde que seja possível efetuar a leitura do medidor **direto da via pública**."

Localização do **poste particular** (item 5.4.4.3, FL. 34–35/154):
- deve ser instalado na propriedade **no limite do terreno com a via pública**;
- a) pode estar integrado ao muro ou instalado do lado interno, desde que a marcação de identificação do poste esteja legível na vistoria;
- d) quando usado para ancorar o ramal de conexão, deve ter **área livre de emolumentos em seu entorno com raio de 1,2 m**;
- e) **não deve ser utilizado como elemento estrutural de qualquer tipo de edificação**.

> ⚠️ **VERIFICAÇÃO DE COMPATIBILIDADE:** o enunciado diz "QM na parede externa norte do galpão". A norma **exige o posto de medição no limite do terreno com a via pública** (5.4.8.4 a). A parede do galpão só serve como suporte do QM se **(i)** essa parede coincidir com o limite do terreno/via pública (caso do Desenho 11 e do item 5.4.2 b), **ou (ii)** o galpão for industrial com área frontal de estacionamento e o QM ficar a **no máximo 5 m do limite da via** (5.4.8.4 c). **Verificar a implantação antes de fechar a locação do QM na planta de situação.** Se o QM ficar sobre a parede em área de circulação de veículos, será obrigatória a **proteção de mureta (≥ 70 cm de altura, ≥ 10 cm de espessura, afastada 1 m)** ou dutos de aço 2½″ (5.4.8.4 j).

---

## 4. RAMAL DE LIGAÇÃO × RAMAL DE ENTRADA

> **NOTA TERMINOLÓGICA:** a N-321.0001 rev. dez/2025 **abandonou o termo "ramal de ligação"** e adotou "**ramal de conexão**". O Mussoi (2024, §4, p. 14) e o Manual Simplificado ainda usam "ramal de ligação". **São o mesmo elemento.**

### 4.1 Definições

| Termo | Definição normativa | Item |
|---|---|---|
| **Ramal de Conexão** (= ramal de ligação) | "Conjunto de condutores e acessórios instalados **pela Celesc D** entre o **ponto de derivação da rede** de distribuição de BT e o **ponto de conexão**." | 4.29, FL. 19/154 |
| **Ponto de Conexão** (= ponto de entrega) | "Conjunto de materiais e equipamentos que se destina a estabelecer a conexão entre as instalações da distribuidora e do consumidor..., caracterizado como o **limite de responsabilidade da distribuidora**", conforme art. 25 da REN 1000/2021 da ANEEL. | 4.25, FL. 19/154 |
| **Ramal de Entrada** | "Conjunto de condutores e acessórios instalados **pelo consumidor** entre o **ponto de conexão** e a **medição** de suas instalações." | 4.30, FL. 19/154 |
| **Ramal de Saída** | "Conjunto de condutores e acessórios instalados entre os **terminais de saída do disjuntor** da unidade consumidora e o **ponto de fixação do ramal de carga** (quando aéreo)." | 4.31, FL. 20/154 |
| **Ramal de Carga** | "Conjunto de condutores e acessórios instalados entre o ponto de fixação do ramal de carga (quando aéreo) ou o **disjuntor** (quando embutido/subterrâneo) e o **quadro de distribuição interno** da unidade consumidora." | 4.32, FL. 20/154 |
| **Entrada de Energia Elétrica** | "Conjunto de equipamentos, condutores e acessórios instalados desde o ponto de derivação da rede da Celesc D **até a medição e proteção, inclusive**." | 4.15, FL. 17/154 |

Correspondência com Mussoi (2024, §4, p. 14, adaptado de Cotrim, 2009): *entrada de serviço* = rede → QM; *ponto de entrega* = limite de responsabilidade; *ramal de ligação* = derivação → ponto de entrega; *ramal de entrada* = ponto de entrega → quadro de medição e proteção.

**Origem da instalação para a NBR 5410** (Mussoi 2024, p. 14–15): quando alimentada em BT, a origem corresponde **aos terminais de saída do dispositivo geral de comando e proteção**; se esse dispositivo estiver **antes** do medidor, a origem são os terminais de saída do medidor. → **No padrão Celesc o disjuntor fica APÓS o medidor** (item 5.4.9), logo a **origem da instalação é a saída do disjuntor geral do QM**.

### 4.2 Ramal de conexão aéreo — condições (item 5.4.1, FL. 28–29/154)

- a) fornecimento, instalação e manutenção são de **responsabilidade da Celesc D**;
- b) conexão executada pela Celesc D ou empresa contratada;
- c) deve derivar do **poste da rede determinado pela Celesc D**;
- d) **não deve passar sobre terrenos de terceiros** (exceto área rural) nem **sobre área construída**;
- e) **não deve cruzar** com condutores de outras UCs ou redes de MT;
- **f) ⭐ VÃO MÁXIMO: "deve ter comprimento máximo (vão único) de 35 metros. Em final de rede, pode ser de até 40 metros, desde que atendidos os esforços mecânicos do poste e a queda de tensão"**;
- g) distância mínima a janelas, sacadas, escadas, saídas de incêndio e terraços: **1,20 m na horizontal e 2,50 m na vertical**;
- i) **não é permitida emenda no condutor**;
- j) deve entrar **preferencialmente pela frente** da UC, perfeitamente visível e livre de obstáculos;
- **k) ⭐ ALTURAS MÍNIMAS DOS CONDUTORES ATÉ O SOLO:**

| Local | Altura mínima |
|---|---|
| Rodovias estaduais e federais | **7,00 m** |
| Ferrovias não eletrificadas e não eletrificáveis | **6,00 m** |
| Ruas e avenidas | **5,50 m** |
| Demais locais de tráfego de veículos leves | **4,50 m** |
| Vias exclusivas a pedestres | **3,50 m** |

- l) é permitido mais de um ramal de conexão na mesma propriedade se houver UCs distintas com separação elétrica evidente, edificações e padrões **afastados no mínimo 30 m**, derivados do mesmo circuito de BT (Desenho 1);
- n) atender os **afastamentos mínimos padronizados do Anexo 7.4** (FL. 147–148/154).

### 4.3 **Tipo de cabo exigido — ramal de conexão aéreo** (item 5.4.1.1, FL. 30/154)

> "Os condutores devem ser **cabos multiplexados de cobre ou alumínio**, do tipo **autossustentados ou de sustentação pelo neutro**, com **isolação XLPE 90 °C**, conforme Especificação **E-313.0052** e **ABNT NBR 8182**"

- a) preferencialmente do **mesmo material** que os condutores da rede de distribuição;
- **b) ⭐ nas regiões LITORÂNEAS e CARBONÍFERAS de ambiente agressivo devem ser de COBRE;**
- c) **não são permitidas emendas**;
- d) identificação permanente das fases: **preta (A), branca ou cinza (B), vermelha (C)**;
- e) neutro, quando isolado: **azul-claro**;
- f) dimensionados conforme **Tabela 1 e Tabela 2**.

### 4.4 Estrutura de fixação do ramal de conexão (item 5.4.2, FL. 30/154)

Alça pré-formada em **armação secundária tipo pesada com isolador roldana de porcelana** (E-313.0007 armação, E-313.0011 isolador):
- a) instalada em **poste particular**, por parafuso de cabeça quadrada;
- **b) excepcionalmente, quando o empreendimento está no limite da propriedade com a via pública, a estrutura de fixação pode ser instalada na FACHADA da edificação ou por meio de PONTALETE;**
- **c) a distância entre a fixação do ramal de conexão aéreo e a extremidade superior do eletroduto do ramal de entrada deve ser de, no mínimo, 30 cm.**

**Pontalete** (item 5.4.6, FL. 35/154): restrito **somente às edificações localizadas no limite da via pública** que não tenham condições de instalar o poste com caixa incorporada ou não tenham fachada com altura suficiente para elevar o ramal de conexão. Deve atender a Especificação 11 (a Tabela 01 traz a coluna do DN do pontalete — para C1 e B1/B2 é 2", e para C2 a C5 consta **"Não"**, ou seja, **pontalete não é aplicável às categorias de 63 A trifásico em diante**).

### 4.5 Ramal de entrada e saída — condições gerais (itens 5.4.3 e 5.4.3.1, FL. 31/154)

- a) atendimento subterrâneo → seguir o item 5.4.7;
- b) sem condições de uso do poste com medição incorporada, os ramais de entrada e saída devem ser **condutores unipolares instalados dentro de eletrodutos aparentes**;
- c) dimensionados conforme **Tabela 1 e Tabela 2**;
- **⭐ "deve ser instalado exclusivamente na ÁREA EXTERNA da edificação"** (5.4.3.1 a);
- não deve cruzar com condutores de outras UCs (5.4.3.1 b).

**Condutores do ramal de entrada/saída** (item 5.4.3.2, FL. 31–32/154): **cabos unipolares de cobre ou aço-cobre**, isolação **90 °C em EPR, HEPR ou XLPE**, **cobertura termoplástica ST2**, tensão de isolamento **0,6/1 kV**, **classe 2 de encordoamento**, conforme NBR 7286, NBR 7287 e NE-201E.
- b) **não é permitida emenda**;
- c) **o neutro deve ter a mesma seção e característica das fases**;
- d) o neutro **não pode conter dispositivo de chaveamento** capaz de interrompê-lo;
- f) cores: **preta (A), branca/cinza (B), vermelha (C), azul-claro (N)**.

**Eletroduto do ramal de entrada/saída** (item 5.4.3.3, FL. 32–33/154): **PVC rígido rosqueável pesado não propagante de chama** (NBR 15465) **ou aço-carbono zincado por imersão a quente** (NBR 5597/5598).
- c) **uso exclusivo** para os condutores do ramal;
- d) **atarraxado por buchas e arruelas ou flanges na caixa de medição**;
- e) **emenda deve ser evitada** — só nos casos de edificação no limite da via pública e entrada em pontalete, com luva roscada e vedada;
- **f) em conexão com ramal aéreo, instalar na extremidade superior do eletroduto uma CURVA DE 180° ou, se o DN for maior que 2″, um CABEÇOTE (Especificação 14);**
- g) entradas/saídas dos eletrodutos e furos da caixa devem ser **vedados** (massa de calafetar, espuma expansível ou tampos de borracha);
- h) em poste convencional Duplo T particular, fixar em **no mínimo 5 pontos** com **fita de aço inox 304/316 de largura mínima 3/4″ (19,05 mm)** aplicada com máquina de cintar;
- l) dimensionado **no mínimo** conforme Tabela 1 e Tabela 2.

### 4.6 Ramal de entrada SUBTERRÂNEO (item 5.4.7, FL. 36–40/154) — alternativa

- custos adicionais e manutenções futuras integralmente do consumidor (5.4.7.1);
- a) deve derivar do poste da rede aérea ou caixa de passagem da rede subterrânea da Celesc D;
- **c) comprimento máximo em via pública: 30 metros**;
- g) onde a rede da Celesc D é subterrânea, o atendimento **deve** ser por ramal de entrada subterrâneo;
- h) não é permitido ultrapassar propriedade de terceiros ou vias públicas, **exceto calçadas**; i) não passar sob edificações; j) **um único** ramal de entrada subterrâneo por UC.

**Eletroduto enterrado** (item 5.4.7.5, FL. 40/154): duto corrugado de **PEAD** (E-313.0062, NBR 15715) ou **PVC rígido rosqueável pesado** (NBR 15465).
- a) uso exclusivo; b) lançado em linha reta com declividade em um único sentido;
- **d) profundidade mínima de 60 cm** em locais com trânsito de veículos leves e calçadas;
- e) protegido por **placa de concreto ou envelopado** e sinalizado com **fita de advertência de risco elétrico** (Desenhos 33 e 34);
- f) extremidades vedadas com massa de calafetar ou espuma expansiva **classe B1**;
- h) dimensionado **no mínimo** conforme Tabela 1 e Tabela 2.

### 4.7 Responsabilidades de fornecimento (item 5.5, FL. 50/154)

- **5.5.1** — os condutores do ramal de conexão aéreo e acessórios (cabo multiplexado, alça pré-formada, conector), bem como **os equipamentos de medição**, são **fornecidos pela Celesc D**;
- **5.5.2** — a **execução da conexão** do ramal de entrada com o ramal de conexão é realizada **pela Celesc D**;
- **5.5.3** — os condutores dos ramais de **entrada, saída e carga**, respectivos acessórios e o **padrão de entrada ou kit postinho** são **fornecidos e instalados pelo consumidor**;
- **5.5.4** — o ramal de entrada subterrâneo, inclusive caixa de passagem e eletroduto junto ao poste, é de responsabilidade do consumidor.

---

## 5. ATERRAMENTO DO PADRÃO DE ENTRADA

### 5.1 Natureza do aterramento (item 5.4.11, FL. 45–46/154)

> "A entrada de energia deve dispor de eletrodo destinado ao **aterramento do condutor neutro do ramal de entrada e das partes metálicas não destinadas a conduzir corrente elétrica**."

> **Nota da norma (FL. 46/154):** "cabe esclarecer que o aterramento da entrada de energia trata-se de **aterramento funcional do Sistema Elétrico de Potência (SEP)**, o qual segue as especificações da distribuidora. **Já o aterramento do empreendimento é de responsabilidade de seu projetista.**"

### 5.2 Hastes — número e tipo (item 5.4.11.1, FL. 45–46/154)

- **a) haste de aço revestido de cobre, diâmetro nominal 5/8″ (14,30 ± 0,2 mm), comprimento 2.400 mm, espessura do revestimento de cobre não inferior a 0,254 mm**, conforme ABNT NBR 13571 e Especificação E-313.0007 (ver também Especificação 10, FL. 129/154);
- **b) o eletrodo de aterramento deve possuir NO MÍNIMO 1 (UMA) HASTE. Caso sejam utilizadas mais hastes, estas devem ser dispostas no mesmo alinhamento;**
- c) a haste pode ser instalada na **caixa de passagem do ramal de carga**;
- **d) o afastamento entre hastes, quando necessário, deve ser de NO MÍNIMO 3 METROS;**
- **e) a primeira haste deve estar acessível no momento da vistoria** da entrada de energia;
- f) o aterramento funcional **pode ser interligado ao sistema de aterramento do empreendimento**, conforme projeto específico.

Para medição agrupada: "o aterramento deve ser único para a medição agrupada, devendo ser instalada **uma haste de terra**" (item 5.4.8.3 l, FL. 43/154).

### 5.3 **RESISTÊNCIA MÁXIMA DE ATERRAMENTO**

> **NÃO LOCALIZADO.** A N-321.0001 rev. dez/2025 **não estabelece valor máximo de resistência de aterramento** (busca em todo o texto por "resistência de aterramento", "ohm" e "Ω" — sem ocorrências). A norma prescreve apenas o **tipo e a quantidade mínima de hastes** e o **material/seção do condutor**. O valor de resistência de aterramento do **empreendimento** (não do padrão de entrada) fica sob critério do projetista, conforme NBR 5410 e NBR 5419.

### 5.4 Condutor de aterramento (item 5.4.11.2, FL. 46–47/154)

**Tipo:** cabo de **cobre ou aço-cobre, isolado unipolar**, isolação **90 °C em EPR, HEPR ou XLPE**, cobertura termoplástica **ST2**, **cor verde ou verde-amarela**, tensão de isolamento **0,6/1 kV**, **classe 2 de encordoamento** (NBR 7286, NBR 7287, NE-201E).

- **a) o dimensionamento observa o material, conforme Tabelas 1 e 2. SEÇÃO NOMINAL MÍNIMA: 10 mm² para cabo de COBRE e 16 mm² para cabo de AÇO-COBRE;**
- **b) deve ser CONTÍNUO, SEM EMENDAS, desde a conexão na caixa de medição até a primeira haste de aterramento;**
- c) a **interligação entre hastes**, quando necessária, com **profundidade mínima de 30 cm**;
- d) **não deve conter qualquer dispositivo capaz de causar sua interrupção**;
- **e) o trecho de descida até o eletrodo deve ser tão curto e retilíneo quanto possível, protegido por eletroduto de PVC rígido (quando embutido) ou de aço-carbono galvanizado a fogo (quando aparente), com DIÂMETRO MÍNIMO DE 3/4″, EXCLUSIVO para essa finalidade;**
- g) conexão do condutor à haste: **conector de aterramento em liga de cobre, tipo pressão, transversal ou cunha** (Especificação 8) **ou conector de aterramento à compressão** (Especificação 9);
- h) conexão do condutor à barra de aterramento: **conector terminal à compressão olhal de cobre estanhado com um furo (barril curto)**;
- **i) quando houver mais de uma haste, a interligação entre elas deve ser com cabo de COBRE NU ou AÇO-COBRE NU, classe 2 A, SEÇÃO MÍNIMA DE 25 mm².**

**Seções pela Tabela 01 para as categorias trifásicas:** C1 → 10 mm² Cu (16 Aço-Cu); **C2 e C3 → 16 mm² Cu (16 Aço-Cu); C4 → 16 mm² Cu (25 Aço-Cu); C5 → 16 mm² Cu (35 Aço-Cu)**.

### 5.5 **SEPARAÇÃO NEUTRO / PE — onde ocorre (TN-S)**

> **f) "deve ser equipotencializado com o NEUTRO DO RAMAL DE ENTRADA através da BARRA DE TERRA e à CAIXA DE MEDIÇÃO, quando metálica"**
> — (N-321.0001, item **5.4.11.2 f**, FL. 46/154)

**Interpretação para o projeto:**
1. **O ponto de equipotencialização neutro↔terra é a BARRA DE TERRA (barra PE) DENTRO DA CAIXA DE MEDIÇÃO.** É lá que o neutro do ramal de entrada, o condutor de aterramento (que desce à haste) e a carcaça metálica da caixa se unem.
2. Confirmação nos desenhos: Desenhos 21 e 22, nota 3 (FL. 83 e 84/154) — "os eletrodutos de aço-carbono zincado, quando aparentes, **devem ser aterrados na barra PE** utilizando bucha de aterramento".
3. Confirmação na medição agrupada: item 5.4.8.3 h (FL. 42/154) — "sendo comum o condutor neutro, devendo ser feita a sua **derivação na barra de terra da caixa de entrada** para as demais".
4. **A jusante do QM** (ramal de carga → QGBT do galpão), o neutro segue **independente do PE** — item 5.4.12 l exige neutro de mesma seção das fases e o item 5.4.3.2 d proíbe qualquer chaveamento no neutro. **Portanto: o trecho concessionária→QM é TN-C (neutro exercendo função PEN); a partir da BARRA PE do QM, a instalação do galpão é TN-S** (condutores N e PE separados).
5. Fundamentação didática (Mussoi 2024, §17, p. 61–63): "O esquema **TN-S é mais correto e recomendado**, pois as funções de aterramento (proteção) e de neutro [são separadas]"; "atualmente o esquema TN-C não é permitido para condutores de seção [reduzida]"; "**o esquema TN-C-S é um misto do TN-S com o TN-C**" (Figuras 17-2 e 17-3, p. 62–63).
6. Compatibilidade com DR: "compatível com os esquemas de aterramento **TT e TN-S**, porém **não pode ser utilizado no esquema TN-C**, a menos que seja convertido para **TN-C-S antes da instalação do dispositivo**" (Mussoi 2024, p. 54).

> **REGRA DE OURO PARA A PRANCHA:** desenhar a barra PE do QM recebendo (i) o neutro do ramal de entrada, (ii) o cabo verde de descida para a haste, (iii) a carcaça/eletrodutos metálicos; e a partir dali **sair com N e PE separados** para o QGBT. **Nunca reunir N e PE novamente a jusante.**

### 5.6 Caixa de inspeção de aterramento (item 5.4.11.3, FL. 47–48/154)

De **alvenaria ou concreto**, tampa de **ferro nodular ou concreto armado** (Especificação 7):
- **a) quadrada de dimensões mínimas 300 × 300 × 400 mm (L × C × P) ou circular de diâmetro mínimo 300 mm e profundidade 400 mm;**
- c) **deve ser instalada na primeira haste de aterramento**;
- **d) em local de circulação de pessoas ou de veículos deve ser utilizada caixa com tampa de FERRO FUNDIDO NODULAR** (Especificação 4);
- e) tampa de concreto armado somente onde **não há circulação de veículos**;
- f) após a vistoria, o fundo deve ser preenchido com camada de **150 mm de brita nº 2**;
- **g) a primeira caixa de inspeção deve ser instalada com afastamento mínimo de 50 cm do posto de medição, DENTRO DO TERRENO do empreendimento;**
- **i) a caixa de inspeção de aterramento NÃO PODE ser utilizada como caixa de passagem para o ramal de carga.**

> **APLICAÇÃO:** galpão industrial → área com circulação de veículos é provável → **especificar tampa de ferro fundido nodular**.

---

## 6. PROTEÇÃO GERAL

### 6.1 Disjuntor geral (item 5.4.9, FL. 44–45/154)

> "A proteção geral da unidade consumidora em baixa tensão visa limitar e interromper o fornecimento de energia, bem como assegurar proteção ao ramal de carga. **É constituída de disjuntor termomagnético instalado APÓS o medidor de energia elétrica**"

- **a)** o disjuntor deve atender **ABNT NBR IEC 60947-2** ou **ABNT NBR NM 60898**, a **Especificação E-321.0033** e possuir **certificação INMETRO para corrente nominal até 63 A** (Portaria Inmetro 129, de 23/03/2022);
- **b) para corrente nominal ATÉ 63 A: disjuntor termomagnético com CURVA DE ATUAÇÃO TIPO "C"**, conforme ABNT NBR NM 60898;
- **c) caso a corrente nominal seja MAIOR QUE 63 A: disjuntor EM CAIXA MOLDADA**, conforme ABNT NBR IEC 60947-2;
- **d)** a corrente nominal do disjuntor geral **não deve ser superior à capacidade de condução de corrente dos cabos do ramal de carga** nas condições previstas para sua instalação, conforme ABNT NBR 5410;
- **e)** deve ser dimensionada de acordo com a **carga instalada** da UC, conforme **Tabela 1 e Tabela 2**.

### 6.2 **PODER DE INTERRUPÇÃO MÍNIMO** — Especificação 20, Tabela 20.1 (FL. 141/154)

**Tabela 20.1 – Características Nominais dos Disjuntores**

| Nº de polos | **1 POLO** | **2 POLOS** | **2 POLOS** | **3 POLOS** | **3 POLOS** |
|---|---|---|---|---|---|
| **Corrente nominal (A)** | 50, 63 | 50, 63 | 90, 100 | **50, 63** | **80, 100, 125** |
| **Tensão de operação (V)** | 220 | 220/380 e 220/440 | 220/440 | **220/380** | **220/380** |
| **Frequência nominal (Hz)** | 60 | 60 | 60 | 60 | 60 |
| **Capacidade de interrupção de curto (kA) — NBR IEC 60947-2** | 4,5 | 4,5 | 10 | **4,5** | **10** |
| **Capacidade de interrupção de curto (kA) — NBR NM 60898** | 3 | 3 | — | **3** | — |

> *Observação metodológica:* esta tabela foi reconstruída a partir da extração de texto da FL. 141/154; a diagramação original é multicoluna. **Recomenda-se conferência visual na norma antes de emitir a lista de material.**

Notas da Especificação 20 (FL. 141–142/154):
1. Devem seguir NBR IEC 60898, NBR IEC 60947-2 e **E-321.0033** da Celesc D;
4. Destinam-se a **instalações abrigadas** e devem ser adequados para operação **entre −5 °C e 40 °C**;
5. Devem possuir **disparadores térmicos** (sobrecarga) e **disparadores eletromagnéticos** (curto-circuito);
8. Identificação legível e indelével com: fabricante, tipo/modelo, tensão nominal (V), corrente nominal (A) e **capacidade de interrupção em curto-circuito referida às tensões nominais (kA)**;
9. As características nominais **mínimas** estão na Tabela 20.1;
**10. O disjuntor termomagnético deve ter CURVA C de atuação.**

> **PARA ESTE PROJETO (trifásico 220/380 V):** disjuntor tripolar; **curva C**; **Icu/Icn mínimo de 4,5 kA (60947-2) para 50 e 63 A** e **10 kA (60947-2) para 80, 100 e 125 A**. Acima de 63 A é obrigatoriamente **caixa moldada**.

### 6.3 **DPS — É EXIGIDO NO PADRÃO DE ENTRADA? SIM, OBRIGATÓRIO** (item 5.4.10, FL. 45/154)

> "**A entrada de energia elétrica DEVE ser provida de Dispositivo de Proteção Contra Surtos (DPS)** e deve também atender a **ABNT NBR IEC 61643-11** e a **Especificação E-321.0031**"

| Situação da edificação | Classe do DPS | Corrente | Condutor de ligação mínimo | Uc (tensão máx. de operação) |
|---|---|---|---|---|
| **SEM** Sistema de Proteção Contra Descargas Atmosféricas (SPDA) | **Classe II** | **corrente nominal de 20 kA** | **6 mm²** | **275 V** |
| **COM** SPDA | **Classe I** | **corrente de impulso mínima de 12,5 kA** | **16 mm²** | **275 V** |

- ambos **instalados conforme NBR 5410**;
- **c) deve ser instalado NA CAIXA DE MEDIÇÃO**, conforme os desenhos desta Norma;
- d) o fabricante deve ser **certificado** e o modelo **homologado pela Celesc D**.

> **APLICAÇÃO:** galpão industrial de 180 m² em SC — verificar necessidade de SPDA pela NBR 5419. **Se houver SPDA → DPS classe I, 12,5 kA, cabo de ligação 16 mm². Se não houver → DPS classe II, 20 kA, cabo de ligação 6 mm².** Em ambos os casos, **Uc = 275 V** e o DPS fica **dentro da caixa de medição** (as caixas CPM/CPP/CML/CPL, CAM/CAP e MEE já têm suporte e visor para o DPS — Especificações 05 nota 4 e 06 notas 2 e 3).

---

## 7. UNIDADES CONSUMIDORAS COM MOTORES

### 7.1 **LIMITES DE POTÊNCIA DO MAIOR MOTOR EM BT** (item 5.2.1 f — "Condições não Permitidas", FL. 22/154)

> "São condições não permitidas: [...] **f) utilização na unidade consumidora conectada em baixa tensão de carga susceptível a provocar distúrbios ou danos no sistema elétrico ou nas instalações e/ou equipamentos elétricos de outros consumidores, tais como:**"

| Carga | **Limite acima do qual NÃO é permitida em BT** |
|---|---|
| **Motor monofásico a dois fios, alimentado em 220 V** | **potência superior a 3 cv** |
| **Motor monofásico, alimentado em 440 V** | **potência superior a 10 cv** |
| **Motor de indução TRIFÁSICO ou solda a motor** | **potência superior a 30 cv** |
| Máquina de solda a transformador monofásico | > 5 kVA, ou corrente de saída > 150 A |
| Máquina de solda a transformador, 380 V, 2 fases | > 8,7 kVA, ou corrente de saída > 250 A |
| Máquina de solda a transformador, 380 V, 3 fases, ligação delta-aberto invertido | > 15 kVA |
| Máquina de solda a transformador, 380 V, 3 fases, retificação em ponte trifásica | > 30 kVA |
| Aparelhos de raio-X (exceto odontológico) | qualquer |
| Fornos elétricos de indução para fundição | qualquer |
| Máquinas injetoras e extrusoras de plástico | qualquer |

**Notas do item 5.2.1 (FL. 23/154):**
1. Para o atendimento das cargas descritas acima, devem ser observados os critérios e padrões de fornecimento da **Norma N-321.0002** (tensão primária);
2. Para conexão de UC com carga potencialmente perturbadora, devem ser atendidos os requisitos da **Instrução Normativa I-332.0028**;
3. A instalação que cause perturbações indesejáveis (flutuação de tensão etc.) **deve ser corrigida às expensas do consumidor**, sob pena de suspensão do fornecimento.

### 7.2 **PARTIDA DE MOTORES TRIFÁSICOS** (item 5.2.2.6, FL. 24/154) — REGRA CENTRAL

> "**Os motores trifásicos com potência de 5 cv até 30 cv devem possuir dispositivo que reduza a corrente de partida a um valor inferior a 2,25 vezes a corrente de plena carga, tal como soft-starter, inversor de frequência ou chave compensadora.**"

> **APLICAÇÃO DIRETA A ESTE PROJETO:**
> Nossos motores são **trifásicos de 1 CV e 2 CV**, portanto **abaixo do limiar de 5 cv**.
> ✅ **Podem partir DIRETAMENTE (partida direta), sem exigência de soft-starter, inversor ou chave compensadora**, por não estarem na faixa de 5 a 30 cv do item 5.2.2.6.
> ✅ Estão muito abaixo do limite de **30 cv** do item 5.2.1 f para motor de indução trifásico em BT.
> ➡️ **No memorial descritivo, citar expressamente os itens 5.2.1 f e 5.2.2.6 da N-321.0001 para justificar a partida direta.**
> ➡️ Se em revisão futura for incluído qualquer motor **≥ 5 cv**, será **obrigatório** o dispositivo de partida com I_partida < 2,25 × I_nominal.

### 7.3 Demanda dos motores para o dimensionamento

Usar a **Tabela 04 da N-321.0001** (FL. 57/154, transcrita no item 2.5 deste documento). Para o nosso caso: 1 motor de **1 CV trifásico → 1,52 kVA**; 1 motor de **2 CV trifásico → 2,70 kVA**. Se houver mais de um motor de mesma potência, ler direto na coluna correspondente à quantidade (a tabela já embute o fator de demanda mostrado na última linha).

**Alerta do Mussoi (2024, p. 29):** "nas **instalações industriais** pode ser necessária uma determinação mais específica do fator de demanda a ser utilizado no cálculo da corrente demandada, em função das características dos equipamentos a serem utilizados."

---

## 8. O QUE A CELESC EXIGE QUE CONSTE NO PROJETO PARA APROVAÇÃO

### 8.1 Documento sempre obrigatório: **Declaração de Carga Instalada no Grupo B** (item 5.7, FL. 50/154)

> "**5.7.1.** O interessado deve solicitar ao **projetista ou instalador** de sua unidade consumidora o formulário **Declaração de Carga Instalada no Grupo B**, modelo no **Anexo 7.5** [FL. 149/154], **devidamente preenchido, contendo dados da instalação**, e entregar junto ao atendimento presencial **ou preencher via canal digital comercial da Celesc D**, para efetuar o **pedido de conexão nova ou alteração de conexão**."

> *O formulário do Anexo 7.5 é apresentado na norma como imagem/figura (FL. 149/154), sem texto extraível. **Baixar o formulário atualizado em www.celesc.com.br → Projeto Elétrico & Normas → Padrão de Entrada.***

### 8.2 **Quando é exigido PROJETO ELÉTRICO + ART/DRT** (gatilhos)

| Gatilho | Exigência | Item |
|---|---|---|
| **Carga instalada acima de 65 kW, com disjuntor a partir de 125 A** | "deve ser justificada através da apresentação de **projeto com o cálculo da demanda, por profissional habilitado**, e do **Documento de Responsabilidade Técnica de projeto, via Agência WEB**" | **5.3.3.7**, FL. 28/154 |
| **Carga instalada superior a 75 kW** atendida em BT | preencher os documentos da **I-321.0027**; apresentar **estudo do cálculo da demanda por profissional habilitado, acompanhado de Documento de Responsabilidade Técnica** | **5.2.2.8**, nota, FL. 25/154 |
| **Conexão trifásica com proteção geral de 125 A** | "deve ser **calculada a demanda** para o dimensionamento do padrão de entrada, **a critério do projetista**" | Nota 1 da **Tabela 01**, FL. 54/154 |
| **Conexão com proteção geral ≥ 150 A** (Tabela 02) | idem | Nota 1 da **Tabela 02**, FL. 55/154 |
| **Ramal de carga com queda de tensão relevante** | "sob responsabilidade do projetista, o ramal de carga deve ser considerado no **cálculo da queda de tensão** e atender o inciso **6.2.7 da ABNT NBR 5410**" | **5.4.12 t**, FL. 50/154 |

> **"ART"** — a norma usa a expressão genérica **"Documento de Responsabilidade Técnica"** (DRT), que abrange **ART do CREA** e **RRT do CAU**. **NÃO LOCALIZADA** menção literal à sigla "ART" no corpo da N-321.0001 rev. dez/2025.

### 8.3 Exigências gerais aplicáveis ao projeto (item 5.1, FL. 21/154)

- **5.1.3** — os materiais utilizados devem atender às **especificações da Celesc D, do INMETRO, da ABNT** e, na ausência destas, às exigências dos órgãos oficiais competentes e normas internacionais;
- **5.1.4** — casos não previstos ou de características excepcionais devem ser **encaminhados previamente à Celesc D para apreciação**, com justificativa técnica;
- **5.1.5** — "**o projeto, a especificação e a execução da entrada de energia elétrica devem atender às normas da Celesc D, ABNT, Normas Regulamentadoras e portarias de demais órgãos oficiais competentes**";
- **5.1.6** — "cabe à Celesc D **vistoriar a entrada de energia elétrica até o sistema de medição**, incluindo os condutores e eletrodutos situados na saída da caixa de medição e respectivo aterramento";
- **5.1.7** — após o ponto de conexão, é responsabilidade do consumidor manter a adequação técnica e a segurança das instalações internas.

### 8.4 NR-10 (item 5.6, FL. 50/154)

- **5.6.1** — "**as instalações e os PROJETOS ELÉTRICOS devem atender o estabelecido na Norma Regulamentadora NR 10** – Segurança em Instalações e Serviços em Eletricidade";
- **5.6.2** — construção, montagem, operação, reforma, ampliação, reparação e inspeção **somente devem ser realizadas por profissionais habilitados, capacitados ou autorizados**.

### 8.5 Prazos e validade

- **5.9.1 (FL. 51/154)** — "**para os casos em que é solicitado apresentar projeto, o prazo de validade é de 36 meses**";
- **5.8.1 (FL. 51/154)** — projeto conforme a norma anterior é aceito **somente no período transitório de 6 meses** após a publicação desta Norma no site da Celesc D;
- **5.8.2** — a entrada de energia construída conforme a norma anterior, ainda não energizada, é aceita **pelo prazo de 6 meses** a partir da publicação;
- Manual Simplificado (p. 8) — a **vistoria** deve ser efetuada em até **3 dias úteis na área urbana** e 5 dias úteis na área rural;
- Manual Simplificado (p. 26) — o prazo ANEEL para a **ligação** do grupo B é de **2 dias úteis em área urbana** após a aprovação da vistoria.

### 8.6 Roteiro de projeto do Mussoi que gera os dados exigidos (Mussoi 2024, §18.1, p. 65)

Passos 10 a 17, na ordem: (10) potência ativa demandada total; (11) **tipo de fornecimento — tensão e nº de fases, de acordo com as normas da concessionária**; (12) potência aparente demandada total; (13) **corrente total demandada**; (14) **corrente de dimensionamento do ramal de entrada**; (15) **tipo de instalação do ramal de entrada, segundo os critérios de projeto e padrões da concessionária**; (16) **seção e tipo de condutor do ramal de entrada prescritos pelas normas da concessionária**; (17) **corrente nominal do disjuntor de proteção do ramal de entrada prescrita pelas normas da concessionária**.

O **quadro de cargas** do projeto (Mussoi 2024, Tabela 26, p. 66) deve trazer, no rodapé: Potência Ativa Total (W), Fator de Demanda, **Potência Ativa Total Demandada (W)**, **Tensão de Alimentação (V)**, **Número de Fases**, **Potência Aparente Total Demandada (VA)**, **Corrente Total Demandada (A)**, **Tipo de instalação do ramal de entrada**, **Condutor do ramal de entrada (tipo e mm²)**, **Disjuntor do ramal de entrada (A)** e a coluna "**Padrão Mínimo Celesc**" (referenciada à Norma Técnica **Celesc N-321.0001**).

### 8.7 Normas correlatas a citar no memorial (item 6.1 — Consultas, FL. 51–52/154)

N-321.0002 (tensão primária) · N-321.0003 (edificações de uso coletivo) · I-321.0027 (carga > 75 kW direto na rede secundária) · I-321.0028 (gerador particular) · I-321.0032 (SCI) · I-321.0043 (recarga veicular) · I-332.0028 (cargas potencialmente perturbadoras) · I-432.0004 (micro/minigeração) · E-321.0022 (poste com caixa incorporada) · E-321.0031 (DPS) · E-321.0033 (disjuntor) · E-321.0037 (caixa de alumínio) · E-321.0038 (caixa de policarbonato) · E-313.0052 (cabo multiplexado) · E-313.0007 (ferragens/acessórios) · E-313.0010 e E-313.0066 (postes) · E-313.0011 (isoladores).

**Aspectos legais (item 3, FL. 14–15/154):** REN ANEEL 1000/2021; REN ANEEL 956/2021 (PRODIST); regulamentações INMETRO; legislação federal, estadual e municipal; **NR 10**; **NBR 5410**; **NBR 15820** (caixa para medidor); NBR 15465; NBR 15715; NBR 5597; NBR 5598; NBR NM 280; NBR NM 247-3; NBR 7286; NBR 7287.

---

## APLICAÇÃO A ESTE PROJETO

### A. GUIA DE CONSULTA — passo a passo, da Fase 2 até a lista de material do padrão de entrada

**Dados de partida:** galpão industrial 180 m², SC, BT **380/220 V trifásico a 4 fios**, QM em parede externa norte, entrada **aérea**, demanda estimada **30 a 75 kW**.

**PASSO 0 — Confirmar o enquadramento em BT.**
Carga instalada **≤ 75 kW** → BT garantida (item 5.3.1, FL. 26/154). Se ultrapassar 75 kW, só há BT pela exceção do item 5.2.2.8 (proteção geral ≤ 175 A + conveniência técnica da Celesc + I-321.0027) — **evitar**.

**PASSO 1 — Calcular P_D (potência ativa demandada), em W** — Mussoi §7.6, p. 27–28; motores pela **Tabela 04** da N-321.0001 (FL. 57/154).

**PASSO 2 — Calcular S_D (potência aparente demandada), em VA:**
$$S_D = \frac{P_D}{\cos\phi}, \quad \cos\phi = 0,95 \text{ (usual)}$$
*(Mussoi 2024, §7.7, p. 28)*

**PASSO 3 — Calcular I_D (corrente demandada), em A:**
$$I_D = \frac{S_D}{N_F \cdot V_F} = \frac{P_D}{0,95 \cdot N_F \cdot V_F}, \quad N_F = 3, \ V_F = 220\ \text{V}$$
$$\boxed{I_D = \frac{S_D}{660}}$$
*(Mussoi 2024, §7.7, p. 29)*
> Equivalente a $I_D = S_D / (\sqrt{3} \cdot 380)$ — a diferença é de ~0,3 %, desprezível.

**PASSO 4 — Calcular I_dim (corrente de dimensionamento), com margem de 25 %:**
$$I_{dim} = 1,25 \cdot I_D \qquad\text{e exigir}\qquad I_{cond} > I_{dim} > I_{disj}$$
*(Mussoi 2024, §7.8, p. 29)*

**PASSO 5 — ⭐ ENTRAR NA TABELA 01 DA N-321.0001 (FL. 54/154), bloco "Trifásico 220/380 V" (categorias C1 a C5).**
Entrar **simultaneamente** pelas duas colunas de enquadramento e **adotar a categoria mais exigente**:
- coluna "**Carga Total Instalada na Unidade Consumidora (kW)**" ← soma das potências nominais de placa;
- coluna "**Demanda (kVA)**" ← o **S_D** do Passo 2 convertido em kVA.

**PASSO 6 — Ler na linha da categoria, da esquerda para a direita:**
1. **Disjuntor geral (A)** → especificar tripolar, **curva C** (Especificação 20 nota 10); **caixa moldada se > 63 A** (item 5.4.9 c); **Icu ≥ 4,5 kA** (50/63 A) ou **≥ 10 kA** (80/100/125 A).
2. **Condutor do ramal de conexão aéreo (multiplexado XLPE 90 °C, Cu ou Al)** → *fornecido pela Celesc D* (item 5.5.1). **Em SC litorânea/carbonífera: obrigatoriamente COBRE** (item 5.4.1.1 b).
3. **Condutor do ramal de entrada/saída/carga (unipolar HEPR/EPR/XLPE 90 °C, Cu)** → **nosso material**, fornecido e instalado pelo consumidor (item 5.5.3). **Neutro de mesma seção das fases** (item 5.4.3.2 c).
4. **Eletroduto — coluna "aparente ou embutido em alvenaria"** (entrada aérea em parede) → converter a polegada em DN pela **Tabela 05** (FL. 58/154). PVC rígido rosqueável pesado ou aço-carbono zincado; **o trecho até o solo, quando aparente, deve ser de aço-carbono zincado tipo pesado** (item 5.4.3.3 j).
5. **Condutor de aterramento (Cu)** → mínimo **10 mm²** absoluto (item 5.4.11.2 a); descida em eletroduto exclusivo **≥ 3/4″**.
6. **Pontalete** → só se a edificação estiver no limite da via pública; para C2–C5 a tabela indica **"Não"**.

**PASSO 7 — Escolher a caixa de medição pelo disjuntor** (item 5.4.8.1, FL. 40–41/154):

| Disjuntor trifásico resultante | Caixa / posto exigido |
|---|---|
| **≤ 63 A** (C1, C2) | **Poste com caixa de medição incorporada — "kit postinho"** é obrigatório na conexão aérea (5.4.8.1 d). Caixa polifásica **CPP** (policarbonato, 520 × 260 × 180 mm) ou **CAP** (alumínio, mesmas dimensões). Mureta pré-fabricada permitida. |
| **80 e 100 A** (C3, C4) | **Caixa MEE** (alumínio, 680 × 550 × 250 mm), Desenhos 30, 31 e 44 — **ou** MMD com 3 caixas polifásicas de policarbonato em muro/mureta/parede (Desenho 46). |
| **125 A** (C5) | **Caixa MEE**, Desenhos 30, 32 e 45 — **ou** MMD do Desenho 47. |

**PASSO 8 — Locar o QM:** limite do terreno com a via pública (5.4.8.4 a); se área frontal for estacionamento industrial, **até 5 m do limite** (5.4.8.4 c); **face superior ≤ 180 cm do piso** (5.4.8.3 g); face frontal **projetada 1 a 2 cm** do plano do muro/parede (5.4.5 d); **eletroduto de entrada à ESQUERDA, o de saída à DIREITA** (5.4.3.3 k); ≥ 50 cm de raio do hidrômetro/lixeira (5.4.8.4 g); proteção de mureta ≥ 70 cm se houver circulação de veículos (5.4.8.4 j).

**PASSO 9 — Fechar aterramento e DPS:** 1 haste 5/8″ × 2.400 mm aço-cobre; caixa de inspeção 300 × 300 × 400 mm a ≥ 50 cm do posto, tampa de ferro nodular; condutor verde Cu contínuo sem emenda em eletroduto exclusivo ≥ 3/4″; equipotencialização N↔PE **na barra de terra do QM**; **DPS obrigatório dentro da caixa de medição** (classe II 20 kA / cabo 6 mm² sem SPDA; classe I 12,5 kA / cabo 16 mm² com SPDA; Uc 275 V em ambos).

**PASSO 10 — Verificar queda de tensão** do ramal de carga (item 5.4.12 t + NBR 5410 item 6.2.7) e conferir que a soma dos ramais de conexão + carga **≤ 100 m em área urbana** (5.4.8.4 f); ramal de conexão em vão único **≤ 35 m** (40 m em final de rede) (5.4.1 f).

---

### B. ⭐ FAIXAS APLICÁVEIS A ESTE PROJETO — DEMANDA DE 30 A 75 kW EM 380/220 V TRIFÁSICO

Correntes calculadas por $I_D = S_D / 660$ e $I_{dim} = 1{,}25 \cdot I_D$ (valores de referência para conferência; a Tabela 01 é entrada por kW/kVA, não por corrente):

| Cat. | Carga instalada (kW) | **Demanda (kVA)** | I_D aprox. (A) | I_dim aprox. (A) | **Disjuntor (A)** | **Ramal entrada Cu (mm²)** | **Eletroduto aparente (pol / DN)** | **Aterr. Cu (mm²)** | **Caixa / posto** |
|---|---|---|---|---|---|---|---|---|---|
| **C1** | 25 < C ≤ 30 | D ≤ 30 | ≤ 45 | ≤ 57 | **50** | **10** | **1 1/2″ / DN 40** | **10** | Kit postinho (caixa polifásica CPP/CAP) |
| **C2** | 30 < C ≤ 42 | 30 < D ≤ 40 | 45–61 | 57–76 | **63** | **16** | **1 1/2″ / DN 40** | **16** | Kit postinho (caixa polifásica CPP/CAP) |
| **C3** | 42 < C ≤ 50 | 40 < D ≤ 45 | 61–68 | 76–85 | **80** | **16** | **1 1/2″ / DN 40** (subt.: 2″) | **16** | **Caixa MEE** (680×550×250) ou MMD |
| **C4** | 50 < C ≤ 65 | 45 < D ≤ 60 | 68–91 | 85–114 | **100** | **25** | **2″ / DN 50** | **16** | **Caixa MEE** ou MMD |
| **C5** | 65 < C ≤ 75 | 60 < D ≤ 75 | 91–114 | 114–142 | **125** | **50** | **2″ / DN 50** (subt.: 3″) | **16** | **Caixa MEE** ou MMD |

*Ramal de conexão aéreo correspondente (fornecido pela Celesc): C1 → 10 mm² Cu / 10 Al; C2 → 10 Cu / 25 Al; C3 → 16 Cu / 25 Al; C4 → 25 Cu / 35 Al; C5 → 35 Cu / 50 Al.*
*Neutro em todos os casos: **mesma seção das fases** (item 5.4.3.2 c).*

### C. O PADRÃO RESULTANTE EM CADA EXTREMO DA FAIXA 30–75 kW

#### 🔻 EXTREMO INFERIOR — demanda ≈ 30 kVA (carga instalada ~30–42 kW) → **CATEGORIA C2**

| Componente | Especificação |
|---|---|
| Tipo de fornecimento | **Trifásico a 4 fios, 220/380 V** (item 5.3.2.3) |
| **Disjuntor geral** | **63 A tripolar, curva C**, NBR NM 60898, **Icn ≥ 3 kA** (ou NBR IEC 60947-2, **Icu ≥ 4,5 kA**), certificação INMETRO obrigatória (≤ 63 A) |
| **Ramal de entrada/saída/carga** | **3 × 16 mm² + N 16 mm²**, Cu unipolar HEPR/EPR/XLPE 90 °C, ST2, 0,6/1 kV, classe 2 |
| **Ramal de conexão (Celesc)** | multiplexado **10 mm² Cu** (obrigatório Cu em região litorânea/carbonífera) ou 25 mm² Al |
| **Eletroduto de entrada** | **1 1/2″ → DN 40 (aço-carbono)** ou **DN 50 externo (PVC rígido rosqueável pesado)** |
| **Condutor de aterramento** | **16 mm² Cu** verde, contínuo, em eletroduto exclusivo ≥ 3/4″ |
| **Caixa / posto de medição** | ✅ **Kit postinho** (poste com caixa incorporada) é o padrão **obrigatório** para conexão aérea até 63 A (5.4.8.1 d). Caixa polifásica **CPP** (policarbonato) ou **CAP** (alumínio) — **520 × 260 × 180 mm** |
| **Documentação** | **Declaração de Carga Instalada no Grupo B** (Anexo 7.5). **Projeto + DRT não são obrigatórios** por este gatilho (carga < 65 kW e disjuntor < 125 A) — mas o projeto será apresentado por exigência da disciplina |
| Pontalete | Tabela 01 indica **"Não"** para C2 |

#### 🔺 EXTREMO SUPERIOR — demanda ≈ 75 kVA (carga instalada 65–75 kW) → **CATEGORIA C5**

| Componente | Especificação |
|---|---|
| Tipo de fornecimento | **Trifásico a 4 fios, 220/380 V** (item 5.3.2.3) — **no limite máximo da BT** |
| **Disjuntor geral** | **125 A tripolar, EM CAIXA MOLDADA** (obrigatório > 63 A — item 5.4.9 c), NBR IEC 60947-2, **Icu ≥ 10 kA**, **curva C** |
| **Ramal de entrada/saída/carga** | **3 × 50 mm² + N 50 mm²**, Cu unipolar HEPR/EPR/XLPE 90 °C, ST2, 0,6/1 kV, classe 2 |
| **Ramal de conexão (Celesc)** | multiplexado **35 mm² Cu** ou 50 mm² Al |
| **Eletroduto de entrada** | **2″ → DN 50 (aço-carbono)** ou DN 60 externo (PVC). *Se subterrâneo: **3″***  |
| **Condutor de aterramento** | **16 mm² Cu** verde (35 mm² se aço-cobre) |
| **Caixa / posto de medição** | ⛔ **Kit postinho NÃO é permitido.** Obrigatório: **caixa MEE** (alumínio, **680 × 550 × 250 mm**), Desenhos 30, 32 e 45 — **ou** Montagem de Medição Direta (MMD) do Desenho 47, **em muro ou mureta de alvenaria de espessura ≥ 35 cm** |
| **Documentação** | ⚠️ **OBRIGATÓRIOS: projeto com cálculo da demanda por profissional habilitado + Documento de Responsabilidade Técnica (ART/RRT) de projeto, via Agência WEB** (item 5.3.3.7 — carga > 65 kW com disjuntor a partir de 125 A). Além da Declaração de Carga Instalada. Nota 1 da Tabela 01 reforça: "para a conexão trifásica com proteção geral de 125 A deve ser calculada a demanda" |
| Validade do projeto | **36 meses** (item 5.9.1) |

### D. ALERTAS DE PROJETO — ler antes de fechar a Fase 3

1. ⚠️ **O QM na "parede externa norte" pode conflitar com o item 5.4.8.4 a** (posto de medição **no limite do terreno com a via pública**). Só é aceitável se essa parede for o limite frontal, ou pela exceção industrial do item 5.4.8.4 c (área frontal de estacionamento, **≤ 5 m do limite da via**). **Definir a implantação do galpão no terreno antes de locar o QM.**
2. ⚠️ **O item 5.4.5 condiciona a caixa em muro/mureta/parede à "entrada subterrânea".** Para **entrada aérea** com disjuntor **≤ 63 A**, a norma exige **kit postinho** (5.4.8.1 d). Para **80–125 A** com entrada aérea, a rota normativa é **caixa MEE / MMD em muro ou mureta**, conforme **Desenho 6** (5.4.5 c). **Se o QM tiver mesmo de ficar na parede do galpão com entrada aérea, a solução normativa é o Desenho 11 (conexão aérea em pontalete com posto de medição aparente em parede), restrito a edificações no limite da via pública (5.4.6.2).**
3. ⚠️ **Fronteira C2/C3 (63 A → 80 A) é o degrau de custo mais caro do projeto:** cruzar de 63 A para 80 A elimina o kit postinho e obriga caixa MEE / MMD em muro de alvenaria de 35 cm. **Vale a pena refinar o cálculo de demanda para verificar se o projeto fecha em C2.**
4. ⚠️ **Fronteira C4/C5 (100 A → 125 A) dispara a obrigação de projeto + ART via Agência WEB** (item 5.3.3.7).
5. ✅ Motores de **1 CV e 2 CV trifásicos**: partida direta liberada (abaixo dos 5 cv do item 5.2.2.6); muito abaixo do limite de 30 cv do item 5.2.1 f.
6. ✅ **DPS é obrigatório** no padrão de entrada e vai **dentro da caixa de medição** (item 5.4.10).
7. ✅ Em **Santa Catarina litorânea ou carbonífera**, o cabo do ramal de conexão **deve ser de cobre** (item 5.4.1.1 b) — verificar o município.
8. ℹ️ A **altura do centro do medidor** não está em texto na norma; está apenas cotada graficamente nos Desenhos 20, 21, 22 e 11. O único limite textual é **face superior ≤ 180 cm do piso** (item 5.4.8.3 g). **Conferir visualmente os desenhos antes de cotar a prancha.**

---

### E. ITENS MARCADOS "NÃO LOCALIZADO"

| Item solicitado | Situação |
|---|---|
| Códigos de caixa "CM-1", "CM-2", "N" | **NÃO LOCALIZADO** na N-321.0001 rev. dez/2025 — não existem nessa norma. Os códigos vigentes são CPM/CPP/CML/CPL/CPQ e CAM/CAP/MEE |
| **Altura do CENTRO DO MEDIDOR** em relação ao piso | **NÃO LOCALIZADO em texto.** Cotado apenas graficamente (Desenhos 11, 20, 21, 22). Limite textual disponível: face superior da caixa **≤ 180 cm do piso ou solo** (item 5.4.8.3 g, FL. 42/154) |
| **Resistência máxima de aterramento** | **NÃO LOCALIZADO.** A N-321.0001 rev. dez/2025 não fixa valor limite de resistência de aterramento |
| Distância máxima do QM ao poste (cota isolada) | Não existe como cota isolada. As regras equivalentes são: ramal de conexão em **vão único ≤ 35 m** (40 m em final de rede) — item 5.4.1 f; soma dos ramais de conexão + carga **≤ 100 m urbano / 200 m rural** — item 5.4.8.4 f; ramal de entrada subterrâneo **≤ 30 m em via pública** — item 5.4.7.1 c |
| Sigla literal "ART" na norma Celesc | **NÃO LOCALIZADA.** A norma usa "**Documento de Responsabilidade Técnica**" (itens 5.2.2.8 e 5.3.3.7), que abrange ART/CREA e RRT/CAU |
| Tabela 02 do Manual Simplificado (dimensionamento) | Publicada como **imagem** (p. 25 do Manual), sem texto extraível — e desatualizada frente à rev. dez/2025. **Usar a Tabela 01 da N-321.0001** |
| Mussoi, Anexo C (p. 108) | É uma **reprodução em imagem** da tabela da norma Celesc ("Fonte: Norma Técnica N-321-0001 - CELESC"), sem texto extraível e em versão anterior. **Substituído pela transcrição integral do item 2 deste documento** |

---

*Documento A5 elaborado a partir da leitura direta de: CELESC D, N-321.0001 rev. dezembro/2025 (154 folhas); CELESC, Manual Simplificado do Padrão de Entrada de Energia Elétrica; MUSSOI, F. L. R., Projetos de Instalações Elétricas Prediais, 5ª ed. (em elaboração), IFSC, 2024.*
