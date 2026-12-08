# A4 — INSTALAÇÕES INDUSTRIAIS, MOTORES E DEMANDA

**Fonte única:** MUSSOI, Fernando L. R. *Projetos de Instalações Elétricas Prediais*, 5ª ed. (em elaboração), IFSC — Campus Florianópolis / DAELN, 2024.
Todas as citações usam a numeração de página impressa (= página do PDF).

> **Aviso de honestidade metodológica:** este documento transcreve **apenas** o que está na apostila.
> Onde o programa da tarefa pedia algo que **não existe** na apostila do Mussoi (tabela WEG de motores,
> letra-código / categorias de conjugado, métodos de partida estrela-triângulo e soft-starter, seção
> dedicada a CCM), isso está marcado como **[NÃO CONSTA NA APOSTILA]**, com indicação do que a
> apostila oferece no lugar. Nada foi inventado.

---

## 1. MOTORES DE INDUÇÃO TRIFÁSICOS — FÓRMULA DA CORRENTE NOMINAL

### 1.1 Fator de conversão CV → W

> "Se a potência mecânica de saída for expressa em cavalos-valor (𝐶𝑉) deve-se fazer a conversão
> utilizando-se o fator: **1 cv = 736 W**." (Mussoi 2024, p. 69)

**Confirmado: o Mussoi usa 736 W/cv, NÃO 735,5 W/cv.** O valor 736 é repetido em todas as fórmulas
subsequentes (p. 69, p. 70, p. 87, p. 89). **Usar 736 W em todo o projeto.**

### 1.2 Encadeamento completo das fórmulas (Mussoi 2024, p. 69–70)

**(a) Rendimento** — relação entre potência mecânica de saída (P_s) e potência elétrica de entrada (P_e), ambas em watts:

```
η% = (P_s / P_e) · 100
```
(p. 69)

**(b) Potência elétrica absorvida da rede**, a partir da potência mecânica em cv:

```
P_e = (736 · cv) / (η% / 100)        [W]
```
(p. 69)

**(c) Potência elétrica nominal P_n** — "é a potência elétrica de entrada P_e calculada em função da
potência mecânica nominal (para a qual o motor foi fabricado)". Ou seja, **P_n ≡ P_e**. (p. 70)

**(d) Fator de potência nominal:**
```
FP = cos φ = P_n / S_n
```
(p. 70)

**(e) Potência aparente e ativa por fase:**
```
S_n = V_n · I_n           [VA]
P_n = V_n · I_n · cos φ   [W]
```
(p. 70)

**(f) Corrente nominal por fase (monofásico):**
```
I_n = S_n / V_n = P_n / (V_n · cos φ)
```
(p. 70)

**(g) ⭐ CORRENTE NOMINAL POR FASE — MOTOR TRIFÁSICO (fórmula exata do Mussoi):**

```
I_n = S_n / (3 · V_n) = P_n / (3 · V_n · cos φ)
```
(Mussoi 2024, p. 70)

**ATENÇÃO — ponto crítico de método:** o Mussoi usa **3 · V_fase**, e **não** √3 · V_linha.
Ele converte a tensão de linha em tensão de fase primeiro:

> "como a tensão de linha (V_l) é 380 V, então a tensão de fase (V_f) é obtida por: V_f = V_l/√3 = 220 V" (p. 70)

Numericamente: 3 · 220 = **660** contra √3 · 380 = **658,18** — diferença de 0,28 %.
**Adotar 3 · 220 = 660 para manter coerência com o gabarito da apostila.**

### 1.3 Fórmula consolidada (a que usaremos)

Juntando (b) e (g), para um motor trifásico com potência mecânica em cv:

```
              736 · cv                                736 · cv
P_e = ─────────────────────        I_n = ──────────────────────────────
              η                              3 · V_f · η · cos φ

              736 · cv
S   = ─────────────────────
            η · cos φ
```

### 1.4 Exemplo resolvido do Mussoi (p. 70) — verificação da fórmula

> Motor de indução trifásico tipo gaiola, 10 cv, V_L = 380 V, η = 90 %, fp = 0,85.

| Passo | Conta | Resultado |
|---|---|---|
| Tensão de fase | V_f = 380/√3 | 220 V |
| Potência mecânica | P_s = 736 × 10 | 7360 W |
| Potência elétrica de entrada | P_e = (736 × 10)/(90/100) | **8177,78 W** |
| Corrente nominal por fase | I_n = 8177,78/(3 × 220 × 0,85) | **14,58 A** |

> "Assim, esse motor em operação nominal exige uma corrente de 14,58 A por fase. Esse valor de corrente
> deverá ser utilizado para o dimensionamento dos condutores de cada fase que alimentarão o motor.
> Certamente, a bitola de cada condutor deverá suportar uma corrente maior que esse valor." (p. 70)

### 1.5 Tabela de motores (WEG)

**[NÃO CONSTA NA APOSTILA]** — não há tabela de corrente nominal por potência/tensão de motores WEG
(nem de qualquer fabricante) na apostila do Mussoi. As duas únicas menções à WEG são catálogos de
disjuntores DR (p. 55). **A corrente nominal deve ser CALCULADA pela fórmula de p. 70.**

O que a apostila oferece no lugar é a **Tabela 6 (p. 26)**, com fatores de potência típicos:

**Tabela 6 — Valores típicos do fator de potência (extrato: motores e aquecimento) — (Mussoi 2024, p. 26)**

| Equipamento | Fator de Potência (cos φ) |
|---|---|
| **Motores de Indução Trifásicos** | |
| Até 600 W | 0,50 |
| De 1 a 4 CV | **0,75** |
| De 5 a 50 CV | 0,85 |
| Acima de 50 CV | 0,90 |
| **Aquecimento** | |
| Resistivo | **1,00** |
| **Iluminação** | |
| Lâmpadas Incandescentes | 1,0 |
| Lâmpadas LED e fluorescentes compactas | 0,5 ~ 0,7 |
| Fluorescente (baixo fator de potência) | 0,5 |
| Fluorescente (alto fator de potência) | 0,85 |

*Fonte: adaptado de Prysmian, 2010.*
*Obs.: o título da Tabela 6 anuncia "fator de potência e rendimento", mas a coluna de rendimento não
aparece na extração — [CONFERIR p. 26 se há coluna de rendimento].*

**Nota de projeto:** a Tabela 6 sugere fp = 0,75 para motores de 1 a 4 CV. Nosso enunciado fornece
fp = 0,90 (1 CV) e fp = 0,85 (2 CV), valores **dados pelo cliente/fabricante**, que têm precedência
sobre a tabela genérica (p. 84: "Considerar a carga de qualquer equipamento de utilização na potência
nominal **declarada pelo fabricante**").

---

## 2. CORRENTE DE PARTIDA DE MOTORES (§19.1, p. 69)

### 2.1 Relação I_p / I_n — texto integral do Mussoi

> "As cargas compostas por motores elétricos apresentam características particulares, pois a corrente
> absorvida durante a partida é bem superior à corrente nominal e de operação normal em carga.
> Durante a partida, como o rotor do motor está parado, a corrente inicial é elevada. Com o aumento da
> velocidade do rotor, a corrente diminui até atingir o valor de operação normal em regime permanente.
> A corrente de partida pode ser de **4 a 9 vezes** a corrente nominal nos motores trifásicos **de dois
> polos**, ou de **4 a 7 vezes** nos motores trifásicos **com mais de dois polos**. Nos motores de
> corrente contínua, a corrente depende do circuito de partida do rotor, sendo em média **2,5 vezes**
> a corrente nominal." (Mussoi 2024, p. 69)

**Resumo:**

| Tipo de motor | I_p / I_n |
|---|---|
| Trifásico, 2 polos (≈3600 rpm) | **4 a 9 ×** |
| Trifásico, mais de 2 polos (4, 6, 8 polos) | **4 a 7 ×** |
| Corrente contínua | ≈ 2,5 × (média) |

### 2.2 Classificação NBR 5410 das cargas a motor (p. 69 e p. 76)

> "Segundo a NBR-5410, os equipamentos a motor são classificados em cargas industriais e similares e
> cargas residenciais e comerciais." (p. 69)

- **Cargas de natureza industrial ou similar** (p. 76):
  - Motores de indução de gaiola trifásicos, de potência superior a 150 kW (200 cv), com características
    normalizadas conforme **NBR 7094**;
  - Cargas acionadas em **regime S1** com características de partida conforme a NBR 7094.
- **Cargas residenciais e comerciais** (p. 76):
  - Motores de potência inicial **não superior a 1,5 kW (2 cv)** constituindo parte integrante de
    aparelhos eletrodomésticos e eletro profissionais.

*Nota: a p. 69 escreve "com potências nominais **até** 150 kW ou 200 cv" e a p. 76 escreve "de potência
**superior** a 150 kW (200 cv)". [CONFERIR p. 69 vs p. 76 — há contradição textual na apostila.] Para
este projeto isso é irrelevante: os motores deste projeto são de 1 e 2 CV.*

**Consequência direta para este projeto:** motores de **1 CV e 2 CV** caem, pela NBR 5410 conforme
citada pelo Mussoi, na faixa de **"cargas residenciais e comerciais" (≤ 1,5 kW / 2 cv)** — ou seja, são
motores pequenos, de partida direta trivial, e não exigem o tratamento de "carga industrial" com
características especiais de partida da NBR 7094.

### 2.3 Categorias de conjugado e letra-código

**[NÃO CONSTA NA APOSTILA]** — a apostila do Mussoi **não** apresenta as categorias de conjugado
(N, H, D) nem a tabela de letra-código de rotor bloqueado (A–V) da NBR 7094. Ela apenas remete à
NBR 7094 (p. 69, p. 76). **Não usar letra-código no memorial**, sob pena de sair da metodologia do
professor. Usar a faixa 4–7× de p. 69.

### 2.4 Efeito no dimensionamento do DISJUNTOR — curvas B / C / D (§15.2, p. 51–52)

O Mussoi trata o efeito da corrente de partida no disjuntor através da **faixa de atuação instantânea**
do disjuntor termomagnético:

> "O disjuntor termomagnético é um dispositivo de manobra e proteção capaz de estabelecer, conduzir e
> interromper correntes em condições normais e em situação de sobrecarga ou curto-circuito. A proteção
> contra sobrecarga é baseada em um **disparador térmico (bimetal)**, enquanto a proteção contra
> curto-circuito é baseada em um **disparador eletromagnético (bobina)**." (p. 51)

**Faixas de atuação instantânea (Mussoi 2024, p. 51–52) — TRANSCRIÇÃO INTEGRAL:**

| Faixa | Atuação instantânea | Aplicação (literal do Mussoi) |
|---|---|---|
| **B** | 3·I_n ~ 5·I_n | "Usados para cargas resistivas com pequena corrente de partida, como lâmpadas incandescentes, **fornos e aquecedores elétricos**." |
| **C** | 5·I_n ~ 10·I_n | "Usados para cargas de média corrente de partida, como **cargas com motores elétricos** e lâmpadas fluorescentes." |
| **D** | 10·I_n ~ 20·I_n | "Usados para cargas com corrente de partida elevada, como **motores mais potentes** e transformadores." |

> "Os disjuntores de pequeno porte (mini disjuntores), disponíveis para correntes nominais entre 5 e
> 125 A, são os mais utilizados nos circuitos de distribuição e circuitos terminais das instalações
> elétricas prediais." (p. 51–52)

**Regra de projeto derivada:** com I_p/I_n de 4 a 7× nos os motores deste projeto (mais de 2 polos), a **curva C
(5–10×)** cobre a partida sem disparo indevido. Para o **aquecedor resistivo** (sem corrente de
partida), a **curva B** é a indicada pelo texto de p. 51.

### 2.5 Efeito no dimensionamento do CONDUTOR (§20.15, p. 93)

> "**O dimensionamento dos condutores deve permitir uma queda de tensão na partida dos motores igual
> ou inferior a 10 % da sua tensão nominal.**" (Mussoi 2024, p. 93)
>
> "No caso de **partida prolongada, com tempo de aceleração superior a 5 s**, deve-se levar em
> consideração o aquecimento do condutor durante a partida." (p. 93)
>
> "Os condutores que alimentam motores que operam em **regime de funcionamento intermitente e que
> requeiram partidas frequentes**, tais como elevadores, devem ter seção transversal adequada ao
> aquecimento provocado pela elevada corrente de partida." (p. 93)

### 2.6 Métodos de partida (direta, estrela-triângulo, soft-starter)

**[NÃO CONSTA NA APOSTILA]** — o Mussoi **não** descreve os métodos de partida direta,
estrela-triângulo, chave compensadora, soft-starter ou inversor de frequência. Uma busca em todo o
texto da apostila não encontra nenhuma dessas expressões.

**O que a apostila prescreve no lugar** é um **critério funcional**, não um método nomeado
(§20.3.1, p. 75):

> "Os circuitos terminais de motores devem obedecer a algumas regras básicas: […]
> • Conter um **dispositivo de partida com corrente limitada, capaz de reduzir a queda de tensão na
> partida do motor a um valor igual ou inferior a 10 %**, ou em conformidade com as exigências da carga." (p. 75)

E a etapa de projeto correspondente (§20.17, p. 94):

> "**Análise das condições de partida dos motores:** análise das condições da rede durante a partida
> dos motores para determinação dos dispositivos de acionamento e os elementos de proteção, entre outros." (p. 94)

**Critério de escolha, portanto, segundo o Mussoi:** o método de partida é escolhido **pela queda de
tensão na partida**. Se a partida direta mantiver ΔV ≤ 10 % na rede, ela é aceitável; se não, é preciso
um dispositivo de partida com corrente limitada.

### 2.7 Para motores de 1 CV e 2 CV — o que o Mussoi recomenda

O Mussoi **não faz recomendação nominal explícita** de método de partida para 1 e 2 CV. O que se
extrai literalmente da apostila para esse porte de motor:

1. **São classificados como carga residencial/comercial** pela NBR 5410 (≤ 1,5 kW / 2 cv) — p. 69, p. 76.
2. O dispositivo de manobra pode ser simplesmente uma **tomada de corrente**: "Podem ser utilizados
   seccionadores, interruptores, disjuntores, contactores, fusíveis com terminais apropriados para
   retirada sob tensão ou **tomada de corrente (pequenos motores)**" (p. 75).
3. O critério que governa é ΔV ≤ 10 % na partida (p. 75 e p. 93).

**Conclusão para este projeto (justificada, não inventada):** motores de 1 CV (I_p ≈ 9,1 A) e 2 CV
(I_p ≈ 20,0 A) — ver Seção 10 — produzem quedas de tensão desprezíveis num ramal curto de galpão de
180 m². Logo, **partida direta**, com **contator + relé térmico** por motor (que é exatamente a
composição das gavetas de CCM que o Mussoi desenha na Figura 20-8, itens 22-23-24, p. 95). Nenhum
dispositivo de partida suave se justifica nesse porte, e a apostila não o exige.

---

## 3. CIRCUITOS DE ALIMENTAÇÃO DE MOTORES (§20.3.1 e §20.15)

### 3.1 Definição de circuito terminal de motor (§20.3.1, p. 75)

> "Um circuito terminal de motores consiste em dois ou três condutores (motores monofásicos ou bifásicos
> e trifásicos) conduzindo corrente em uma dada tensão, desde um dispositivo de proteção até o ponto de
> utilização, **além do condutor de proteção (terra)**." (p. 75)

### 3.2 ⭐ REGRAS BÁSICAS DOS CIRCUITOS TERMINAIS DE MOTORES — TRANSCRIÇÃO INTEGRAL (p. 75–76)

> "Os circuitos terminais de motores devem obedecer a algumas regras básicas:
>
> • **Conter um dispositivo de manobra na sua origem para fins de manutenção.** O seccionamento deve
>   desligar tanto o motor como o seu dispositivo de comando. Podem ser utilizados seccionadores,
>   interruptores, disjuntores, contactores, fusíveis com terminais apropriados para retirada sob tensão
>   ou tomada de corrente (pequenos motores);
>
> • **Conter um dispositivo de proteção contra curto-circuito e sobrecarga na sua origem;**
>
> • **Conter um dispositivo de comando capaz de impedir uma partida automática do motor devido à queda
>   ou falta de tensão**, se a partida for capaz de provocar perigo. Neste caso, recomenda-se a utilização
>   de contactores;
>
> • **Conter um dispositivo de partida com corrente limitada, capaz de reduzir a queda de tensão na
>   partida do motor a um valor igual ou inferior a 10 %**, ou em conformidade com as exigências da carga;
>
> • **De preferência, cada motor deve ser alimentado por um circuito terminal individual.**
>
> • **Quando um circuito terminal alimentar mais de um motor ou outras cargas, os motores devem receber
>   proteção de sobrecarga individual. Neste caso, a proteção contra curtos-circuitos deve ser feita por
>   um dispositivo único localizado no início do circuito terminal** capaz de proteger os condutores de
>   alimentação do motor de menor corrente nominal e que não atue indevidamente sob qualquer condição de
>   carga normal do circuito;
>
> • Quanto maior a potência de um motor alimentado por um circuito terminal individual, é recomendável
>   que **cargas de outra natureza sejam alimentadas por outros circuitos**." (Mussoi 2024, p. 75–76)

**Este é o fundamento normativo da separação proteção de curto-circuito × proteção de sobrecarga.**

### 3.3 Separação: proteção de curto-circuito × proteção de sobrecarga (relé térmico)

A apostila estabelece a separação em três lugares:

**(a) Fusíveis (§15.1, p. 51):**
> "As normas classificam os fusíveis tem três tipos principais: **gG**, para proteção de circuitos contra
> as correntes de sobrecarga e de curto-circuito; **gM e aM**, que proporcionam **apenas proteção contra
> correntes de curto-circuito**, sendo indicados tipicamente para **circuitos de motores onde a proteção
> contra sobrecargas será feita pelo relé térmico associado ao contator**, ou como proteção de retaguarda." (p. 51)

**(b) Regra de circuito terminal com vários motores (p. 76):** sobrecarga individual por motor;
curto-circuito por dispositivo único na origem — ver 3.2 acima.

**(c) Arranjo real desenhado pelo Mussoi (Figura 20-8, legenda, p. 95):** na saída do CCM ele especifica
literalmente três dispositivos em série:
> "(22) **chave seccionadora tripolar, abertura em carga, 500 V/100 A**; (23) **contator tripolar,
> 500 V/80 A**; (24) **relé térmico, com faixa de ajuste de 70 a 100 A, regulado no ponto 80 A**" (p. 95)

→ **Manobra (seccionadora) + comando (contator) + sobrecarga (relé térmico)** por motor; o
curto-circuito fica com o disjuntor/fusível a montante.

### 3.4 ⭐ DIMENSIONAMENTO DO CONDUTOR — §20.15 (p. 92)

**Corrente demandada do circuito:**
```
I_dem = D_nmot / (V_fase · N_F)
```
(p. 92)

**Fator de serviço (F_s):**
> "O **fator de serviço (F_s)** de um motor é um número **entre 1,0 e 1,25** que indica o percentual de
> sobrecarga que pode ser acionada continuamente, sob tensão e frequência nominais e com um determinado
> limite de elevação de temperatura do enrolamento. O fator de serviço indica uma reserva de potência que
> dá ao motor uma capacidade de suportar melhor o funcionamento em condições desfavoráveis, sendo utilizado
> como um fator de segurança para o dimensionamento dos motores. **Quando não especificado, considera-se
> o fator de serviço do motor unitário, ou seja, F_s = 1,0**." (Mussoi 2024, p. 92)

**Capacidade mínima de corrente do condutor — UM motor:**
```
I_cond ≥ I_dem · F_s
```
(p. 92)

**Capacidade mínima de corrente do condutor — GRUPO de motores:**
```
I_cond ≥ Σ (I_dem,i · F_s,i)      (i = 1 … n)
```
(p. 92)

> "Quando os motores possuírem **fatores de potência muito diferentes**, o valor de I_cond deverá ser
> calculado levando-se em consideração a **soma vetorial** dos componentes de ativo e reativo desses
> motores." (p. 93)

**⚠ CORREÇÃO IMPORTANTE AO ENUNCIADO DA TAREFA:** o Mussoi **não** enuncia uma regra genérica de
"condutor do circuito terminal de motor dimensionado para no mínimo **1,25 × I_n**". O que ele enuncia é
`I_cond ≥ I_dem · F_s`, com **F_s = 1,0 quando não especificado** (p. 92) — sendo 1,25 o **teto** do
fator de serviço, não um multiplicador obrigatório.

O coeficiente **1,25 aparece na apostila em outros dois contextos**, e é de lá que devemos citá-lo:
- **Ramal de entrada (§7.8, p. 29):** `I_dim = 1,25 · I_D`, com `I_cond > I_dim` e `I_disj < I_cond`.
- **Transformador (§20.14.6, p. 91):** `S_trafo = 1,25 · S_QG` ("excedente de carga como fator de segurança").

**Decisão de projeto:** aplicaremos a margem de **1,25** aos circuitos terminais de motor por analogia
explícita com §7.8 (p. 29) — é conservador, coerente com o teto de F_s de p. 92 e com a prática da
NBR 5410 — mas **declarando no memorial que a origem da regra é a margem de segurança de 25 % de
p. 29 / p. 91**, e não uma prescrição de §20.15.

### 3.5 Considerações adicionais para condutores de motores (§20.15, p. 93) — integral

> "• Quando um motor apresentar **mais de uma potência e/ou velocidade**, a seção do condutor deve ser
>   dimensionada de forma a satisfazer a **maior** corrente resultante.
> • O dimensionamento dos condutores deve permitir uma **queda de tensão na partida dos motores igual ou
>   inferior a 10 %** da sua tensão nominal.
> • No caso de **partida prolongada, com tempo de aceleração superior a 5 s**, deve-se levar em consideração
>   o aquecimento do condutor durante a partida.
> • Os condutores que alimentam motores que operam em **regime de funcionamento intermitente e que requeiram
>   partidas frequentes**, tais como elevadores, devem ter seção transversal adequada ao aquecimento provocado
>   pela elevada corrente de partida;
> • Para ligação de **capacitores ou banco de capacitores**, a capacidade mínima de corrente do condutor deve
>   ser igual a **135 %** do valor da corrente nominal do capacitor ou banco de capacitores." (p. 93)

### 3.6 Seções mínimas e regras práticas (§20.4.1, p. 77) — integral

> "• A menor seção transversal admissível de um condutor para **circuitos terminais de motor e de tomadas
>   é de 2,5 mm²**;
> • A menor seção transversal admissível de um condutor para **circuitos terminais de iluminação é de 1,5 mm²**;
> • **Não devem ser utilizados condutores com seção superior a 2,5 mm² em circuitos terminais de iluminação
>   e tomadas de uso geral**, com exceção dos circuitos de **iluminação de galpões industriais**;
> • Devem-se prever, quando conveniente, uma **capacidade reserva** nos circuitos de distribuição visando ao
>   aumento futuro de novas cargas na instalação;
> • Devem-se dimensionar **circuitos de distribuição distintos para iluminação e potência**;
> • Deve-se dimensionar um circuito de distribuição distinto para **cada carga com capacidade igual ou superior
>   a 10 A**. Também deve-se admitir um circuito individual para cada uma das seguintes cargas: chuveiro
>   elétrico, aparelho de ar-condicionado, torneira elétrica, máquina de lavar roupa e máquina de lavar louça;
> • As cargas devem ser **distribuídas o mais uniformemente possível entre as fases**;
> • A iluminação, de preferência, deve ser **dividida em vários circuitos terminais**;
> • O comprimento dos circuitos parciais para iluminação deve ser **limitado a 30 m**. Podem ser admitidos
>   comprimentos superiores, desde que a queda de tensão seja compatível com os valores estabelecidos pela
>   NBR 5410." (Mussoi 2024, p. 77)

### 3.7 Circuitos de distribuição (§20.4, p. 76)

> "Compreendem-se por **circuitos de distribuição (ou alimentadores)**, os condutores que derivam do
> **Quadro Geral (QG)** e alimentam um ou mais **centros de comando de motores ou quadros terminais
> (CCM e QT)**. Os circuitos de distribuição devem ser **protegidos no ponto de origem por disjuntores ou
> fusíveis de capacidade adequada à carga e às correntes de curto-circuito**. Os circuitos de distribuição
> devem dispor, no ponto de origem, de um **dispositivo de seccionamento, dimensionado para suprir a maior
> demanda do centro de distribuição** e proporcionar condições satisfatórias de manobra." (p. 76)

---

## 4. FATORES DE PROJETO (§20.8 a §20.13)

> "Na elaboração de projetos elétricos é necessária a aplicação de alguns fatores visando à economicidade
> do empreendimento. Se tais fatores forem omitidos, a potência de certos equipamentos pode alcançar,
> desnecessariamente, valores muito elevados (**superdimensionamento**)." (Mussoi 2024, p. 80, §20.8)

### 4.1 FATOR DE DEMANDA (§20.9, p. 80–81)

> "É a relação entre a **demanda máxima** do sistema e a **carga total conectada** a ele, durante um
> intervalo de tempo considerado. A carga conectada (ou potência instalada) é a soma das potências
> nominais contínuas dos aparelhos consumidores de energia elétrica." (p. 80)

```
FD = D_max / P_inst          (adimensional)
```
(p. 80)

> "O fator de demanda é, usualmente, **menor que a unidade (1)**. Seu valor somente é unitário se toda a
> carga conectada for ligada simultaneamente por um período suficientemente grande, tanto quanto o intervalo
> de demanda." (p. 81)

#### ⭐ Tabela 29 — Fatores de Demanda para grupos de motores em operação independente (Mussoi 2024, p. 81)

| Número de motores em operação independente | Fator de Demanda |
|---|---|
| **1 a 10** | **0,7 ~ 0,8** |
| 11 a 20 | 0,6 ~ 0,7 |
| 21 a 50 | 0,55 ~ 0,6 |
| 51 a 100 | 0,5 ~ 0,6 |
| Acima de 100 | 0,45 ~ 0,55 |

*Fonte: Mamede, 2017 (apud Mussoi 2024, p. 81).*

#### Fator de demanda para ILUMINAÇÃO e TOMADAS em instalações industriais e comerciais

O Mussoi enuncia a mesma observação **três vezes** — p. 27 (após a Tabela 7), p. 86 (§20.14.2) e
p. 86 (§20.14.3) — em texto praticamente idêntico:

> "**Observação:** Para instalações **industriais**, o fator de demanda para iluminação e TUG pode ser
> considerado **unitário (FD = 1)**. Nas instalações **comerciais e escritórios**, o fator de demanda para
> iluminação e TUG pode ser considerado **FD = 1 para os primeiros 20 kW e FD = 0,7 para o excedente** de
> potência. Em casos específicos, o fator de demanda deve ser analisado cuidadosamente."
> (Mussoi 2024, p. 27; repetido em p. 86 §20.14.2 e §20.14.3)

**Quadro-resumo dos fatores de demanda de iluminação e TUG:**

| Tipo de instalação | FD de Iluminação | FD de TUG |
|---|---|---|
| **Industrial (área de produção)** | **1,0** | **1,0** |
| **Comercial / escritórios** | 1,0 até 20 kW; **0,7** no excedente | 1,0 até 20 kW; **0,7** no excedente |
| Residencial | Tabela 7 (p. 27) | Tabela 7 (p. 27) |

**Para TUE**, em instalações comerciais e industriais:
> "**Observação:** os fatores de demanda da **Tabela 8** também podem ser aplicados para as TUE nas
> instalações comerciais e industriais. Entretanto, **não se deve confundir as TUE disponíveis para uso
> eventual na área industrial com os circuitos exclusivos das máquinas utilizadas nos processos produtivos,
> os quais requerem uma análise cautelosa dos fatores de demanda**." (Mussoi 2024, p. 27 e p. 87)

**⚠ Esta última observação é decisiva para este projeto:** as **máquinas 1, 2 e 3 não são TUE** — são
circuitos exclusivos de processo produtivo, e portanto **não recebem o FD da Tabela 8**; recebem o
tratamento de motor de §20.14.4 (fator de utilização + fator de simultaneidade).

#### Tabela 7 — Fator de Demanda para Pontos de Luz e TUG residenciais (Mussoi 2024, p. 27)
*(transcrita para referência; não se aplica à área industrial)*

| Faixa de Potência de Iluminação e TUG (W) | FD₁ (residencial) |
|---|---|
| até 1000 | 0,86 |
| 1000–2000 | 0,75 |
| 2000–3000 | 0,66 |
| 3000–4000 | 0,59 |
| 4000–5000 | 0,52 |
| 5000–6000 | 0,45 |
| 6000–7000 | 0,40 |
| 7000–8000 | 0,35 |
| 8000–9000 | 0,31 |
| 9000–10000 | 0,27 |
| acima de 10000 | 0,24 |

*Fonte: NBR-5410-2004.*

#### Tabela 8 — Fator de Demanda das tomadas de uso específico (TUE) (Mussoi 2024, p. 27)

| Qtd. TUE | FD₂ | Qtd. TUE | FD₂ |
|---|---|---|---|
| 1 | 1,00 | 14 | 0,45 |
| 2 | 1,00 | 15 | 0,44 |
| 3 | 0,84 | 16 | 0,43 |
| 4 | 0,76 | 17 | 0,42 |
| 5 | 0,70 | 18 | 0,41 |
| 6 | 0,65 | 19 | 0,40 |
| 7 | 0,60 | 20 | 0,40 |
| 8 | 0,57 | 21 | 0,39 |
| 9 | 0,54 | 22 | 0,39 |
| 10 | 0,52 | 23 | 0,39 |
| 11 | 0,49 | 24 | 0,38 |
| 12 | 0,48 | 25 | 0,38 |
| 13 | 0,46 | ● | ● |

*Fonte: Prysmian, 2006.*

### 4.2 FATOR DE CARGA (§20.10, p. 81–82)

> "O fator de carga (FC) é a razão entre a **demanda média (D_med)**, durante um determinado intervalo de
> tempo, e a **demanda máxima (D_max)** registrada no mesmo período. A demanda média (D_med) do período é
> calculada pela **integração da curva de carga**." (p. 81)

```
FC = D_med / D_max
```
(p. 81)

**Fator de carga mensal** (a partir do consumo em kWh/mês e da demanda máxima em kW; 730 = horas/mês):
```
FC_mês = C_mês / (730 · D_max)
```
(p. 81)

**Propriedades enunciadas (p. 81):**
> "O fator de carga, normalmente, refere-se ao período de carga diária, semanal, mensal e anual. **Quanto
> maior é o intervalo de tempo ao qual se relaciona o fator de carga, menor é o seu valor**; isto é, o fator
> de carga anual é menor que o mensal, que, por sua vez, é menor que o semanal, e assim sucessivamente. O
> fator de carga é sempre **maior que zero e menor ou igual à unidade** e mede o grau no qual a demanda
> máxima foi mantida durante o intervalo de tempo considerado."

**Benefícios de um FC elevado (p. 81):**
> "• Otimização dos investimentos da instalação elétrica;
> • Aproveitamento racional da energia consumida pela instalação;
> • Redução do valor da demanda pico na fatura de energia elétrica."

**Duas estratégias de melhoria do fator de carga (p. 81–82):**
- **a) Conservar o consumo e reduzir a demanda** — "mantida a produção, deve-se atuar sobre a redução de
  demanda, que pode ser obtida […] através do deslocamento da operação de certas máquinas para outros
  intervalos de tempo de baixo consumo na curva de carga da instalação." (p. 81)
- **b) Conservar a demanda e aumentar o consumo** — para expansão da indústria sem investir na ampliação
  do sistema elétrico, aproveitando os intervalos de baixo consumo da curva de carga. (p. 82)

**Providências adicionais (p. 82):**
- **Controle automático da demanda:** "segregar certas cargas ou setores definidos da indústria e
  alimentá-los através de circuitos exclusivos comandados por disjuntores controlados por um dispositivo
  sensor de demanda, regulados para o desligamento dessas referidas cargas toda vez que a demanda atingir
  o valor máximo predeterminado." Cargas comumente selecionadas: **a) sistema de ar-condicionado;
  b) estufas; c) fornos de alta temperatura; d) câmaras frigoríficas** (por sua inércia térmica e por
  serem grandes blocos de potência unitária). (p. 82)
- **Reprogramação da operação das cargas:** "estabelecer horários de operação de certas máquinas de grande
  porte ou mesmo de certos setores de produção ou, ainda, redistribuir o funcionamento destas cargas em
  períodos de menor consumo." (p. 82)

### 4.3 CURVAS DE DEMANDA DA CARGA (§20.11, p. 82–83)

> "A obtenção da curva de demanda da carga de uma planta industrial somente é possível durante o seu
> funcionamento normal. Para tanto, geralmente são utilizados **registradores e analisadores de energia**,
> equipamentos eletrônicos capazes de medir, gravar e analisar diversos parâmetros elétricos.
>
> Entretanto, a partir de informações do **regime de operação** dos diferentes equipamentos e setores de
> produção, **pode-se estimar o comportamento da curva de demanda** da carga em relação ao tempo. A análise
> da curva de demanda permite um correto dimensionamento de diversos componentes da instalação elétrica.
> O controle do valor de pico da demanda permite reduzir o custo operacional da planta industrial." (p. 82)

**Exemplo resolvido (Mussoi 2024, p. 83)** — curva de carga da Figura 20-7, P_inst = 1500 kW,
consumo mensal = 232 800 kWh:

| Grandeza | Conta | Resultado |
|---|---|---|
| Fator de demanda | FD = D_max/P_inst = 650/1500 | **0,43** |
| Fator de carga diário | FC = D_med/D_max = 350/650 | **0,54** |
| Fator de carga mensal | FC_mês = 232800/(730 × 650) | **0,49** |

### 4.4 FATOR DE SIMULTANEIDADE (§20.12, p. 83–84)

> "É a relação entre a **demanda máxima do grupo de aparelhos** e a **soma das demandas individuais** dos
> aparelhos do mesmo grupo, num intervalo de tempo considerado. O fator de simultaneidade resulta da
> coincidência das demandas máximas de alguns aparelhos do grupo de carga, devido à natureza de sua
> operação. **O seu inverso é chamado de fator de diversidade.**
>
> A aplicação do fator de simultaneidade em instalações industriais deve ser precedida de um **estudo
> minucioso, a fim de evitar o subdimensionamento** dos circuitos e equipamentos. A taxa de variação do
> decréscimo do fator de simultaneidade, em geral, depende da **heterogeneidade da carga**. O fator de
> simultaneidade é **sempre inferior à unidade**, enquanto o fator de diversidade, considerado o inverso
> deste, é sempre superior a 1." (Mussoi 2024, p. 83)

#### ⭐ Tabela 30 — Fatores de Simultaneidade F_sim (Mussoi 2024, p. 84)

| Equipamentos | 2 | 4 | 5 | 8 | 10 | 15 | 20 | 50 |
|---|---|---|---|---|---|---|---|---|
| **Motores: 3/4 a 2,5 cv** | **0,85** | **0,80** | 0,75 | 0,70 | 0,60 | 0,55 | 0,50 | 0,40 |
| Motores: 3 a 15 cv | 0,85 | 0,80 | 0,75 | 0,75 | 0,70 | 0,65 | 0,55 | 0,45 |
| Motores: 20 a 40 cv | 0,80 | 0,80 | 0,80 | 0,75 | 0,65 | 0,60 | 0,60 | 0,50 |
| Motores: acima de 40 cv | 0,90 | 0,80 | 0,70 | 0,65 | 0,65 | 0,65 ¹ | 0,65 | 0,60 |
| Retificadores | 0,90 | 0,90 | 0,85 | 0,80 | 0,75 | 0,70 | 0,70 | 0,70 |
| Soldadores | 0,45 | 0,45 | 0,45 | 0,40 | 0,40 | 0,30 | 0,30 | 0,30 |
| **Fornos resistivos** | **1,00** | **1,00** | ● | ● | ● | ● | ● | ● |
| Fornos de indução | 1,00 | 1,00 | ● | ● | ● | ● | ● | ● |

*Fonte: Mamede, 2017 (apud Mussoi 2024, p. 84).*
¹ A extração de texto devolveu "06,5" nesta célula; trata-se evidentemente de **0,65** (coerente com os
vizinhos). **[CONFERIR p. 84]** visualmente antes da entrega final.
● = valor não fornecido pela tabela (adotar 1,0, conforme p. 89).

**Nota crítica de leitura da Tabela 30:** as colunas são o **número de equipamentos** do grupo, e os
valores tabelados são **descontínuos** (2, 4, 5, 8, 10, 15, 20, 50). Para números intermediários, o Mussoi
não indica interpolação — no exemplo de p. 89 ele usa **5 motores → 0,75** e **3 motores → 0,85** (isto é,
para 3 motores ele **arredondou para baixo, usando a coluna "2"**). **Seguiremos esse mesmo critério
(usar a coluna imediatamente inferior), pois é o que o gabarito da apostila faz.**

### 4.5 FATOR DE UTILIZAÇÃO (§20.13, p. 84)

> "É o fator pelo qual deve ser **multiplicada a potência nominal do aparelho** para se obter a **potência
> média absorvida** por ele, nas condições de utilização. […] Na falta de dados mais precisos, pode ser
> adotado um **fator de utilização igual a 0,75 para motores**, enquanto, para aparelhos de **iluminação,
> ar-condicionado e aquecimento, o fator de utilização deve ser unitário**." (Mussoi 2024, p. 84)

#### ⭐ Tabela 31 — Fatores de utilização (Mussoi 2024, p. 84)

| Equipamentos | Fator de utilização (F_ut) |
|---|---|
| Fornos a resistência | **1,00** |
| Secadores, caldeiras etc. | 1,00 |
| Fornos de indução | 1,00 |
| **Motores de 3/4 a 2,5 cv** | **0,70** |
| Motores de 3 a 15 cv | 0,83 |
| Motores de 20 a 40 cv | 0,85 |
| Motores acima de 40 cv | 0,87 |
| **Motores (geral)** | **0,75** |
| Soldadores | 1,00 |
| Retificadores | 1,00 |
| Iluminação | 1,00 |
| Ar-condicionado | 1,00 |
| **Aquecimento** | **1,00** |

*Fonte: Mamede, 2017 (apud Mussoi 2024, p. 84).*
*Obs. de transcrição: na extração de texto, a linha "Motores (geral) 0,75" aparece entre "Motores de 20 a
40 cv" e "Acima de 40 cv"; a ordem foi normalizada acima para a sequência lógica de potências. Os **valores
não foram alterados**. **[CONFERIR p. 84]** a ordem exata das linhas.*

**Todos os os motores deste projeto (1 CV e 2 CV) caem na faixa "3/4 a 2,5 cv" → F_ut = 0,70.**
**O aquecedor resistivo → F_ut = 1,00** ("Fornos a resistência" / "Aquecimento").

---

## 5. DETERMINAÇÃO DA DEMANDA (§20.14, p. 84–92)

### 5.1 Princípios gerais (§20.14, p. 84–85)

> "Cabe ao projetista a decisão sobre a previsão da demanda da instalação, a qual deve ser tomada em função
> das características da carga e do tipo de operação da indústria. […] a carga prevista em um determinado
> projeto deve resultar da **composição das cargas dos setores industriais e das instalações administrativas**.
> Quando o projetista não obtiver informações razoáveis sobre a operação simultânea ou não dos setores de
> carga, sugerem-se as seguintes precauções:
>
> • **Considerar a carga de qualquer equipamento de utilização na potência nominal (declarada pelo
>   fabricante)** ou calculada de acordo com a tensão e a corrente nominais, expressa em VA, ou multiplicar
>   o resultado anterior pelo fator de potência, quando se conhecer, sendo, neste caso, a potência expressa em W.
>
> • **Se a potência declarada pelo fabricante for a […] fornecida pelo equipamento de utilização, como
>   ocorre no caso dos motores, deve-se considerar o rendimento do aparelho para se obter a potência
>   absorvida, que é o valor que se deve utilizar para determinar o valor da carga individual demandada.**"
> (Mussoi 2024, p. 84–85)

### 5.2 ⭐ MÉTODO PASSO A PASSO (a espinha dorsal do capítulo)

**§20.14.1 — Cálculo da demanda dos quadros de distribuição (p. 85):**

> "Para o cálculo da demanda dos **quadros de distribuição terminais (QT)** e dos **quadros elétricos de
> motores ou centros de controle de motores (CCM)** determina-se, **inicialmente a demanda dos aparelhos
> individuais** e, em seguida, **totalizam-se as potências demandadas** dos aparelhos conectados a cada
> quadro de distribuição e **multiplica-se o resultado pelo respectivo fator de simultaneidade** entre os
> aparelhos considerados.
>
> Para os **quadros de distribuição parciais (QD)** são totalizadas as respectivas potências demandadas dos
> QT e CCM a eles conectados.
>
> Para o dimensionamento dos condutores e da proteção é necessário o cálculo da **corrente demandada total**
> em cada quadro. Para tanto é necessário calcular as correntes demandadas pelos aparelhos conectados a cada
> quadro de distribuição. **As correntes devem ser somadas e o resultado multiplicado pelo respectivo fator
> de simultaneidade** entre os aparelhos considerados." (Mussoi 2024, p. 85)

**ROTEIRO OPERACIONAL (§20.14.1 a §20.14.6):**

| Passo | O que fazer | Onde |
|---|---|---|
| **1** | Levantar a carga de cada equipamento na potência **nominal declarada pelo fabricante**; para motores, obter a **potência absorvida** aplicando o rendimento | p. 84–85 |
| **2** | Calcular a **demanda individual** de cada aparelho: motores por §20.14.4; iluminação por §20.14.2; TUG/TUE por §20.14.3; outras cargas por §20.14.5 | p. 85–88 |
| **3** | Aplicar o **fator de utilização** (Tabela 31, p. 84) a cada equipamento | p. 84, p. 87 |
| **4** | Totalizar por quadro (QT / CCM) e aplicar o **fator de simultaneidade** (Tabela 30, p. 84) entre os aparelhos de mesmo tipo | p. 85, p. 89 |
| **5** | Compor a **potência aparente do quadro por soma vetorial** de P e Q quando os fatores de potência forem diferentes | p. 89–90, p. 93 |
| **6** | Calcular a **corrente demandada por fase** de cada quadro | p. 85, p. 90 |
| **7** | Somar as demandas dos QD/CCM no **QG**, aplicando o fator de simultaneidade entre quadros (**1,0 se desconhecido**) | p. 88 |
| **8** | Calcular **P_inst**, **D_QG**, **S_QG**, **I_tot** e o **FD da instalação** = D_QG / P_inst | p. 91–92 |
| **9** | Dimensionar o transformador com margem: **S_trafo = 1,25 · S_QG** | p. 91 |

### 5.3 Existe mais de um método? Qual usar neste projeto?

**Sim — a apostila apresenta DOIS caminhos para o fator de demanda de motores, e eles são alternativos:**

| Método | Como funciona | Onde | Quando usar |
|---|---|---|---|
| **(A) Método detalhado — F_ut × F_sim** | Demanda por motor = P_nom·736·F_ut/η; depois multiplicar o grupo pelo F_sim da Tabela 30 | §20.14.4, p. 87; exemplo p. 89 | **É o método efetivamente usado no exemplo resolvido do Mussoi.** É o que devemos usar. |
| **(B) Método global — Tabela 29** | Aplicar um único FD (0,7~0,8 para 1 a 10 motores) sobre toda a carga instalada de motores | §20.9, Tabela 29, p. 81 | Estimativa rápida / **verificação cruzada** do resultado do método A |

**⭐ DECISÃO ADOTADA: usar o MÉTODO (A)** — fator de utilização (Tabela 31) por motor e fator
de simultaneidade (Tabela 30) por grupo — **porque é exatamente o encadeamento do exemplo §20.14.6
(p. 88–91), que é o gabarito da disciplina.** O **Método (B) / Tabela 29 entra como conferência**: o FD
resultante do método A deve cair na faixa 0,7 ~ 0,8 da Tabela 29 para um grupo de 1 a 10 motores. (Na
Seção 10 mostramos que cai: 0,714.)

### 5.4 ⭐ FÓRMULAS — MOTORES (§20.14.4, p. 87–88)

**Um motor:**
```
D_mot = (CV · 736 · F_ut) / η                      [W]   ← potência ativa demandada
I_mot = D_mot / (N_F · V_f · fp_mot)               [A]   ← corrente demandada por fase
```
(p. 87)

**Potência aparente demandada de um motor** (deduzida de p. 89, S_mot1):
```
S_mot = (CV · 736 · F_ut) / (η · fp_mot)           [VA]
```
(p. 89)

**n motores de mesmo tipo operando em grupo:**
```
D_nmot = (n · CV · 736 · F_ut / η) · F_sim         [W]
I_nmot = D_nmot / (N_F · V_f · fp_mot)             [A]
```
(p. 88)

**Onde** (p. 87–88):
- `D_mot`: potência demandada por um motor (W)
- `I_mot`: corrente demandada por fase em um motor (A)
- `CV`: potência nominal do motor (cv)
- `F_ut`: fator de utilização do motor (Tabela 31)
- `F_sim`: fator de simultaneidade para n motores iguais em grupo (Tabela 30)
- `η`: rendimento do motor (< 1)
- `fp_mot`: fator de potência do motor
- `N_F`: número de fases do circuito
- `V_f`: tensão de fase (V)

### 5.5 FÓRMULAS — ILUMINAÇÃO (§20.14.2, p. 85–86)

```
D_ilum = Σ (n · P_i) · fd_i                                [W]
I_ilum = Σ [ (n · P_i) / (N_F · V_f · fp_i) ] · fd_i       [A]
```
(p. 85)

Para **lâmpadas de descarga** (fluorescentes, vapor de sódio/mercúrio), o Mussoi manda considerar as perdas
do reator (p. 85):
> "é conveniente admitir um **fator de multiplicação sobre a potência nominal das lâmpadas**, a fim de
> compensar as perdas próprias do reator e as correntes harmônicas resultantes. Esse fator pode ser
> considerado igual a **1,8** (para reatores eletrônicos de baixo fator de potência…) ou outro valor inferior,
> em conformidade com a especificação do fabricante. Alternativamente, pode-se determinar a potência absorvida
> pelo conjunto lâmpada-reator considerando-se a potência nominal da lâmpada (W), a perda ôhmica nominal do
> reator (W), o fator de potência do reator e o **rendimento médio do conjunto lâmpada-reator no valor médio
> de 0,85**." (p. 85)

*No exemplo de p. 90 ele usa a segunda alternativa, somando a perda do reator: (32 + 4,8) W por conjunto,
com η = 1.*

**Para LED (nosso caso), não há reator: usa-se a potência nominal direta e o fp da luminária.**

### 5.6 FÓRMULAS — TUG e TUE (§20.14.3, p. 86–87)

```
D_TUG = Σ (S_TUG · fp_TUG) · fd_TUG                        [W]
S_TUG = Σ (S_TUG) · fd_TUG                                 [VA]   (dedução de p. 90)
I_TUG = Σ [ S_TUG / (N_F · V_f) ] · fd_TUG                 [A]

D_TUE = Σ (P_TUE) · fd_TUE                                 [W]
S_TUE = Σ (P_TUE / fp_TUE) · fd_TUE                        [VA]   (dedução de p. 90)
I_TUE = Σ [ P_TUE / (N_F · V_f · fp_TUE) ] · fd_TUE        [A]
```
(p. 85–87, com as formas de S confirmadas no exemplo de p. 90)

**Critério de quantidade de TUG em instalação industrial (Mussoi 2024, p. 86) — INTEGRAL:**
> "• No mínimo **um ponto de tomada de uso geral (TUG) com potência igual ou superior a 1000 VA** em salas
>   de manutenção e salas de equipamentos, tais como casas de máquinas, salas de bombas, barriletes e locais
>   similares;
> • Nos **ambientes de produção e nos escritórios** devem ser previstas TUG conforme as prescrições da
>   NBR 5410. Nos ambientes **até 40 m²** atribui-se **uma TUG para cada 3 m de perímetro ou fração, ou uma
>   TUG para cada 4 m² ou fração (o maior dos dois)**. Nos ambientes **acima de 40 m²** atribuem-se
>   **10 TUG para os primeiros 40 m², mais uma TUG para cada 10 m² ou fração**.
> • Quando for previsto um ponto de tomada de uso específico (**TUE**), deve-se atribuir uma potência igual
>   à **potência nominal do equipamento** que deve utilizar o respectivo ponto de tomada. […]
>   Os pontos de tomada de uso específico devem ser localizados, **no máximo, a 1,5 m** do ponto onde está
>   prevista a localização dos respectivos equipamentos;
> • Os pontos de tomada destinados à alimentação de mais de 1 (um) equipamentos devem ser providos de uma
>   determinada quantidade de tomadas adequada ao número de equipamentos a serem utilizados." (p. 86)

**Aplicação ao nosso galpão de 180 m²:** 10 TUG (primeiros 40 m²) + (180 − 40)/10 = 14 TUG →
**24 TUG na área de produção** (a confirmar/repartir pelo agente de ambientes).

### 5.7 ⭐ DEMANDA DO QUADRO GERAL, POTÊNCIA APARENTE E CORRENTE (§20.14.6, p. 88 e p. 91–92)

> "A demanda do **quadro de distribuição geral (QDG)** é obtida **somando-se as demandas concentradas nos
> Quadros de Distribuição (QD) parciais e Centros de Controle de Motores (CCM)** e aplicando-se o **fator de
> simultaneidade adequado. Quando não for conhecido esse fator com certa precisão, deve-se adotar o valor
> unitário.** É conveniente informar-se, junto aos responsáveis pela indústria, dos planos de expansão, a fim
> de prever a carga futura, deixando, por exemplo, reserva de espaço na subestação ou reserva de carga do
> transformador." (Mussoi 2024, p. 88)

**Potência ativa demandada total (W):**
```
D_QG = D_CCM1 + D_CCM2 + D_ADM + D_PROD           [W]
```
(p. 91)

**Corrente total demandada por fase (A):**
```
I_tot = Σ I_i = I_CCM1 + I_CCM2 + I_adm + I_prod   [A]
```
(p. 91)

**Potência aparente total demandada (VA) — SOMA VETORIAL:**
```
S_QG = √( D_QG² + Q_QG² )        onde   Q_QG = Σ Q_i = Q_CCM1 + Q_CCM2 + Q_adm + Q_prod
```
(p. 91)

**Potência total instalada:**
```
P_inst = Σ P_nom          "somatória das potências ativas nominais (W) de todos os aparelhos,
                           equipamentos e pontos de utilização previstos para a instalação" (p. 91–92)
```

**Fator de demanda da instalação:**
```
FD = D_QG / P_inst
```
(p. 92)

**Transformador:**
```
S_trafo = 1,25 · S_QG     "deve-se considerar um excedente de carga como fator de segurança" (p. 91)
```

### 5.8 ⭐ FÓRMULAS PARA SISTEMA TRIFÁSICO 4 FIOS 380/220 V — FORMA ADOTADA

Com N_F = 3 e V_f = 380/√3 = **220 V** (p. 70):

```
POTÊNCIA ATIVA DEMANDADA (W):
    D = Σ [ (CV · 736 · F_ut / η) · F_sim ]  +  Σ [ P_resistiva · F_ut · fd ]
        +  Σ [ (n·P_ilum) · fd ]  +  Σ [ (S_TUG·fp) · fd ]  +  Σ [ P_TUE · fd ]

POTÊNCIA REATIVA DEMANDADA (var):
    Q = Σ ( D_i · tg φ_i )        com   φ_i = cos⁻¹(fp_i)

POTÊNCIA APARENTE DEMANDADA (VA):
    S = √( D² + Q² )              [ou, por parcela homogênea de fp:  S_i = D_i / fp_i]

CORRENTE DEMANDADA POR FASE (A):
    I = S / (3 · 220) = S / 660
    (equivalente:  I = D / (3 · 220 · fp) = D / (660 · fp) )

CORRENTE DE DIMENSIONAMENTO DO RAMAL (A):     I_dim = 1,25 · I_D            (§7.8, p. 29)
CAPACIDADE DO CONDUTOR:                        I_cond > I_dim                (§7.8, p. 29)
CORRENTE DO DISJUNTOR:                         I_disj < I_cond               (§7.8, p. 29)
```

**Alternativa simplificada de §7.7 (p. 28–29)**, quando não se faz a soma vetorial:
```
S_D = P_D / cos φ            "usualmente é adotado cos φ = 0,95"  (p. 28)
I_D = S_D / (N_F · V_F) = P_D / (0,95 · 3 · 220)                   (p. 29)
```
> "**Importante:** nas instalações industriais pode ser necessária uma determinação mais específica do fator
> de demanda a ser utilizado no cálculo da corrente demandada, em função das características dos equipamentos
> a serem utilizados." (p. 29)

**→ Ou seja: o próprio Mussoi manda NÃO usar o cos φ = 0,95 genérico em instalação industrial.
Usaremos a soma vetorial de §20.14.6.**

---

## 6. CCM — CENTRO DE CONTROLE DE MOTORES

**[SEÇÃO DEDICADA NÃO CONSTA NA APOSTILA]** — a apostila do Mussoi **não** tem uma seção "CCM" com definição
formal, listagem de componentes ou regra de dimensionamento de barramento. O CCM aparece **operacionalmente**
em cinco pontos, que consolidamos abaixo. Tudo o que segue é rastreável a uma dessas páginas.

### 6.1 O que é o CCM — definição operacional extraível

Pela §20.4 (p. 76), o CCM é um dos destinos dos circuitos de distribuição derivados do QG:

> "Compreendem-se por circuitos de distribuição (ou alimentadores), os condutores que derivam do **Quadro
> Geral (QG)** e alimentam **um ou mais centros de comando de motores ou quadros terminais (CCM e QT)**." (p. 76)

Pela §20.14.1 (p. 85), o CCM é tratado como um quadro de distribuição terminal:

> "Para o cálculo da demanda dos quadros de distribuição terminais (QT) e dos **quadros elétricos de motores
> ou centros de controle de motores (CCM)** determina-se, inicialmente a demanda dos aparelhos individuais e,
> em seguida, totalizam-se as potências demandadas […] e multiplica-se o resultado pelo respectivo fator de
> simultaneidade." (p. 85)

Pela §20.17 (p. 94), a localização do CCM é premissa do dimensionamento de condutores:

> "**Especificação dos condutores:** dimensionamento dos condutores dos circuitos terminais e de distribuição,
> **uma vez definida a localização dos centros de controle de motores (CCM) e subestação(ões)**, com os
> respectivos quadros de distribuição (QD) e quadro geral (QG)." (p. 94)

**Definição consolidada para o memorial:** o CCM é o quadro de distribuição terminal que concentra a
alimentação, o comando e a proteção dos motores de um bloco/setor de carga, alimentado por um circuito de
distribuição derivado do QG, e cuja demanda é calculada pelo método de §20.14.1/§20.14.4.

### 6.2 O que contém o CCM — evidência da Figura 20-8 (Mussoi 2024, p. 95)

A legenda da Figura 20-8 (esquema unifilar industrial) especifica, item por item, a composição real
desenhada pelo Mussoi:

**A montante do CCM (barra de baixa tensão do QG):**
| Item | Componente (literal, p. 95) |
|---|---|
| (12) | "cabo isolado para 750 V. seção de 400 mm² – PVC" |
| (13) | "**disjuntor termomagnético, 600 V/500 A, capacidade de ruptura de 20 kA, com relé térmico e faixa de ajuste de 420 a 500 A, regulado no ponto de 460 A**" ← disjuntor geral do QG |
| (14) | "fusível tipo **NH-160 A**" ← proteção do circuito de distribuição para o CCM1 |
| (15) | "fusível tipo **NH-100 A**" ← proteção do circuito de distribuição para o CCM2 |
| (16) | "amperímetro de ferro móvel, tipo painel, escala de 0 – 200 A" |
| (17) | "comutador para amperímetro" |
| (18) | "conjunto de fusível diazed" |
| (19) | "lâmpada de sinalização vermelha" |
| (20) | "comutador para voltímetro" |
| (21) | "voltímetro de ferro móvel, tipo painel, 500 V, escala 0 – 500 V" |

**Dentro do CCM — a "gaveta" de cada motor (itens 22-23-24, p. 95):**
| Item | Componente (literal, p. 95) | Função |
|---|---|---|
| **(22)** | "**chave seccionadora tripolar, abertura em carga, 500 V/100 A**" | Manobra / seccionamento para manutenção (§20.3.1, p. 75) |
| **(23)** | "**contator tripolar, 500 V/80 A**" | Comando; impede partida automática após falta de tensão (§20.3.1, p. 75) |
| **(24)** | "**relé térmico, com faixa de ajuste de 70 a 100 A, regulado no ponto 80 A**" | **Proteção de sobrecarga individual do motor** (p. 76, p. 51) |

**Saídas para quadros de iluminação (QDL), p. 95:**
| Item | Componente (literal) |
|---|---|
| (25) | "disjuntor termomagnético, 600 V/125 A, capacidade de interrupção 20 kA, com relé térmico e faixa de ajuste 80 a 125 A, regulado no ponto de 115 A" |
| (26) | "disjuntor termomagnético, 600 V/100 A, capacidade de interrupção 20 kA, com relé térmico e faixa de ajuste 60 a 100 A, regulado no ponto de 75 A" |

**Barramento:** a Figura 20-6 (p. 78) identifica, no interior do quadro de distribuição industrial:
**"Barramento vertical"**, **"Barramento horizontal"**, **"Terminal de fonte"**, **"Terminal de carga"**,
**"Disjuntor tripolar (proteção geral)"**, **"Disjuntor tripolar"**, **"Fusíveis diazed"** e
**"Disjuntores monopolares"** (Mussoi 2024, p. 78).

### 6.3 Como dimensionar o barramento e o disjuntor geral do CCM

A apostila **não dá uma fórmula específica de barramento de CCM**. Ela dá três prescrições que, somadas,
definem o procedimento:

**(1) Especificações obrigatórias do quadro (§20.4.3, p. 77) — integral:**
> "As principais especificações dos quadros de distribuição são:
> • **Tensão nominal**;
> • **Corrente nominal (capacidade do barramento principal)**;
> • **Resistência mecânica aos esforços de curto-circuito para o valor de crista**;
> • **Grau de proteção**;
> • **Acabamento (revestido de proteção e pintura final)**." (p. 77)

→ **O barramento é especificado pela CORRENTE NOMINAL do quadro** (= corrente demandada total do CCM), e
verificado quanto à **resistência aos esforços de curto-circuito no valor de crista**.

**(2) Dispositivo de seccionamento e proteção na origem (§20.4, p. 76):**
> "Os circuitos de distribuição devem ser **protegidos no ponto de origem por disjuntores ou fusíveis de
> capacidade adequada à carga e às correntes de curto-circuito**. Os circuitos de distribuição devem dispor,
> no ponto de origem, de um **dispositivo de seccionamento, dimensionado para suprir a maior demanda do centro
> de distribuição** e proporcionar condições satisfatórias de manobra." (p. 76)

→ **Disjuntor geral do CCM ≥ maior demanda do CCM**, e com capacidade de interrupção compatível com o
curto-circuito no ponto (determinado na etapa "Determinação das correntes de curto-circuito", p. 94).

**(3) Margem de segurança e reserva:**
- `I_dim = 1,25 · I_D`; `I_cond > I_dim`; `I_disj < I_cond` (§7.8, p. 29)
- Reserva de espaço obrigatória (§20.4.3, p. 77) — ver 6.4.
- "Devem-se prever, quando conveniente, uma **capacidade reserva** nos circuitos de distribuição visando ao
  aumento futuro de novas cargas" (p. 77).

**PROCEDIMENTO CONSOLIDADO PARA O CCM:**
```
1. D_CCM  = Σ [ (n·CV·736·F_ut/η) · F_sim ] + Σ (cargas não-motoras demandadas)     (p. 85, 87, 89)
2. Q_CCM  = Σ ( D_i · tg φ_i )                                                       (p. 89–90)
3. S_CCM  = √( D_CCM² + Q_CCM² )                                                     (p. 89)
4. I_CCM  = S_CCM / (3 · 220)                                                        (p. 90)
5. Barramento: corrente nominal ≥ I_CCM, com margem; verificar esforço de curto      (p. 77)
6. Disjuntor geral do CCM: I_disj ≥ I_CCM (suprir a maior demanda do centro),
   I_disj < I_cond do alimentador, curva compatível com a partida dos motores,
   capacidade de interrupção ≥ Icc no ponto                                          (p. 76, p. 29, p. 51)
7. Espaço reserva conforme número de circuitos                                       (p. 77)
```

### 6.4 Reserva obrigatória nos quadros (§20.4.3, p. 77) — NBR 5410, integral

> "Deve-se prever circuitos de reserva nos quadros de distribuição, de forma a satisfazer os seguintes
> critérios determinados pela NBR 5410:
> • Quadros de distribuição com **até 6 circuitos**: espaço para, no mínimo, **2 circuitos** de reserva;
> • Quadros de distribuição contendo de **7 a 12 circuitos**: espaço para, no mínimo, **3 circuitos**;
> • Quadros de distribuição contendo de **13 a 30 circuitos**: espaço para, no mínimo, **4 circuitos**;
> • Quadros de distribuição contendo **acima de 30 circuitos**: espaço reserva para uso de, no mínimo,
>   **15 % dos circuitos existentes**." (Mussoi 2024, p. 77)

**Nosso CCM terá 7 circuitos terminais (4 + 2 motores + 1 aquecedor) → faixa "7 a 12" →
espaço para no mínimo 3 circuitos de reserva.**

### 6.5 Grau de proteção do CCM

Ver Seção 7 abaixo. **CCM na área de produção: IP54** (§20.4.3, p. 77 + §20.6, p. 80).

---

## 7. CARACTERÍSTICAS DO AMBIENTE E GRAU DE PROTEÇÃO (§20.5, §20.6)

### 7.1 §20.5 — Características do ambiente (Mussoi 2024, p. 78) — INTEGRAL

> "Todo projeto de uma instalação elétrica deve levar em consideração as particularidades das **influências
> externas**, tais como:
> • **Temperatura ambiente**;
> • **Altitude**;
> • **Presença de água ou umidade**;
> • **Presença de poeira ou corpos sólidos**;
> • **Presença de substâncias corrosivas ou poluentes**;
> • **Presença de vibrações**;
> • **Presença de radiações solares**;
> • **Incidência de descargas atmosféricas (raios)**;
> • **Resistência elétrica do corpo humano**;
> • **Contato das pessoas com potencial de terra**.
>
> Para classificar os ambientes, a NBR-5410 estabelece uma **codificação específica através de uma combinação
> de letras e números**. As tabelas organizadas, classificando as influências externas, podem ser consultadas
> **diretamente na NBR-5410**. A norma classifica outros tipos de ambientes, tais como presença de flora e
> mofo; choques mecânicos; presença de fauna; influências eletromagnéticas, eletrostáticas ou ionizantes;
> competência das pessoas; condições de fuga das pessoas em emergência; natureza das matérias processadas ou
> armazenadas; materiais de construção; estrutura de prédios." (Mussoi 2024, p. 78)

*Nota: a apostila **não reproduz** os códigos AA/AB/AD/AE/BA da NBR 5410 — remete o leitor à norma.
Se o memorial precisar desses códigos, extrair da NBR 5410 (tarefa de outro agente), não da apostila.*

### 7.2 §20.6 — Grau de proteção (Mussoi 2024, p. 79–80)

> "O **Grau de Proteção** reflete a proteção de invólucros metálicos quanto à entrada de corpos estranhos e
> penetração de água pelos orifícios destinados à ventilação ou instalação de instrumentos, pelas junções de
> chapas, portas etc. As normas especificam os graus de proteção através de um código composto pelas letras
> **IP** seguidas de **dois números**, conforme a Tabela 28, que significam:
> • **Primeiro algarismo:** indica o grau de proteção quanto à **penetração de corpos sólidos e contatos
>   acidentais**.
> • **Segundo algarismo:** indica o grau de proteção quanto à **penetração de água** internamente ao invólucro." (p. 79)

#### ⭐ Tabela 28 — Significado dos algarismos do grau de proteção IP (Mussoi 2024, p. 79)

| Algarismo | **Primeiro Algarismo** (corpos sólidos / contatos) | **Segundo Algarismo** (água) |
|:---:|---|---|
| **0** | sem proteção | sem proteção |
| **1** | corpos estranhos com dimensões acima de 50 mm | pingos de água na vertical |
| **2** | corpos estranhos com dimensões acima de 12 mm | pingos de água inclinados até 15º com a vertical |
| **3** | corpos estranhos com dimensões acima de 2,5 mm | água de chuva inclinação até 60º com a vertical |
| **4** | corpos estranhos com dimensões acima de 1 mm | respingos em todas as direções |
| **5** | proteção contra acúmulo de poeira prejudicial | jatos de água em todas as direções |
| **6** | proteção contra penetração de poeira | imersão temporária |
| **7** | ● (não aplicável) | imersão |
| **8** | ● (não aplicável) | submersão |

*Fonte: Mussoi 2024, p. 79.*

> "Com as várias combinações entre os algarismos citados, pode-se determinar o grau de proteção desejado para
> um determinado tipo de invólucro metálico, em função de sua aplicação em uma atividade específica. Porém,
> por economia de escala, os fabricantes de invólucros metálicos **padronizam seus modelos para alguns tipos
> de grau de proteção, sendo os mais comuns os de grau de proteção IP54, destinados a ambientes externos, e
> os de grau de proteção IP23, utilizados em interiores**. Os graus de proteção são aplicados a quaisquer
> tipos de invólucros metálicos: **painéis elétricos, motores elétricos, geradores etc.**" (Mussoi 2024, p. 80)

### 7.3 ⭐ REGRA DE IP PARA QUADROS (§20.4.3, p. 77) — a que manda no projeto

> "Os quadros de distribuição devem ser construídos de modo a satisfazer as condições do ambiente em que serão
> instalados, bem como apresentar um bom acabamento, rigidez mecânica e disposição apropriada dos equipamentos
> e instrumentos. Os quadros de distribuição **instalados, abrigados e em ambiente de atmosfera normal** devem,
> em geral, apresentar **grau de proteção IP40**, característico de execução normal. Em **ambientes de
> atmosfera poluída**, devem apresentar **grau de proteção IP54 ou acima**, de conformidade com a severidade
> dos poluentes. Estes **devem ser vedados e não devem possuir instrumentos e botões de acionamento fixados
> exteriormente**." (Mussoi 2024, p. 77)

### 7.4 ⭐ IP ADOTADO

| Local | Grau de proteção | Justificativa (apostila) |
|---|---|---|
| **CCM e quadros na ÁREA DE PRODUÇÃO** | **IP54** | Ambiente de produção = atmosfera poluída (poeira de processo): "Em ambientes de atmosfera poluída, devem apresentar grau de proteção **IP54 ou acima**" (p. 77). IP54 é também o grau padronizado pelos fabricantes (p. 80). Decomposição pela Tabela 28: **5** = proteção contra acúmulo de poeira prejudicial; **4** = respingos em todas as direções (p. 79). |
| **Quadro de distribuição do ESCRITÓRIO / administração** | **IP40** | "Os quadros de distribuição instalados, **abrigados e em ambiente de atmosfera normal** devem, em geral, apresentar grau de proteção **IP40**, característico de execução normal" (p. 77). Decomposição: **4** = corpos estranhos acima de 1 mm; **0** = sem proteção contra água (p. 79). |
| **Quadro em área externa / abrigo de medição** | **IP54** ou acima | "os mais comuns os de grau de proteção **IP54, destinados a ambientes externos**" (p. 80). |

**Cuidado adicional obrigatório para o CCM IP54 (p. 77):** "Estes devem ser **vedados** e **não devem possuir
instrumentos e botões de acionamento fixados exteriormente**."

---

## 8. ⭐ ETAPAS DE UM PROJETO DE INSTALAÇÕES ELÉTRICAS INDUSTRIAIS (§20.17, p. 93–94)

> "Um projeto de instalações elétricas industriais deve conter as seguintes etapas (MAMEDE, 2017):"
> (Mussoi 2024, p. 93)

**TRANSCRIÇÃO INTEGRAL, NA ORDEM EXATA DA APOSTILA — VAMOS SEGUIR LITERALMENTE:**

**1. Planejamento**
> "conhecer a concepção do projeto industrial e os dados técnicos disponíveis com relação à carga e às
> condições operacionais das máquinas. Nessa etapa o projetista deve possuir todas as plantas de que necessita
> para o desenvolvimento do projeto e deve verificar na concessionária local os requisitos normativos para
> conexão à rede elétrica." (p. 93)

**2. Projeto luminotécnico**
> "projeto dos sistemas de iluminação dos ambientes de produção e administrativos." (p. 93)

**3. Especificação dos condutores**
> "dimensionamento dos condutores dos circuitos terminais e de distribuição, uma vez definida a localização
> dos centros de controle de motores (CCM) e subestação(ões), com os respectivos quadros de distribuição (QD)
> e quadro geral (QG)." (p. 94)

**4. Determinação e correção do fator de potência**
> "a partir das cargas ativas e reativas, o projetista pode determinar o fator de potência horário da
> instalação e determinar a necessidade de potência capacitiva para manter o fator de potência nos limites
> da legislação." (p. 94)

**5. Determinação das correntes de curto-circuito**
> "conhecidas todas as seções dos condutores e definida a concepção da rede de alimentação e distribuição do
> sistema, devem ser determinadas as correntes de curto-circuito em cada ponto da instalação, notadamente
> onde serão instalados os equipamentos e dispositivos de proteção." (p. 94)

**6. Análise das condições de partida dos motores**
> "análise das condições da rede durante a partida dos motores para determinação dos dispositivos de
> acionamento e os elementos de proteção, entre outros." (p. 94)

**7. Determinação dos dispositivos de proteção e comando**
> "a partir dos valores das correntes de curto-circuito e da partida dos motores, deve-se determinar os
> dispositivos de comando e proteção dos circuitos e equipamentos." (p. 94)

**8. Cálculo da malha de terra**
> "para definição do sistema de aterramento é necessário o conhecimento prévio da natureza do solo
> (resistividade), das correntes de falta fase-terra e dos correspondentes tempos de atuação dos dispositivos
> de proteção." (p. 94)

**9. Diagrama unifilar**
> "representação gráfica dos elementos da instalação, tais como chaves fusíveis, seccionadores e disjuntores
> com as suas respectivas capacidades nominais e de interrupção, bem como os transformadores de corrente e
> cabos; indicação da seção dos condutores dos circuitos terminais e de distribuição e dos respectivos tipos
> (monofásico, bifásico e trifásico); dimensão da seção dos barramentos dos quadros de distribuição; indicação
> da corrente nominal dos fusíveis; indicação das correntes de ajuste dos relés, da faixa de ajuste e do ponto
> de atuação; potência, tensões primária e secundária, tapes e impedância dos transformadores da subestação;
> para-raios, muflas, buchas de passagem etc.; transformadores de corrente e potencial com as respectivas
> indicações de relação de transformação; posição da medição de tensão e correntes indicativas com as
> respectivas chaves comutadoras, caso haja; lâmpadas de sinalização, etc., como ilustra a Figura 20-8." (p. 94)

**10. Memorial descritivo**
> "contém as informações necessárias ao entendimento do projeto, tais como a finalidade; endereço comercial e
> do ponto de entrega de energia; carga prevista e demanda justificadamente adotada; tipo de subestação
> (abrigado em alvenaria, blindado, ao tempo); proteção e comando de todos os aparelhos utilizados, desde o
> ponto de entrega de energia até o ponto de consumo; características completas de todos os equipamentos de
> proteção e comando, transformadores, cabos, quadros etc.; memorial de cálculo; relação completa de material;
> planilha orçamentária; etc." (p. 94)

> **Observação importante do autor:** "não é objetivo desse material abordar e detalhar todas as etapas de
> elaboração de um projeto elétrico industrial. A elaboração de um projeto elétrico industrial completo deve
> ser feita por um profissional habilitado…" (Mussoi 2024, p. 94)

### 8.1 Metodologia de CONCEPÇÃO do projeto (§20, p. 72–73) — precede as etapas acima

Antes das 10 etapas, o Mussoi apresenta a "metodologia racional para a concepção do projeto elétrico
industrial (MAMEDE, 2017)" (p. 72):

1. **Divisão da carga em blocos** — "Cada bloco de carga (ou **Setor de Carga**), deve corresponder a um
   **quadro de distribuição terminal com alimentação, comando e proteção individualizados**. A escolha dos
   blocos de carga, em princípio, é feita considerando-se os **setores individuais de produção**, bem como a
   grandeza de cada carga de que são constituídos, para **avaliação da queda de tensão**." (p. 72)
2. **Localização dos quadros de distribuição de circuitos terminais (QT)** — "No **centro de carga**. […]
   Próximo à linha geral dos dutos de alimentação (canaletas, eletrocalhas etc.); Afastado da passagem
   sistemática de funcionários; Em ambientes bem iluminados; Em locais de fácil acesso; Em locais **não
   sujeitos a gases corrosivos, inundações, trepidações** etc.; Em locais de temperatura adequada." (p. 72)
3. **Localização do quadro de distribuição geral (QG)** — "deve ser localizado, de preferência, no interior
   da subestação ou em área contígua a esta. […] deve ficar **próximo das unidades de transformação** a que
   está ligado." (p. 72)
4. **Trajeto dos circuitos de distribuição e circuitos terminais** — condutores em eletrodutos, eletrocalhas,
   canaletas; afastamento de instalações não elétricas; nunca próximo a fontes de calor; "Os circuitos
   elétricos com trajetos junto a canalizações que possam produzir condensação […] devem ser instalados
   **acima delas**." (p. 73)
5. **Localização da subestação** (p. 73).

**Aspectos que qualquer projeto industrial deve considerar (p. 71):**
> "• **Flexibilidade**: capacidade de admitir mudanças na localização das máquinas e equipamentos sem
>   comprometer as instalações existentes;
> • **Acessibilidade**: facilidade de acesso às máquinas e equipamentos de manobra;
> • **Confiabilidade**: propiciar o maior nível de disponibilidade funcional dos equipamentos de produção […];
> • **Continuidade**: propiciar o mínimo de interrupção total ou em qualquer um de seus circuitos." (p. 71)

**Normas ABNT aplicáveis (p. 71):**
> "• **NBR 5410** - Instalações elétricas de baixa tensão;
> • **NBR 14039** - Instalações elétricas de média tensão (de 1 a 36 kV);
> • **NBR 5413** - Iluminação de interiores;
> • **NBR 5419** - Proteção de estruturas contra descargas atmosféricas." (p. 71)

**Documentos de entrada do projeto (p. 70):**
> "• **Planta de situação**: localiza a instalação industrial no contexto urbano ou territorial;
> • **Planta arquitetônica predial**: apresenta toda a área de construção e indica os detalhes divisionais
>   dos ambientes de produção industrial, escritórios, dependências em geral […];
> • **Planta baixa do arranjo das máquinas (layout)**: mostra a projeção e o posicionamento de todas as
>   máquinas, com a indicação dos motores a serem alimentados e/ou dos painéis de comando;
> • **Plantas de detalhes**: detalham todas as particularidades arquitetônicas […]" (p. 70–71)

---

## 9. ⭐ EXEMPLO RESOLVIDO §20.14.6 (p. 88–91) — O GABARITO

### 9.1 Enunciado (Mussoi 2024, p. 88)

> "**Exemplo:** Uma pequena planta industrial possui as cargas descritas abaixo. Determine:
> a) A potência instalada total, a demanda de potência e a corrente demandada;
> b) A capacidade de potência do transformador e o fator de demanda da instalação.
>
> **Cargas:**
> • **Motor tipo 1:** 10 CV; rendimento 90 %; fp 0,85.
> • **Motor tipo 2:** 20 CV; rendimento 95 %; fp 0,90.
> • **CCM1:** 5 motores tipo 1 e uma carga resistiva trifásica de 9000 W, fd = 0,85;
> • **CCM2:** 3 motores tipo 1 e 2 motores tipo 2.
> • **Administração:**
>   o 50 TUG (200 VA; fp 0,8; fd 0,9);
>   o 5 TUE (2500 W; fp 0,9; fd 1,0);
>   o 100 lâmpadas LED (20 W; fp 0,7; fd 1,0).
> • **Área de produção:**
>   o 30 TUG (200 VA; fp 0,8; fd 0,9);
>   o 10 TUE (2000 VA; fp 0,8; fd 1,0), 2 TUE trifásicas (5500 W; fp 1,0);
>   o 200 lâmpadas fluorescentes tubulares (32 W; fp 0,5; fd 1,0; potência reator 4,8 W; fd 1,0)."

### 9.2 Solução — encadeamento completo (p. 89–92)

#### PASSO 1 — Demanda individual dos motores tipo 1 (10 CV, η 0,90, fp 0,85)

> "Demanda dos motores tipo 1, com **fator de utilização 0,83, segundo a Tabela 31**:" (p. 89)
*(10 CV cai na faixa "Motores de 3 a 15 cv" → F_ut = 0,83)*

```
D_mot1 = CV · 736 · F_ut / η = 10 · 736 · 0,83 / 0,90 = 6787,55 W
S_mot1 = CV · 736 · F_ut / (η · fp) = 10 · 736 · 0,83 / (0,90 · 0,85) = 7985,36 VA
I_mot1 = D_mot1 / (N_F · V_f · fp) = 6787,55 / (3 · 220 · 0,85) = 12,10 A
```
(p. 89)

#### PASSO 2 — Demanda individual dos motores tipo 2 (20 CV, η 0,95, fp 0,90)

> "Demanda dos motores tipo 2, com **fator de utilização 0,85, segundo a Tabela 31**:" (p. 89)
*(20 CV cai na faixa "Motores de 20 a 40 cv" → F_ut = 0,85)*

```
D_mot2 = 20 · 736 · 0,85 / 0,95 = 13170,53 W
S_mot2 = 20 · 736 · 0,85 / (0,95 · 0,90) = 14633,92 VA
I_mot2 = 13170,5 / (3 · 220 · 0,90) = 22,17 A
```
(p. 89)

#### PASSO 3 — Carga específica resistiva trifásica (9000 W, fp 1,0, fd 0,85)

```
D_ce = Σ (P_ce) · fd_ce = 9000 · 0,85 = 7650 W
S_ce = Σ (P_ce / fp_ce) · fd_ce = (9000/1,0) · 0,85 = 7650 VA
I_ce = Σ [P_ce/(N_F·V_f·fp_ce)] · fd_ce = [9000/(3·220·1,0)] · 0,85 = 11,60 A
```
(p. 89)

#### PASSO 4 — Demanda do CCM1 (5 motores tipo 1 + carga resistiva)

> "A demanda de potência dos CCM deve considerar os **fatores de simultaneidade obtidos na Tabela 30**
> (quando não disponíveis usa-se 1,0)." (p. 89)
*(5 motores de 10 CV → linha "Motores: 3 a 15 cv", coluna "5" → **F_sim = 0,75**; carga resistiva → 1,0)*

```
D_CCM1 = D_tot_mot1 + D_tot_ce = (n1 · D_mot1 · F_sim,mot1) + (D_ce · F_sim,ce)
D_CCM1 = (5 · 6787,55 · 0,75) + (7650 · 1) = 25453,31 + 7650 = 33103,31 W
```
(p. 89)

**Potência aparente do CCM1 — SOMA VETORIAL (p. 89–90):**
```
S_CCM1 = √[ (D_tot_mot1 + D_tot_ce)² + (Q_tot_mot1 + Q_tot_ce)² ]
```
> "Como o fator de potência dos motores tipo 1 é fp = 0,85, então φ = cos⁻¹(0,85) = **31,79°**." (p. 90)
```
S_CCM1 = √[ (25453,31 + 7650)² + (25453,31 · tg 31,79° + 0)² ] = 36670,12 VA
I_CCM1 = S_CCM1 / (N_F · V_f) = 36670,12 / (3 · 220) = 55,56 A
```
(p. 90)

#### PASSO 5 — Demanda do CCM2 (3 motores tipo 1 + 2 motores tipo 2)

*(3 motores tipo 1 → Tabela 30 coluna "2" → **F_sim = 0,85**; 2 motores tipo 2 → linha "20 a 40 cv",
coluna "2" → **F_sim = 0,80**)*

```
D_CCM2 = Σ n_i · D_mot_i · F_sim_i = (3 · 6787,55 · 0,85) + (2 · 13170,53 · 0,8)
D_CCM2 = 17308,25 + 21072,85 = 38381,10 W
```
(p. 90)

> "Como o fator de potência dos motores tipo 2 é fp = 0,9, então φ = cos⁻¹(0,9) = **25,84°**." (p. 90)
```
S_CCM2 = √[ (38381,10)² + (17308,25 · tg 31,79° + 21072,85 · tg 25,84°)² ] = 43718,20 VA
I_CCM2 = 43718,20 / (3 · 220) = 66,24 A
```
(p. 90)

#### PASSO 6 — Área administrativa (p. 90)

**Iluminação (100 LED × 20 W; fp 0,7; fd 1,0):**
```
D_ilum_adm = Σ(n · P_i) · fd_i = 100 · 20 · 1,0 = 2000 W
S_ilum_adm = Σ[(n · P_i)/fp_i] · fd_i = (100 · 20)/0,7 · 1,0 = 2857,14 VA
I_ilum_adm = Σ[(n·P_i)/(N_F·V_f·fp_i)] · fd_i = (100·20)/(3·220·0,7) · 1,0 = 4,33 A
```

**TUG (50 × 200 VA; fp 0,8; fd 0,9):**
```
D_TUG_adm = Σ(S_TUG · fp_TUG) · fd_TUG = 50 · 200 · 0,8 · 0,9 = 7200 W
S_TUG_adm = Σ(S_TUG) · fd_TUG = 50 · 200 · 0,9 = 9000 VA
I_TUG_adm = Σ[S_TUG/(N_F·V_f)] · fd_TUG = (50·200)/(3·220) · 0,9 = 13,64 A
```

**TUE (5 × 2500 W; fp 0,9; fd 1,0):**
```
D_TUE_adm = Σ(P_TUE) · fd_TUE = (5 · 2500) · 1,0 = 12500 W
S_TUE_adm = Σ(P_TUE/fp_TUE) · fd_TUE = (5·2500/0,9) · 1,0 = 13888,89 VA
I_TUE_adm = Σ[P_TUE/(N_F·V_f·fp_TUE)] · fd_TUE = [(5·2500)/(3·220·0,9)] · 1,0 = 21,04 A
```

#### PASSO 7 — Área de produção (p. 90–91)

**Iluminação (200 fluorescentes 32 W + reator 4,8 W; fp 0,5; η = 1; fd 1,0):**
```
D_ilum_prod = Σ[(n · P_i)/η] · fd_i = 200 · (32 + 4,8)/1 · 1,0 = 7360 W
S_ilum_prod = Σ[(n · P_i)/(η · fp)] · fd_i = 200 · (32+4,8)/(1 · 0,5) · 1,0 = 14720 VA
I_ilum_prod = Σ[(n·P_i)/(N_F·V_f·fp_i)] · fd_i = 200·(32+4,8)/(3·220·0,5) · 1,0 = 22,30 A
```

**TUG (30 × 200 VA; fp 0,8; fd 0,9):**
```
D_TUG_prod = 30 · 200 · 0,8 · 0,9 = 4320 W
S_TUG_prod = 30 · 200 · 0,9 = 5940 VA
I_TUG_prod = (30·200)/(3·220) · 0,9 = 9,0 A
```

**TUE (10 × 2000 VA fp 0,8 + 2 trifásicas × 5500 W fp 1,0; fd 1,0):**
```
D_TUE_prod = (10 · 2000/0,8) · 1,0 + (2 · 5500) · 1,0 = 25000 + 11000 = 36000 W
```
> "Como há TUE de diferentes fatores de potência, a potência aparente demandada deve ser totalizada pelas
> potências ativas e reativas. Para o fator de potência 0,8 o ângulo é φ = cos⁻¹(0,8) = **36,87°**." (p. 91)
```
S_TUE_prod = √[ (36000)² + (25000 · tg 36,87° + 0)² ] = 36000,20 VA
I_TUE_prod = S_TUE_prod/(N_F·V_f) · 1,0 = 36000,20/(3·220) = 54,55 A
```

*Nota: o resultado S_TUE_prod = 36000,20 VA parece ter erro tipográfico na apostila — com Q = 25000·tg36,87°
= 18750 var, teríamos S = √(36000² + 18750²) = 40 588 VA. **[CONFERIR p. 91]**. O valor publicado
(36000,20) foi transcrito como está e é o que o professor usa a seguir.*

#### PASSO 8 — Demanda no quadro geral (p. 91)

```
D_QG = D_CCM1 + D_CCM2 + D_ADM + D_PROD
D_QG = 33103,31 + 38381,10 + (2000 + 7200 + 12500) + (7360 + 4320 + 36000,20)
D_QG = 140864,61 W ≅ 141 kW
```

**Corrente total demandada por fase:**
```
I_tot = Σ I_i = I_CCM1 + I_CCM2 + I_adm + I_prod
I_tot = 55,56 + 66,24 + (4,33 + 13,64 + 21,04) + (22,30 + 9,0 + 54,55) = 246,66 A
```

**⚠ Observe o método do Mussoi para a corrente total: SOMA ARITMÉTICA das correntes de cada quadro
(p. 91), embora ele use soma vetorial para a potência aparente dentro de cada quadro (p. 89–90).**

**Potência aparente total (p. 91):**
```
S_QG = √( D_QG² + Q_QG² )        com   Q_QG = Q_CCM1 + Q_CCM2 + Q_adm + Q_prod
```

**Transformador (p. 91):**
```
S_trafo = 1,25 · S_QG            ("excedente de carga como fator de segurança")
```

**Potência instalada e fator de demanda (p. 91–92):**
```
P_inst = Σ P_nom
FD = D_QG / P_inst
```

#### DESAFIO deixado pelo Mussoi (p. 92) — integral

> "• Calcule a potência reativa demandada em cada quadro de distribuição (QD);
> • Calcule a potência aparente total demandada no quadro geral (QG);
> • Dimensione a potência do transformador utilizando um fator de segurança de 25 %;
> • Calcule o fator de demanda dessa instalação industrial;
> • Dimensione os condutores e a proteção do ramal de entrada para o quadro geral (QG);
> • Dimensione os condutores e a proteção dos ramais de distribuição entre o quadro geral (QG) e os quadros
>   de distribuição (QD): CCM1, CCM2, ADM e PROD." (Mussoi 2024, p. 92)

### 9.3 Lições do gabarito que devemos copiar literalmente

1. **F_ut vem da Tabela 31 pela FAIXA DE POTÊNCIA do motor** (10 CV → 0,83; 20 CV → 0,85).
2. **F_sim vem da Tabela 30 pela FAIXA DE POTÊNCIA e pelo NÚMERO de motores iguais** — arredondando para a
   coluna inferior quando o número não está tabelado (3 motores → coluna "2" → 0,85).
3. **Cargas resistivas: F_sim = 1,0** (não tabelado ⇒ 1,0, p. 89).
4. **Potência aparente por quadro: SOMA VETORIAL de P e Q** quando os fp diferem.
5. **Corrente total do QG: soma ARITMÉTICA das correntes dos quadros.**
6. **Sempre V_f = 220 V e N_F = 3 → denominador 660.**
7. **Transformador: 1,25 × S_QG.**

---

## 10. APLICAÇÃO A ESTE PROJETO

### 10.0 Premissas

| Item | Valor | Origem |
|---|---|---|
| Fornecimento | **Trifásico 4 fios, BT 380/220 V** | Tabela 9, p. 28 (faixa 25–75 kW) |
| Tensão de fase | **V_f = 380/√3 = 220 V** | p. 70 |
| N_F | **3** | p. 70 |
| Denominador de corrente | **3 × 220 = 660** | p. 70, p. 89–90 |
| 1 cv | **736 W** | p. 69 |
| Área do galpão | 180 m² | — |
| **Teto de demanda** | **≤ 75 kW** | Tabela 9, p. 28; §20.16, p. 93; NR-10, p. 79 |

**Fatores adotados (com a página de origem):**

| Carga | F_ut (Tabela 31, p. 84) | F_sim (Tabela 30, p. 84) | Justificativa |
|---|---|---|---|
| 4 motores de 1 CV | **0,70** (faixa "3/4 a 2,5 cv") | **0,80** (linha "3/4 a 2,5 cv", coluna "4") | 1 CV ∈ [0,75; 2,5] cv |
| 2 motores de 2 CV | **0,70** (faixa "3/4 a 2,5 cv") | **0,85** (linha "3/4 a 2,5 cv", coluna "2") | 2 CV ∈ [0,75; 2,5] cv |
| Aquecedor resistivo 3 kW | **1,00** ("Fornos a resistência" / "Aquecimento") | **1,00** (linha "Fornos resistivos", coluna "2" = 1,00; unidade isolada não tabelada ⇒ 1,0, p. 89) | carga resistiva |

---

### 10.1 CÁLCULO POR MOTOR — GRANDEZAS NOMINAIS

#### MÁQUINA 1 — motor de 1 CV (fp = 0,90; η = 95 %; 380 V) — 4 unidades

```
(1) Potência mecânica de saída:            P_s = 736 × 1 = 736,00 W
(2) Potência ativa absorvida da rede:      P_e = 736 / 0,95 = 774,74 W          (p. 69)
(3) Potência aparente:                     S   = 774,74 / 0,90 = 860,82 VA      (p. 70)
(4) Corrente nominal por fase:             I_n = 774,74 / (3 × 220 × 0,90)
                                               = 774,74 / 594 = 1,3043 A        (p. 70)
    (verificação: I_n = S/(3·V_f) = 860,82/660 = 1,3043 A ✓)
(5) Corrente de partida (4 a 7×, >2 polos, p. 69):
       mínima:  4 × 1,3043 =  5,22 A
       máxima:  7 × 1,3043 =  9,13 A   ← ADOTADA (pior caso)
(6) Corrente de projeto do circuito terminal:
       I_proj = 1,25 × 1,3043 = 1,63 A                                          (margem 25 %, p. 29)
```

#### MÁQUINA 2 — motor de 2 CV (fp = 0,85; η = 92 %; 380 V) — 2 unidades

```
(1) P_s = 736 × 2 = 1472,00 W
(2) P_e = 1472 / 0,92 = 1600,00 W
(3) S   = 1600,00 / 0,85 = 1882,35 VA
(4) I_n = 1600,00 / (3 × 220 × 0,85) = 1600,00 / 561 = 2,8520 A
    (verificação: 1882,35/660 = 2,8520 A ✓)
(5) Corrente de partida (4 a 7×, p. 69):
       mínima:  4 × 2,8520 = 11,41 A
       máxima:  7 × 2,8520 = 19,96 A   ← ADOTADA (pior caso)
(6) I_proj = 1,25 × 2,8520 = 3,57 A
```

#### MÁQUINA 3 — aquecedor resistivo trifásico 3 kW (fp = 1,0; η = 100 %; 380 V) — 1 unidade

```
(1) Não há potência mecânica (carga resistiva pura).
(2) P_e = 3000 / 1,00 = 3000,00 W
(3) S   = 3000,00 / 1,00 = 3000,00 VA
(4) I_n = 3000,00 / (3 × 220 × 1,0) = 3000/660 = 4,5455 A
(5) Corrente de partida: carga resistiva NÃO tem corrente de partida elevada.
       I_p ≈ I_n = 4,55 A       (p. 51: cargas resistivas → "pequena corrente de partida", curva B)
(6) I_proj = 1,25 × 4,5455 = 5,68 A
```

### 10.2 ⭐ TABELA CONSOLIDADA — GRANDEZAS NOMINAIS POR EQUIPAMENTO

| # | Equipamento | Qtd | P_mec (W) | η | fp | **P_ativa absorvida (W)** | **S (VA)** | **I_n (A)** | **I_partida (A)** ¹ | **I_proj = 1,25·I_n (A)** |
|---|---|:--:|---:|:--:|:--:|---:|---:|---:|---:|---:|
| M1 | Motor trif. 1 CV (Máq. 1) | 4 | 736,00 | 0,95 | 0,90 | **774,74** | **860,82** | **1,30** | 5,22 – **9,13** | **1,63** |
| M2 | Motor trif. 2 CV (Máq. 2) | 2 | 1472,00 | 0,92 | 0,85 | **1600,00** | **1882,35** | **2,85** | 11,41 – **19,96** | **3,57** |
| M3 | Aquecedor resistivo 3 kW (Máq. 3) | 1 | — | 1,00 | 1,00 | **3000,00** | **3000,00** | **4,55** | ≈ **4,55** | **5,68** |

¹ Faixa 4× a 7× I_n para motores trifásicos com mais de 2 polos (Mussoi 2024, p. 69); valor em negrito = pior caso adotado. Aquecedor resistivo não tem sobrecorrente de partida.

**Totais por máquina:**

| Máquina | Composição | P_ativa total (W) | S total (VA) | I_n total por fase (A) |
|---|---|---:|---:|---:|
| **Máquina 1** | 4 × motor 1 CV | 4 × 774,74 = **3098,95** | 4 × 860,82 = 3443,27 | 4 × 1,3043 = **5,22** |
| **Máquina 2** | 2 × motor 2 CV | 2 × 1600,00 = **3200,00** | 2 × 1882,35 = 3764,71 | 2 × 2,8520 = **5,70** |
| **Máquina 3** | 1 × aquecedor 3 kW | **3000,00** | 3000,00 | **4,55** |

**Seção mínima dos condutores (p. 77):** todos os circuitos terminais de motor devem ter, no mínimo,
**2,5 mm²** — mesmo que a corrente calculada (1,63 A a 5,68 A) admitisse seção menor. **A corrente NÃO é o
critério limitante aqui; o critério é a seção mínima normativa.**

**Curva de disjuntor (p. 51–52):**
- M1 e M2 (motores): **curva C** (5–10 × I_n cobre a partida de 7 × I_n).
- M3 (aquecedor resistivo): **curva B** (o Mussoi cita explicitamente "fornos e aquecedores elétricos" na
  faixa B, p. 51).

---

### 10.3 CARGA INSTALADA TOTAL DO CCM

Conforme p. 84–85, para motores usa-se a **potência absorvida** (com rendimento) como carga individual:

```
P_inst,CCM = 4 × 774,74  +  2 × 1600,00  +  1 × 3000,00
           = 3098,95  +  3200,00  +  3000,00
           = 9298,95 W  ≅  9,30 kW
```

| Grupo | Qtd | P absorvida unit. (W) | P absorvida total (W) |
|---|:--:|---:|---:|
| Motores 1 CV | 4 | 774,74 | 3098,95 |
| Motores 2 CV | 2 | 1600,00 | 3200,00 |
| Aquecedor resistivo | 1 | 3000,00 | 3000,00 |
| **CARGA INSTALADA DO CCM** | **7** | — | **9298,95 W ≈ 9,30 kW** |

---

### 10.4 ⭐ DEMANDA DO CCM — MÉTODO (A): §20.14.4 + Tabelas 30 e 31

**Este é o método do gabarito (§20.14.6, p. 89).**

#### Passo 1 — Demanda individual de cada motor (D = CV·736·F_ut/η, p. 87)

**Motor de 1 CV** (F_ut = 0,70; η = 0,95; fp = 0,90):
```
D_mot1 = 1 × 736 × 0,70 / 0,95 = 515,20 / 0,95 = 542,32 W
S_mot1 = 1 × 736 × 0,70 / (0,95 × 0,90) = 515,20 / 0,855 = 602,57 VA
I_mot1 = 542,32 / (3 × 220 × 0,90) = 542,32 / 594 = 0,913 A
```

**Motor de 2 CV** (F_ut = 0,70; η = 0,92; fp = 0,85):
```
D_mot2 = 2 × 736 × 0,70 / 0,92 = 1030,40 / 0,92 = 1120,00 W
S_mot2 = 2 × 736 × 0,70 / (0,92 × 0,85) = 1030,40 / 0,782 = 1317,65 VA
I_mot2 = 1120,00 / (3 × 220 × 0,85) = 1120,00 / 561 = 1,996 A
```

**Aquecedor resistivo** (F_ut = 1,00; fp = 1,0; fd = 1,0):
```
D_ce = 3000 × 1,00 × 1,0 = 3000,00 W
S_ce = 3000 / 1,0 = 3000,00 VA
I_ce = 3000 / (3 × 220 × 1,0) = 4,545 A
```

#### Passo 2 — Aplicar o fator de simultaneidade por grupo (Tabela 30, p. 84)

```
Grupo 1 — 4 motores de 1 CV, F_sim = 0,80:
    D_tot,mot1 = 4 × 542,32 × 0,80 = 2169,26 × 0,80 = 1735,41 W

Grupo 2 — 2 motores de 2 CV, F_sim = 0,85:
    D_tot,mot2 = 2 × 1120,00 × 0,85 = 2240,00 × 0,85 = 1904,00 W

Grupo 3 — aquecedor resistivo, F_sim = 1,00:
    D_tot,ce   = 3000,00 × 1,00 = 3000,00 W
```

#### Passo 3 — Potência ativa demandada do CCM

```
D_CCM = 1735,41 + 1904,00 + 3000,00 = 6639,41 W  ≅  6,64 kW
```

#### Passo 4 — Potência reativa demandada (soma vetorial, p. 89–90)

```
Motores 1 CV:  fp = 0,90 → φ = cos⁻¹(0,90) = 25,84°  → tg φ = 0,4843
    Q_mot1 = 1735,41 × 0,4843 = 840,49 var

Motores 2 CV:  fp = 0,85 → φ = cos⁻¹(0,85) = 31,79°  → tg φ = 0,6197
    Q_mot2 = 1904,00 × 0,6197 = 1180,00 var

Aquecedor:     fp = 1,00 → φ = 0°  →  Q_ce = 0 var

Q_CCM = 840,49 + 1180,00 + 0 = 2020,49 var
```

#### Passo 5 — Potência aparente demandada do CCM

```
S_CCM = √( D_CCM² + Q_CCM² ) = √( 6639,41² + 2020,49² )
      = √( 44 081 765 + 4 082 380 ) = √48 164 145 = 6940,04 VA  ≅  6,94 kVA
```

#### Passo 6 — Corrente demandada por fase do CCM

**Por potência aparente (método de p. 90):**
```
I_CCM = S_CCM / (3 × 220) = 6940,04 / 660 = 10,52 A
```

**Por soma aritmética das correntes (método de p. 85 e p. 91) — resultado conservador:**
```
I_mot1,grupo = 4 × 0,913 × 0,80 = 2,92 A
I_mot2,grupo = 2 × 1,996 × 0,85 = 3,39 A
I_ce         =                     4,55 A
I_CCM (soma aritmética) = 2,92 + 3,39 + 4,55 = 10,86 A
```

**→ ADOTAR I_CCM = 10,86 A** (o maior dos dois, a favor da segurança; a diferença de 3 % vem da
defasagem entre as parcelas).

#### Passo 7 — Fator de demanda do CCM (verificação contra a Tabela 29)

```
FD_CCM = D_CCM / P_inst,CCM = 6639,41 / 9298,95 = 0,714
```

**✅ VERIFICAÇÃO CRUZADA APROVADA:** a Tabela 29 (p. 81) prevê **FD = 0,7 ~ 0,8 para 1 a 10 motores em
operação independente**. Nosso FD calculado pelo método detalhado é **0,714**, dentro da faixa. Os dois
métodos da apostila são mutuamente consistentes.

#### Método (B) alternativo — Tabela 29 aplicada globalmente (só para comparação)

```
P_inst,motores = 3098,95 + 3200,00 = 6298,95 W
D_motores = 6298,95 × 0,75 (valor médio da faixa 0,7~0,8, Tabela 29, p. 81) = 4724,21 W
D_CCM(B)  = 4724,21 + 3000,00 = 7724,21 W  ≅  7,72 kW
```
**O método (B) dá 7,72 kW contra 6,64 kW do método (A) — 16 % maior, mais conservador. Adotaremos o
método (A) (6,64 kW) por ser o do gabarito, registrando o (B) no memorial como verificação.**

---

### 10.5 ⭐ TABELA-RESUMO DA DEMANDA DO CCM

| Grupo | Qtd | CV cada | F_ut ¹ | η | fp | D unit. (W) | F_sim ² | **D grupo (W)** | Q grupo (var) | I grupo (A) |
|---|:--:|:--:|:--:|:--:|:--:|---:|:--:|---:|---:|---:|
| Motores 1 CV (Máq. 1) | 4 | 1 | 0,70 | 0,95 | 0,90 | 542,32 | 0,80 | **1735,41** | 840,49 | 2,92 |
| Motores 2 CV (Máq. 2) | 2 | 2 | 0,70 | 0,92 | 0,85 | 1120,00 | 0,85 | **1904,00** | 1180,00 | 3,39 |
| Aquecedor 3 kW (Máq. 3) | 1 | — | 1,00 | 1,00 | 1,00 | 3000,00 | 1,00 | **3000,00** | 0,00 | 4,55 |
| **TOTAL DEMANDADO DO CCM** | **7** | | | | | | | **6639,41 W** | **2020,49 var** | **10,86 A** |

¹ Tabela 31, p. 84.  ² Tabela 30, p. 84.

| Grandeza do CCM | Valor | Fórmula / origem |
|---|---:|---|
| Carga instalada (P_inst) | **9298,95 W** ≈ 9,30 kW | Σ potências absorvidas (p. 84–85, p. 91) |
| Potência ativa demandada (D_CCM) | **6639,41 W** ≈ 6,64 kW | §20.14.4 + Tabelas 30/31 (p. 87, 89) |
| Potência reativa demandada (Q_CCM) | **2020,49 var** | Σ D_i · tg φ_i (p. 89–90) |
| Potência aparente demandada (S_CCM) | **6940,04 VA** ≈ 6,94 kVA | √(D² + Q²) (p. 89) |
| Fator de potência resultante do CCM | **0,957** | D_CCM / S_CCM |
| Corrente demandada por fase (I_CCM) | **10,86 A** | soma aritmética (p. 85, p. 91) |
| **Fator de demanda do CCM** | **0,714** | D_CCM / P_inst (p. 92) — dentro de 0,7~0,8 da Tabela 29 |

---

### 10.6 DIMENSIONAMENTO PRELIMINAR DO ALIMENTADOR E DO DISJUNTOR GERAL DO CCM

```
Corrente demandada:          I_CCM  = 10,86 A
Corrente de dimensionamento: I_dim  = 1,25 × 10,86 = 13,58 A        (§7.8, p. 29)
Condição do condutor:        I_cond > 13,58 A                        (§7.8, p. 29)
Condição do disjuntor:       I_disj < I_cond                         (§7.8, p. 29)
Seccionamento na origem:     dimensionado para suprir a maior demanda do centro (§20.4, p. 76)
```

**Recomendação:** disjuntor geral tripolar de **16 A curva C** (ou 20 A com reserva de expansão, conforme
p. 77: "prever, quando conveniente, uma capacidade reserva nos circuitos de distribuição visando ao aumento
futuro"), com capacidade de interrupção definida após a etapa 5 de §20.17 (correntes de curto-circuito,
p. 94). **A escolha final da bitola e da corrente nominal cabe ao agente de dimensionamento — aqui fica
registrada apenas a corrente de entrada do cálculo.**

**Espaço reserva do CCM (p. 77):** 7 circuitos → faixa "7 a 12 circuitos" → **espaço para no mínimo
3 circuitos de reserva**.

**Grau de proteção do CCM:** **IP54** (p. 77 e p. 80) — área de produção = atmosfera poluída; invólucro
vedado, sem instrumentos ou botoeiras fixados exteriormente (p. 77).

---

### 10.7 ⭐ VERIFICAÇÃO DA RESTRIÇÃO DE 75 kW

**Base normativa da restrição (três citações convergentes):**

1. **Tabela 9 (p. 28) — CELESC:**

| Potência Demandada | Tipo de Fornecimento | Nível de tensão |
|---|---|---|
| Até 13 kW | Monofásico (2 fios) | BT 220 V |
| De 13 a 25 kW | Bifásico (3 fios) | BT 220/380 V |
| **De 25 a 75 kW** | **Trifásico (4 fios)** | **BT 220/380 V** |
| Acima de 75 kW | Trifásico | AT (transformador exclusivo) |

*Fonte: Celesc, 2025 (apud Mussoi 2024, p. 28).*

2. **§20.16 (p. 93):** "**Carga inferior a 75 kW:** fornecimento em **tensão secundária** em rede aérea ou
   subterrânea; Carga superior a 75 kW e demanda contratada for igual ou inferior a 2500 kW: fornecimento em
   tensão primária de distribuição inferior a 69 kV […]"

3. **NR-10 (p. 79):** "O **Prontuário de Instalações Elétricas** […] é **obrigatório para instalações
   elétricas com carga superior a 75 kW**."

**⚠ ATENÇÃO — DIVERGÊNCIA DE CRITÉRIO NA PRÓPRIA APOSTILA:** a Tabela 9 (p. 28) usa **"Potência
Demandada"** como critério; a §20.16 (p. 93) e a NR-10 (p. 79) usam **"carga"** (= potência instalada).
**Recomendação de projeto: manter AMBAS abaixo de 75 kW** — demanda **e** carga instalada — para não
esbarrar em nenhuma das duas leituras e evitar o Prontuário NR-10 e o transformador exclusivo em AT.

**Situação atual do projeto:**

| Grandeza | Valor | Margem até 75 kW |
|---|---:|---:|
| Carga instalada do CCM | 9,30 kW | 65,70 kW disponíveis |
| **Demanda do CCM** | **6,64 kW** | **68,36 kW disponíveis** |

**✅ O CCM consome apenas 8,9 % do teto de demanda de 75 kW.** Restam **≈ 68,4 kW** para iluminação, TUG,
TUE e área administrativa. Com 180 m² de galpão, iluminação industrial em LED e ≈ 24 TUG (p. 86), a
instalação ficará com folga confortável — **provavelmente na faixa de 25 a 75 kW da Tabela 9, ou seja,
fornecimento trifásico a 4 fios em BT 220/380 V**, exatamente como especificado. Restrição **ATENDIDA**.

**Alerta para os demais agentes:** o orçamento de demanda remanescente de ≈ 68 kW deve ser gerenciado pelos
agentes de iluminação e de tomadas. Como em instalação industrial o **FD de iluminação e TUG é unitário**
(p. 27, p. 86), **não há amortecimento estatístico dessas cargas** — cada watt previsto entra integralmente
na demanda. Esse é o ponto de risco do teto de 75 kW, não o CCM.

---

### 10.8 PENDÊNCIAS PARA OS PRÓXIMOS AGENTES

| # | Pendência | Origem |
|---|---|---|
| 1 | Iluminação do galpão (180 m²) e do escritório — FD = 1,0 na produção (p. 27, 86) | §20.14.2, p. 85–86 |
| 2 | Quantificar as TUG: 10 + (180−40)/10 = **24 TUG** na produção; FD = 1,0 (p. 27, 86) | §20.14.3, p. 86 |
| 3 | Somar D_QG = D_CCM + D_QD-ilum + D_QD-TUG/TUE, com F_sim = 1,0 se desconhecido | §20.14.6, p. 88 |
| 4 | Verificar D_QG ≤ 75 kW e classificar o fornecimento pela Tabela 9 | p. 28 |
| 5 | Dimensionar condutores e proteções (seção mín. 2,5 mm² em motores e tomadas; 1,5 mm² em iluminação) | p. 77 |
| 6 | Queda de tensão na partida dos motores ≤ 10 % | p. 75, p. 93 |
| 7 | Correntes de curto-circuito e capacidade de interrupção dos disjuntores | §20.17 etapa 5, p. 94 |
| 8 | Correção do fator de potência (fp do CCM = 0,957 — já acima de 0,92, provavelmente dispensa banco) | §20.17 etapa 4, p. 94 |
| 9 | Malha de terra | §20.17 etapa 8, p. 94 |
| 10 | Diagrama unifilar conforme conteúdo prescrito e modelo da Figura 20-8 | §20.17 etapa 9, p. 94; p. 95 |

---

## APÊNDICE — ÍNDICE DE PÁGINAS CITADAS

| Página | Conteúdo |
|---|---|
| 26 | Tabela 6 — fatores de potência típicos (motores 1–4 CV: 0,75; resistivo: 1,0) |
| 27 | Tabela 7 (FD residencial), Tabela 8 (FD de TUE), observação sobre FD industrial/comercial |
| 28 | §7.6 Potência Demandada; **Tabela 9 — tipo de fornecimento CELESC**; §7.7 S_D = P_D/cos φ |
| 29 | §7.7 I_D; §7.8 I_dim = 1,25·I_D; I_cond > I_dim; I_disj < I_cond |
| 51–52 | §15.1 fusíveis gG/gM/aM; §15.2 disjuntor termomagnético; **faixas B, C, D** |
| 69 | **§19 Equipamentos a motor; §19.1 Corrente de partida (4–9× / 4–7×); 1 cv = 736 W**; η% |
| 70 | **Fórmula I_n trifásica; exemplo do motor de 10 CV**; início da §20 |
| 71–73 | Aspectos do projeto; normas ABNT; metodologia de concepção (blocos de carga, QT, QG) |
| 74–75 | §20.2 sistema primário interno; **Figura 20-4**; §20.3.1 regras dos circuitos terminais de motores |
| 76 | Regras (cont.); classificação NBR 5410 das cargas a motor; **§20.4 circuitos de distribuição** |
| 77 | **§20.4.1 recomendações (seções mínimas); §20.4.3 quadros — IP40/IP54, reserva de circuitos** |
| 78 | Figura 20-6 (quadro industrial); **§20.5 Características do ambiente** |
| 79 | **§20.6 Grau de proteção; TABELA 28 (IP)**; §20.7 segurança / NR-10 (75 kW) |
| 80 | NR-10 (cont.); IP54 externo / IP23 interior; §20.8 fatores de projeto; **§20.9 Fator de Demanda** |
| 81 | **TABELA 29 (FD de grupos de motores)**; §20.10 Fator de carga |
| 82 | Fator de carga (cont.); controle automático de demanda; **§20.11 curvas de demanda** |
| 83 | Exemplo de curva de carga (FD 0,43; FC 0,54; FC_mês 0,49); **§20.12 Fator de simultaneidade** |
| 84 | **TABELA 30 (F_sim); §20.13 Fator de utilização; TABELA 31 (F_ut)**; §20.14 Determinação de demanda |
| 85 | §20.14.1 demanda dos quadros; §20.14.2 iluminação |
| 86 | Iluminação (cont.); **§20.14.3 TUG e TUE — critério de quantidade em instalação industrial** |
| 87 | TUG/TUE (cont.); **§20.14.4 Cálculo da demanda dos motores** |
| 88 | Motores em grupo; §20.14.5 outras cargas; **§20.14.6 — início do EXEMPLO RESOLVIDO** |
| 89–91 | **EXEMPLO RESOLVIDO — encadeamento completo das contas** |
| 91–92 | D_QG = 141 kW; I_tot = 246,66 A; S_QG; S_trafo = 1,25·S_QG; P_inst; FD; DESAFIO |
| 92–93 | **§20.15 Circuitos para alimentação de motores — F_s, I_cond ≥ I_dem·F_s** |
| 93 | Considerações adicionais (ΔV ≤ 10 %, partida > 5 s, capacitores 135 %); **§20.16 tensão de fornecimento (75 kW)** |
| 93–94 | **§20.17 ETAPAS DE UM PROJETO INDUSTRIAL (10 etapas)** |
| 95 | **Figura 20-8 — esquema unifilar industrial com legenda (1) a (26): composição do CCM** |
| 96 | Figura 20-9 (planta industrial) e **Figura 20-10 (esquema monofilar)** |

---

*Documento produzido pelo agente A4. Fonte única: Mussoi (2024). Nenhum valor numérico foi inventado.
Itens marcados [NÃO CONSTA NA APOSTILA] indicam lacunas reais da fonte, não omissões deste documento.
Itens marcados [CONFERIR p. XX] requerem verificação visual do PDF (o ambiente não dispõe de renderizador
de páginas — `pdftoppm` ausente — de modo que tabelas foram extraídas por texto, não por imagem).*
