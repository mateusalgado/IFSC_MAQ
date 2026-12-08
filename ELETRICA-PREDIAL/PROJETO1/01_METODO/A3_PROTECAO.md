# A3 — PROTEÇÃO E ATERRAMENTO

**Projeto Elétrico Industrial Básico — Galpão 15 × 12 m (180 m²), 380/220 V trifásico 4 fios, esquema TN‑S**
Metodologia: MUSSOI, F. L. R. *Projetos de Instalações Elétricas Prediais*, 5ª ed. (em elaboração), IFSC, 2024 — daqui em diante **(Mussoi 2024, p. XX)**.
Norma: **ABNT NBR 5410:2004** — citada por item e/ou tabela.
Norma da concessionária: **Celesc N‑321.0001** (rev. Res. DCL nº 143/2025) — citada quando o ponto é de padrão de entrada.

> **Regra de honestidade adotada neste documento:** todo valor numérico é rastreável à fonte citada. Onde a fonte não traz o dado, está escrito **NÃO LOCALIZADO** e, quando existir prática comercial corrente, ela é apresentada **explicitamente rotulada como não normativa**.

---

## 1. DISJUNTOR TERMOMAGNÉTICO

### 1.1 Princípio de funcionamento

> "O disjuntor termomagnético é um dispositivo de manobra e proteção capaz de estabelecer, conduzir e interromper correntes em condições normais e em situação de sobrecarga ou curto‑circuito. A proteção contra sobrecarga é baseada em um disparador térmico (bimetal), enquanto a proteção contra curto‑circuito é baseada em um disparador eletromagnético (bobina)." **(Mussoi 2024, p. 51)**

Ou seja, são **dois disparadores em série no mesmo invólucro**:

| Disparador | Grandeza que sente | Tipo de falta que elimina | Tempo de atuação |
|---|---|---|---|
| Térmico (bimetal) | aquecimento acumulado (I²t) | **sobrecarga** | tempo inverso (segundos a minutos) |
| Eletromagnético (bobina) | valor instantâneo da corrente | **curto‑circuito** | instantâneo (< 0,1 s) |

Definições correlatas que o Mussoi usa e que valem para qualquer dispositivo de proteção **(Mussoi 2024, p. 50)**:
- **corrente nominal** — valor eficaz da corrente de regime permanente que o dispositivo conduz indefinidamente sem que a elevação de temperatura exceda os valores especificados;
- **corrente de operação** — valor de corrente no qual o dispositivo atua e interrompe o circuito;
- **tensão nominal** — valor eficaz da tensão pela qual o dispositivo é designado;
- **tempo de abertura** — intervalo entre o início da abertura do circuito e a interrupção da corrente;
- **tempo de interrupção** — intervalo total desde o início do processo de abertura até a interrupção da corrente.

### 1.2 Curvas B, C e D — faixas de atuação instantânea

O Mussoi classifica os disjuntores em **três faixas de atuação instantânea, identificadas no corpo do dispositivo** **(Mussoi 2024, p. 51–52)**:

| Curva | Faixa de disparo instantâneo | Aplicação segundo o Mussoi |
|---|---|---|
| **B** | **3·In a 5·In** | "cargas resistivas com pequena corrente de partida, como **lâmpadas incandescentes, fornos e aquecedores elétricos**" (p. 51) |
| **C** | **5·In a 10·In** | "cargas de média corrente de partida, como **cargas com motores elétricos e lâmpadas fluorescentes**" (p. 52) |
| **D** | **10·In a 20·In** | "cargas com corrente de partida elevada, como **motores mais potentes e transformadores**" (p. 52) |

**Por que motores exigem C ou D.** A corrente de partida de motores "pode ser de **4 a 9 vezes** a corrente nominal nos motores trifásicos de dois polos, ou de **4 a 7 vezes** nos motores trifásicos com mais de dois polos" **(Mussoi 2024, p. 69)**. Um disjuntor curva B (disparo em 3·In a 5·In) dispararia na própria partida. A curva C (5–10·In) cobre a faixa 4–7/4–9·In; a curva D (10–20·In) é reservada a motores maiores ou partidas prolongadas.
A NBR‑5410 reforça o princípio: a partida de motores e lâmpadas de descarga produz "correntes de sobrecarga transitórias, que **não devem provocar a atuação dos dispositivos de proteção**" **(Mussoi 2024, p. 57)**.
A NBR‑5410 acrescenta, sobre a seleção do dispositivo contra sobrecargas: "Em certos casos, para evitar atuação indesejada, deve ser considerado o valor de crista das correntes de carga" **(NBR‑5410, item 6.3.4.2, nota)**.

### 1.3 Correntes nominais comerciais padronizadas

- Faixa geral dos mini disjuntores: **"disjuntores de pequeno porte (mini disjuntores), disponíveis para correntes nominais entre 5 e 125 A"** **(Mussoi 2024, p. 52)**.
- Valores comerciais efetivamente usados pelo Mussoi nas tabelas de dimensionamento **(Mussoi 2024, Tabela 23, p. 58 e Tabela 24, p. 59)**:

**10 – 15 – 20 – 25 – 30 – 35 – 40 – 50 – 60 – 70 – 90 – 100 A** (Tabela 24 inclui ainda o valor **6 A** como disjuntor a jusante).

> Observação: a Tabela 23 (p. 58) usa apenas os degraus **10, 15, 20, 25, 30, 35, 40, 50, 60, 70, 90 e 100 A**. Valores como 16 A, 32 A e 63 A (série IEC/EN 60898) **NÃO LOCALIZADOS** na apostila do Mussoi — a apostila trabalha com a série da fonte Bticino/Cotrim.

### 1.4 Poder de interrupção (kA) e como escolher

O Mussoi **não desenvolve o critério de escolha do poder de interrupção**; ele apenas o exibe em exemplos de projeto industrial, onde especifica disjuntores "com **capacidade de ruptura de 20 kA**" e "capacidade de interrupção 20 kA" **(Mussoi 2024, p. 95, itens 13, 25 e 26 da Figura 20‑8)**. Ele também registra que a etapa de projeto industrial "Determinação das correntes de curto‑circuito" antecede a "Determinação dos dispositivos de proteção e comando" **(Mussoi 2024, p. 94)** e que "a avaliação e cálculo das possíveis correntes de faltas é um problema complexo e **não está no escopo desse material**" **(Mussoi 2024, p. 57)**.

O critério normativo é da NBR‑5410:

> "**5.3.5.5.1** A capacidade de interrupção do dispositivo deve ser no mínimo igual à corrente de curto‑circuito presumida no ponto onde for instalado. Só se admite um dispositivo com capacidade de interrupção inferior se houver, a montante, um outro dispositivo com a capacidade de interrupção necessária; neste caso, as características dos dois dispositivos devem ser coordenadas de tal forma que a energia que eles deixam passar não seja superior à que podem suportar, sem danos, o dispositivo situado a jusante e as linhas por eles protegidas." **(NBR‑5410, item 5.3.5.5.1)**

**Como escolher, na prática:**
1. Calcular (ou obter da concessionária) a **Icc presumida** no barramento onde o disjuntor será instalado.
2. Escolher Icu/Icn **≥ Icc presumida** naquele ponto.
3. Se não for possível, usar **proteção de retaguarda (backup / filiação)**, coordenada conforme 5.3.5.5.1 — a integral de Joule deixada passar pelo dispositivo de montante não pode exceder a suportada pelo de jusante e pelos condutores.
4. A Icc **decresce** à medida que se afasta do transformador; por isso o QM/QGBT exige kA maior que os QDT e os circuitos terminais.

**Valor de Icc no nosso ponto de entrega: NÃO LOCALIZADO** (deve ser solicitado à Celesc). Enquanto não houver o dado, adotar como referência o patamar usado pelo próprio Mussoi em instalação industrial de 300 kVA: **20 kA** **(Mussoi 2024, p. 95)** — ver §APLICAÇÃO.

---

## 2. COORDENAÇÃO CONTRA SOBRECARGA

### 2.1 A condição normativa (NBR‑5410, item 5.3.4.1)

Transcrição literal:

> "**5.3.4.1 Coordenação entre condutores e dispositivos de proteção**
> Para que a proteção dos condutores contra sobrecargas fique assegurada, as características de atuação do dispositivo destinado a provê‑la devem ser tais que:
> a) **I_B ≤ I_n ≤ I_z**; e
> b) **I₂ ≤ 1,45 · I_z**
> Onde:
> **I_B** é a corrente de projeto do circuito;
> **I_z** é a capacidade de condução de corrente dos condutores, nas condições previstas para sua instalação (ver 6.2.5);
> **I_n** é a corrente nominal do dispositivo de proteção (ou corrente de ajuste, para dispositivos ajustáveis), nas condições previstas para sua instalação;
> **I₂** é a corrente convencional de atuação, para disjuntores, ou corrente convencional de fusão, para fusíveis.
>
> NOTA — A condição da alínea b) é aplicável quando for possível assumir que a temperatura limite de sobrecarga dos condutores (ver tabela 35) não venha a ser mantida por um tempo superior a 100 h durante 12 meses consecutivos, ou por 500 h ao longo da vida útil do condutor. Quando isso não ocorrer, a condição da alínea b) deve ser substituída por: **I₂ ≤ I_z**." **(NBR‑5410, item 5.3.4.1)**

**Significado de cada termo:**

| Termo | Significado | De onde vem neste projeto |
|---|---|---|
| **I_B** | corrente de projeto — a corrente que o circuito realmente vai conduzir em regime | do quadro de cargas (agente A1) |
| **I_n** | corrente nominal do disjuntor (ou ajuste, se ajustável) | escolhida no catálogo/Tabela 23 |
| **I_z** | capacidade de condução do condutor **já corrigida** pelos fatores de temperatura e de agrupamento | do dimensionamento de condutores (agente A2) |
| **I₂** | corrente convencional de atuação do disjuntor (para disjuntores conforme NBR NM 60898, I₂ = 1,45·I_n) | do catálogo do dispositivo |

**Interpretação em uma frase:** o disjuntor tem de ser **grande o bastante para não desarmar com a carga normal** (I_n ≥ I_B) e **pequeno o bastante para não deixar o cabo cozinhar** (I_n ≤ I_z), e ainda a sua corrente convencional de atuação não pode ultrapassar 1,45·I_z.

### 2.2 Como o Mussoi apresenta a mesma ideia

O Mussoi **não escreve a inequação I_B ≤ I_n ≤ I_z com essa notação**. Ele apresenta os requisitos em forma de lista de comportamento do "dispositivo de proteção ideal" **(Mussoi 2024, p. 57)**:

> "Um dispositivo de proteção ideal deve:
> • Não atuar para correntes inferiores à capacidade de condução dos condutores;
> • Atuar sempre para correntes de sobrecarga até **1,45 vezes** a capacidade de condução dos condutores, mesmo que em tempos longos;
> • Atuar em tempos decrescentes para correntes de sobrecarga acima de 1,45 vezes a capacidade de condução dos condutores;
> • Atuar rapidamente no caso de correntes de curto‑circuito."

E condensa tudo na desigualdade prática:

> "Assim, a corrente nominal de atuação do disjuntor (**I_disj**) deve ser inferior à capacidade máxima de corrente do condutor (**I_cond**):
> **I_disj < I_cond**" **(Mussoi 2024, p. 57)**

Ele também registra as prescrições da NBR‑5410 que orientam esse dimensionamento **(Mussoi 2024, p. 57)**:
- os dispositivos contra sobrecorrentes "devem ser dimensionados **exclusivamente para proteção dos condutores** dos circuitos e **não para proteção dos aparelhos de utilização**";
- "o dimensionamento da proteção deve levar em consideração a capacidade de condução de corrente e os limites de sobrecorrente dos condutores";
- "os dispositivos de proteção contra sobrecorrentes devem ser previstos para **todos os condutores de fase**";
- "se o circuito utilizar **mais de uma fase**, o dispositivo de proteção deve ser **multipolar**";
- "**o condutor neutro não deve ser seccionado** em nenhum ponto da instalação".

E anota o efeito físico da sobrecarga: "uma corrente de sobrecarga da ordem de **10 a 20 %** superior à capacidade de condução eleva a temperatura dos condutores de **10 a 15 °C**, contribuindo para a redução de sua vida útil" **(Mussoi 2024, p. 57)**.

### 2.3 TABELA 23 — TRANSCRIÇÃO INTEGRAL

> **Tabela 23. Corrente nominal máxima dos disjuntores para os condutores e cabos de cobre.** **(Mussoi 2024, p. 58)**

**Corrente nominal máxima dos disjuntores (A)**

| Seção nominal do condutor (mm²) | 2 condutores carregados (monofásico) | 3 condutores carregados (trifásico) | 4 condutores carregados (2 circuitos no eletroduto) | 6 condutores carregados (3 circuitos no eletroduto) | 6 condutores carregados (2 circuitos no eletroduto) |
|---|---|---|---|---|---|
| **Condutores de cobre em eletroduto embutido em alvenaria (maneira de instalar B)** | | | | | |
| 1,5 | 15 | 15 | 10 | 10 | 10 |
| 2,5 | 20 | 20 | 15 | 15 | 15 |
| 4 | 30 | 25 | 25 | 20 | 20 |
| 6 | 40 | 35 | 30 | 25 | 25 |
| 10 | 50 | 50 | 40 | 40 | 40 |
| 16 | 70 | 60 | 60 | 50 | 50 |
| 25 | 100 | 70 | 70 | 70 | 70 |
| 35 | 100 | 100 | 100 | 70 | 70 |
| 50 | 100 | 100 | 100 | 100 | 100 |
| **Condutores de cobre em eletroduto sobre parede ou teto (maneira de instalar C)** | | | | | |
| 1,5 | 15 | 15 | 15 | 10 | 10 |
| 2,5 | 25 | 20 | 20 | 15 | 15 |
| 4 | 35 | 30 | 25 | 25 | 25 |
| 6 | 40 | 40 | 35 | 30 | 30 |
| 10 | 60 | 50 | 50 | 40 | 40 |
| 16 | 70 | 70 | 60 | 60 | 60 |
| 25 | 100 | 90 | 90 | 70 | 70 |
| 35 | 100 | 100 | 100 | 90 | 90 |
| 50 | 100 | 100 | 100 | 100 | 100 |

*Condições de validade (nota de rodapé da tabela):* "Condutores e cabos de cobre com **isolação de PVC/70 °C**, **temperatura ambiente de 30 °C** e **temperatura máxima no local de instalação dos disjuntores de 40 °C**." *Fonte: Bticino; Cotrim, 2009.* **(Mussoi 2024, p. 58)**

**Como usar a Tabela 23 (dois sentidos de leitura, conforme p. 58):**
- "Obter a corrente nominal do disjuntor para proteger um circuito **a partir da seção dos condutores**";
- "Obter o disjuntor e a seção dos condutores **a partir da corrente de referência de dimensionamento** do circuito".

**Exemplos transcritos da apostila (p. 58):**
> "Um circuito monofásico com condutores de cobre/PVC de 6 mm² em eletroduto embutido em parede de alvenaria com temperatura ambiente de 30 °C deve utilizar um **disjuntor de 40 A**."
> "Um valor de corrente de referência de dimensionamento calculada em **28 A** para um circuito monofásico em eletroduto embutido em alvenaria com outro circuito deve utilizar um **disjuntor de 30 A** (próximo valor maior a 28 A, na coluna de 4 condutores em 2 circuitos) e um condutor de **6 mm²** (valor da seção na linha do disjuntor de 30 A)."

> ⚠️ **Cuidado de projeto:** a Tabela 23 é um atalho ("dimensionamento prático e rápido", p. 58) e **não considera a queda de tensão** — a própria apostila avisa. A verificação de queda de tensão continua obrigatória (Mussoi 2024, p. 43–44; NBR‑5410 6.2.7).

---

## 3. DR / DDR — DISPOSITIVO DIFERENCIAL‑RESIDUAL

### 3.1 Princípio de funcionamento

> "A corrente diferencial‑residual de uma instalação é definida como a **soma dos valores instantâneos das correntes que percorrem todos os condutores vivos** (com corrente) do circuito considerado, em dado ponto." **(Mussoi 2024, p. 52)**

> "O disjuntor e o interruptor diferencial‑residual (DR) é um dispositivo de proteção que **detecta a existência de uma corrente diferencial** (corrente de fuga ou choque elétrico) e **abre o circuito** quando seu valor ultrapassa um valor preestabelecido durante um intervalo de tempo especificado." **(Mussoi 2024, p. 53)**

Mecanismo (Figura 15‑4, p. 53):
> "O principal componente é o **transformador de corrente (TC)**. Caso não haja nenhuma corrente de fuga, a corrente da fase e do neutro serão iguais, mas com sentidos opostos. Neste caso, o campo eletromagnético gerado pela fase e pelo neutro se anulam, não criando nenhum fluxo resultante no núcleo toroidal do TC e, consequentemente, não gerando nenhuma corrente na bobina. Quando ocorre uma corrente de fuga ou um choque elétrico, há uma diferença entre as correntes da fase e do neutro, gerando um fluxo resultante no núcleo toroidal que induz uma corrente na bobina. A corrente gerada pela bobina do TC opera um mecanismo de disparo sensível que abre os contatos do DR, interrompendo o circuito. **Para poder detectar a corrente diferencial‑residual, o dispositivo deve envolver todos os condutores vivos (fases e neutro) do circuito**." **(Mussoi 2024, p. 53)**

> "O dispositivo DR é o meio **mais eficaz** de proteção contra os choques elétricos (diretos e indiretos) e de proteção contra incêndios." **(Mussoi 2024, p. 53)**

### 3.2 IDR × DDR — a diferença

> "• **Interruptor Diferencial‑residual (IDR)**: apresenta **baixa capacidade de interrupção**, sendo destinado **unicamente à proteção contra os choques elétricos** e deve ser utilizado **sempre em conjunto com a proteção contra sobrecorrente** (disjuntores termomagnéticos).
> • **Disjuntor Diferencial‑residual (DDR)**: tem **maior capacidade de interrupção** e garante proteção contra os **choques elétricos, curtos‑circuitos e sobrecargas**." **(Mussoi 2024, p. 53)**

Em resumo: **IDR = só função diferencial** (precisa de disjuntor a montante, no mesmo circuito); **DDR = disjuntor termomagnético + função diferencial no mesmo aparelho** (dispensa disjuntor adicional para aquele circuito).

O respaldo normativo dessa distinção está em **NBR‑5410, item 6.3.6.2.2**: quando o DR **não** for incorporado nem associado a dispositivo de proteção contra sobrecorrentes, "a) a proteção contra sobrecorrentes deve ser assegurada por dispositivos aptos à função, conforme 5.3; b) o dispositivo DR deve poder suportar, sem danos, as solicitações térmicas e dinâmicas a que ele estiver sujeito em caso de curto‑circuito a jusante de seu ponto de instalação; e c) o dispositivo DR não deve ser danificado em situações de curto‑circuito".

### 3.3 Correntes nominais e sensibilidades

**Corrente nominal (I_n) do DR** — "o maior valor de corrente que pode circular continuamente sem danos"; valores típicos **(Mussoi 2024, p. 53)**:
**6; 10; 16; 20; 25; 40; 50; 63; 80; 100; 125; 160; 200 A**

**Corrente nominal de atuação (I_Δn)** — "a corrente diferencial‑residual que provoca a atuação do dispositivo"; valores típicos **(Mussoi 2024, p. 53)**:
**0,006; 0,01; 0,03; 0,1; 0,3; 0,5; 1; 3; 5; 10; 20 A**

Classificação por sensibilidade:

| Sensibilidade | I_Δn | Função | Fonte |
|---|---|---|---|
| **Alta sensibilidade (AS)** | **≤ 30 mA** | proteção **contra choque elétrico** (proteção adicional) | Mussoi p. 53–56; NBR‑5410 5.1.3.2.1.1 |
| **Média/baixa sensibilidade (BS)** | **100, 300, 500 mA** e acima | proteção **contra incêndio / patrimonial**, proteção geral de quadro | Mussoi p. 53 e 56 |

> "O valor mais utilizado em instalações residenciais é de **30 mA**, que é a **corrente de limiar do choque elétrico em humanos**." **(Mussoi 2024, p. 53)**

**Corrente nominal de não atuação:** "a corrente diferencial‑residual em que o dispositivo não atua, e acima da qual o dispositivo pode operar, sendo **fixada em 50 % da corrente nominal de atuação**" **(Mussoi 2024, p. 53)**. A NBR‑5410 detalha: o DR "deve seguramente atuar para qualquer corrente igual ou superior à sua corrente de disparo nominal; que ele **não deve atuar para correntes inferiores a 50 % da corrente de disparo nominal**; e que ele **pode** atuar com correntes entre 50 % e 100 %" **(NBR‑5410, item 6.3.3.2.6, nota)**.

Normas de produto: **ABNT NBR NM 61008**, IEC 1008 e IEC 1009 **(Mussoi 2024, p. 53)**.

### 3.4 Tipos AC / A / B (sensibilidade à forma de onda)

> "O dispositivo DR **tipo AC** é sensível apenas a correntes alternadas senoidais, enquanto o DR **tipo A** é sensível a correntes alternadas senoidais e contínuas pulsantes, e o DR **tipo B** é sensível a correntes alternadas senoidais, contínuas pulsantes e contínuas constantes.
> Em instalações residenciais o DR tipo AC é adequado, enquanto deve ser utilizado o **tipo A ou B nas instalações com forte presença de cargas eletrônicas**." **(Mussoi 2024, p. 55)**

Correspondência normativa: NBR‑5410 **6.3.3.2.1** (c.c. → tipo B), **6.3.3.2.2** (c.a. com componente contínua → tipo A), **6.3.3.2.3** (só senoidal → tipo AC).

### 3.5 Tipos G e S (seletividade no tempo) — Figura 15‑9, p. 56

> "O gráfico da Figura 15‑9 apresenta as curvas de **tempos máximos de atuação dos dispositivos DR do tipo G (instantâneo de uso geral)** e as faixas de **tempos mínimos e máximos de atuação para os dispositivos DR do tipo S (seletivo)**, em função da corrente nominal de atuação (I_Δn). Os dispositivos **tipo S apresentam correntes nominais acima de 25 A e correntes nominais de atuação superiores a 30 mA**, para serem seletivos com os dispositivos tipo G (ELETRICIDADE MODERNA, 2001)." **(Mussoi 2024, p. 56)**

**Descrição da Figura 15‑9 (p. 56):** eixo horizontal = corrente diferencial em múltiplos de I_Δn (1·I_Δn, 2·I_Δn, 5·I_Δn…); eixo vertical = tempo de atuação (ms, escala logarítmica). Duas famílias de curvas: a curva **G** dá o **tempo máximo** de atuação (o dispositivo pode atuar a qualquer instante abaixo dela); a família **S** é uma **faixa** limitada por um tempo **mínimo de não atuação** (piso) e um tempo **máximo**. Como o piso do S fica acima do teto do G, um DR tipo S a montante nunca atua antes de um tipo G a jusante — daí a seletividade. (Os valores numéricos exatos dos eixos são apresentados como imagem e **NÃO são extraíveis do PDF**; a leitura acima é a descrição textual dada pelo próprio autor.)

**Critério normativo equivalente (NBR‑5410, item 6.3.6.3.2)** — transcrição:
> "Para assegurar a seletividade entre dois dispositivos DR em série, estes dispositivos devem satisfazer, simultaneamente, as seguintes condições:
> a) a característica tempo–corrente de **não‑atuação** do dispositivo DR **a montante** deve se situar **acima** da característica tempo–corrente de **atuação** do dispositivo DR **a jusante**; e
> b) a corrente diferencial‑residual nominal de atuação do dispositivo DR a montante deve ser **superior** à do dispositivo DR a jusante. No caso de dispositivos DR conforme a IEC 61008‑2‑1 e a IEC 61009‑2‑1, a corrente diferencial‑residual nominal de atuação do dispositivo DR a montante deve ser **pelo menos três vezes** o valor da corrente diferencial‑residual nominal de atuação do dispositivo DR a jusante.
> NOTA — ... a condição a) pode ser atendida usando‑se **dispositivo de uso geral a jusante e dispositivo tipo S a montante**." **(NBR‑5410, item 6.3.6.3.2)**

### 3.6 ONDE O DR DE 30 mA É OBRIGATÓRIO — NBR‑5410, item 5.1.3.2.2 (transcrição integral)

> **"5.1.3.2.2 Casos em que o uso de dispositivo diferencial‑residual de alta sensibilidade como proteção adicional é obrigatório**
>
> Além dos casos especificados na seção 9, e qualquer que seja o esquema de aterramento, devem ser objeto de proteção adicional por dispositivos a corrente diferencial‑residual com corrente diferencial‑residual nominal I_Δn igual ou inferior a 30 mA:
>
> a) os circuitos que sirvam a pontos de utilização situados em **locais contendo banheira ou chuveiro** (ver 9.1);
>
> b) os circuitos que alimentem **tomadas de corrente situadas em áreas externas** à edificação;
>
> c) os circuitos de **tomadas de corrente situadas em áreas internas que possam vir a alimentar equipamentos no exterior**;
>
> d) os circuitos que, **em locais de habitação**, sirvam a pontos de utilização situados em **cozinhas, copas‑cozinhas, lavanderias, áreas de serviço, garagens e demais dependências internas molhadas em uso normal ou sujeitas a lavagens**;
>
> e) os circuitos que, **em edificações não‑residenciais**, sirvam a **pontos de tomada situados em cozinhas, copas‑cozinhas, lavanderias, áreas de serviço, garagens e, no geral, em áreas internas molhadas em uso normal ou sujeitas a lavagens**.
>
> **NOTAS**
>
> 1 No que se refere a tomadas de corrente, a exigência de proteção adicional por DR de alta sensibilidade se aplica às **tomadas com corrente nominal de até 32 A**.
>
> 2 A exigência **não se aplica a circuitos ou setores da instalação concebidos em esquema IT**, visando garantir continuidade de serviço, quando essa continuidade for indispensável à segurança das pessoas e à preservação de vidas, como, por exemplo, na alimentação de salas cirúrgicas ou de serviços de segurança.
>
> 3 Admite‑se a **exclusão, na alínea d), dos pontos que alimentem aparelhos de iluminação posicionados a uma altura igual ou superior a 2,50 m**.
>
> 4 Quando o risco de desligamento de **congeladores** por atuação intempestiva da proteção, associado à hipótese de ausência prolongada de pessoas, significar perdas e/ou consequências sanitárias relevantes, recomenda‑se que as tomadas de corrente previstas para a alimentação de tais equipamentos sejam protegidas por dispositivo DR com característica de **alta imunidade a perturbações transitórias**, que o próprio circuito de alimentação do congelador seja, sempre que possível, independente e que, caso exista outro dispositivo DR a montante do de alta imunidade, seja garantida seletividade entre os dispositivos (sobre seletividade entre dispositivos DR, ver 6.3.6.3.2). Alternativamente, ao invés de dispositivo DR, a tomada destinada ao congelador pode ser protegida por **separação elétrica individual**, recomendando‑se que também aí o circuito seja independente e que caso haja dispositivo DR a montante, este seja de um tipo imune a perturbações transitórias.
>
> 5 A proteção dos circuitos pode ser realizada **individualmente, por ponto de utilização ou por circuito ou por grupo de circuitos**." **(NBR‑5410, item 5.1.3.2.2)**

**Contexto imediatamente anterior (também transcrito):**
> "**5.1.3.2.1.1** O uso de dispositivos de proteção a corrente diferencial‑residual com corrente diferencial‑residual nominal I_Δn igual ou inferior a 30 mA é reconhecido como **proteção adicional** contra choques elétricos.
> NOTA — A proteção adicional provida pelo uso de dispositivo diferencial‑residual de alta sensibilidade visa casos como os de **falha de outros meios de proteção** e de **descuido ou imprudência do usuário**.
> **5.1.3.2.1.2** A utilização de tais dispositivos **não é reconhecida como constituindo em si uma medida de proteção completa e não dispensa, em absoluto**, o emprego de uma das medidas de proteção estabelecidas em 5.1.2.2 a 5.1.2.5." **(NBR‑5410, itens 5.1.3.2.1.1 e 5.1.3.2.1.2)**

**Versão resumida do Mussoi (p. 54):**
> "A norma NBR‑5410 prescreve como obrigatório o uso do dispositivo DR com corrente de atuação **menor ou igual a 30 mA**. A proteção pode ser realizada individualmente ou por grupos de circuitos.
> Conforme a norma NBR 5410, o dispositivo DR deve ser utilizado:
> • Nos circuitos de **chuveiros e banheiras**;
> • Nos circuitos que alimentem **tomadas ou equipamentos de uso em áreas externas**;
> • Nos circuitos que atendam às **áreas úmidas** da edificação (cozinhas, copas, lavanderias, áreas de serviço, garagens etc.);
> • **Podem ser excluídos** os circuitos de iluminação com pontos acima de **2,5 m** de altura e tomadas de refrigeradores e congeladores que não fiquem diretamente acessíveis."

### 3.7 Regras de instalação

**(a) Ponto de instalação — Mussoi, p. 54:**
> "O dispositivo DR deve ser instalado **preferencialmente nos quadros elétricos e depois do disjuntor termomagnético (se for IDR) e do dispositivo de proteção contra surtos (DPS)**. O uso do DR é compatível com os esquemas de aterramento **TT e TN‑S**, porém **não pode ser utilizado no esquema TN‑C**, a menos que seja convertido para TN‑C‑S antes da instalação do dispositivo (ver Seção 17)."

**(b) O DR deve envolver todos os condutores vivos — e nenhum PE** (esta é a base normativa das duas regras seguintes):
> "**6.3.3.2.5** O circuito magnético dos dispositivos DR deve envolver **todos os condutores vivos do circuito, inclusive o neutro**, mas **nenhum condutor de proteção**; todo condutor de proteção deve passar exteriormente ao circuito magnético." **(NBR‑5410, item 6.3.3.2.5)**
> "**6.3.3.2.4** Os dispositivos DR devem garantir o seccionamento de **todos os condutores vivos** do circuito protegido. No esquema TN‑S, o condutor neutro **pode não ser seccionado** se as condições de alimentação permitirem considerá‑lo como apresentando, seguramente, o mesmo potencial da terra." **(NBR‑5410, item 6.3.3.2.4)**

**(c) O neutro NÃO pode ser aterrado depois do DR.** A prescrição literal está na regra de separação do PEN:
> "**6.4.3.4.3** Se, em um ponto qualquer da instalação, as funções de neutro e de condutor de proteção forem separadas, com a transformação do condutor PEN em dois condutores distintos, um destinado a neutro e o outro a condutor de proteção, **não se admite que o condutor neutro, a partir desse ponto, venha a ser ligado a qualquer ponto aterrado da instalação**. Por isso mesmo, esse condutor neutro **não deve ser religado ao condutor PE** que resultou da separação do PEN original." **(NBR‑5410, item 6.4.3.4.3)**
> *Consequência direta:* qualquer contato N–PE (ou N–terra) a jusante do DR cria um caminho paralelo para a corrente de retorno **fora** do toroide, produzindo desequilíbrio permanente → **disparo intempestivo** ou, pior, **perda da proteção**. (A inferência é do projetista; a proibição literal é 6.4.3.4.3 combinada com 6.3.3.2.5.)

**(d) Não compartilhar neutro entre DRs / entre circuitos protegidos por DRs distintos.** Também é consequência direta de 6.3.3.2.5: se dois circuitos com DRs diferentes dividem um mesmo neutro, a corrente de retorno de um circuito atravessa o toroide do outro DR sem a fase correspondente → o DR "lê" corrente residual inexistente e desarma. **Cada DR deve ter fase(s) e neutro exclusivos do(s) circuito(s) que protege.** (Regra de projeto derivada de 6.3.3.2.5; **enunciado literal com essa redação: NÃO LOCALIZADO** na NBR‑5410 nem na apostila.)

**(e) Correntes de fuga totais < 50 % de I_Δn** — condição para não haver disparo intempestivo:
> "Para tanto, o DR **não deve atuar com a corrente de fuga total normal da instalação**, ou seja, a corrente de fuga deve ser **menor que 50 % do valor da corrente de atuação**." **(Mussoi 2024, p. 56)**
> "**6.3.3.2.6** Os dispositivos DR devem ser selecionados e os circuitos elétricos divididos de tal forma que as correntes de fuga à terra suscetíveis de circular durante o funcionamento normal das cargas alimentadas não possam provocar a atuação intempestiva do dispositivo." **(NBR‑5410, item 6.3.3.2.6)**

**(f) Arranjo em dois níveis (Figura 15‑8, p. 56):**
> "Quando não for possível ou recomendável o uso de um único DR, deve‑se instalar um **DR de baixa sensibilidade (BS) como proteção no quadro geral** e **disjuntores DR de alta sensibilidade (AS) nos circuitos terminais** em que sejam necessários (áreas úmidas, por exemplo)." **(Mussoi 2024, p. 56)**
> Complemento: "A norma NBR‑5410 permite o uso de um **único disjuntor DR de alta sensibilidade (AS) na origem da instalação** (quadro geral) quando o esquema de aterramento for do tipo **TT** ... para proteção geral contra contatos diretos e indiretos." **(Mussoi 2024, p. 55)**

**(g) Causas de disparos indesejados** (a evitar no projeto) **(Mussoi 2024, p. 55–56)**: equipamentos com elevada corrente de fuga (chuveiros elétricos metálicos), falhas em eletrodomésticos e luminárias, **umidade nos eletrodutos**, objetos condutores em tomadas, danos de isolação, contatos diretos; e ainda "correntes de fuga permanentes (deficiências na isolação), vícios de construção, fatores acidentais (animais), fenômenos transitórios (surtos) e perturbações eletromagnéticas (descargas atmosféricas)". "As correntes de fuga elevadas, além de aumentarem as perdas de energia elétrica, podem provocar aquecimentos que causem incêndios."

**(h) O DR não dispensa o condutor PE:**
> "O uso de dispositivos DR **não dispensa, em nenhuma hipótese, o uso de condutor de proteção**. Como especificado em 5.1.2.2.3.6, todo circuito deve dispor de condutor de proteção, em toda sua extensão." **(NBR‑5410, nota de 6.3.3.2)**

---

## 4. DPS — DISPOSITIVO DE PROTEÇÃO CONTRA SURTOS

### 4.1 O que o DPS faz e por que é exigido

> "O DPS protege a instalação elétrica contra as sobretensões provocadas geralmente por descargas atmosféricas (raios) **diretamente na edificação ou na própria instalação** ou provocadas **indiretamente** por descargas atmosféricas nas proximidades. Em muitos casos, sobretensões podem ser provocadas por **manobras (chaveamentos)** nas redes de distribuição ou de grandes cargas industriais." **(Mussoi 2024, p. 59)**

> "As **condições mínimas** para proteção da instalação contra surtos de tensão, segundo as normas NBR‑5410 e NBR‑5419, são: a existência de um **eletrodo de aterramento eficiente**, a instalação de um **SPDA** (para‑raios) e de **dispositivos de proteção contra surtos – DPS**." **(Mussoi 2024, p. 59)**

Classificação das sobretensões **(Mussoi 2024, p. 59)**: **transitórias** (descargas atmosféricas e manobras — caracterizadas pelo valor de **pico**; manobras podem chegar a "quatro ou cinco vezes a tensão nominal para tempos inferiores a 1 ms") e **temporárias** (caracterizadas pelo valor **eficaz**; causadas por falha de isolamento com instalação de tensão mais elevada ou pela **perda do condutor neutro** nos esquemas TN e TT).

### 4.2 Classes I / II / III

> "Os DPS são classificados em **classes (I a III)** conforme a capacidade de suportar maiores ou menores sobretensões (sensibilidade), como ilustra a Figura 16‑1." **(Mussoi 2024, p. 59)**

A apostila **não detalha o conteúdo de cada classe** (Figura 16‑1 é imagem). O critério normativo que separa as classes na NBR‑5410 é **funcional** (item 6.3.5.2.1):

| Classe | Ensaiado com | Onde vai | Base |
|---|---|---|---|
| **I** | **corrente de impulso I_imp** (onda de raio, tipicamente 10/350 µs) | **ponto de entrada da linha na edificação**, quando o objetivo é proteger contra **descargas diretas sobre a edificação ou em suas proximidades** | NBR‑5410 6.3.5.2.1‑b e 6.3.5.2.4‑d; Celesc N‑321.0001 5.4.10‑b |
| **II** | **corrente nominal de descarga I_n** (onda 8/20 µs) | **ponto de entrada / quadro de distribuição principal**, quando o objetivo é proteger contra sobretensões **transmitidas pela linha externa** e de **manobra** | NBR‑5410 6.3.5.2.1‑a e 6.3.5.2.4‑d; Celesc N‑321.0001 5.4.10‑a |
| **III** | — | DPS **adicionais** junto a equipamentos sensíveis, coordenados com os de montante e jusante | NBR‑5410 6.3.5.2.1, nota 3, e 6.3.5.2.4‑f |

> A NBR‑5410 não usa a nomenclatura "classe I / II / III" nesses termos; ela distingue pelos parâmetros de ensaio (I_imp × I_n) e pela localização. A nomenclatura por classe vem da **IEC 61643‑1**, à qual a NBR‑5410 remete (item 6.3.5.2.4), e é a usada pela Celesc e pelo Mussoi.

### 4.3 Onde instalar (NBR‑5410, item 6.3.5.2.1 — transcrição)

> "a) quando o objetivo for a proteção contra **sobretensões de origem atmosférica transmitidas pela linha externa de alimentação**, bem como a proteção contra **sobretensões de manobra**, os DPS devem ser instalados **junto ao ponto de entrada da linha na edificação ou no quadro de distribuição principal**, localizado o mais próximo possível do ponto de entrada; ou
> b) quando o objetivo for a proteção contra **sobretensões provocadas por descargas atmosféricas diretas sobre a edificação ou em suas proximidades**, os DPS devem ser instalados **no ponto de entrada da linha na edificação**."
>
> NOTA 3 — "Podem ser necessários **DPS adicionais**, para a proteção de equipamentos sensíveis. Estes DPS devem ser **coordenados com os DPS de montante e de jusante**."
> NOTA 4 — "Quando os DPS fizerem parte da instalação fixa, mas **não estiverem alojados em quadros de distribuição** ..., sua presença deve ser **indicada por meio de etiqueta**..." **(NBR‑5410, item 6.3.5.2.1)**

Quando é **obrigatório** (item 5.4.2.1.1):
> "Deve ser provida proteção contra sobretensões transitórias ... nos seguintes casos:
> a) quando a instalação for alimentada por **linha total ou parcialmente aérea**, ou incluir ela própria linha aérea, e se situar em região sob condições de influências externas **AQ2 (mais de 25 dias de trovoadas por ano)**;
> b) quando a instalação se situar em região sob condições de influências externas **AQ3**." **(NBR‑5410, item 5.4.2.1.1)**

E o Mussoi, sobre a posição relativa ao disjuntor:
> "A instalação **recomendada** para os DPS é **antes do dispositivo de proteção geral**, cujos condutores devem ter a **mesma bitola das fases**." **(Mussoi 2024, p. 60)**

### 4.4 Esquema de ligação em TN‑S — descrição da Figura 16‑2 (Mussoi 2024, p. 60)

Texto do autor que acompanha a figura:
> "Nas instalações residenciais, onde o **condutor neutro é aterrado na entrada da edificação**, os DPS devem ser ligados **entre os condutores fase e a barra de aterramento** no quadro de distribuição. **Caso contrário, deve haver um DPS entre o neutro e a barra de aterramento.** ... A **Figura 16‑2** exemplifica a forma de instalação de dispositivos de proteção contra sobretensões (DPS) em **esquemas de aterramento TN**. A ligação de DPS em equipamentos monofásicos é exemplificada na Figura 16‑3." **(Mussoi 2024, p. 60)**

**Descrição da Figura 16‑2 (p. 60):** a figura mostra o quadro na entrada da edificação em esquema TN, com o barramento de fases (L1, L2, L3), o barramento de neutro (N) e o barramento de proteção (PE). Dela se extraem os dois arranjos:
- **Caso 1 (neutro aterrado na entrada — nosso caso, TN‑S com o neutro da Celesc aterrado no QM):** um DPS por fase, ligado **entre cada fase e a barra PE/BEP** — três DPS no total num sistema trifásico a 4 fios. Este é o **"esquema de conexão 1"** da figura 13 da NBR‑5410.
- **Caso 2 (neutro não aterrado naquele ponto):** acrescenta‑se um **quarto DPS entre neutro e PE** — o **"esquema de conexão 3"** (3 DPS F–N + 1 DPS N–PE), da figura 13 da NBR‑5410.

A NBR‑5410, item **6.3.5.2.3**, formaliza exatamente esses arranjos:
> "a) em **esquema TN‑S**, esquema TT com neutro e esquema IT com neutro:
> — entre **cada fase e PE** e entre **neutro e PE** (esquema de conexão 2); ou
> — entre **cada fase e neutro** e entre **neutro e PE** (esquema de conexão 3);
> b) em circuitos sem neutro, qualquer que seja o esquema de aterramento: — entre cada fase e PE (esquema de conexão 1);
> c) em esquema TN‑C: — entre cada fase e PE (PEN) (esquema de conexão 1)."
> NOTA 1 — "A disposição dos DPS é aqui também considerada **mínima**, pois não exclui uma **proteção complementar de modo diferencial** (conexão de DPS entre condutores vivos)." **(NBR‑5410, item 6.3.5.2.3)**

> **Para o nosso galpão (TN‑S, 380/220 V, 4 fios):** o arranjo normativo é o **esquema de conexão 2** — **4 DPS: L1–PE, L2–PE, L3–PE e N–PE** — ou o **esquema 3** (L1–N, L2–N, L3–N e N–PE). A figura 13 da NBR‑5410 é imagem no PDF; a descrição acima vem do texto de 6.3.5.2.3, que é literal.

### 4.5 Como escolher — Uc, In/Iimp, Imax, Up

**(a) Nível de proteção U_p — NBR‑5410, item 6.3.5.2.4‑a:**
> "O nível de proteção do DPS deve ser **compatível com a categoria II de suportabilidade a impulsos** indicada na tabela 31. ... Quando o nível de proteção exigido ... não puder ser atendido com um só conjunto de DPS, devem ser providos **DPS suplementares, devidamente coordenados**."
> NOTA 1 — "... significa que numa instalação com **tensão nominal de, por exemplo, 220/380 V**, o nível de proteção **U_p do DPS não deve ser superior a 2,5 kV**. O requisito refere‑se à proteção de **modo comum** e é válido, em particular, quando o DPS é único, posicionado no ponto de entrada ou no quadro de distribuição principal. **Os DPS adicionais** e, em particular, aqueles destinados à proteção de equipamentos alimentados entre fase e neutro (proteção diferencial), **devem ter um nível de proteção menor**." **(NBR‑5410, item 6.3.5.2.4‑a)**

➡️ **Para a nossa rede 220/380 V: U_p ≤ 2,5 kV.**

**(b) Máxima tensão de operação contínua U_c — NBR‑5410, item 6.3.5.2.4‑b e Tabela 49:**
> "A tensão máxima de operação contínua (U_c) do DPS deve ser **igual ou superior** aos valores indicados na tabela 49."

**Tabela 49 — Valor mínimo de U_c exigível do DPS, em função do esquema de aterramento** *(transcrição — NBR‑5410, tab. 49)*

| DPS conectado entre | TT | TN‑C | TN‑S | IT com neutro distribuído | IT sem neutro distribuído |
|---|---|---|---|---|---|
| **Fase – Neutro** | 1,1 U₀ | — | 1,1 U₀ | 1,1 U₀ | — |
| **Fase – PE** | 1,1 U₀ | — | 1,1 U₀ | √3 · U₀ | U |
| **Fase – PEN** | — | 1,1 U₀ | — | — | — |
| **Neutro – PE** | U₀ | — | U₀ | U₀ | — |

> NOTAS: "1 Ausência de indicação significa que a conexão considerada **não se aplica** ao esquema de aterramento. 2 **U₀ é a tensão fase–neutro**. 3 **U é a tensão entre fases**. 4 Os valores adequados de U_c podem ser **significativamente superiores** aos valores mínimos da tabela." **(NBR‑5410, tab. 49)**
> *(Observação de extração: na coluna "IT com neutro distribuído / Fase–PE" o PDF entrega "3 Uo" porque o radical é perdido na extração de texto; o valor normativo é **√3·U₀**.)*

➡️ **Para o nosso caso (TN‑S, U₀ = 220 V):**
- F–N e F–PE: **U_c ≥ 1,1 × 220 = 242 V**
- N–PE: **U_c ≥ 220 V**
- **Valor comercial a adotar: U_c = 275 V** — é o valor exigido pela Celesc: "tensão máxima de operação de **275 V**" **(Celesc N‑321.0001, itens 5.4.10‑a e 5.4.10‑b)**.

**(c) Corrente nominal de descarga I_n e corrente de impulso I_imp — NBR‑5410, item 6.3.5.2.4‑d (transcrição):**
> "— quando o DPS for destinado à proteção contra sobretensões de origem atmosférica **transmitidas pela linha externa de alimentação** e contra sobretensões de manobra, sua corrente nominal de descarga **I_n não deve ser inferior a 5 kA (8/20 µs) para cada modo de proteção**. Todavia, **I_n não deve ser inferior a 20 kA (8/20 µs) em redes trifásicas**, ou a **10 kA (8/20 µs) em redes monofásicas**, quando o DPS for usado **entre neutro e PE, no esquema de conexão 3**;
> — quando o DPS for destinado à proteção contra sobretensões provocadas por **descargas atmosféricas diretas** sobre a edificação ou em suas proximidades, sua corrente de impulso **I_imp** deve ser determinada com base na IEC 61312‑1; se o valor da corrente não puder ser determinado, **I_imp não deve ser inferior a 12,5 kA para cada modo de proteção**. No caso de DPS usado entre neutro e PE, no esquema de conexão 3, ... **I_imp não deve ser inferior a 50 kA para uma rede trifásica ou 25 kA para uma rede monofásica**;
> — quando o DPS for destinado, **simultaneamente**, à proteção contra todas as sobretensões relacionadas nas duas situações anteriores, os valores de I_n e de I_imp do DPS devem ser determinados, **individualmente**, como especificado acima." **(NBR‑5410, item 6.3.5.2.4‑d)**

Exigência da concessionária, mais restritiva na entrada:
> "a) para edificação **sem SPDA**, o DPS deve ser **classe II, com corrente nominal de 20 kA**, condutor de ligação mínimo de **6 mm²** e tensão máxima de operação de **275 V**;
> b) para edificação **com SPDA**, o DPS deve ser **classe I, com corrente de impulso mínima de 12,5 kA**, condutor de ligação mínimo de **16 mm²** e tensão máxima de operação de **275 V**;
> c) deve ser instalado **na caixa de medição**." **(Celesc N‑321.0001, item 5.4.10)**

**(d) Corrente máxima de descarga I_max.**
**NÃO LOCALIZADO** na NBR‑5410 nem na apostila do Mussoi — a NBR‑5410 especifica **I_n** e **I_imp**, mas **não fixa I_max**. I_max é parâmetro da IEC 61643‑1/IEC 61643‑11 (ensaio de descarga única). *Prática comercial corrente, não normativa:* especificar **I_max ≥ 2 × I_n**. Se a fonte usada for o catálogo do fabricante, citá‑lo explicitamente no memorial.

**(e) Suportabilidade à corrente de curto‑circuito — NBR‑5410, item 6.3.5.2.4‑e:**
> "...sua suportabilidade a correntes de curto‑circuito, já levando em conta a ação do dispositivo de proteção contra sobrecorrentes que o integrar ou for especificado pelo fabricante, deve ser **igual ou superior à corrente de curto‑circuito presumida no ponto** em que vier a ser instalado. ... Para os DPS a serem conectados entre neutro e PE, a **capacidade de interrupção de corrente subsequente deve ser de no mínimo 100 A**, em esquema TN ou TT."

**(f) Coordenação entre DPS em cascata — item 6.3.5.2.4‑f:** "Os fabricantes de DPS devem fornecer, em sua documentação, instruções claras e suficientes sobre como obter coordenação entre os DPS dispostos ao longo da instalação."

### 4.6 Seção e comprimento dos condutores de conexão (NBR‑5410, item 6.3.5.2.9 — transcrição)

> "O **comprimento** dos condutores destinados a conectar o DPS (ligações fase–DPS, neutro–DPS, DPS–PE e/ou DPS–neutro, dependendo do esquema de conexão) deve ser o **mais curto possível, sem curvas ou laços**. De preferência, o **comprimento total** ... **não deve exceder 0,5 m**. Se a distância a + b indicada na figura 15‑a não puder ser inferior a 0,5 m, pode‑se adotar o esquema da figura 15‑b.
> Em termos de **seção nominal**, o condutor das ligações **DPS–PE**, no caso de DPS instalados no ponto de entrada da linha elétrica na edificação ou em suas proximidades, deve ter seção de **no mínimo 4 mm² em cobre** ou equivalente. Quando esse DPS for destinado à proteção contra **sobretensões provocadas por descargas atmosféricas diretas** sobre a edificação ou em suas proximidades, a seção nominal do condutor das ligações DPS–PE deve ser de **no mínimo 16 mm² em cobre** ou equivalente." **(NBR‑5410, item 6.3.5.2.9)**

Complementos:
- Mussoi: os condutores de ligação do DPS "devem ter a **mesma bitola das fases**" **(Mussoi 2024, p. 60)**.
- Celesc: **6 mm²** (classe II, sem SPDA) ou **16 mm²** (classe I, com SPDA) **(Celesc N‑321.0001, item 5.4.10)**.
- **Critério a adotar:** o **maior** entre os três — ver §APLICAÇÃO b).

### 4.7 Proteção de retaguarda do DPS (NBR‑5410, item 6.3.5.2.5)

> "A possibilidade de **falha interna, fazendo com que o DPS entre em curto‑circuito**, impõe a necessidade de **dispositivo de proteção contra sobrecorrentes** (DP), para eliminar tal curto‑circuito."

Três arranjos possíveis **(item 6.3.5.2.5‑a)**:
1. **DP na própria conexão do DPS** (figura 14‑a) — "pode ser inclusive o **desligador interno** que eventualmente integra o DPS". Resultado: "assegura **continuidade de serviço**, mas significa **ausência de proteção** contra qualquer nova sobretensão".
2. **DP do próprio circuito** (figura 14‑b) — "a **continuidade de serviço pode ser afetada**, uma vez que a atuação do DP, devido à falha do DPS, interrompe a alimentação do circuito, situação que perdura até a substituição do DPS".
3. **Dois DPS idênticos (DPS1 e DPS2), cada um com seu DP** (figura 14‑c) — "oferece **maior probabilidade** de se obter tanto continuidade de serviço quanto continuidade de proteção ... a maior confiabilidade do esquema decorre ... da **redundância**".

**Seleção do DP (item 6.3.5.2.5‑b):**
> "O DP destinado a eliminar um curto‑circuito que ocorra por falha do DPS ... deve possuir **corrente nominal inferior ou no máximo igual à indicada pelo fabricante do DPS**."

**Indicação de estado (item 6.3.5.2.8):** a falha do DPS "deve ser evidenciada: — por um **indicador de estado**; ou — por um **dispositivo de proteção à parte**".

**Compatibilidade DPS × DR (item 6.3.5.2.6):**
> "a) **nenhuma falha do DPS**, ainda que eventual, **deve comprometer a efetividade da proteção contra choques** provida a um circuito ou à instalação;
> b) ... os DPS podem ser posicionados **a montante ou a jusante** do(s) dispositivo(s) DR, respeitadas as seguintes condições:
> — quando a instalação for **TT** e os DPS forem posicionados **a montante** do(s) DR, os DPS devem ser conectados conforme o **esquema 3**;
> — quando os DPS forem posicionados **a jusante** do(s) DR, estes dispositivos DR, sejam eles instantâneos ou temporizados, devem possuir uma **imunidade a correntes de surto de no mínimo 3 kA (8/20 µs)**."
> NOTA — "Os dispositivos **tipo S** ... constituem um exemplo de dispositivo DR que satisfaz tal requisito de imunidade." **(NBR‑5410, item 6.3.5.2.6)**

➡️ Combinado com o Mussoi ("o DR deve ser instalado ... depois do ... DPS", p. 54), a **ordem preferencial no quadro é: barramento → DPS → DR**.

**Ensaio de isolamento (item 6.3.5.2.7):** "Os DPS **podem ser desconectados** para a realização da medição de resistência de isolamento prevista em 7.3.3, caso eles sejam incompatíveis com a tensão de ensaio adotada."

---

## 5. FUSÍVEIS

### 5.1 Princípio e classificação funcional

> "O fusível é um dispositivo de proteção baseado na **fusão de um elemento** (estanho, cobre, prata, chumbo ou liga) que interrompe a corrente do circuito quando esta excede um valor de referência durante um tempo especificado. **Os fusíveis são mais apropriados para proteção contra curto‑circuito e não para sobrecargas.** As chaves‑fusíveis usadas nas redes de distribuição além da proteção também permitem a manobra do circuito." **(Mussoi 2024, p. 51)**

> "As normas classificam os fusíveis em três tipos principais:
> • **gG** — para proteção de circuitos contra as correntes de **sobrecarga E de curto‑circuito**;
> • **gM e aM** — que proporcionam **apenas proteção contra correntes de curto‑circuito**, sendo indicados tipicamente para **circuitos de motores** onde a proteção contra sobrecargas será feita pelo **relé térmico associado ao contator**, ou como **proteção de retaguarda** (para completar capacidade insuficiente de interrupção de um disjuntor, por exemplo)." **(Mussoi 2024, p. 51)**

Tempo de fusão (definição, p. 50): "o intervalo de tempo que decorre entre o instante em que a corrente atinge o valor suficiente para fundir o elemento fusível e o instante em que inicia a abertura do circuito".

**Figura 15‑1 (p. 51):** "Zonas tempo‑corrente para fusíveis **gG de 4; 10; 20; 32; 63 e 100 A**" (Eletricidade Moderna, 2001) — cada fusível é caracterizado por uma **faixa** (zona) entre o tempo mínimo de pré‑arco e o tempo máximo de interrupção, e não por uma curva única. *(Gráfico em imagem; os pares numéricos exatos não são extraíveis do PDF.)*

### 5.2 Formas construtivas: D/Diazed e NH

> "Quanto à forma construtiva, os fusíveis são disponíveis, tipicamente com **contatos cilíndricos (cartuchos)**, com **contatos tipo faca (NH)** e com **contatos aparafusados (tipo D ou Diazed)**." **(Mussoi 2024, p. 51)**

| Tipo | Construção | Onde aparece no material |
|---|---|---|
| **D / Diazed** | contatos **aparafusados**; base rosqueada com parafuso de ajuste que impede a troca por calibre maior | "conjunto de fusível diazed" no QGBT do exemplo industrial (Mussoi 2024, p. 95, item 18); "**Fusíveis diazed**" no interior do quadro de distribuição industrial (Mussoi 2024, Figura 20‑6, p. 78) |
| **NH** | contatos **tipo faca**; extração com punho apropriado; correntes elevadas | "fusível tipo **NH‑160 A**" e "fusível tipo **NH‑100 A**" na saída da barra de baixa tensão para os CCM (Mussoi 2024, p. 95, itens 14 e 15) |

*Faixa de correntes de cada tipo (Diazed até 63 A, NH de 6 a 1250 A): **NÃO LOCALIZADO** na apostila nem na NBR‑5410.*

**Prescrições de instalação (NBR‑5410, item 6.3.4.1):**
> "**6.3.4.1.1** Nos dispositivos fusíveis em que o **porta‑fusível é do tipo rosqueado**, as conexões da base devem ser de modo a que o **contato central se situe do lado 'fonte'**." *(regra clássica do Diazed — a rosca fica do lado da carga, para que o operador não toque parte viva ao trocar.)*
> "**6.3.4.1.3** Os dispositivos fusíveis destinados a uso por **pessoas que não sejam advertidas nem qualificadas** ... devem ter características construtivas que atendam às prescrições de segurança da ABNT NBR IEC 60269‑3."

### 5.3 Quando o Mussoi indica fusível em vez de disjuntor

O Mussoi indica o fusível em **três situações**, todas rastreáveis:

1. **Proteção de motores em CCM (curto‑circuito apenas)** — fusíveis **gM/aM** "indicados tipicamente para circuitos de motores onde a proteção contra sobrecargas será feita pelo relé térmico associado ao contator" **(Mussoi 2024, p. 51)**. É exatamente o arranjo do exemplo industrial: barra de BT → **fusível NH‑160 A / NH‑100 A** → CCM1 / CCM2 → chave seccionadora → **contator** → **relé térmico** → motor **(Mussoi 2024, p. 95, itens 14, 15, 22, 23, 24)**.
2. **Proteção de circuitos de distribuição na origem** — "os circuitos de distribuição devem ser protegidos no ponto de origem por **disjuntores ou fusíveis** de capacidade adequada à carga e às correntes de curto‑circuito" **(Mussoi 2024, p. 76)**.
3. **Proteção de retaguarda (backup)** — "para completar capacidade insuficiente de interrupção de um disjuntor" **(Mussoi 2024, p. 51)**, coerente com **NBR‑5410 5.3.5.5.1**.

**Correspondência normativa** — NBR‑5410, item 5.3.3.3 ("Dispositivos capazes de prover **apenas** proteção contra correntes de curto‑circuito"):
> "Tais dispositivos podem ser utilizados quando a proteção contra sobrecargas for provida por outros meios ou nos casos em que se admite omitir a proteção contra sobrecargas ... Podem ser utilizados: ... b) **dispositivos fusíveis com fusíveis tipo gG, gM ou aM**, conforme ABNT NBR IEC 60269‑1 e ABNT NBR IEC 60269‑2 ou ABNT NBR IEC 60269‑3." **(NBR‑5410, item 5.3.3.3)**

E o dimensionamento do fusível para curto‑circuito: "**I_a ≤ I_kmin**" **(NBR‑5410, item 6.3.4.3.1)** — a corrente que assegura a atuação do fusível no tempo requerido deve ser menor que a corrente de curto‑circuito mínima presumida, considerada "aquela correspondente a um curto‑circuito de impedância desprezível que ocorra **no ponto mais distante da linha protegida**" **(NBR‑5410, nota de 6.3.4.3)**.

### 5.4 Sobrecarga (relé térmico) × curto‑circuito (fusível retardado) num circuito de motor

Esta é a **divisão de trabalho** que caracteriza a proteção de motor. O motivo é a corrente de partida: **4 a 9 × I_n** (2 polos) ou **4 a 7 × I_n** (mais de 2 polos) **(Mussoi 2024, p. 69)**, que dura segundos.

| Função | Dispositivo | Por quê |
|---|---|---|
| **Sobrecarga** (I ligeiramente acima de I_n, por minutos/horas — rotor travado leve, falta de fase, carga excessiva) | **Relé térmico (bimetálico) associado ao contator** | Tem **curva de tempo inverso "quente"**, ajustada à constante térmica do enrolamento do motor; **suporta a partida** sem atuar, mas desarma numa sobrecarga sustentada. **(Mussoi 2024, p. 51)** |
| **Curto‑circuito** (kA, milissegundos) | **Fusível retardado tipo aM/gM** (ou NH nos CCM) | O relé térmico **não tem capacidade de interrupção** para curto‑circuito. O fusível aM é **retardado na faixa de sobrecarga** (para não queimar na partida) e **ultrarrápido na faixa de curto** — é justamente por isso que "proporcionam **apenas** proteção contra correntes de curto‑circuito". **(Mussoi 2024, p. 51)** |

Consequências práticas:
- O fusível aM/gM **não protege o cabo do motor contra sobrecarga** → a proteção contra sobrecarga do circuito terminal **tem de** ser o relé térmico (NBR‑5410 5.3.3.3 admite isso: "quando a proteção contra sobrecargas for provida por outros meios").
- O fusível é dimensionado pela **corrente de partida** (deve suportá‑la sem fundir) e pela **Icc**; o relé térmico é dimensionado pela **corrente nominal do motor**, com faixa de ajuste em torno dela — como no exemplo do Mussoi: "**relé térmico, com faixa de ajuste de 70 a 100 A, regulado no ponto 80 A**" **(Mussoi 2024, p. 95, item 24)**.
- Quando um circuito terminal alimenta **mais de um motor**: "os motores devem receber **proteção de sobrecarga individual**. Neste caso, a proteção contra curtos‑circuitos deve ser feita por um **dispositivo único localizado no início do circuito terminal**, capaz de proteger os condutores de alimentação do motor de menor corrente nominal e que não atue indevidamente sob qualquer condição de carga normal do circuito" **(Mussoi 2024, p. 76)**.

---

## 6. DISPOSITIVOS DE MANOBRA E COMANDO (§14) — E A PARTIDA DIRETA

### 6.1 Definições da §14 (Mussoi 2024, p. 50–51)

> "Os principais dispositivos de manobra e comando são as **chaves, interruptores, relés e contatores**." **(p. 50)**

**14.1 Chaves, interruptores e seccionadores (p. 50):**
> "A **chave** é um dispositivo mecânico de manobra que, na posição fechada permite a circulação da corrente no circuito elétrico e, na posição aberta, interrompe a corrente e **mantém uma distância de isolação segura**. O **interruptor** é uma chave capaz de **estabelecer, conduzir e interromper a corrente** de um circuito **em condições normais de operação**. Um **seccionador** é um tipo de chave para manobra de circuitos **na ausência da corrente de carga**, sendo geralmente associado a disjuntores e fusíveis."

**14.2 Relés e contatores (p. 50–51):**
> "O **relé** é um dispositivo **eletromagnético** destinado a produzir modificações súbitas e predeterminadas em um ou mais **circuitos elétricos de saída**, quando certas condições são satisfeitas nos **circuitos de entrada** que controlam o dispositivo. O **contator** é um dispositivo eletromagnético de manobra que tem uma **única posição de repouso** e é capaz de **estabelecer, conduzir e interromper a corrente de um circuito em condições normais de operação**."

> ⚠️ A **§14 do Mussoi não define relé térmico nem disjuntor‑motor**. O **relé térmico** só aparece adiante, na §15.1, associado ao contator na proteção de motores **(Mussoi 2024, p. 51)** e nos exemplos industriais **(p. 95, itens 13, 24, 25, 26)**. O termo **"disjuntor‑motor"**: **NÃO LOCALIZADO** na apostila do Mussoi nem na NBR‑5410:2004.

**Relé térmico — o que o material efetivamente diz:** é o dispositivo "associado ao contator" que faz a **proteção contra sobrecargas** quando o fusível é do tipo gM/aM **(Mussoi 2024, p. 51)**; é especificado por **faixa de ajuste** e **ponto de regulagem**, p.ex. "relé térmico, com faixa de ajuste de **70 a 100 A**, regulado no ponto **80 A**" e "faixa de ajuste de **420 a 500 A**, regulado no ponto de **460 A**" **(Mussoi 2024, p. 95, itens 24 e 13)**.

**Disjuntor‑motor (descrição técnica geral — NÃO consta das fontes deste projeto):** dispositivo que integra, num só invólucro, o disparador térmico ajustável (função relé térmico), o disparador magnético fixo em ~13·I_n (função proteção de curto‑circuito) e a função de seccionamento. Substitui o conjunto *seccionador + fusível + relé térmico*. **Se for usado no projeto, a especificação deve citar o catálogo do fabricante, não o Mussoi nem a NBR‑5410.**

### 6.2 Regras dos circuitos terminais de motores (Mussoi 2024, p. 75–76)

Transcrição das "regras básicas":
> "• Conter um **dispositivo de manobra na sua origem para fins de manutenção**. O seccionamento deve desligar **tanto o motor como o seu dispositivo de comando**. Podem ser utilizados **seccionadores, interruptores, disjuntores, contactores, fusíveis com terminais apropriados para retirada sob tensão ou tomada de corrente** (pequenos motores);
> • Conter um **dispositivo de proteção contra curto‑circuito e sobrecarga na sua origem**;
> • Conter um **dispositivo de comando capaz de impedir uma partida automática do motor devido à queda ou falta de tensão**, se a partida for capaz de provocar perigo. Neste caso, **recomenda‑se a utilização de contactores**;
> • Conter um **dispositivo de partida com corrente limitada**, capaz de reduzir a queda de tensão na partida do motor a um valor **igual ou inferior a 10 %**, ou em conformidade com as exigências da carga;
> • **De preferência, cada motor deve ser alimentado por um circuito terminal individual**;
> • Quando um circuito terminal alimentar **mais de um motor** ou outras cargas, os motores devem receber **proteção de sobrecarga individual**. Neste caso, a proteção contra curtos‑circuitos deve ser feita por um **dispositivo único localizado no início do circuito terminal** ...;
> • Quanto maior a potência de um motor alimentado por um circuito terminal individual, é recomendável que **cargas de outra natureza sejam alimentadas por outros circuitos**." **(Mussoi 2024, p. 75–76)**

Complementos de dimensionamento **(Mussoi 2024, p. 92–93)**:
- **I_cond ≥ I_dem · F_s** (F_s = fator de serviço do motor, entre 1,0 e 1,25; "quando não especificado, considera‑se F_s = 1,0");
- para agrupamento: **I_cond ≥ Σ(I_dem,i · F_s,i)**;
- "o dimensionamento dos condutores deve permitir uma **queda de tensão na partida** dos motores **igual ou inferior a 10 %** da sua tensão nominal";
- "no caso de **partida prolongada, com tempo de aceleração superior a 5 s**, deve‑se levar em consideração o aquecimento do condutor durante a partida";
- seção mínima: "a menor seção transversal admissível de um condutor para **circuitos terminais de motor** e de tomadas é de **2,5 mm²**" **(Mussoi 2024, p. 77)**.

Cálculo da corrente do motor **(Mussoi 2024, p. 69–70)**:
- 1 cv = **736 W**; P_e = (736 · cv) / (η% / 100)
- trifásico: **I_n = P_n / (3 · V_fase · cosφ)** *(forma usada pelo autor, com V_fase = V_linha/√3)*

### 6.3 PARTIDA DIRETA — montagem

> **Aviso de rastreabilidade:** a apostila do Mussoi (2024) **não apresenta o diagrama de partida direta** (força + comando) com botoeiras e contato de selo. **NÃO LOCALIZADO.** O que segue é montado **exclusivamente** a partir (i) da composição de componentes que o próprio Mussoi especifica para o CCM no exemplo industrial (p. 95, itens 22–24), (ii) das regras de circuitos terminais de motores (p. 75–76) e (iii) da NBR‑5410 6.3.7.5.2.

**Componentes que o Mussoi especifica para cada saída de motor no CCM (Mussoi 2024, p. 95):**
> "(22) **chave seccionadora tripolar, abertura em carga, 500 V/100 A**; (23) **contator tripolar, 500 V/80 A**; (24) **relé térmico, com faixa de ajuste de 70 a 100 A, regulado no ponto 80 A**" — a montante, na barra de BT, "(14) **fusível tipo NH‑160 A**; (15) **fusível tipo NH‑100 A**".

**(A) CIRCUITO DE FORÇA** (3 fases, do barramento do CCM ao motor):

```
Barramento CCM (L1 L2 L3)
   │
   ├── [1] SECCIONADOR TRIPOLAR com abertura em carga  ── manobra p/ manutenção
   │        (Mussoi p. 75: "dispositivo de manobra na origem para fins de manutenção";
   │         p. 95 item 22)
   │
   ├── [2] FUSÍVEIS aM/NH (3 un.)                     ── proteção de CURTO-CIRCUITO
   │        (Mussoi p. 51: aM "apenas curto-circuito"; p. 95 itens 14/15)
   │
   ├── [3] CONTATOR TRIPOLAR K1 (contatos principais)  ── manobra e proteção contra
   │        (Mussoi p. 50-51 e p. 95 item 23;             religamento automático
   │         p. 75: "recomenda-se a utilização de         após falta de tensão
   │         contactores")
   │
   ├── [4] RELÉ TÉRMICO FT1 (bimetálico, 3 pólos)      ── proteção de SOBRECARGA
   │        (Mussoi p. 51 e p. 95 item 24)
   │
   └──► MOTOR 3~  (+ condutor PE ligado à carcaça)
            (Mussoi p. 60-61: PE liga as massas dos equipamentos ao
             terminal de aterramento do quadro)
```

**(B) CIRCUITO DE COMANDO** (monofásico — tipicamente uma fase + neutro, ou saída de transformador de comando):

```
Fase de comando (protegida por fusível/disjuntor de comando)
   │
   ├── contato NF do RELÉ TÉRMICO FT1 (95-96) ── abre o comando na sobrecarga
   │
   ├── botoeira S0 "DESLIGA"  (NF, cogumelo vermelho)
   │
   ├──┬── botoeira S1 "LIGA"  (NA, verde)
   │  │
   │  └── contato auxiliar NA do próprio contator K1 (13-14)  ← CONTATO DE SELO
   │           (em paralelo com S1: mantém a bobina energizada
   │            depois que S1 é solta)
   │
   ├── BOBINA DO CONTATOR K1 (A1-A2)
   │
   └── Neutro de comando
```

**Funcionamento:**
1. Pressiona‑se **S1 (LIGA)** → a bobina K1 é energizada → os contatos principais fecham → o motor parte **diretamente na tensão plena** (partida direta / DOL).
2. Simultaneamente o **contato auxiliar NA de K1 (selo)** fecha, criando um caminho paralelo a S1 → ao soltar S1 a bobina continua energizada.
3. Pressiona‑se **S0 (DESLIGA)** → a bobina é desenergizada → K1 abre → o motor para; o selo cai e o circuito não rearma sozinho.
4. Em **sobrecarga**, o bimetálico do FT1 aquece e abre seu contato NF → a bobina desenergiza → K1 abre. Rearme manual do FT1.
5. Em **falta ou queda de tensão**, a bobina desenergiza e o selo cai → **o motor NÃO rearranca sozinho** quando a tensão volta. É exatamente o requisito do Mussoi p. 75: "dispositivo de comando capaz de **impedir uma partida automática do motor devido à queda ou falta de tensão**".
6. Em **curto‑circuito**, os fusíveis aM/NH interrompem antes que o contator (que não tem capacidade de interrupção de curto) seja solicitado.

**Limitação da partida direta e quando não usá‑la:** a partida direta impõe ao circuito 4–9 × I_n **(Mussoi 2024, p. 69)**; ela só é admissível se a queda de tensão na partida ficar **≤ 10 %** **(Mussoi 2024, p. 43, 75 e 93)**. Caso contrário, exige‑se "dispositivo de partida com corrente limitada" **(p. 75)** — estrela‑triângulo, chave compensadora ou soft‑starter. *(Estes métodos alternativos: **NÃO DETALHADOS** na apostila.)*

**Respaldo normativo do contator como dispositivo de comando funcional:**
> "O comando funcional pode ser realizado, por exemplo, por meio de: — interruptores; — dispositivos a semicondutores; — disjuntores; — **contatores**; — telerruptores; — plugues e tomadas com corrente nominal de, no máximo, 20 A." **(NBR‑5410, item 6.3.7.5.2, nota 2)**
> "**6.3.7.5.3 Seccionadores, dispositivos fusíveis e barras (links) NÃO devem ser utilizados para comando funcional.**" **(NBR‑5410, item 6.3.7.5.3)**

---

## 7. COORDENAÇÃO E SELETIVIDADE (§16.1)

### 7.1 O critério do Mussoi — transcrição integral (p. 58)

> "**16.1 Coordenação e seletividade dos dispositivos de proteção**
>
> Quando dois ou mais dispositivos de proteção contra sobrecorrentes forem instalados **em série** ao longo dos circuitos (no quadro geral e no quadro terminal, por exemplo) suas características de atuação devem ser escolhidas de modo que, no caso de circulação de uma sobrecorrente, **atue apenas o dispositivo de proteção mais próximo**. Em geral é suficiente que os disjuntores **a montante** (mais distantes) possuam uma **curva característica tempo‑corrente mais alta** que o disjuntor mais próximo do circuito com sobrecorrente.
>
> De forma prática, o disjuntor **a jusante** deve ter uma corrente nominal **não superior a 40 % da corrente nominal do disjuntor a montante**. Portanto, o disjuntor **a montante** deve ter uma corrente nominal **não inferior a 2,5 vezes** a corrente nominal do disjuntor a jusante. Por exemplo, se um circuito terminal for protegido por um disjuntor de **10 A** o disjuntor do quadro geral deverá ser de **25 A**, no mínimo." **(Mussoi 2024, p. 58–59)**

📐 **REGRA DE OURO DO MUSSOI:**
$$\boxed{I_{n,\text{montante}} \ \geq\ 2{,}5 \times I_{n,\text{jusante}} \qquad \Longleftrightarrow \qquad I_{n,\text{jusante}} \ \leq\ 0{,}40 \times I_{n,\text{montante}}}$$

Critério normativo correspondente:
> "**6.3.6.1 Seletividade entre dispositivos de proteção contra sobrecorrentes** — Quando razões ditadas pela segurança e/ou pela utilização da instalação elétrica exigirem que a continuidade de serviço não seja afetada senão minimamente pela ocorrência de uma falta, os dispositivos situados em série devem ter suas características de atuação selecionadas, de forma a garantir que **só o dispositivo responsável pela proteção do circuito onde ocorrer a falta venha a atuar** (seletividade)." **(NBR‑5410, item 6.3.6.1)**

### 7.2 TABELA 24 — TRANSCRIÇÃO INTEGRAL

> **Tabela 24. Seletividade parcial entre disjuntores termomagnéticos usuais.** **(Mussoi 2024, p. 59)**
> Legenda: **●** = disjuntor seletivo. *Fonte: Cotrim, 2009.*

| Disjuntor a **jusante** (A) ↓ \ Disjuntor a **montante** (A) → | 15 | 20 | 25 | 30 | 35 | 40 | 50 | 60 | 70 | 90 | 100 |
|---|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| **6**  | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● |
| **10** |   |   | ● | ● | ● | ● | ● | ● | ● | ● | ● |
| **15** |   |   |   |   |   | ● | ● | ● | ● | ● | ● |
| **20** |   |   |   |   |   |   | ● | ● | ● | ● | ● |
| **25** |   |   |   |   |   |   |   |   | ● | ● | ● |
| **30** |   |   |   |   |   |   |   |   |   | ● | ● |
| **35** |   |   |   |   |   |   |   |   |   | ● | ● |
| **40** |   |   |   |   |   |   |   |   |   |   | ● |

> **Nota de extração e verificação:** o `pdftotext` entrega as linhas da Tabela 24 como sequências de bolinhas sem separação de colunas (ex.: linha "10 → ●●●●●●●● ●"). A reconstrução acima foi obtida contando as bolinhas de cada linha e **conferindo cada linha contra a própria regra do autor (montante ≥ 2,5 × jusante)**, com concordância exata em todas as 8 linhas:
> 6→15 (2,5×), 10→25 (2,5×), 15→40 (37,5→40), 20→50 (2,5×), 25→70 (62,5→70), 30→90 (75→90), 35→90 (87,5→90), 40→100 (2,5×). ✔

**Leitura da tabela — três observações críticas:**
1. O título diz **"seletividade PARCIAL"**. Ela cobre a região de **sobrecarga**; na região de **curto‑circuito franco** dois disjuntores de curva instantânea podem abrir juntos (seletividade só é total com **limitação de energia** ou **retardo intencional** no dispositivo de montante).
2. A tabela **termina em 100 A a montante**. Para os disjuntores gerais do QM/QGBT deste projeto (> 100 A) ela **não se aplica** — é preciso recorrer às curvas do fabricante ou a disjuntores caixa moldada com **retardo de curto ajustável (seletividade cronométrica)**.
3. Ela vale para **disjuntores termomagnéticos**; para seletividade **entre DRs** aplica‑se o critério distinto de **NBR‑5410 6.3.6.3.2** (I_Δn montante ≥ 3 × I_Δn jusante, e DR tipo S a montante) — ver §3.5.

### 7.3 Cadeia QM → QD → QDT/CCM → circuitos terminais

O Mussoi trata a hierarquia dos quadros em vários pontos:
- "Compreendem‑se por **circuitos de distribuição (ou alimentadores)** os condutores que derivam do **Quadro Geral (QG)** e alimentam um ou mais **centros de comando de motores ou quadros terminais (CCM e QT)**. Os circuitos de distribuição devem ser protegidos no **ponto de origem** por disjuntores ou fusíveis de capacidade adequada à carga e às correntes de curto‑circuito. Os circuitos de distribuição devem dispor, **no ponto de origem, de um dispositivo de seccionamento**, dimensionado para suprir a maior demanda do centro de distribuição." **(Mussoi 2024, p. 76)**
- "Devem‑se dimensionar **circuitos de distribuição distintos para iluminação e potência**." **(Mussoi 2024, p. 77)**
- "Deve‑se dimensionar um **circuito de distribuição distinto para cada carga com capacidade igual ou superior a 10 A**. Também deve‑se admitir um **circuito individual** para cada uma das seguintes cargas: **chuveiro elétrico, aparelho de ar‑condicionado**, torneira elétrica, máquina de lavar roupa e máquina de lavar louça." **(Mussoi 2024, p. 77)**
- **Circuitos reserva nos quadros (NBR‑5410, via Mussoi 2024, p. 77):** até 6 circuitos → **espaço para no mínimo 2** reservas; 7 a 12 circuitos → **3**; 13 a 30 circuitos → **4**; acima de 30 → **espaço reserva para no mínimo 15 %** dos circuitos existentes.
- **Grau de proteção dos quadros:** IP40 em ambiente abrigado e atmosfera normal; **IP54 ou acima** em atmosfera poluída **(Mussoi 2024, p. 77)**.
- No roteiro de projeto: item **21) "Analisar a coordenação e seletividade dos dispositivos de proteção (Seção 16.1)"** **(Mussoi 2024, p. 67)**.

---

## 8. ATERRAMENTO (§17)

### 8.1 Conceitos (Mussoi 2024, p. 60–63)

> "O **aterramento** é a ligação intencional de um condutor à terra. O **aterramento direto** é a ligação à terra sem a interposição de qualquer impedância. O **aterramento indireto** há uma impedância entre o condutor e a terra. O **aterramento funcional** consiste na ligação à terra de um dos condutores do sistema (geralmente o neutro), com o objetivo de garantir o funcionamento correto, seguro e confiável da instalação. O **aterramento de proteção** consiste na ligação à terra das **massas** e dos **elementos condutores estranhos** à instalação, com o único objetivo de proporcionar **proteção contra contatos indiretos**." **(Mussoi 2024, p. 60)**

> "Os condutores de proteção elétrica (terra) devem **sempre** estar presentes nas instalações elétricas, seja qual for o esquema de aterramento (TN, TT ou IT). Eles devem interligar **as massas dos equipamentos de utilização e os pinos de terra das tomadas** aos **terminais de aterramento dos quadros terminais** e estes aos terminais dos **quadros de distribuição** e ao **quadro geral** que, por sua vez, estará conectado ao **eletrodo de aterramento**." **(Mussoi 2024, p. 60–61)**

Vocabulário normativo que o autor reproduz **(Mussoi 2024, p. 63)**:
- **Condutor de proteção (PE)** — destinado a ligar eletricamente a massa, elementos condutores estranhos, eletrodos de aterramento e pontos de alimentação ligados à terra;
- **Condutor PEN** — "condutor ligado à terra garantindo ao mesmo tempo as funções de condutor de proteção e de condutor neutro; ... **o condutor PEN não é considerado um condutor vivo**";
- **Terminal (ou barra) de aterramento principal** — "destinado a ligar, ao dispositivo de aterramento, os condutores de proteção, incluindo os condutores de equipotencialidade e, eventualmente, os condutores que garantem um aterramento funcional";
- **Condutor de aterramento** — "o condutor de proteção que **liga o terminal (ou barra) de aterramento principal ao eletrodo de aterramento**";
- **Ligação equipotencial** — "a ligação elétrica destinada a colocar no mesmo potencial, ou em potenciais vizinhos, as massas e os elementos condutores estranhos à instalação. Uma instalação pode ter **três tipos**: ligação equipotencial **principal**; ligações equipotenciais **suplementares**; e ligações equipotenciais **não ligadas à terra**";
- **Resistência de aterramento** — "a resistência elétrica entre o **terminal de aterramento principal** de uma instalação elétrica e a **terra**".

### 8.2 TABELA 25 — TRANSCRIÇÃO INTEGRAL

> **Tabela 25 – Classificação dos sistemas de aterramento segundo a NBR‑5410.** **(Mussoi 2024, p. 62)**

| Posição da letra | O que a letra classifica | Letra | Significado |
|---|---|:--:|---|
| **Primeira letra** | **Situação da alimentação elétrica em relação à terra** | **T** | Um ponto **diretamente aterrado** |
| | | **I** | **Isolada** da terra |
| **Segunda letra** | **Situação das massas da instalação elétrica em relação à terra** | **T** | Massas aterradas com **terra próprio** |
| | | **N** | Massas ligadas **diretamente ao ponto aterrado da fonte** (normalmente o neutro em CA) |
| | | **I** | **Isolada** da terra |
| **Outras letras** | **Disposição do condutor neutro e do condutor de proteção** | **S** | Funções de neutro e de proteção asseguradas por **condutores separados** |
| | | **C** | Funções de neutro e de proteção **comuns** |

### 8.3 Os esquemas TN‑S, TN‑C, TN‑C‑S, TT e IT

**Família TN — o que têm em comum (Mussoi 2024, p. 61):**
> "Os esquemas de aterramento **TN** possuem **um ponto de alimentação diretamente aterrado**, sendo as **massas ligadas a este ponto por meio de condutores de proteção** (Condutor PE, *Protective Earth*). Nesses esquemas, **toda corrente de falta direta 'fase‑massa' é uma corrente de curto‑circuito**."

**TN‑C** (Figura 17‑2, p. 62) — **(Mussoi 2024, p. 61–62)**:
> "...onde o condutor de neutro tem a **função adicional de propiciar o aterramento das massas** dos equipamentos, além de sua função principal de propiciar o retorno das correntes das cargas (**condutor PEN**). Embora comum, esse esquema **não é o melhor**, pois em instalações longas (verticais ou horizontais), o **potencial do condutor neutro difere do potencial zero** (de terra, na entrada) devido às correntes das cargas no condutor, o que pode **prejudicar a operação de equipamentos eletrônicos sensíveis**. Além disso, o **rompimento acidental do neutro possibilita a potencialização das massas dos equipamentos pela fase, podendo causar choques elétricos**. Esse esquema também induz à prática equivocada de **conectar o fio de terra de equipamentos junto ao neutro nas tomadas**, o que pode causar a energização das massas por inversão acidental dos conectores. Atualmente o esquema TN‑C **não é permitido para condutores de seção inferior a 10 mm² e para equipamentos portáteis**."
> Confirmação normativa: "**6.4.3.4.1** O uso de condutor PEN só é admitido em **instalações fixas**, desde que sua seção **não seja inferior a 10 mm² em cobre ou 16 mm² em alumínio**." **(NBR‑5410, item 6.4.3.4.1)**
> **E o DR não funciona em TN‑C** — "não pode ser utilizado no esquema TN‑C, a menos que seja convertido para TN‑C‑S antes da instalação do dispositivo" **(Mussoi 2024, p. 54)**.

**TN‑S** (Figura 17‑3, p. 63) — **(Mussoi 2024, p. 62)**:
> "O esquema **TN‑S é mais correto e recomendado**, pois as funções de **aterramento (proteção)** e de **retorno de corrente (neutro)** são desempenhadas por **condutores distintos**. Nesse esquema, embora **não haja corrente de carga (retorno) circulando pelo condutor de terra**, a elevação de seu potencial também pode ocorrer, ainda que **em menor grau**. Isso é causado basicamente pelo **acoplamento eletromagnético** entre condutores de fase e de neutro, o que também pode provocar a **contaminação do condutor terra por ruídos elétricos**. Uma solução possível para esse problema é o **aterramento do condutor de terra em vários pontos** (como em ferragens estruturais, por exemplo)."

**TN‑C‑S** — **(Mussoi 2024, p. 62)**: "O esquema TN‑C‑S é um **misto do TN‑S com o TN‑C**." Ou seja: **TN‑C na entrada** (PEN vindo da rede) e **TN‑S da separação em diante**. É a configuração real de praticamente toda instalação predial/industrial alimentada em BT no Brasil. Prescrição normativa da transição:
> "**5.4.3.6** Em toda edificação alimentada por linha elétrica em esquema TN‑C, o condutor **PEN deve ser separado, a partir do ponto de entrada da linha na edificação, ou a partir do quadro de distribuição principal**, em condutores distintos para as funções de neutro e de condutor de proteção. A alimentação elétrica, até aí TN‑C, passa então a um esquema TN‑S (globalmente, o esquema é **TN‑C‑S**)." **(NBR‑5410, item 5.4.3.6)**
> E a regra que fecha a porta: **depois da separação, o neutro nunca mais pode ser religado à terra ou ao PE** (item 6.4.3.4.3 — transcrito em §3.7‑c).

**TT** (Figura 17‑4, p. 63) — **(Mussoi 2024, p. 62)**: "No esquema **TT** é utilizado um **aterramento em separado (ou isolado) somente para aterrar a massa metálica de cada um dos equipamentos**."
> Consequência normativa: em TT a corrente de falta é limitada pela resistência do solo → **dispositivos a sobrecorrente não servem**: "**6.3.3.1.2** No esquema TT, **não se admite o emprego de dispositivo a sobrecorrente** no seccionamento automático visando proteção contra choques elétricos." **(NBR‑5410, item 6.3.3.1.2)** — em TT o **DR é obrigatório** (item 5.1.2.2.4.3‑a), com a condição **R_A · I_Δn ≤ U_L** (item 5.1.2.2.4.3‑b), onde R_A é "a soma das resistências, em ohms, do eletrodo de aterramento e dos condutores de proteção das massas" e U_L é a tensão de contato limite (anexo C).

**IT** — **(Mussoi 2024, p. 62)**: "O esquema **IT** é utilizado para **aplicações específicas (como hospitais, por exemplo)**."
> "a alimentação é **isolada da terra ou aterrada através de uma impedância** de valor suficientemente elevado ... a corrente de falta, no caso de uma **única falta** à massa ou à terra, é de **pequena intensidade**, **não sendo imperativo o seccionamento automático** ... Entretanto, devem ser tomadas providências para evitar o risco de tensões de contato perigosas no caso da ocorrência de uma **segunda falta**." **(NBR‑5410, item 5.1.2.2.4.4)** — exige **DSI (dispositivo supervisor de isolamento)**, item 6.3.3.3.

> "Além destes, há vários outros esquemas de aterramento que devem ser adotados conforme as características de cada instalação elétrica." **(Mussoi 2024, p. 62)**

### 8.4 BEP — Barramento de Equipotencialização Principal

O Mussoi trata do assunto como "terminal (ou barra) de aterramento principal" **(p. 63)** e "ligação equipotencial principal" **(p. 63)**; a prescrição operacional está na NBR‑5410.

**O que deve ser reunido na equipotencialização principal — NBR‑5410, item 6.4.2.1.1 (transcrição):**
> "Em cada edificação deve ser realizada uma equipotencialização principal, reunindo os seguintes elementos:
> a) as **armaduras de concreto armado** e outras estruturas metálicas da edificação;
> b) as **tubulações metálicas** de água, de gás combustível, de esgoto, de sistemas de ar‑condicionado, de gases industriais, de ar comprimido, de vapor etc., bem como os elementos estruturais metálicos a elas associados;
> c) os **condutos metálicos das linhas de energia e de sinal** que entram e/ou saem da edificação;
> d) as **blindagens, armações, coberturas e capas metálicas de cabos** das linhas de energia e de sinal que entram e/ou saem da edificação;
> e) os **condutores de proteção das linhas** de energia e de sinal que entram e/ou saem da edificação;
> f) os **condutores de interligação provenientes de outros eletrodos de aterramento** porventura existentes ou previstos no entorno da edificação;
> g) os condutores de interligação provenientes de **eletrodos de aterramento de edificações vizinhas**, nos casos em que essa interligação for necessária ou recomendável;
> h) o **condutor neutro da alimentação elétrica**, salvo se não existente ou se a edificação tiver que ser alimentada, por qualquer motivo, em esquema TT ou IT;
> i) o(s) **condutor(es) de proteção principal(is)** da instalação elétrica (interna) da edificação." **(NBR‑5410, item 6.4.2.1.1)**

**Onde fica e o que é o BEP — item 6.4.2.1.3 (transcrição):**
> "**Junto ou próximo do ponto de entrada da alimentação elétrica** deve ser provido um barramento, denominado '**barramento de equipotencialização principal**' (**BEP**), ao qual todos os elementos relacionados em 6.4.2.1.1 possam ser conectados, **direta ou indiretamente**."
> NOTA 2 — "**Admite‑se que a barra PE do quadro de distribuição principal da edificação acumule a função de BEP.** Para tanto, este quadro deve ser localizado **o mais próximo possível do ponto de entrada** da linha elétrica na edificação." **(NBR‑5410, item 6.4.2.1.3)**

**Requisitos construtivos:**
> "**6.4.2.1.4** O BEP deve prover uma conexão **mecânica e eletricamente confiável**. Todos os condutores conectados ao BEP devem ser **desconectáveis individualmente, exclusivamente por meio de ferramenta**." **(NBR‑5410, item 6.4.2.1.4)**
> "**6.4.2.1.5** Nos pontos de conexão dos condutores de equipotencialização aos elementos indicados nas alíneas a) e b) de 6.4.2.1.1 deve ser provida etiqueta ou plaqueta com a seguinte inscrição: '**Conexão de segurança – Não remova**'. ... A etiqueta ou plaqueta **não deve ser facilmente removível**." **(NBR‑5410, item 6.4.2.1.5)**
> "**6.4.2.1.2** Todos os elementos relacionados em 6.4.2.1.1 que forem associados a **linhas externas** devem ser conectados à equipotencialização principal **o mais próximo possível do ponto em que entram e/ou saem** da edificação." **(NBR‑5410, item 6.4.2.1.2)**

**Seção do condutor de equipotencialização principal — item 6.4.4.1.1 (transcrição):**
> "A seção dos condutores da equipotencialização principal ... **não deve ser inferior à metade da seção do condutor de proteção de maior seção da instalação**, com um **mínimo de 6 mm² em cobre**, 16 mm² em alumínio ou 50 mm² em aço. Todavia, a seção **pode ser limitada a 25 mm²**, se o condutor for de cobre, ou a seção equivalente, se for de outro metal." **(NBR‑5410, item 6.4.4.1.1)**

### 8.5 Eletrodo de aterramento

**Opções admitidas — NBR‑5410, item 6.4.1.1.1 (transcrição):**
> "Toda edificação deve dispor de uma infra‑estrutura de aterramento, denominada '**eletrodo de aterramento**', sendo admitidas as seguintes opções:
> a) **preferencialmente, uso das próprias armaduras do concreto das fundações** (ver 6.4.1.1.9); ou
> b) uso de **fitas, barras ou cabos metálicos, especialmente previstos, imersos no concreto das fundações** (ver 6.4.1.1.10); ou
> c) uso de **malhas metálicas enterradas, no nível das fundações**, cobrindo a área da edificação e complementadas, quando necessário, por **hastes verticais e/ou cabos dispostos radialmente ('pés‑de‑galinha')**; ou
> d) **no mínimo, uso de anel metálico enterrado, circundando o perímetro da edificação** e complementado, quando necessário, por hastes verticais e/ou cabos dispostos radialmente." **(NBR‑5410, item 6.4.1.1.1)**

O Mussoi confirma: "A NBR‑5410 estabelece que o eletrodo de aterramento **preferencial** seja aquele constituído pelas **armaduras de aço embutidas no concreto das fundações** das edificações." **(Mussoi 2024, p. 62–63)**
E define eletrodo: "condutores colocados em contato com a terra para escoar as correntes de falta (**hastes, perfis, barras, cabos nus, fitas etc.**)" **(Mussoi 2024, p. 62)**.

**Restrições e cuidados (NBR‑5410, item 6.4.1.1):**
- **6.4.1.1.4** — "**Não se admite o uso de canalizações metálicas de água nem de outras utilidades como eletrodo de aterramento**", o que não exclui a obrigação de equipotencializá‑las;
- **6.4.1.1.5** — "deve ser **acessível** no mínimo junto a cada ponto de entrada de condutores e utilidades e em outros pontos que forem necessários à equipotencialização";
- **6.4.1.1.3** — as mesmas opções "podem e devem ser usadas **conjuntamente pelo SPDA**" (NBR 5419);
- **6.4.1.1.7** — "deve‑se atentar para que **alterações nas condições do solo** (por exemplo, ressecamento)..." afetem o desempenho;
- **6.4.1.1.8** — "Quando forem utilizados **diferentes metais**... devem ser tomadas [precauções contra corrosão galvânica]";
- **6.4.1.1.9, nota** — no caso de a armadura ser o eletrodo, "essa armadura deve ter, no ponto de conexão, uma **seção não inferior a 50 mm²** e um **diâmetro de preferência não inferior a 8 mm**".

#### Haste Copperweld (haste de aço‑cobreada) — dimensões e quantidade

**Pela NBR‑5410, Tabela 51** ("Materiais comumente utilizáveis em eletrodos de aterramento – Dimensões mínimas do ponto de vista da corrosão e da resistência mecânica, quando os eletrodos forem diretamente enterrados"):

| Material / superfície | Forma | Diâmetro mín. | Espessura mín. do revestimento |
|---|---|---|---|
| Aço com **capa de cobre** | Haste de seção circular | **15 mm** | **2 000 µm (2,0 mm)** |
| Aço **revestido de cobre por eletrodeposição** | Haste de seção circular | **15 mm** | **254 µm (0,254 mm)** |

**(NBR‑5410, tab. 51)** — as notas da tabela registram que a haste de seção circular é "para **eletrodo de profundidade**".

> ⚠️ **A NBR‑5410 NÃO especifica o comprimento da haste nem a quantidade mínima de hastes.** **NÃO LOCALIZADO.**

**Pela Celesc N‑321.0001** (padrão de entrada — normativo para o nosso QM, item **5.4.11.1**), transcrição:
> "a) a **haste de aterramento** deve ser de **aço revestido de cobre**, **diâmetro nominal de 5/8″ (14,30 ± 0,2 mm)**, **comprimento de 2 400 mm** e **espessura do revestimento de cobre não inferior a 0,254 mm**, conforme ABNT NBR 13571 e Especificação E‑313.0007;
> b) o eletrodo de aterramento deve possuir **no mínimo 1 haste de aterramento**. Caso sejam utilizadas mais hastes, estas devem ser **dispostas no mesmo alinhamento**;
> c) a haste de aterramento **pode ser instalada na caixa de passagem do ramal de carga**;
> d) o **afastamento entre hastes**, quando necessário, deve ser de **no mínimo 3 metros**;
> e) a **primeira haste deve estar acessível** no momento da vistoria da entrada de energia;
> f) o aterramento funcional **pode ser interligado ao sistema de aterramento do empreendimento**, conforme projeto específico." **(Celesc N‑321.0001, item 5.4.11.1)**
> Nota da própria Celesc: "o aterramento da entrada de energia trata‑se de **aterramento funcional** do Sistema Elétrico de Potência (SEP)... Já o **aterramento do empreendimento é de responsabilidade de seu projetista**."

> 📌 Observe a diferença: a **NBR‑5410 pede ø ≥ 15 mm**; a **Celesc padroniza 5/8″ = 14,30 ± 0,2 mm**. Para o **eletrodo do empreendimento** (nossa responsabilidade), adotar **ø ≥ 15 mm** para atender a NBR‑5410; para o **eletrodo funcional da entrada**, seguir a Celesc.

#### Resistência máxima admissível

> **NÃO LOCALIZADO** um valor numérico fixo de resistência de aterramento máxima, nem na NBR‑5410:2004, nem na apostila do Mussoi, nem na Celesc N‑321.0001. **Não invente "10 Ω" nem "25 Ω" citando essas fontes.**

O que as fontes efetivamente estabelecem são **critérios funcionais**, não um número:
- **Esquema TT** — "**R_A · I_Δn ≤ U_L**", onde "R_A é a soma das resistências, em ohms, do eletrodo de aterramento e dos condutores de proteção das massas; I_Δn é a corrente diferencial‑residual nominal do dispositivo DR, em ampères; U_L é a tensão de contato limite, em volts" **(NBR‑5410, item 5.1.2.2.4.3‑b)**. As tensões de contato limite estão no **anexo C** da norma.
- **Equipotencialização suplementar** — "**R ≤ U_L / I_a**" entre qualquer massa e qualquer elemento condutivo simultaneamente acessível, com I_a = I_Δn para DR ou a corrente de atuação em 5 s para dispositivos a sobrecorrente **(NBR‑5410, item 5.1.3.1.3)**.
- **Esquema TN** (o nosso) — o critério não é a resistência do eletrodo, e sim a **impedância do laço de falta**, que deve garantir o seccionamento nos tempos da tabela 21 da norma. Em TN a falta fase‑massa é curto‑circuito **(Mussoi 2024, p. 61)** e retorna pelo **PE metálico**, não pelo solo.
- **6.4.1.1.2** — a infra‑estrutura de aterramento deve ser tal que "a) seja **confiável** e satisfaça os requisitos de segurança das pessoas; b) possa **conduzir correntes de falta à terra sem risco de danos térmicos, termomecânicos e eletromecânicos**, ou de choques elétricos causados por essas correntes; c) quando aplicável, atenda também aos **requisitos funcionais** da instalação." **(NBR‑5410, item 6.4.1.1.2)**

*Valores como "≤ 10 Ω" pertencem à **ABNT NBR 5419** (SPDA), que não faz parte do acervo consultado neste projeto. Se for necessário fixar um valor, citá‑la explicitamente após consulta.*

### 8.6 Condutores de aterramento e de proteção — seções

**Condutor de aterramento (BEP → eletrodo):**
> "**6.4.1.2.1** A seção dos condutores de aterramento deve ser dimensionada conforme **6.4.3.1**." **(NBR‑5410)**

**Tabela 52 — Seções mínimas de condutores de aterramento ENTERRADOS no solo** *(transcrição, NBR‑5410 tab. 52)*

| Condição | Protegido contra corrosão | Não protegido contra corrosão |
|---|---|---|
| **Protegido contra danos mecânicos** | **Cobre: 2,5 mm²** / Aço: 10 mm² | **Cobre: 25 mm²** / Aço: 50 mm² |
| **Não protegido contra danos mecânicos** | **Cobre: 16 mm²** / Aço: 16 mm² | **Cobre: 25 mm²** / Aço: 50 mm² |
| *(observação da tabela)* | | Cobre: **50 mm²** em solos ácidos ou alcalinos; Aço: **80 mm²** |

> *Nota de extração:* a Tabela 52 é apresentada em layout de quadrantes e o `pdftotext` entrega os pares "Cobre: 2,5 mm² / Cobre: 16 mm² / Aço: 10 mm² / Aço: 16 mm² / Cobre: 50 mm² (solos ácidos ou alcalinos) / Aço: 80 mm²" sem a matriz completa de cruzamento. Os valores acima na coluna "não protegido contra corrosão" para a linha "protegido contra danos mecânicos" **devem ser conferidos diretamente na norma impressa** antes de irem para o memorial. Os quatro valores literalmente extraídos e seguros são: **Cu 2,5 mm²**, **Cu 16 mm²**, **Aço 10 mm²**, **Aço 16 mm²**, e a ressalva **Cu 50 mm² / Aço 80 mm²** para solos ácidos ou alcalinos.

**Conexão condutor de aterramento ↔ eletrodo no concreto — item 6.4.1.2.3:**
> "a) o **primeiro elemento**, que realiza a derivação do eletrodo para fora do concreto, deve ser constituído por **barra de aço zincada, com diâmetro de no mínimo 10 mm, ou fita de aço zincada de 25 mm × 4 mm**, ligada ao eletrodo por **solda elétrica**...;
> b) o **segundo elemento**, destinado a servir como ponto de conexão do condutor de aterramento, deve ser constituído por **barra ou condutor de cobre, ligado ao primeiro elemento por solda exotérmica** (ou processo equivalente).
> NOTA 3 — **Conexões com solda de estanho não asseguram resistência mecânica adequada.**" **(NBR‑5410, item 6.4.1.2.3)**

**Condutor de proteção PE — Tabela 58 (transcrição, NBR‑5410 tab. 58):**

| Seção dos condutores de fase **S** (mm²) | Seção mínima do condutor de proteção correspondente (mm²) |
|---|---|
| **S ≤ 16** | **S** |
| **16 < S ≤ 35** | **16** |
| **S > 35** | **S / 2** |

> Aplicável apenas se "o condutor de proteção for constituído do **mesmo metal** que os condutores de fase" e, quando o resultado não for seção padronizada, "devem ser escolhidos condutores com a seção padronizada **mais próxima**" **(NBR‑5410, item 6.4.3.1.3)**.

**PE fora do mesmo cabo/conduto das fases — item 6.4.3.1.4:**
> "a) **2,5 mm² em cobre** /16 mm² em alumínio, **se for provida proteção contra danos mecânicos**;
> b) **4 mm² em cobre** /16 mm² em alumínio, **se não for provida proteção contra danos mecânicos**."

**PE comum a mais de um circuito — item 6.4.3.1.5:**
> "Um condutor de proteção pode ser comum a dois ou mais circuitos, **desde que esteja instalado no mesmo conduto que os respectivos condutores de fase** e sua seção seja dimensionada... b) selecionada conforme a **tabela 58, com base na maior seção de condutor de fase** desses circuitos."

**A posição do Mussoi sobre isso é mais conservadora (p. 61):**
> "A NBR‑5410 (item 6.4.3.1.5) permite que um condutor de proteção seja comum a mais de um circuito, desde que compartilhem o mesmo eletroduto. Nesse caso, o condutor de proteção deverá ser dimensionado conforme o caso mais crítico entre os circuitos compartilhados. **Por questões de segurança é recomendável que cada circuito contenha seu próprio condutor de proteção.**
> **Por segurança, deve‑se utilizar um condutor de proteção (terra) individual para cada circuito.**"

E as regras práticas do PE **(Mussoi 2024, p. 61)**:
> "Os condutores de proteção podem ser condutores isolados, cabos unipolares ou multipolares isolados, **sempre identificados na cor verde ou verde com listas amarelas** e **não devem ser interrompidos por nenhum dispositivo de manobra**. **Não é permitido o uso de tubulações de água, gases ou líquidos inflamáveis, estruturas e elementos da edificação ou eletrodutos não condutores.** A bitola dos condutores de proteção deve ser **igual à maior bitola dos condutores dos circuitos terminais ou de distribuição (até 16 mm²)**, salvo em situações previstas pela norma NBR‑5410."

Confirmação normativa: "**6.4.3.3.3** É **vedada a inserção de dispositivos de manobra ou comando nos condutores de proteção**. Admitem‑se apenas, e para fins de ensaio, junções desconectáveis por meio de ferramenta." **(NBR‑5410)** e **6.4.3.2.3** lista o que **não** pode ser PE: tubulações de água; elementos de construção sujeitos a esforços mecânicos; eletrodutos flexíveis (exceto os concebidos para esse fim); partes metálicas flexíveis; **armadura do concreto**; estruturas e elementos metálicos da edificação.

**Disposição física do PE — item 6.4.3.5:**
> "...o condutor PE de todo circuito assim protegido deve estar **incorporado à mesma linha elétrica que contém os condutores vivos** ou situado em sua **proximidade imediata, sem interposição de elementos ferromagnéticos**." **(NBR‑5410, item 6.4.3.5)**

### 8.7 Ligação equipotencial suplementar em banheiros

**Exigência — NBR‑5410, item 9.1.3.1.2 (transcrição integral):**
> "**Deve ser realizada uma equipotencialização suplementar, reunindo todos os elementos condutivos dos volumes 0, 1, 2 e 3 e os condutores de proteção de todas as massas situadas nesses volumes.**" **(NBR‑5410, item 9.1.3.1.2)**

**Os volumes (item 9.1.2.1):**
> "a) o **volume 0** é o volume interior da banheira, do piso‑boxe ou do rebaixo do boxe (local inundável em uso normal); ..." *(os limites geométricos dos volumes 1, 2 e 3 são dados por figuras — imagem no PDF; **valores dimensionais NÃO extraíveis**.)*

**Graus de proteção mínimos exigidos por volume — item 9.1.4.1 (transcrição):**
> "a) no **volume 0: IPX7**; b) no **volume 1: IPX4**; c) no **volume 2: IPX3 – IPX5** (em banheiros públicos); d) no **volume 3: IPX1 – IPX5** (em banheiros públicos)."

**Outras prescrições relevantes da seção 9.1:**
- **9.1.3.1.1** — "No **volume 0**, admite‑se apenas o uso de **SELV** com tensão nominal **não superior a 12 V**", com a fonte de segurança instalada **fora** do volume 0;
- **9.1.4.2.1** — "Nos volumes 0, 1 e 2, as linhas devem ser **limitadas às necessárias à alimentação de equipamentos situados nesses volumes**";
- **9.1.4.2.3‑b** — no volume 3, eletrodutos metálicos embutidos são admitidos "desde que tais eletrodutos sejam **incluídos na equipotencialização suplementar** prescrita em 9.1.3.1.2 e que os circuitos neles contidos sejam **protegidos por dispositivo DR com corrente diferencial‑residual nominal não superior a 30 mA**";
- **9.1.4.3.1** — "**Nenhum dispositivo de proteção, seccionamento ou comando pode ser instalado nos** volumes [0, 1 e 2]";
- **9.1.4.3.3** — "**Nenhum interruptor ou tomada de corrente deve ser instalado a menos de 0,60 m da porta aberta** [do boxe]";
- **9.1.4.4.2** — "No **volume 1** somente podem ser instalados **aquecedores de água elétricos classe I ou II**." ← *é a base normativa para o chuveiro elétrico.*

**Seção do condutor de equipotencialização suplementar — item 6.4.4.1.2 (transcrição):**
> "a) o condutor destinado a equipotencializar **duas massas** da instalação elétrica deve possuir uma **condutância igual ou superior à do condutor PE de menor seção** ligado a essas massas;
> b) o condutor destinado a equipotencializar **uma massa da instalação elétrica e um elemento condutivo não pertencente à instalação** elétrica deve possuir uma **condutância igual ou superior à metade** da do condutor de proteção ligado a essa massa; e
> c) em qualquer dos casos a) ou b) anteriores o condutor deve satisfazer o disposto em **6.4.3.1.4**" *(ou seja: mínimo **2,5 mm² Cu** protegido mecanicamente / **4 mm² Cu** desprotegido).* **(NBR‑5410, item 6.4.4.1.2)**

**Materiais não admitidos como condutor de equipotencialização (item 6.4.4.2):** tubulações de água; tubulações de gases ou líquidos combustíveis ou inflamáveis; elementos de construção sujeitos a esforços mecânicos em serviço normal; eletrodutos flexíveis (exceto os concebidos para esse fim); partes metálicas flexíveis.

> **Na prática, no nosso Banheiro 2:** um **BEL (barramento de equipotencialização local)** dentro do banheiro (ou uma caixa de passagem com barra de terra) recebendo, com condutor de **no mínimo 2,5 mm² Cu isolado verde** (protegido em eletroduto): (1) o PE do circuito do chuveiro; (2) o PE do circuito de iluminação/TUG do banheiro; (3) as tubulações metálicas de água quente e fria; (4) o ralo/estrutura metálica, se houver; (5) a armadura do concreto, se acessível — "as equipotencializações locais (BEL) de uma edificação devem incluir a **armadura do concreto**" **(NBR‑5410, nota 2 de 5.4.3.5)**. O BEL é então ligado ao PE geral / BEP.

---

## APLICAÇÃO A ESTE PROJETO

**Dados de referência:** galpão industrial 15 × 12 m (180 m²); rede **380/220 V trifásica 4 fios**; esquema **TN‑S** (globalmente **TN‑C‑S**, com separação PEN→N+PE no QM, conforme NBR‑5410 5.4.3.6); **QM na parede externa norte**; cadeia **QM → QGBT/QD geral → {QDT‑Escritório (DDR + DPS obrigatórios), QDT‑Produção, CCM}**; CCM com **4 motores 3~ de 1 CV** (fp 0,90; η 95 %), **2 motores 3~ de 2 CV** (fp 0,85; η 92 %) e **1 aquecedor resistivo 3~ de 3 kW**; **chuveiro elétrico de 5 000 W no Banheiro 2**; demanda total limitada a **75 kW**.

**Correntes calculadas** (pelo método do Mussoi, p. 69–70: 1 cv = 736 W; P_e = 736·cv/(η/100); I_n = P_n/(3·V_fase·cosφ), com V_fase = 380/√3 = **220 V**):

| Carga | P_e (W) | I_n por fase (A) |
|---|---|---|
| Motor 1 CV (fp 0,90; η 95 %) | 736/0,95 = **774,7** | 774,7/(3·220·0,90) = **1,30 A** |
| Motor 2 CV (fp 0,85; η 92 %) | 1 472/0,92 = **1 600** | 1 600/(3·220·0,85) = **2,85 A** |
| Aquecedor 3 kW 3~ (fp ≈ 1,0) | 3 000 | 3 000/(3·220·1,0) = **4,55 A** |
| **Σ CCM** (4×1,30 + 2×2,85 + 4,55; F_s = 1,0, Mussoi p. 92) | — | **≈ 15,5 A/fase** |
| Chuveiro 5 000 W, 220 V F+N | 5 000 | 5 000/220 = **22,7 A** |
| Instalação, na demanda‑teto de 75 kW (fp médio 0,92 — *a confirmar com A1*) | S = 81,5 kVA | 81 500/(√3·380) = **≈ 124 A** |

---

### a) DR/DDR na área de escritórios

| Parâmetro | Especificação | Justificativa |
|---|---|---|
| **Tipo** | **DDR — Disjuntor Diferencial‑Residual** (não IDR) | O descritivo exige DDR. O DDR "tem maior capacidade de interrupção e garante proteção contra os choques elétricos, curtos‑circuitos e sobrecargas" — dispensa disjuntor termomagnético separado **(Mussoi 2024, p. 53)** |
| **Sensibilidade (I_Δn)** | **30 mA** (alta sensibilidade) | Único valor reconhecido como **proteção adicional contra choques** **(NBR‑5410, item 5.1.3.2.1.1)**; "corrente de limiar do choque elétrico em humanos" **(Mussoi 2024, p. 53)** |
| **Corrente nominal (I_n)** | **40 A** *(valor comercial da lista do Mussoi, p. 53; **confirmar contra a I_B do QDT‑Escritório calculada por A1**)* | I_n do DR ≥ I_B do quadro; valores típicos "6; 10; 16; 20; 25; **40**; 50; 63; 80..." **(Mussoi 2024, p. 53)** |
| **Nº de polos** | **4 polos (3F + N)** — tetrapolar | O QDT‑Escritório é alimentado em 3F+N. "O circuito magnético dos DR deve envolver **todos os condutores vivos do circuito, inclusive o neutro**" **(NBR‑5410, 6.3.3.2.5)**; "se o circuito utilizar mais de uma fase, o dispositivo de proteção deve ser **multipolar**" **(Mussoi 2024, p. 57)** |
| **Tipo de onda** | **Tipo A** (não AC) | Escritório = "instalações com **forte presença de cargas eletrônicas**" (computadores, fontes chaveadas, no‑breaks) → "deve ser utilizado o **tipo A ou B**" **(Mussoi 2024, p. 55)**; NBR‑5410 6.3.3.2.2 |
| **Ponto de instalação** | **Na origem do QDT‑Escritório, imediatamente a jusante do disjuntor geral de entrada do quadro e a JUSANTE do DPS**, protegendo todos os circuitos terminais do quadro | "O dispositivo DR deve ser instalado **preferencialmente nos quadros elétricos e depois do disjuntor termomagnético (se for IDR) e do DPS**" **(Mussoi 2024, p. 54)**. Como o DR fica a jusante do DPS, ele precisa de **imunidade a surto ≥ 3 kA (8/20 µs)** **(NBR‑5410, 6.3.5.2.6‑b)** — especificar DDR **imunizado / tipo S** |

**Ordem física no QDT‑Escritório (de cima para baixo):**
```
alimentação 3F+N do QGBT
   → [disjuntor geral tripolar do QDT (ver item d)]
   → [DPS classe II, 4 un., esquema de conexão 2 → BEP/barra PE]
   → [DDR 4P, 40 A, 30 mA, tipo A, imunizado ≥ 3 kA]
   → barramento → circuitos terminais (iluminação, TUG, TUE)
```

⚠️ **Verificação obrigatória antes de fechar o projeto — fuga total:** "a corrente de fuga deve ser **menor que 50 % do valor da corrente de atuação**" **(Mussoi 2024, p. 56)**, ou seja **< 15 mA** somando todos os circuitos do QDT‑Escritório. Cada fonte chaveada de PC drena tipicamente ~0,5–1 mA de fuga capacitiva; com ~15 computadores o limite é atingido. **Se a estimativa de fuga passar de 15 mA, a solução prescrita pelo Mussoi é o arranjo em dois níveis (Figura 15‑8, p. 56):**
- **DR geral de baixa sensibilidade (BS)**: DDR 4P, 40 A, **I_Δn = 300 mA, tipo S** na origem do QDT — proteção contra incêndio;
- **DDR de alta sensibilidade (AS)** por grupo de circuitos: **2P (F+N), 25 A, 30 mA, tipo A** nos TUG, copa e banheiro.
- A seletividade entre eles fica assegurada: **300 mA ≥ 3 × 30 mA** ✔ e **tipo S a montante, tipo G a jusante** ✔ **(NBR‑5410, item 6.3.6.3.2‑b e nota)**.

**Obrigatoriedade legal dentro do bloco de escritórios** — o DR de 30 mA é **exigido** (não opcional) nos circuitos que sirvam **pontos de tomada em copa/cozinha, área de serviço, garagem e áreas internas molhadas ou sujeitas a lavagem**, por se tratar de **edificação não‑residencial** **(NBR‑5410, item 5.1.3.2.2‑e)**, e nos **circuitos que alimentem tomadas em áreas externas** ou tomadas internas que possam alimentar equipamentos no exterior **(itens 5.1.3.2.2‑b e ‑c)**. Cada DDR deve ter **fase(s) e neutro exclusivos** — **neutro compartilhado entre DRs é proibido na prática** (consequência de 6.3.3.2.5) — e o **neutro não pode ser aterrado a jusante do DR** **(item 6.4.3.4.3)**.

---

### b) DPS para os escritórios

| Parâmetro | Especificação | Base |
|---|---|---|
| **Classe** | **Classe II** no **QDT‑Escritório** | DPS de quadro de distribuição, para surtos **transmitidos pela linha** e de **manobra** **(NBR‑5410, 6.3.5.2.1‑a)**; Celesc especifica classe II "para edificação **sem SPDA**" **(N‑321.0001, 5.4.10‑a)**. **Classe I** (I_imp ≥ 12,5 kA) fica **no QM/ponto de entrada** se o galpão tiver **SPDA** **(NBR‑5410, 6.3.5.2.1‑b; Celesc 5.4.10‑b)** — e nesse caso o DPS do QDT é a **2ª etapa em cascata, coordenada** (NBR‑5410 6.3.5.2.4‑f) |
| **U_c** | **≥ 242 V (F–N e F–PE) e ≥ 220 V (N–PE)** → **adotar U_c = 275 V** | TN‑S com U₀ = 220 V: 1,1·U₀ = 242 V (F–N, F–PE) e U₀ = 220 V (N–PE) **(NBR‑5410, tab. 49)**; 275 V é o valor exigido pela **Celesc (N‑321.0001, 5.4.10)** |
| **I_n** | **≥ 5 kA (8/20 µs) por modo de proteção**; **≥ 20 kA (8/20 µs)** no DPS **N–PE** se for usado o esquema de conexão 3 (rede trifásica) → **adotar I_n = 20 kA (8/20 µs)** | **(NBR‑5410, item 6.3.5.2.4‑d)**; Celesc: "corrente nominal de **20 kA**" **(N‑321.0001, 5.4.10‑a)** |
| **I_max** | **NBR‑5410 NÃO especifica I_max** — **NÃO LOCALIZADO**. *Prática comercial (não normativa):* **I_max ≥ 40 kA (8/20 µs)**, ou seja ≥ 2·I_n | Parâmetro da IEC 61643‑1/‑11, à qual a NBR remete (6.3.5.2.4). **Citar o catálogo do fabricante no memorial, não a NBR** |
| **U_p** | **≤ 2,5 kV** | "numa instalação com tensão nominal de, por exemplo, **220/380 V**, o nível de proteção **U_p do DPS não deve ser superior a 2,5 kV**" **(NBR‑5410, item 6.3.5.2.4‑a, nota 1)** |
| **Esquema de ligação** | **Esquema de conexão 2** — **4 DPS: L1–PE, L2–PE, L3–PE e N–PE**, ligados à barra PE do quadro (que se conecta ao BEP) | "em **esquema TN‑S** ...: entre **cada fase e PE e entre neutro e PE** (esquema de conexão 2)" **(NBR‑5410, item 6.3.5.2.3‑a)**; Figura 16‑2 do Mussoi (p. 60) |
| **Condutores de conexão — seção** | **6 mm² Cu** no QDT‑Escritório (mínimo Celesc para classe II) — e **16 mm² Cu** para o DPS do QM se houver SPDA; **nunca menos de 4 mm² Cu** na ligação DPS–PE | NBR‑5410 6.3.5.2.9: "no mínimo **4 mm² em cobre**" (entrada) e "no mínimo **16 mm²**" (proteção contra descarga direta); Celesc 5.4.10: **6 mm²** (classe II) / **16 mm²** (classe I). Mussoi p. 60: "mesma bitola das fases" — **adotar o MAIOR dos três critérios** |
| **Comprimento dos condutores** | **a + b ≤ 0,5 m no total, sem curvas ou laços** | "De preferência, o comprimento total ... **não deve exceder 0,5 m**" **(NBR‑5410, item 6.3.5.2.9)** |
| **Proteção de retaguarda** | **Disjuntor (ou fusível) dedicado no ramal dos DPS**, com **I_n ≤ ao valor indicado pelo fabricante do DPS** — arranjo da figura 14‑a da norma (prioriza continuidade de serviço) | **(NBR‑5410, item 6.3.5.2.5‑a e ‑b)**. O DPS deve ter ainda **indicador de estado** (janela verde/vermelha) **(item 6.3.5.2.8)** |
| **Posição relativa ao DR** | **DPS a MONTANTE do DDR** | Mussoi p. 54 ("o DR deve ser instalado depois ... do DPS"); NBR‑5410 6.3.5.2.6‑b admite ambas as posições, mas se o DPS ficar a jusante do DR, o DR precisa de imunidade a surto ≥ 3 kA |

> **Nota importante sobre a exigência:** o DPS é **obrigatório** se a instalação for "alimentada por linha total ou parcialmente **aérea**" e estiver em região **AQ2 (mais de 25 dias de trovoadas por ano)** **(NBR‑5410, item 5.4.2.1.1‑a)** — condição típica de Santa Catarina. Além disso, a **Celesc exige DPS na entrada de energia** independentemente disso **(N‑321.0001, item 5.4.10)**.

---

### c) Curva de disjuntor por tipo de circuito

| Circuito | Curva | I_n sugerida | Justificativa (Mussoi 2024) |
|---|---|---|---|
| **Iluminação — LED / fluorescente** | **C** | 10 A (2,5 mm²) | Curva C: "cargas de média corrente de partida, como cargas com motores elétricos **e lâmpadas fluorescentes**" (p. 52). Reatores/drivers de LED têm corrente de inrush capacitiva elevada e curta → curva B desarmaria |
| **Iluminação — incandescente pura** | **B** | 10 A | "cargas resistivas com pequena corrente de partida, como **lâmpadas incandescentes**" (p. 51) |
| **TUG (tomadas de uso geral)** | **C** | 16–20 A (2,5 mm²) | Carga mista e imprevisível, com motores pequenos e fontes chaveadas → curva C. Tabela 23 (p. 58, método B, 2 cond. carregados): 2,5 mm² → **20 A** |
| **TUE — chuveiro 5 000 W (Banheiro 2)** | **B** | **25 A**, bipolar (F+N), condutor **4 mm²** | Carga **puramente resistiva**: curva B é a indicada — "cargas resistivas ... fornos e **aquecedores elétricos**" (p. 51). I_B = 22,7 A. Tabela 23 (método B, 2 cond.): **4 mm² → até 30 A** ✔ → 25 A satisfaz I_B ≤ I_n ≤ I_z. **Circuito individual obrigatório** (Mussoi p. 77). **DR de 30 mA OBRIGATÓRIO** (NBR‑5410 5.1.3.2.2‑a) |
| **TUE — ar‑condicionado** | **C** | conforme I_B (A1) — **circuito individual** | Compressor = motor → corrente de partida 4–7·I_n (p. 69) → curva C (5–10·I_n, p. 52). "circuito individual para ... **aparelho de ar‑condicionado**" (p. 77) |
| **Aquecedor resistivo 3~ 3 kW (CCM)** | **B** | **6 A tripolar**, condutor 2,5 mm² | Carga resistiva pura (p. 51). I_B = 4,55 A → 6 A. Tabela 23 (método B, 3 cond.): 2,5 mm² → 20 A ✔ |
| **Motores do CCM — 1 CV e 2 CV** | **C** | ver abaixo | Ip = **4 a 7 × I_n** para motores de mais de 2 polos (p. 69). Curva **C = 5–10·I_n** cobre a faixa; curva B (3–5·I_n) desarmaria na partida. Curva **D** (10–20·I_n) é para "**motores mais potentes** e transformadores" (p. 52) — **não é necessária** para motores de 1 e 2 CV |

**Detalhe dos ramais de motor no CCM** (arranjo do Mussoi, p. 51, 75–76 e 95):

| Motor | I_n (A) | Condutor | Curto‑circuito | Sobrecarga | Manobra |
|---|---|---|---|---|---|
| 1 CV (×4) | **1,30** | **2,5 mm²** (mínimo p/ circuito de motor, p. 77) | fusível **aM 4 A** (Diazed) *ou* disjuntor **curva C 4–6 A** | **relé térmico**, faixa que contenha 1,30 A (p.ex. 1,0–1,6 A), **regulado em 1,3 A** | **contator tripolar** + seccionador |
| 2 CV (×2) | **2,85** | **2,5 mm²** | fusível **aM 6 A** *ou* disjuntor **curva C 6 A** | **relé térmico** faixa 2,5–4 A, **regulado em 2,9 A** | **contator tripolar** + seccionador |

> Se for usado **fusível aM/gM**, a proteção de sobrecarga **tem** que ser o relé térmico (p. 51). Se for usado **disjuntor curva C**, ele já cumpre as duas funções, mas o **relé térmico continua recomendado** para proteção fina do enrolamento (faixa de ajuste do disjuntor é grosseira demais para motor).

**Alimentador do CCM:** I_cond ≥ Σ(I_dem·F_s) = **15,5 A** (p. 92–93) → **disjuntor tripolar 25 A curva C**, condutor **4 mm²** (Tabela 23, método B, 3 cond. carregados: 4 mm² → **25 A** ✔). A margem de 25 A sobre 15,5 A absorve o transitório de partida do maior motor.

---

### d) Seletividade QM → QGBT/QD → QDT/CCM → circuitos terminais

Aplicando a **regra do Mussoi (I_montante ≥ 2,5 × I_jusante, p. 58)** e a **Tabela 24 (p. 59)**:

| Nível | Disjuntor proposto | Verificação de seletividade |
|---|---|---|
| **Circuitos terminais** | iluminação **10 A**; TUG **20 A**; chuveiro **25 A**; motores **4–6 A** | — |
| **QDT‑Escritório** (geral) | **50 A** tripolar | maior terminal a jusante = 20 A → Tabela 24, linha 20 A: **●** a partir de **50 A** ✔ |
| **QDT‑Produção** (geral) | **70 A** tripolar | maior terminal a jusante = **25 A** (chuveiro) → Tabela 24, linha 25 A: **●** a partir de **70 A** ✔ |
| **CCM** (geral) | **25 A** tripolar | maior terminal a jusante = 6 A → Tabela 24, linha 6 A: **●** a partir de **15 A** ✔ (25 A folgado) |
| **QGBT / QD geral** | **125 A** tetrapolar *(I_B ≈ 124 A na demanda‑teto de 75 kW — confirmar com A1)* | ⚠️ **ver ressalva abaixo** |
| **QM** (proteção geral do ramal de entrada) | **conforme Tabela 1/2 da Celesc N‑321.0001** para a carga instalada — **NÃO LOCALIZADO** o valor específico neste documento; obter na norma da concessionária | O Mussoi remete explicitamente: "Determinar a corrente nominal do disjuntor de proteção do ramal de entrada **prescrita pelas normas da concessionária local**" (p. 65, item 17) |

⚠️ **RESSALVA HONESTA — o elo QGBT → QDT‑Produção não fecha a regra de 2,5×.**
Com QDT‑Produção em **70 A** e QGBT em **125 A**, a razão é **125/70 = 1,79 < 2,5**. Além disso, a **Tabela 24 termina em 100 A a montante** e **não cobre 70 A a jusante**. Três caminhos, em ordem de preferência:

1. **✔ RECOMENDADO — seletividade cronométrica no QGBT.** Usar no QGBT um **disjuntor em caixa moldada (MCCB) com disparador ajustável e retardo de curto‑circuito (short‑time delay)**, ajustando o retardo para que o disjuntor do QDT abra primeiro. É a solução industrial padrão e é a que o Mussoi implicitamente usa no exemplo industrial, onde o disjuntor geral de 500 A tem "**relé térmico e faixa de ajuste de 420 a 500 A, regulado no ponto de 460 A**" **(Mussoi 2024, p. 95, item 13)** — ou seja, disjuntor **ajustável**, não mini‑disjuntor.
2. **Reduzir o disjuntor do QDT‑Produção** deslocando o chuveiro de 25 A para um quadro/derivação própria — permitiria QDT‑Produção em 50 A e razão 125/50 = 2,5 ✔.
3. **Aceitar a seletividade parcial**, que é literalmente o que a Tabela 24 oferece ("Tabela 24. Seletividade **parcial** entre disjuntores termomagnéticos usuais", p. 59) — declarando isso no memorial descritivo.

**Seletividade entre os DRs** (regra distinta, NBR‑5410 6.3.6.3.2): se houver DR no QGBT e DR nos QDT, o de montante deve ter **I_Δn ≥ 3 × I_Δn do de jusante** e ser **tipo S**. Ex.: **QGBT: 300 mA tipo S** → **QDT: 30 mA tipo G/A** (300 ≥ 3×30 ✔).

**Outras exigências de quadro a atender (Mussoi 2024, p. 76–77):**
- cada circuito de distribuição deve ter, **no ponto de origem, dispositivo de seccionamento** dimensionado para a maior demanda do centro de distribuição;
- **circuitos de distribuição distintos para iluminação e para potência**;
- **circuito de distribuição distinto para cada carga ≥ 10 A**;
- **espaço reserva** nos quadros: 2 (até 6 circuitos), 3 (7–12), 4 (13–30), 15 % (acima de 30);
- **grau de proteção**: QDT‑Escritório **IP40**; **QDT‑Produção e CCM: IP54** ou superior (ambiente industrial/atmosfera poluída); **QM externo: IP54 no mínimo** (parede externa norte, exposto a chuva);
- **não mais de 4 circuitos agrupados no mesmo eletroduto** (p. 68).

---

### e) Esquema de aterramento e especificação do eletrodo

**ESQUEMA ADOTADO: TN‑S na instalação interna; globalmente TN‑C‑S.**

Justificativa:
- É o esquema que o descritivo do projeto determina e é o que o Mussoi recomenda: "O esquema **TN‑S é mais correto e recomendado**, pois as funções de aterramento (proteção) e de retorno de corrente (neutro) são desempenhadas por **condutores distintos**" **(Mussoi 2024, p. 62)**.
- O DR **funciona** em TN‑S; **não funciona** em TN‑C **(Mussoi 2024, p. 54)** — e nós precisamos de DR obrigatório no chuveiro e nos escritórios.
- A separação é **exigida por norma**: "Em toda edificação alimentada por linha elétrica em esquema TN‑C, o condutor PEN deve ser separado, **a partir do ponto de entrada da linha na edificação, ou a partir do quadro de distribuição principal**, em condutores distintos para as funções de neutro e de condutor de proteção" **(NBR‑5410, item 5.4.3.6)**.

**Arranjo físico:**

```
Rede Celesc (PEN, TN-C)
   │
   ▼
QM — parede externa NORTE  (ponto de entrada da edificação)
   ├── medição + disjuntor geral + DPS (Celesc 5.4.10)
   ├── ★ SEPARAÇÃO PEN → N + PE  (NBR-5410 5.4.3.6)
   ├── ★ BEP — Barramento de Equipotencialização Principal (NBR-5410 6.4.2.1.3)
   │      recebe: neutro de entrada (PEN) [6.4.2.1.1-h]
   │              armaduras do concreto das fundações   [a]
   │              tubulações metálicas (água, ar comprimido, gás) [b]
   │              condutos/blindagens das linhas externas  [c][d]
   │              PE principal da instalação interna      [i]
   │              condutor de aterramento → eletrodo
   └── condutor de aterramento (contínuo, sem emendas, em eletroduto exclusivo ≥ 3/4")
          │
          ▼  ELETRODO DE ATERRAMENTO
   ┌───────────────────────────────────────────────────────────────┐
   │ PRINCIPAL: armaduras do concreto das fundações do galpão      │
   │            (NBR-5410 6.4.1.1.1-a — opção PREFERENCIAL)        │
   │ COMPLEMENTO: hastes Copperweld verticais + cabo Cu nu 25 mm²  │
   └───────────────────────────────────────────────────────────────┘
   │
   ▼  (do QM, 4 condutores: 3F + N, MAIS o condutor PE separado)
QGBT / QD geral  — barra N ISOLADA + barra PE ligada ao BEP
   │              ⚠ o neutro NUNCA mais é reaterrado (NBR-5410 6.4.3.4.3)
   ├──► QDT-Escritório  (3F + N + PE)   [DPS + DDR]
   ├──► QDT-Produção    (3F + N + PE)   [→ Banheiro 2: BEL + DR 30 mA]
   └──► CCM             (3F + N + PE)
```

**Especificação do eletrodo de aterramento:**

| Item | Especificação | Base |
|---|---|---|
| **Eletrodo principal** | **Armaduras de aço embutidas no concreto das fundações** do galpão, interligadas e com derivação acessível | Opção **preferencial** da norma **(NBR‑5410, item 6.4.1.1.1‑a)**; confirmado pelo Mussoi (p. 62–63). No ponto de conexão, a armadura deve ter **seção ≥ 50 mm²** e **ø de preferência ≥ 8 mm** (nota 1 de 6.4.1.2.3) |
| **Derivação do concreto** | 1º elemento: **barra de aço zincada ø ≥ 10 mm** ou **fita de aço zincada 25 × 4 mm**, soldada eletricamente à armadura e protegida contra corrosão. 2º elemento: **barra ou condutor de cobre**, unido ao 1º por **solda exotérmica** | **(NBR‑5410, item 6.4.1.2.3‑a e ‑b)**. "Conexões com solda de estanho **não** asseguram resistência mecânica adequada" (nota 3) |
| **Eletrodo complementar (hastes)** | **Hastes Copperweld (aço‑cobreadas), ø nominal 5/8″ (14,30 ± 0,2 mm), comprimento 2 400 mm, revestimento de cobre ≥ 0,254 mm**, conforme ABNT NBR 13571 | **(Celesc N‑321.0001, item 5.4.11.1‑a)**. A **NBR‑5410, tab. 51**, pede **ø ≥ 15 mm** com revestimento **≥ 254 µm** (eletrodeposição) ou **≥ 2 000 µm** (capa de cobre) — **para o eletrodo do empreendimento, adotar ø ≥ 15 mm** |
| **Quantidade de hastes** | **Mínimo 1** (exigência Celesc para o aterramento funcional da entrada). Para o eletrodo do empreendimento a **NBR‑5410 não fixa quantidade** → **NÃO LOCALIZADO**; definir por **medição da resistividade do solo** e ensaio de resistência. *Sugestão de partida para galpão de 180 m² (não normativa):* **3 hastes** em triângulo ou alinhadas | **(Celesc N‑321.0001, item 5.4.11.1‑b)**; NBR‑5410 6.4.1.1.1‑c/d admite "hastes verticais e/ou cabos dispostos radialmente ('pés‑de‑galinha')" como complemento |
| **Afastamento entre hastes** | **≥ 3 m** (recomenda‑se ≥ ao comprimento da haste); "dispostas no mesmo alinhamento" quando mais de uma | **(Celesc N‑321.0001, itens 5.4.11.1‑b e ‑d)** |
| **Interligação das hastes** | **Cabo de cobre nu ou aço‑cobre nu, classe 2A, seção mínima 25 mm²**, enterrado a **profundidade ≥ 30 cm** | **(Celesc N‑321.0001, itens 5.4.11.2‑c e ‑i)** |
| **Conexões** | Conector de aterramento em **liga de cobre, tipo pressão/cunha** ou **à compressão**; à barra, **terminal olhal de cobre estanhado à compressão** | **(Celesc N‑321.0001, itens 5.4.11.2‑g e ‑h)** |
| **Caixa de inspeção** | **Obrigatória** — a primeira haste deve estar **acessível** para vistoria e medição periódica | **(Celesc N‑321.0001, itens 4.4, 5.4.11.1‑e)**; NBR‑5410 6.4.1.1.5 exige acessibilidade |
| **Condutor de aterramento (BEP → eletrodo)** | Cabo de **cobre isolado, ≥ 10 mm²** (aço‑cobre: ≥ 16 mm²), isolação 90 °C EPR/HEPR/XLPE, **cor verde ou verde‑amarela**, 0,6/1 kV, **contínuo e sem emendas**, sem qualquer dispositivo de interrupção, em **eletroduto exclusivo ø ≥ 3/4″** (PVC rígido se embutido; aço galvanizado a fogo se aparente) | **(Celesc N‑321.0001, item 5.4.11.2)**. Cruzar com **NBR‑5410 tab. 52** (enterrado) e **6.4.1.2.1 → 6.4.3.1** |
| **Condutor de equipotencialização principal** | ≥ **metade da maior seção de PE** da instalação, **mínimo 6 mm² Cu**, podendo ser limitado a **25 mm² Cu** | **(NBR‑5410, item 6.4.4.1.1)** |
| **Resistência máxima** | **NÃO LOCALIZADO** valor fixo na NBR‑5410, no Mussoi ou na Celesc. Critério normativo aplicável em TN‑S: **impedância do laço de falta** compatível com os tempos de seccionamento; em TT seria R_A·I_Δn ≤ U_L (item 5.1.2.2.4.3‑b). Requisito geral: o eletrodo deve "conduzir correntes de falta à terra sem risco de danos térmicos, termomecânicos e eletromecânicos, ou de choques elétricos" **(6.4.1.1.2‑b)**. *Se for necessário fixar um valor numérico, citar a **ABNT NBR 5419**, não consultada neste projeto.* | — |
| **Interligação com SPDA** | Se houver SPDA, o **mesmo eletrodo** deve ser usado: as opções de 6.4.1.1.1 "são também reconhecidas pela ABNT NBR 5419, elas **podem e devem ser usadas conjuntamente pelo SPDA**" | **(NBR‑5410, item 6.4.1.1.3)** |

**Condutores de proteção (PE) da instalação:**
- **Seção**: pela **Tabela 58** — S ≤ 16 mm² → PE = S; 16 < S ≤ 35 → PE = 16 mm²; S > 35 → PE = S/2 **(NBR‑5410, tab. 58)**. Coincide com a regra do Mussoi: "bitola ... igual à maior bitola dos condutores dos circuitos ... (até 16 mm²)" (p. 61).
- **Um PE individual por circuito** — recomendação expressa e reiterada do Mussoi (p. 61), mais conservadora que a NBR‑5410 6.4.3.1.5.
- **Cor verde ou verde‑amarela**, **nunca interrompido por dispositivo de manobra** (Mussoi p. 61; NBR‑5410 6.4.3.3.3).
- **PE incorporado à mesma linha elétrica dos condutores vivos** ou em proximidade imediata, sem elementos ferromagnéticos interpostos (NBR‑5410 6.4.3.5).
- O PE deve chegar a **todas as massas e a todos os pinos de terra das tomadas** (Mussoi p. 60–61).

**Equipotencialização suplementar no Banheiro 2** (obrigatória, NBR‑5410 9.1.3.1.2):
BEL local reunindo **todos os elementos condutivos dos volumes 0, 1, 2 e 3** e os **PE de todas as massas** nesses volumes — tubulações metálicas de água quente/fria, ralo metálico, estrutura do boxe, armadura do concreto —, com condutor de **≥ 2,5 mm² Cu** protegido mecanicamente (ou 4 mm² se desprotegido) **(NBR‑5410, itens 6.4.4.1.2 e 6.4.3.1.4)**, ligado ao PE geral. O chuveiro deve ser **aquecedor de água elétrico classe I ou II** **(item 9.1.4.4.2)** e seu circuito **protegido por DR ≤ 30 mA** **(item 5.1.3.2.2‑a)**.

---

## ÍNDICE DE FONTES CITADAS

**MUSSOI (2024)** — páginas efetivamente consultadas e citadas:
- **p. 50–51** — §14 Dispositivos de manobra e comando (chaves, interruptores, seccionadores, relés, contatores); definições de corrente/tensão nominal e tempos
- **p. 51** — §15.1 Fusíveis (gG, gM, aM; D/Diazed, NH, cartucho); Figura 15‑1; §15.2 princípio do disjuntor termomagnético; curva B
- **p. 52** — curvas C e D; faixa 5–125 A dos mini disjuntores; Figuras 15‑2 e 15‑3; §15.3 definição de corrente diferencial‑residual
- **p. 53** — funcionamento do DR (Figura 15‑4); IDR × DDR; correntes nominais e de atuação; norma NBR NM 61008
- **p. 54** — Figura 15‑5 (conexões mono/bi/trifásica); lista de obrigatoriedade do DR; ponto de instalação; compatibilidade TT/TN‑S/TN‑C
- **p. 55** — Figura 15‑6 (zonas 1 a 4); tipos AC/A/B; DR único AS em TT; Figura 15‑7; causas de disparo
- **p. 56** — regra dos 50 % de fuga; arranjo BS no geral + AS nos terminais (Figura 15‑8); **Figura 15‑9 (curvas DR tipos G e S)**
- **p. 57** — §16 Dimensionamento da proteção; integral de Joule; prescrições NBR‑5410; dispositivo ideal; I_disj < I_cond
- **p. 58** — **Tabela 23**; exemplos de uso; **§16.1 Coordenação e seletividade (regra dos 2,5×)**
- **p. 59** — **Tabela 24**; §16.2 Proteção contra sobretensões; classes de DPS (Figura 16‑1)
- **p. 60** — ligação dos DPS; **Figura 16‑2 (DPS em esquemas TN)**; Figura 16‑3; §17 Aterramento (definições)
- **p. 61** — PE em toda instalação; item 6.4.3.1.5; regras práticas do PE; introdução à Tabela 25; TN‑C
- **p. 62** — **Tabela 25**; TN‑S; TN‑C‑S; TT; IT; eletrodos de aterramento
- **p. 63** — eletrodo preferencial (fundações); Figuras 17‑3 e 17‑4; vocabulário (PE, PEN, BEP, condutor de aterramento, ligação equipotencial, resistência de aterramento)
- **p. 65, 67–68** — roteiro de projeto (itens 17, 20, 21, 23, 24)
- **p. 69–70** — §19 Equipamentos a motor; **corrente de partida 4–9× / 4–7× I_n**; 1 cv = 736 W; fórmulas de I_n
- **p. 75–77** — regras dos circuitos terminais de motores; circuitos de distribuição; seções mínimas; circuitos individuais; quadros (IP, reservas)
- **p. 78** — Figura 20‑6 (quadro industrial com fusíveis Diazed)
- **p. 92–94** — dimensionamento de circuitos de motores (F_s, I_cond); etapas do projeto industrial
- **p. 95** — **Figura 20‑8** e legenda: contator tripolar, relé térmico com faixa de ajuste, fusíveis NH, disjuntores 20 kA

**ABNT NBR 5410:2004** — itens e tabelas citados:
5.1.2.2.4.3 (TT) · 5.1.2.2.4.4 (IT) · 5.1.3.1.3 · **5.1.3.2.1.1** · 5.1.3.2.1.2 · **5.1.3.2.2 (íntegra)** · 5.3.3.2 · **5.3.3.3** · **5.3.4.1 (íntegra)** · 5.3.4.2 · 5.3.4.3 · **5.3.5.5.1** · 5.4.1.1 · **5.4.2.1.1** · 5.4.2.1.2 · 5.4.3.6 · 6.3.2.2 · 6.3.3.1.2 · 6.3.3.2 (nota) · 6.3.3.2.1 a 6.3.3.2.9 · 6.3.3.3 · 6.3.4.1.1 · 6.3.4.1.3 · 6.3.4.2 · 6.3.4.3.1 · **6.3.5.2.1** · 6.3.5.2.2 · **6.3.5.2.3** · **6.3.5.2.4 (a–f)** · **6.3.5.2.5** · **6.3.5.2.6** · 6.3.5.2.7 · 6.3.5.2.8 · **6.3.5.2.9** · **6.3.6.1** · 6.3.6.2.2 · **6.3.6.3.2** · 6.3.7.5.2 · 6.3.7.5.3 · **6.4.1.1.1 a 6.4.1.1.9** · 6.4.1.2.1 · 6.4.1.2.3 · **6.4.2.1.1 a 6.4.2.1.5** · 6.4.2.2 · 6.4.3.1.2 a 6.4.3.1.5 · 6.4.3.2.3 · 6.4.3.3.3 · **6.4.3.4.1** · **6.4.3.4.3** · 6.4.3.5 · **6.4.4.1.1** · **6.4.4.1.2** · 6.4.4.2 · **9.1.2.1** · **9.1.3.1.1** · **9.1.3.1.2** · 9.1.4.1 · 9.1.4.2 · 9.1.4.3 · 9.1.4.4.2
Tabelas: **tab. 49** (U_c do DPS) · **tab. 51** (materiais de eletrodo) · **tab. 52** (condutores de aterramento enterrados) · tab. 53 (fator k) · **tab. 58** (seção do PE)

**Celesc N‑321.0001** (rev. Res. DCL nº 143/2025): itens **4.4**, **4.14**, **5.4.10** (DPS), **5.4.11.1** (haste), **5.4.11.2** (condutor de aterramento), Tabelas 1 e 2 (dimensionamento do ramal — **a consultar**), Especificações 7, 8, 9 e 10.

---

## PENDÊNCIAS PARA OS DEMAIS AGENTES

1. **A1 (cargas)** — confirmar I_B de cada quadro (QDT‑Escritório, QDT‑Produção, CCM) e o fp médio da instalação, para travar as correntes nominais dos disjuntores gerais propostos em (d).
2. **A2 (condutores)** — confirmar I_z de cada circuito (com fatores de temperatura e agrupamento aplicados) para validar **I_B ≤ I_n ≤ I_z** em todos os circuitos e a condição **I₂ ≤ 1,45·I_z**.
3. **Concessionária** — obter (i) a **Icc presumida** no ponto de entrega, para o poder de interrupção dos disjuntores; (ii) o **disjuntor do ramal de entrada** pelas Tabelas 1/2 da N‑321.0001; (iii) confirmar se a alimentação é **aérea** (define a obrigatoriedade do DPS por 5.4.2.1.1‑a).
4. **Definir se haverá SPDA** — muda a classe do DPS do QM (II → I) e a seção do condutor DPS–PE (6 → 16 mm²).
5. **Medir a resistividade do solo** — define a quantidade de hastes complementares do eletrodo.
6. **Estimar a corrente de fuga total do QDT‑Escritório** — se > 15 mA, migrar para o arranjo de dois níveis (300 mA tipo S no geral + 30 mA nos terminais).
