# A6 — DESENHO TÉCNICO E SIMBOLOGIA
### Convenções gráficas para a prancha A2 do Projeto Elétrico Industrial Básico
**Disciplina:** Máquinas e Instalações Elétricas — Prof. Fernando Luiz Rosa Mussoi (IFSC Florianópolis / DAELN)

---

## 0. Fontes e hierarquia de referências

| Fonte | Uso |
|---|---|
| **Projeto ÁLVARO 2025-1** (`DESENHOS_REF/Projeto Elétrico Industrial - ÁLVARO - 2025-1 completo.png`) | **Padrão visual de referência** adotado para convenções de traço, simbologia e disposição dos blocos na prancha. |
| **Mussoi (2024)** — Tabela 1 (p. 9), §6 (p. 17–21), §9 (p. 31–34), §18 (p. 64–68), Anexo B (p. 105–106) | **Fonte metodológica preferencial** para os critérios de representação. |
| **NBR-5444/1989** | Origem dos símbolos (a Tabela 1 e o Anexo B do Mussoi declaram: *"Fonte: Adaptado da NBR-5444/1989"*). Usada para completar geometria e observações. |
| NBR 10068/1987, NBR 10582/1988, NBR 8402, NBR 8403, NBR 6492 | Folha, rótulo, caracteres, linhas, escalas. |

> **Critério de precedência: onde a NBR-5444 e MUSSOI (2024) divergirem, prevalece MUSSOI (2024).**
> As divergências detectadas estão marcadas com ⚠ ao longo do texto e consolidadas no §9.

**Módulo construtivo.** Todas as geometrias abaixo são dadas em função de **D = diâmetro do círculo do ponto de luz no teto**. Valor adotado para nossa prancha (A2, planta em 1:50): **D = 8,0 mm no papel** (= 0,40 m em escala real). Todo o resto é proporcional a D — basta mudar D para reescalar o conjunto inteiro.

---

# 1. CATÁLOGO DE SÍMBOLOS (geometria construtiva)

Convenções de notação usadas nas descrições:
- *"vazado"* = contorno traçado, interior sem preenchimento (branco/transparente).
- *"cheio"* = interior totalmente preenchido de preto.
- Todos os símbolos são desenhados **sem rotação** (na horizontal/vertical do papel), exceto onde indicado.
- O ponto de conexão do eletroduto é o **centro geométrico** do símbolo (círculos e quadrados) ou a **extremidade do talo** (triângulos de tomada).

---

## 1.1 Pontos de iluminação

### 1.1.1 Ponto de luz incandescente/LED no teto
*(Mussoi 2024, Tab. 1 p. 9 e Anexo B p. 105; NBR-5444 item 8.1)*

```
        ___________
      /      170    \        ← semicírculo superior: POTÊNCIA (VA ou W)
     |________|______|       ← diâmetro horizontal
     |   1    |   d   |      ← quadrante inf. esq.: Nº DO CIRCUITO
      \_______|______/       ← quadrante inf. dir.: LETRA DE COMANDO
```

**Construção:**
1. Círculo vazado de diâmetro **D**, traço 0,35 mm.
2. **Diâmetro horizontal** completo (corda passando pelo centro, de bordo a bordo).
3. **Raio vertical inferior**: do centro até o ponto mais baixo do círculo (comprimento D/2). Divide a metade inferior em dois quadrantes iguais.
4. Não há raio vertical superior — a metade superior fica inteira.
5. Textos centrados em cada compartimento, altura 2,5 mm.
6. O eletroduto chega/parte do **perímetro** do círculo (não atravessa o símbolo).

**Preenchimento (estilo ÁLVARO):** interior pintado com cor sólida clara de identificação do quadro que o alimenta — **azul-claro** (setor comercial/QTC), **verde-claro** (setor industrial/QTi). Contorno e textos sempre pretos.

### 1.1.2 Ponto de luz na parede — ARANDELA
*(Mussoi 2024, Tab. 1 p. 9; NBR-5444 item 8.2)*

Idêntico a 1.1.1, porém **circundado por um segundo círculo concêntrico** de diâmetro **1,15 D** (anel externo). A divisão interna (diâmetro horizontal + raio vertical inferior) e a anotação ficam **no círculo interno**. Traço do anel externo 0,25 mm.

> **Observação obrigatória (Mussoi, Anexo B):** *"Pontos na parede devem indicar a altura"*. Escrever `h=2,20 m` ao lado, altura de texto 2,0–2,5 mm.

### 1.1.3 Ponto de luz embutido no teto
*(Mussoi, Tab. 1; NBR-5444 8.3)*

Círculo de diâmetro **D** **tracejado** (traço 2 mm / espaço 1 mm), mesma divisão interna do 1.1.1.

### 1.1.4 Ponto de luz FLUORESCENTE / LED TUBULAR no teto
*(Mussoi, Tab. 1 p. 9 e Anexo B p. 105; NBR-5444 8.4)*

```
   ┌───────────────────────┐
   │───────────────────────│   ← retângulo 4D × D com linha longitudinal no eixo
   └───────────────────────┘
        -3-   2×40W
```

**Construção:**
1. Retângulo vazado de **comprimento 4D** × **altura D** (proporção 4:1), eixo maior horizontal (ou vertical, seguindo a orientação real da luminária no ambiente).
2. **Uma linha longitudinal contínua no eixo do retângulo**, de ponta a ponta = **uma lâmpada**.
   - 2 lâmpadas → **duas** linhas longitudinais, dividindo a altura em 3 faixas iguais (a D/3 e a 2D/3).
   - 3 lâmpadas → três linhas longitudinais (a D/4, D/2, 3D/4).
3. O eletroduto conecta-se ao **meio de um dos lados curtos**.
4. Anotação: **fora** do retângulo, acima ou abaixo (não cabe dentro) — `-nº do circuito-` e `potência × nº de lâmpadas`, e a letra de comando (ver §2).

> **Mussoi, Anexo B, obs.:** *"Indicar a potência do ponto de luz e número de lâmpadas"* e *"Indicar na planta o tipo de reator (starter, rápido ou eletrônico)"* — para LED tubular, escrever "driver eletrônico" ou omitir.

### 1.1.5 Ponto de luz fluorescente na parede
Igual a 1.1.4 **circundado** por um retângulo concêntrico maior (folga de 0,08 D em cada lado). Indicar altura.

### 1.1.6 Luminária de EMERGÊNCIA (circuito vigia)
*(NBR-5444 8.7 / 8.8 — "ponto de luz em circuito vigia (emergência)"; NBR-5444 8.15 "ponto de luz de emergência na parede com alimentação independente"). ⚠ Não consta da Tabela 1 nem do Anexo B do Mussoi.*

**Adoção:** círculo de diâmetro **D** com a **metade esquerda preenchida de preto** (semicírculo cheio) e a metade direita vazada com a divisão normal + anotação. Ao lado, escrever `EMERG.` (2,0 mm).
Alternativa (mais legível em prancha densa e recomendada aqui): usar o símbolo 1.1.1 normal e acrescentar a letra **`E`** dentro do quadrante da letra de comando, mais a legenda "E = luminária de emergência autônoma".

### 1.1.7 Projetor / Refletor
*(NBR-5444 8.11 — "Refletor. Indicar potência, tensão e tipo de lâmpadas")*

**Construção:** semicírculo de raio **D/2** com o **lado reto para trás** (junto à parede/poste) e dois **raios divergentes** partindo do centro do lado reto, abrindo ~60° total, com comprimento **1,2 D**, terminando sem seta — indicam o facho. Interior do semicírculo vazado. Anotação de potência/tensão ao lado.

---

## 1.2 Tomadas

Base geométrica comum *(NBR-5444 §4.1.3: "o triângulo equilátero representa tomadas em geral")*:

> **TRIÂNGULO EQUILÁTERO de lado L = 0,55 D, com um VÉRTICE APONTANDO PARA BAIXO** (base horizontal no topo), acrescido de um **TALO** (segmento vertical) de comprimento **0,45 L** saindo do **ponto médio da base** para cima, que encosta na parede.

Na planta, o triângulo é **girado** de modo que o talo fique perpendicular à parede em que a tomada está instalada, e o **vértice aponte para dentro do ambiente**.

| Símbolo | Significado | Preenchimento |
|---|---|---|
| ▽ com talo | **Tomada BAIXA (0,30 m)** | **totalmente vazado** |
| ▼ com talo, meio preto | **Tomada MÉDIA (1,30 m)** | **metade preenchida**: divide-se o triângulo pelo eixo vertical (do meio da base ao vértice); a **metade direita é cheia de preto**, a esquerda fica vazada |
| ▼ com talo, todo preto | **Tomada ALTA (2,00–2,25 m)** | **totalmente cheia de preto** |
| ▽ dentro de □ | **Tomada NO PISO** | quadrado vazado de lado **0,75 D** com o triângulo (lado L = 0,55 D) **inscrito e centrado**, apex para baixo, **sem talo** |

*(Mussoi 2024, Tab. 1 p. 9 e Anexo B p. 105; NBR-5444 itens 9.1 a 9.4. O quadrado envolvente = "elemento no piso", NBR-5444 §4.1.4.)*

**Conferido na prancha do ÁLVARO:** a tomada média aparece como triângulo com **exatamente a metade vertical direita preta**; a alta, inteiramente preta; a baixa, contorno limpo; a de piso, triângulo dentro de quadrado ligado por um talo curto à linha do eletroduto.
**Preenchimento colorido (estilo ÁLVARO):** a parte "vazada" recebe a cor do setor (azul-claro/verde-claro); a parte "cheia" permanece preta.

### 1.2.5 Tomada de Uso Específico (TUE)
⚠ **Não existe símbolo gráfico próprio** nem na NBR-5444 nem na Tabela 1/Anexo B do Mussoi. A TUE é identificada **pela anotação**, não pelo desenho:

> *Mussoi, Anexo B, p. 105:* **"Se for TUE a potência ATIVA (W) deve ser indicada"** — enquanto a TUG é indicada em **VA**.

**Convenção adotada (idêntica à do ÁLVARO):** desenha-se o triângulo de tomada na altura correspondente (quase sempre **alta, todo preto**, para chuveiro/ar-condicionado/aquecedor) e anota-se ao lado:
```
   -13-
  2000W          ← W (não VA) ⇒ é TUE
```
Comparar com a TUG vizinha, que traz `-3-` / `200VA`. A unidade (**W** vs **VA**) é o discriminante.

---

## 1.3 Interruptores, sensores e comando

Base: **círculo vazado de diâmetro d = 0,45 D** (na prancha do ÁLVARO o interruptor tem cerca de metade do diâmetro do ponto de luz).
*NBR-5444 §4.1.2: "o ponto de luz deve ter um diâmetro maior que o do interruptor".*

| Nº | Símbolo | Construção geométrica |
|---|---|---|
| 1 | **Interruptor simples (1 seção)** | Círculo vazado Ø d, **sem nenhuma divisão interna**. *(Tab. 1; NBR-5444 7.1)* |
| 2 | **Interruptor duplo (2 seções)** | Círculo Ø d com **um diâmetro VERTICAL** completo, dividindo-o em duas metades iguais. *(Tab. 1; NBR-5444 7.2)* |
| 3 | **Interruptor triplo (3 seções)** | Círculo Ø d com **três raios a 120° entre si** (roseta em "Y"), partindo do centro até o perímetro. Na prancha do ÁLVARO os raios estão a 0°, 120° e 240° (um horizontal para a direita). *(Tab. 1; NBR-5444 7.3)* |
| 4 | **Interruptor PARALELO (three-way)** | Círculo Ø d atravessado por **um segmento reto oblíquo (≈45°)** que passa pelo centro e **ultrapassa o perímetro em 0,3 d de cada lado**. *(Tab. 1; NBR-5444 7.4)* ⚠ **Divergência com o ÁLVARO — ver §9.1.** |
| 5 | **Interruptor INTERMEDIÁRIO (four-way)** | Círculo Ø d atravessado por **dois segmentos retos cruzados em "X"** (±45°), ambos passando pelo centro e ultrapassando o perímetro em 0,3 d. *(Tab. 1; NBR-5444 7.5)* |
| 6 | **Botão PULSADOR na parede (campainha / minuteria)** | Círculo Ø d **totalmente preenchido de preto**, com um **talo** de 0,6 d saindo radialmente até a parede. *(Tab. 1; NBR-5444 7.6/7.7)* |
| 7 | **Botão pulsador no piso** | Mesmo círculo preto Ø d **inscrito num quadrado vazado de lado 0,75 D** (quadrado = piso). *(Tab. 1; NBR-5444 7.8)* |
| 8 | **SENSOR DE PRESENÇA** | **Quadrado vazado de lado s = 0,60 D** com um **círculo vazado concêntrico inscrito** de diâmetro **0,72 s** (o círculo quase toca os lados, sem tocá-los). Conferido na legenda do ÁLVARO. *(Mussoi §6, Fig. 6-11a, p. 21)* ⚠ não consta da Tabela 1/Anexo B — símbolo tomado da prancha do ÁLVARO. |
| 9 | **FOTOCÉLULA (interruptor crepuscular)** | **Semicírculo inferior** de raio 0,35 D (meia-lua com o lado reto para cima) **encimado por um retângulo fino** de largura **1,15 × o diâmetro** do semicírculo e altura **0,18 × esse diâmetro**, centrado sobre o lado reto — "cúpula com tampa". Conferido na legenda do ÁLVARO. *(Mussoi §6, Fig. 6-11b, p. 21)* ⚠ idem. |
| 10 | **DIMMER** | Círculo Ø d com um **segmento reto horizontal interno** partindo do centro para a direita até o perímetro, e uma **seta oblíqua** cruzando o círculo a 45° com ponta ultrapassando o perímetro. Anotar `DIM` ao lado. ⚠ **Não normalizado** — não consta de NBR-5444 nem do Mussoi; usar apenas se houver dimmer no projeto e **declarar na legenda**. |

**Anotação dos interruptores:** ao lado do círculo, **letra minúscula** (a, b, c, …) indicando o(s) ponto(s) comandado(s), altura 2,5 mm. Interruptor duplo/triplo recebe **uma letra por seção** (ex.: `p q R` ao redor de um triplo, como na prancha do ÁLVARO).
*Mussoi, Tab. 1: "Letras minúsculas indicam os pontos de luz comandados por cada interruptor".*

---

## 1.4 Quadros elétricos

Base geométrica comum *(Mussoi, Tab. 1 p. 9 e Anexo B p. 106; NBR-5444 Tabela 3)*:

> **RETÂNGULO de proporção 4:1** (comprimento 4b × altura b, com **b = 0,45 D**), desenhado **encostado/sobreposto à parede**, com o lado maior paralelo à parede.

| Quadro | Preenchimento / hachura |
|---|---|
| **Quadro TERMINAL (QT / QDT) aparente na parede** | Retângulo **totalmente preenchido de preto**. O **lado superior é prolongado** um pouco além do retângulo (≈ 0,15 b para cada lado), formando uma "aba" — assim é desenhado na legenda do ÁLVARO. |
| **Quadro TERMINAL embutido na parede** | Igual, mas o retângulo é **traçado com linha tracejada** e o preenchimento preto ocupa **apenas a metade inferior** (metade inferior cheia / superior vazia). |
| **Quadro de DISTRIBUIÇÃO (QD) aparente na parede** | Retângulo vazado dividido por uma **diagonal do vértice inferior-esquerdo ao vértice superior-direito**; o **triângulo inferior (abaixo da diagonal) é preenchido de preto** e o superior fica vazado; sobre ele, a mesma "aba"/faixa horizontal fina vazada no topo. É exatamente o desenho da legenda do ÁLVARO. |
| **Quadro de distribuição embutido** | Mesma figura, contorno tracejado. |
| **Quadro GERAL e de MEDIÇÃO (QM/QG)** | Retângulo 4:1 dividido em **duas metades por uma linha vertical central**: metade esquerda **cheia de preto**, metade direita **vazada com hachura a 45°** (linhas a cada 0,15 b). *(NBR-5444 Tab. 3; Mussoi Anexo B p. 106)* |
| **CCM (Centro de Controle de Motores)** | ⚠ **Não normalizado.** Adotar o símbolo do **quadro de distribuição** (retângulo meio-diagonal preto) e rotular `CCM` ao lado, em maiúsculas, 3,5 mm. Na prancha do ÁLVARO o CCM aparece como **retângulo grande com contorno duplo (moldura interna a 0,1 b da externa), preenchido em ROSA/vermelho-claro**, contendo o texto `CCM` em letras grandes — é a representação do *volume físico* do painel na planta, não o símbolo de quadro. Recomenda-se **fazer os dois**: a caixa física (contorno duplo) + o símbolo normalizado de quadro sobre a parede em que se apoia. |

**Rótulo do quadro:** ao lado do símbolo, sigla em **negrito, 3,0 mm** — `QM`, `QDG`, `QTC`, `QTi`, `CCM`. Assim faz o ÁLVARO (`QTC`, `QTi`, `CCM` em negrito, junto ao retângulo preto).

**Código de cores dos quadros (estilo ÁLVARO — recomendo copiar):**

| Quadro | Cor de preenchimento dos blocos e dos símbolos alimentados |
|---|---|
| QDG (quadro de distribuição geral) | **amarelo-ocre** (`#E8B84B`) |
| QTC (quadro terminal comercial/administrativo) | **azul-claro** (`#C6D9F0`) |
| QTi (quadro terminal industrial) | **verde-claro** (`#C4DFB6`) |
| CCM / motores | **rosa/vermelho-claro** (`#D99694`) |

---

## 1.5 Linhas elétricas: eletrodutos

*(Mussoi 2024, Tab. 1 p. 9 e Anexo B p. 106; NBR-5444 itens 5.1, 5.2, §4.1.1)*

| Elemento | Tipo de linha |
|---|---|
| **Eletroduto embutido no TETO ou na PAREDE** | **Linha CONTÍNUA**, espessura 0,50 mm. Traçada como **arco/spline suave** (não em ângulos retos) ligando os pontos — é assim que o ÁLVARO desenha toda a fiação: curvas amplas de ponto a ponto. |
| **Eletroduto embutido no PISO** | **Linha TRACEJADA**, espessura 0,50 mm, traço 3 mm / espaço 1,5 mm. Confirmado na prancha do ÁLVARO (alimentação da bancada de tomadas do galpão). |
| **Eletroduto APARENTE / sobreposto** | ⚠ Não normalizado pela NBR-5444 nem pelo Mussoi. Adotar **linha contínua mais grossa (0,70 mm)** e declarar na legenda. |
| **Eletrocalha / perfilado / leito de cabos** | **Duas linhas contínuas paralelas** afastadas de **0,35 D**, com **traços transversais curtos** unindo-as a cada 4 D (representa o "leito"). *(NBR-5444 item 5.13 — "leito de cabos"; Mussoi p. 38–39 cita eletrocalha nas maneiras de instalar 23, 31B, 36.)* Anotar a largura×altura em mm. |
| **Eletroduto que SOBE / DESCE** | *(NBR-5444 5.18 a 5.21)* Extremidade do eletroduto terminando num **círculo pequeno vazado Ø 0,25 D**; **seta para cima** ao lado = sobe, **seta para baixo** = desce. Para "passa subindo/descendo", o círculo é atravessado pela linha. |
| **Diâmetro nominal** | *Mussoi:* "O diâmetro nominal deve ser indicado em milímetros (mm). O diâmetro pode ser omitido caso esteja indicado na legenda." → **Na nossa prancha, indicamos o diâmetro na coluna "Dutos (mm)" do quadro de cargas** (como o ÁLVARO fez: coluna `Dutos (mm)` com `25 mm`, `32 mm`) e omitimos na planta. |

### 1.5.1 ⭐ TRAÇOS TRANSVERSAIS — número e tipo de condutores

**É o item mais característico do desenho do Mussoi e da prancha do ÁLVARO. Reproduzir com exatidão.**

*Mussoi, Tab. 1 p. 9:* **"Cada traço representa um condutor. Indicar o número do circuito. Letra indica o comando do condutor retorno."*
*NBR-5444 5.6 a 5.9.*

Sobre um trecho de eletroduto, desenha-se um **GRUPO DE MARCAS por circuito que passa naquele trecho**. Cada marca é um traço **perpendicular ao eixo do eletroduto** (gira junto com a linha — nos trechos oblíquos as marcas ficam oblíquas), de **comprimento total 0,55 D**, atravessando a linha do eletroduto (aproximadamente metade acima, metade abaixo), traço 0,35 mm.

**Os quatro tipos de marca (geometria exata, conferida em ampliação na prancha do ÁLVARO):**

```
   FASE          NEUTRO         TERRA (PE)      RETORNO
                  ┌──            ──┬──
    │              │               │              │
 ───┼────────────  ┼────────────   ┼───────────    ┼───   ← eixo do eletroduto
    │              │               │              │
```

| Condutor | Construção |
|---|---|
| **FASE** | Traço reto simples, sem nenhum ornamento. *(NBR-5444 5.6)* |
| **NEUTRO** | Traço reto com uma **pequena barra perpendicular na EXTREMIDADE SUPERIOR, saindo apenas para UM lado** (meio-"T", forma de `Γ` ou `¬`), comprimento da barra = 0,45 × comprimento do traço. *(NBR-5444 5.7)* |
| **RETORNO** | Traço reto simples, **igual ao da fase**, distinguido **apenas pela etiqueta** `<circuito><letra>` (ex.: `2j`) escrita junto ao grupo. *(NBR-5444 5.8; Mussoi Tab. 1: "Letra indica o comando do condutor retorno")* |
| **CONDUTOR DE PROTEÇÃO (TERRA/PE)** | Traço reto com uma **barra perpendicular CENTRADA na extremidade superior**, saindo para **os dois lados** (forma de **`T`** maiúsculo), comprimento total da barra = 0,45 × comprimento do traço. *(NBR-5444 5.9)* |

**Montagem do grupo:**
- Espaçamento entre marcas do mesmo grupo: **0,25 D**.
- Espaçamento entre grupos de circuitos diferentes no mesmo trecho: **0,7 D** (folga clara).
- **Ordem canônica dentro do grupo:** `fase(s) → neutro → terra → retorno(s)`.
- Acima do grupo, centralizado, o **número do circuito entre dois hifens**: `-3-`, altura 2,5 mm.
  *NBR-5444 8.1: "o número entre dois traços [indica] o circuito correspondente".*
- Quando o grupo contiver **retorno(s)**, escrever ao lado da(s) marca(s) de retorno o código `<circuito><letra>` (ex.: `2j`, `1d`, `16p`, `2jk` para dois retornos j e k do circuito 2).

**Exemplos reais lidos na prancha do ÁLVARO:**

| O que se lê | Interpretação |
|---|---|
| `-3-` com marcas ` │  Γ  T ` | Circuito 3, **3 condutores**: fase + neutro + terra. Trecho de TUG. |
| `-2-  2j` com marcas ` │  Γ  T  │ ` | Circuito 2, **4 condutores**: fase + neutro + terra + **retorno "j"**. |
| `-5- -4- -3- -1- 1d` (quatro grupos no mesmo trecho) | Quatro circuitos (5, 4, 3 e 1) compartilhando o mesmo eletroduto; o circuito 1 leva ainda o retorno `d`. |
| `1a` com **duas** marcas simples | Trecho lâmpada→interruptor `a` do circuito 1: **fase + retorno**, sem neutro nem terra. |
| `-19-` só na entrada, seguido de 8 tomadas de piso `-19- 200VA` | Circuito 19 alimentando a bancada de 8 tomadas de piso. |

> **Limite prático:** *Mussoi §18.2, item 22:* **"Não é recomendável mais de 4 circuitos agrupados no mesmo eletroduto."**

---

## 1.6 Caixas, motores e cargas fixas

| Elemento | Construção |
|---|---|
| **Caixa de passagem/derivação NO TETO** | **Círculo vazado Ø 0,55 D**, traço 0,35 mm. Anotar dimensões em mm ao lado. *(Mussoi Anexo B p. 106; NBR-5444 5.15)* |
| **Caixa de passagem NO PISO** | **Quadrado vazado de lado 0,55 D**. *(NBR-5444 5.14; quadrado = piso, §4.1.4)* |
| **Caixa de passagem NA PAREDE** | **Retângulo vazado 0,75 D × 0,45 D**, lado maior encostado na parede. Anotar dimensões e, se necessário, a altura. *(NBR-5444 5.16)* |
| **MOTOR elétrico** | **Círculo vazado de diâmetro 1,0 D com a letra `M` maiúscula centrada** (altura 0,55 D). Para motor trifásico, escrever `3~` sob o `M` ou `M 3~`. Anotar ao lado: potência (cv/kW), tensão, `In`. *(NBR-5444 10.2 "Motor. Indicar as características nominais"; §4.1.4: "o quadrado representa … conversor de energia (motor elétrico)")* ⚠ **Divergência interna da própria NBR-5444** entre §4.1.4 (quadrado) e a Tabela 7 (círculo com M) — **adotar o círculo com `M`**, que é a prática universal e a usada em diagramas unifilares industriais. |
| **Máquina/equipamento na planta (footprint)** | Como faz o ÁLVARO para M1/M2/M3: **retângulo com contorno duplo** (moldura interna afastada 0,1× da externa), preenchido em **rosa**, com o rótulo `M1`, `M2`, `M3` em letras grandes (7 mm) centradas. É a projeção física da máquina no piso, desenhada **em escala**. |
| **CHUVEIRO elétrico** | Tomada **alta cheia de preto** (TUE) + anotação `-14- / 5000W`. Símbolo hidráulico do chuveiro (círculo de Ø 0,5 D com raios curtos divergentes para baixo) pode ser desenhado em cinza como referência arquitetônica. |
| **AQUECEDOR / boiler** | Tomada **alta cheia** (TUE) + anotação em **W** + texto `AQUEC.` (2,0 mm). |
| **CONDICIONADOR DE AR** | Tomada **alta cheia** (TUE) + anotação em **W** + texto `A/C` (2,0 mm). Na tabela de circuitos, `Ar-Condicionado`, coluna TUE(W). É exatamente o padrão do ÁLVARO (circuitos 9 a 13, 2000 W cada). |
| **CAMPAINHA / cigarra** | **Semicírculo de raio 0,35 D com o lado reto para baixo** (meia-lua invertida, "sino"), vazado, com um **traço vertical curto** descendo do centro do lado reto. *(NBR-5444 9.16)* O botão de acionamento é o pulsador (§1.3 item 6). |
| **EXAUSTOR** | Círculo Ø D com **quatro pás** (quatro setores estreitos preenchidos, a 90°, partindo do centro). *(NBR-5444 8.16)* |

---

## 1.7 Símbolos de diagrama (usados nos unifilares dos quadros, §3)

*(Estes símbolos são para DIAGRAMA, não para planta — NBR-5444 nota da Tabela 4: "os símbolos de 7.1 a 7.8 são para plantas e 7.9 a 7.16 para diagramas".)*

Base: **e = altura do módulo do diagrama = 4,0 mm** no papel.

| Elemento | Construção geométrica |
|---|---|
| **DISJUNTOR termomagnético (estilo ÁLVARO)** | Dois **círculos vazados Ø 0,45 e** sobre a linha horizontal do ramal, afastados de **2,2 e** (são os terminais/contatos), unidos por um **ARCO** que sai do topo do círculo esquerdo, sobe até uma flecha de **0,55 e** no meio do vão, e desce até o topo do círculo direito. No **ápice do arco**, um **traço vertical curto (0,45 e)** cruzando o arco (elemento de disparo). **Corrente nominal escrita acima do ápice** (`10A`, `20A`, `60A`), altura 2,5 mm. |
| **DR / DDR (interruptor diferencial-residual)** | O ÁLVARO **não desenha um bloco separado**: escreve a sigla **`DDR`** logo abaixo do arco do disjuntor, entre os dois círculos, altura 2,5 mm — indicando disjuntor+DR no mesmo dispositivo. A sensibilidade (`30mA`, `300mA`) vai na coluna "Proteção DR" do quadro de cargas. *(Alternativa normalizada: retângulo vazado 2 e × 1,2 e com um círculo Ø 0,7 e inscrito e a letra grega `I∆n` — **não usar**, fugiríamos do padrão do professor.)* |
| **DPS (protetor de surtos)** | **Retângulo vazado de 1,6 e × 1,2 e** com o texto `DPS` centrado (2,5 mm), ligado por cima ao ramal (através do símbolo de condutores) e por baixo ao barramento de terra. Assim está no QDG do ÁLVARO. |
| **MEDIDOR kWh** | **Círculo vazado de diâmetro 3,0 e** com o texto `kWh` centrado (altura 0,9 e), inserido em série na linha. Desenhado dentro de um **retângulo vazado maior** rotulado `Quadro de medição` (o invólucro do QM). |
| **BARRAMENTO (fase / neutro / terra)** | **Retângulo vertical estreito e CHEIO DE PRETO**, largura **0,4 e**, altura conforme o nº de derivações. Rotulado no topo com `N` (neutro), `T`/`PE` (terra), ou `R S T` (fases). As derivações saem **do lado direito** do barramento como linhas horizontais. É exatamente o desenho do QDG do ÁLVARO (barra `N` preta e barra de terra preta). |
| **ATERRAMENTO** | Do pé do barramento de terra desce uma linha vertical que termina em **três traços horizontais paralelos, centrados, decrescentes**: comprimentos **1,0 e / 0,65 e / 0,35 e**, espaçados **0,2 e** entre si. *(Símbolo IEC/NBR usual.)* |
| **Aterramento simplificado (variante do ÁLVARO)** | Em alguns pontos o ÁLVARO usa um **"T" invertido simples**: linha vertical curta terminando num único traço horizontal de 0,8 e. Aceitável para o barramento de PE. |
| **CONTATOR** | *(Mussoi §14.2, p. 50)* Bobina: **retângulo vazado 1,4 e × 0,8 e**. Contato principal: dois terminais unidos por um **traço oblíquo (45°)** com um **pequeno semicírculo aberto para baixo** no terminal fixo (contato de força NA). Rotular `K1`, `K2`… |
| **RELÉ TÉRMICO (sobrecarga)** | **Retângulo vazado 1,4 e × 0,8 e** com uma **linha em "degrau"/zigue-zague** interna (dois segmentos horizontais unidos por um vertical no meio, tocando os dois lados menores) — símbolo IEC do elemento térmico. Rotular `FT1` e a faixa de ajuste (A). *(Mussoi §14.2, p. 51: "a proteção contra sobrecargas será feita pelo relé térmico associado ao contator")* |
| **FUSÍVEL** | **Retângulo vazado 1,6 e × 0,55 e** atravessado longitudinalmente pela linha do circuito. *(NBR-5444 7.9)* |
| **Chave seccionadora** | Terminal em círculo vazado Ø 0,45 e, contato móvel como **traço oblíquo a 30°** afastando-se do terminal fixo. Com fusível → acrescentar o retângulo do fusível sobre o contato. *(NBR-5444 7.10–7.13)* |
| **Marcação de condutores no ramal (unifilar)** | Exatamente as mesmas marcas de §1.5.1 (fase `│`, neutro `Γ`, terra `T`), desenhadas **atravessando a linha horizontal do ramal**, logo após a letra da fase. Confirmado em ampliação na prancha do ÁLVARO. |
| **Fase do ramal** | **Letra maiúscula `R`, `S`, `T`** (ou `RST` para trifásico) escrita **imediatamente à esquerda das marcas de condutor**, altura 2,5 mm. |
| **Seção do condutor** | Escrita **abaixo da linha do ramal**, no trecho de saída: `1,5mm²`, `2,5mm²`, `4,0mm²`, `6,0mm²`, `16 mm²`. Altura 2,5 mm. |

---

# 2. CONVENÇÃO DE ANOTAÇÃO DOS PONTOS
### (padrão ÁLVARO — reproduzir exatamente)

## 2.1 Ponto de luz: anotação DENTRO do círculo

Este é o traço mais distintivo da prancha do ÁLVARO. O círculo do ponto de luz é dividido em **três compartimentos** e recebe **três informações**:

```
        ┌─────────────┐
        │     170     │   ← metade SUPERIOR: POTÊNCIA em W (ou VA)
        ├──────┬──────┤     — só o número, SEM unidade
        │  1   │  d   │   ← inf. ESQ: Nº DO CIRCUITO  |  inf. DIR: LETRA DE COMANDO
        └──────┴──────┘
```

**Exemplos reais lidos na prancha:**

| Anotação lida | Leitura |
|---|---|
| `170 / 1 │ d` | Ponto de luz de **170 W**, circuito **1**, comandado pelo interruptor **d** |
| `100 / 1 │ c` | 100 W, circuito 1, comando c |
| `100 / 2 │ e` | 100 W, circuito 2, comando **e** (que é um **sensor de presença**) |
| `250 / 2 │ k` | 250 W, circuito 2, comando k |
| `280 / 16 │ p` | 280 W, circuito **16** (industrial), comando p |
| `220 / 1 │ a` | 220 W, circuito 1, comando a |
| `100 / 1 │ i` (em círculo **duplo**) | **Arandela** de 100 W, circuito 1, comando **i** (uma **fotocélula**) |
| `100 / 1 │ R` | 100 W, circuito 1, comando **R** — letra maiúscula usada como comando na área industrial |

**Regras:**
1. A potência vai **sem unidade** dentro do círculo (a unidade fica implícita: W para iluminação).
2. O número do circuito **dentro do círculo NÃO leva hifens**; os hifens (`-3-`) são usados **apenas nas marcas de condutor sobre os eletrodutos**.
3. Altura de texto: **2,5 mm** (na prancha do ÁLVARO o texto interno é ligeiramente menor que a anotação externa).
4. Quando o ponto for **luminária tubular** (retângulo, §1.1.4), a anotação **não cabe dentro** — escrevê-la **fora**, em duas linhas: `-nº-` na primeira e `potência × nº lâmpadas` na segunda, mais a letra de comando ao lado.

## 2.2 Tomadas: anotação AO LADO do símbolo

Sempre **duas linhas**, centradas junto ao triângulo, altura 2,5 mm:

```
      -3-              ← nº do circuito ENTRE DOIS HIFENS
    200VA              ← potência: VA para TUG, W para TUE
      ▽
```

**Exemplos reais:** `-3- / 200VA`, `-7- / 200VA`, `-6- / 600VA`, `-19- / 200VA` (TUG) — `-10- / 2000W`, `-12- / 2000W`, `-13- / 2000W`, `-22- / 2000W` (TUE).

*Mussoi, Tab. 1 p. 9:* **"A potência aparente (VA) deve ser indicada, exceto se for de 100 VA"** e **"Se for TUE a potência ativa (W) deve ser indicada"**.
⚠ Na prancha do ÁLVARO **todas** as tomadas trazem a potência, inclusive as de 200 VA — **fazer o mesmo** (mais claro, e o professor aceitou).

Se a altura de instalação for **diferente da padronizada** (0,30 / 1,30 / 2,00 m), acrescentar uma terceira linha `h=1,10 m`.

## 2.3 Interruptores, sensores e fotocélulas

Apenas a **letra minúscula de comando** ao lado do símbolo (2,5 mm): `a`, `e`, `f`, `h`, `i`, `j`, `k`, `n`, `p`, `q`.
Interruptor de 2/3 seções: **uma letra por seção**, dispostas ao redor do círculo (o ÁLVARO escreve `p`, `q` e `R` em três posições ao redor do interruptor triplo).

## 2.4 Retornos, sobre os eletrodutos

Formato **`<nº circuito><letra(s) de comando>`**, sem hifens, escrito junto às marcas de retorno:
`1a`, `1d`, `1f`, `1h`, `2e`, `2n`, `2j`, `16p`, `15q` — e **`2jk`** quando dois retornos (j e k) do circuito 2 passam no mesmo trecho.

## 2.5 Seção do condutor

**Não vai na planta.** Fica **(a)** no **quadro de cargas** (coluna `Condutor (mm²)`) e **(b)** **abaixo de cada ramal no diagrama unifilar** (`1,5mm²`, `2,5mm²`, `4,0mm²`).
*Mussoi §18.2, item 19:* "A seção dos condutores de cada circuito terminal deve estar indicada no quadro de cargas **ou, quando puder haver dúvidas, diretamente na planta baixa**."
*Mussoi, Tab. 1:* "A bitola pode ser omitida caso esteja indicada na legenda."
→ **Adotar: seção só na tabela e no unifilar** (idêntico ao ÁLVARO). Idem para o **diâmetro do eletroduto** (coluna `Dutos (mm)`).

## 2.6 Resumo — o que vai onde

| Informação | Onde aparece |
|---|---|
| Potência do ponto de luz | **dentro** do círculo (metade superior) |
| Nº do circuito do ponto de luz | **dentro** do círculo (quadrante inf. esquerdo) |
| Letra de comando do ponto de luz | **dentro** do círculo (quadrante inf. direito) |
| Potência da tomada (VA/W) | **ao lado** do triângulo, 2ª linha |
| Nº do circuito da tomada | **ao lado** do triângulo, 1ª linha, `-n-` |
| Letra do interruptor | ao lado do círculo do interruptor |
| Nº do circuito no eletroduto | acima do grupo de marcas, `-n-` |
| Retorno no eletroduto | ao lado da marca de retorno, `1a` / `2jk` |
| Seção do condutor | quadro de cargas + unifilar |
| Diâmetro do eletroduto | quadro de cargas (coluna Dutos) |
| Fase (R/S/T) | quadro de cargas + unifilar |
| Disjuntor / DR | quadro de cargas + unifilar |

---

# 3. DIAGRAMA UNIFILAR DOS QUADROS

## 3.1 Como o Mussoi ensina (§9, Figuras 9-3 e 9-4, p. 33–34)

- **Fig. 9-3** = diagrama **multifilar** do quadro terminal trifásico: mostra fisicamente as três barras de fase (R, S, T), a barra de neutro e a barra de terra, e cada disjuntor "pinçando" a(s) fase(s) que o alimenta(m).
- **Fig. 9-4** = o **unifilar do MESMO quadro**: cada circuito vira **uma única linha horizontal**, com a fase indicada por **letra** (R, S ou T; `S/T` para bifásico) em vez de ser desenhada.
- **Tabela 10** = o **Quadro de Cargas** correspondente. *Mussoi, p. 32:* "O Quadro de Cargas deve apresentar o **nome, número e potência de cada circuito terminal**, além da identificação da(s) **fase(s)** em que o circuito está conectado e a **seção transversal (bitola)** dos condutores, a **capacidade dos disjuntores e dispositivos DR** e o **diâmetro dos eletrodutos**."
- *Mussoi §18.2, item 25:* **"Desenhar na planta baixa o diagrama esquemático unifilar (ou multifilar) dos quadros elétricos com os respectivos circuitos terminais, identificando o dimensionamento dos condutores, proteções e eletrodutos."**
- Reserva obrigatória (§9, p. 32): 7 a 12 circuitos → **3 reservas**; 13 a 30 circuitos → **4 reservas**.

## 3.2 Estrutura gráfica do unifilar do ÁLVARO (**imitar**)

A prancha do ÁLVARO tem **quatro** diagramas, cada um num bloco com **faixa-título colorida** no topo (retângulo cheio da cor do quadro, texto preto centrado, ~7 mm de altura):

1. `Quadro Terminal Comercial` (faixa **azul-claro**) — 14 circuitos + 4 reservas
2. `Quadro Terminal Industrial` (faixa **verde-claro**) — 6 circuitos + 2 reservas
3. `Centro de Controle de Maquinas` (faixa **rosa**) — 3 motores + 1 reserva
4. `Quadro de distribuibuição geral` (faixa **amarelo-ocre**) — entrada, medição e QDG

### 3.2.1 Anatomia de um quadro terminal (blocos 1, 2 e 3)

```
 ┌───┐        30A
 │QTC│──○──○──────┐            ← caixa do quadro + disjuntor geral + "DDR"
 └───┘   DDR      │
                  ▐            ← BARRAMENTO VERTICAL (retângulo preto estreito)
                  ▐
                  ▐──── R ─┤Γ T─── DDR ─○⌢○─── Circuito 1. ILUM
                  ▐                       10A         1,5mm²
                  ▐
                  ▐──── S ─┤Γ T─── DDR ─○⌢○─── Circuito 2. ILUM
                  ▐                       10A         1,5mm²
                  ▐  ...
                  ▐──────── ┤Γ T─── DDR ─○⌢○─── Circuito Reserva x4
```

**Elementos, da esquerda para a direita:**

| Posição | Elemento |
|---|---|
| **(a) Extrema esquerda** | **Caixa retangular vazada** (≈ 3,5 e × 2,5 e) com a **sigla do quadro** dentro (`QTC`, `QTi`, `CCM`), **preenchida com a cor do quadro** e contorno preto. |
| **(b)** | Linha horizontal até o **disjuntor geral do quadro**: dois círculos + arco + traço no ápice; **corrente acima** (`30A`, `25A`), **`DDR` abaixo**. |
| **(c)** | **Barramento vertical**: retângulo **preto cheio**, estreito, com um pequeno "pé" em L na base. Todas as derivações saem **do lado direito**. |
| **(d) Cada linha de circuito (de cima para baixo)** | 1. **Letra da fase** (`R`, `S`, `T`; `RST` para os motores trifásicos do CCM) <br> 2. **Marcas de condutor** ` │ Γ T ` (fase, neutro, terra) atravessando a linha <br> 3. Texto **`DDR`** <br> 4. **Símbolo do disjuntor** (2 círculos + arco + traço no ápice) com a **corrente acima** (`10A`, `15A`, `20A`, `25A`) <br> 5. Linha horizontal de saída com o **nome do circuito ACIMA** (`Circuito 3. TUG`) e a **seção do condutor ABAIXO** (`2,5mm²`) |
| **(e)** | Ao final, os **circuitos reserva**: mesma linha, **sem letra de fase** e **sem corrente**, rotulados `Circuito Reserva x4`. |

**Espaçamento vertical entre linhas de circuito:** constante, ≈ **3,5 e** (≈14 mm no papel do ÁLVARO). Nomes de circuito sempre **sublinhados pela própria linha do ramal**.

### 3.2.2 Anatomia do diagrama da entrada + QDG (bloco 4)

Desenhado **na horizontal**, da esquerda para a direita:

```
 Rede
publica
   │
   ●───┤ΓT│───┌──────────────────────┐───┤ΓT│───┌─────────────────────────┐
        (4 cond.)│  80A               │             │      Quadro de Distribuição Geral    │
                 │  ○⌢○   ( kWh )     │             │                        N ▐──6,0mm²──[QTC] │
                 │  DDR               │             │  ┌─┤ΓT│─[DPS]          ▐              │
                 │        ⏚           │             │  │        ▐(terra)      ▐──4,0mm²──[QTi] │
                 │ Quadro de medição  │             │  │  ⏚      ⏚            ▐              │
                 └────────────────────┘             │  60A ○⌢○ DDR  ●16,0mm²  ▐──4,0mm²──[CCM] │
                                                    └──────────────────────────────────────┘
```

| Elemento | Descrição gráfica |
|---|---|
| **Rede pública** | Texto **girado 90°** (leitura de baixo para cima) à esquerda, junto a um **círculo vazado Ø 1,2 e** sobre um segmento vertical (poste/derivação da rede). |
| **Ramal de entrada** | Linha horizontal com o **grupo de marcas de condutor** (aqui 4 traços: 3 fases + neutro; terra separado). |
| **Quadro de medição** | **Retângulo vazado grande** rotulado `Quadro de medição` (texto **acima** do retângulo, 3,5 mm). Dentro: **disjuntor geral `80A` + `DDR`** e o **medidor `kWh`** (círculo grande) em série. Do fundo do retângulo desce o **símbolo de aterramento**. |
| **Ramal de ligação QM→QDG** | Linha com marcas de condutor. |
| **QDG** | **Retângulo grande preenchido de amarelo-ocre**, rotulado `Quadro de Distribuição Geral` (texto acima). Contém: <br>• o **DPS** (retângulo `DPS`) ligado ao vivo por cima (com marcas de condutor) e ao **barramento de terra preto** por baixo; <br>• o **disjuntor geral `60A` + `DDR`**; <br>• um **nó de derivação** (ponto preto cheio Ø 0,35 e) com a anotação `16,0 mm²`; <br>• o **barramento de neutro `N`** (retângulo preto vertical, rotulado `N` no topo) e o **barramento de terra** (idem, com aterramento na base); <br>• três **derivações** para os quadros terminais, cada uma com **marcas de condutor**, a **seção acima** (`6,0mm²`, `4,0mm²`, `4,0mm²`) e a **caixa colorida do quadro de destino** (`QTC` azul, `QTi` verde, `CCM` rosa). |

### 3.2.3 Tabela "Circuitos terminais" (quadro de cargas do ÁLVARO)

Cabeçalho em **fundo amarelo-ocre**, texto preto, negrito. Colunas, na ordem:

`Nº` | `Descrição` | `Iluminação (VA)` | `TUG (VA)` | `TUE (W)` | `Motores (VA)` | `Fase` | `Condutor (mm²)` | `Disjuntor (A)` | `Proteção DR` | `Dutos (mm)`

- A coluna `Descrição` é **colorida por tipo** (azul = comercial, verde = industrial, rosa = motor) — funciona como legenda cruzada com os unifilares.
- Células **não aplicáveis são preenchidas de cinza** (não ficam em branco) — truque de leitura muito eficaz; copiar.
- Rodapé em amarelo-ocre com: `Potência Ativa Total (W)` | `Potência instalada total (W)` | `Potência demandada Total (W)` | `ramal de alimentação` (esta última linha traz `RST | 16 mm² | 60A | 30mA | 32 mm²`).

Isso atende integralmente a Tabela 27 do Mussoi (p. 68).

---

# 4. FORMATO DA FOLHA — NBR 10068/1987

## 4.1 Dimensões da série A

| Designação | Dimensões (mm) |
|---|---|
| A0 | 841 × 1189 |
| A1 | 594 × 841 |
| **A2** | **420 × 594** |
| A3 | 297 × 420 ⚠ *(a Tabela 1 da NBR 10068/1987 imprime "295 × 420" — erro tipográfico da norma; o valor ISO 216 correto é 297 × 420)* |
| A4 | 210 × 297 |

Uso **horizontal (paisagem)** — permitido pelo item 3.1.1.3 (Figura 1 da norma). Para a nossa prancha: **A2 paisagem = 594 mm (largura) × 420 mm (altura)**.

## 4.2 Margens e quadro — NBR 10068 Tabela 2

| Formato | Margem **esquerda** (arquivamento) | Margem **direita** | Largura da linha do **quadro** (NBR 8403) |
|---|---|---|---|
| A0 | 25 | 10 | 1,4 mm |
| A1 | 25 | 10 | 1,0 mm |
| **A2** | **25** | **7** | **0,7 mm** |
| A3 | 25 | 7 | 0,5 mm |
| A4 | 25 | 7 | 0,5 mm |

- *Item 3.3.3:* **"A margem esquerda serve para ser perfurada e utilizada no arquivamento."**
- As margens **superior e inferior** adotam o mesmo valor da margem direita (Figura 6 da norma): **7 mm no A2**.

### Quadro útil do nosso A2

```
Folha:  594 × 420 mm
Quadro: canto inf. esq. (25 ; 7)   →   canto sup. dir. (587 ; 413)
Área útil de desenho: 562 × 406 mm
Linha do quadro: contínua, 0,70 mm
```

*(Sistema de coordenadas usado neste documento: origem no canto INFERIOR ESQUERDO da folha, X para a direita, Y para cima — igual ao DXF/AutoCAD.)*

## 4.3 Outros elementos (opcionais, item 3.4–3.7)

- **Marcas de centro** (item 3.4.1): quatro traços curtos nas extremidades das linhas de simetria horizontal e vertical, atravessando a margem. **Recomendado incluir.**
- **Escala métrica de referência** (3.5): régua de 100 mm mínimo, intervalos de 10 mm, largura máx. 5 mm, traço ≥ 0,5 mm, **na margem inferior, simétrica em relação à marca de centro**. **Recomendado incluir** — dá credibilidade e é barato de desenhar.
- **Sistema de malhas** (3.6) e **marcas de corte** (3.7): **dispensáveis** neste trabalho.

## 4.4 ⚠ Divergência: o ÁLVARO NÃO seguiu as margens da NBR 10068

Medindo a prancha do ÁLVARO, o quadro está a **~2,5 mm** de todos os bordos — **não há margem de arquivamento de 25 mm à esquerda**. Ele privilegiou o aproveitamento máximo da área.
**Recomendação:** cumprir a NBR 10068 (25 mm à esquerda). Não custa área significativa (562 × 406 continua sobrando) e é um item que pode ser cobrado. Se o espaço apertar, reduzir a margem esquerda é a última coisa a fazer.

---

# 5. RÓTULO (LEGENDA) — NBR 10582/1988 + NBR 10068

## 5.1 Prescrições normativas

- **Posição obrigatória** (NBR 10068, 3.2.1): **dentro do quadro, no canto INFERIOR DIREITO**, tanto em folha horizontal quanto vertical.
- **Comprimento** (NBR 10068, 3.2.3): **178 mm** nos formatos **A4, A3 e A2** (175 mm em A1/A0). A **altura é livre**.
- **Direção de leitura** (3.2.2): a mesma do desenho.
- **Nº do desenho e da revisão** (NBR 10582, 4.3.4): juntos e **abaixo, no canto direito**.

## 5.2 Campos exigidos — NBR 10582, item 4.3.2

a) designação da firma;
b) projetista/desenhista/responsável pelo conteúdo;
c) **local, data e assinatura**;
d) **nome e localização do projeto**;
e) **conteúdo do desenho**;
f) **escala** (conforme NBR 8196);
g) **número do desenho**;
h) designação da revisão;
i) indicação do método de projeção (NBR 10067);
j) **unidade utilizada** no desenho (NBR 10126).

## 5.3 O rótulo do ÁLVARO (descrição)

Retângulo no canto superior direito (**não** no inferior — ⚠ divergência), dividido em duas zonas:

- **Zona esquerda (~40 % da largura):** a **logomarca do IFSC** — malha 3×3+ de **quadrados verdes de cantos arredondados** com **um círculo vermelho** substituindo o primeiro quadrado (4 linhas: 3+2+3+2 quadrados).
- **Zona direita:** quatro faixas horizontais empilhadas, cada uma com **rótulo pequeno em cima e valor maior embaixo**:
  1. `Alunos:` → *Álvaro Luiz Hart Bremm*
  2. `Unidade Curricular` → *Máquinas e instalações Elétricas*
  3. `Campus` → *IFSC – Florianópolis*
  4. dividida em duas colunas: `Data` → *05/2025* | `Professor` → *Fernando Mussoi*
- **Abaixo, atravessando toda a largura**, mais duas faixas:
  5. `Projeto:` → *Projeto de Instalações Elétricas Residencial e Industrial*
  6. `Conteudo:` → *Planta Elétrica, Quadro de Circuitos e Cargas, Esquema de Quadros Elétricos*

**Faltam** no rótulo do ÁLVARO: **escala**, **unidade**, **nº do desenho**, **assinatura**, **revisão**. Vamos incluí-los.

## 5.4 ⭐ LAYOUT PROPOSTO DO NOSSO RÓTULO

**Posição:** canto **inferior direito** do quadro. **Retângulo de 178 × 60 mm**, canto inferior esquerdo em **(409 ; 7)**, canto superior direito em **(587 ; 67)**.
Contorno externo 0,50 mm; divisórias internas 0,25 mm. Rótulos de campo em 2,5 mm; conteúdos em 3,5 mm (o título do projeto em 5 mm).

```
 x=409                                                                       x=587
 ┌──────────────┬─────────────────────────────────────────────────────────────┐ y=67
 │              │ INSTITUIÇÃO:                                                │
 │              │ IFSC – Campus Florianópolis / DAELN                         │ 12 mm
 │   LOGO       ├─────────────────────────────────────────────────────────────┤
 │   IFSC       │ UNIDADE CURRICULAR:            PROFESSOR:                   │
 │              │ Máquinas e Instalações Elétr.  Fernando Luiz Rosa Mussoi    │ 12 mm
 │  48 × 36 mm  ├─────────────────────────────────────────────────────────────┤
 │              │ ALUNO(S):                                       ASSINATURA: │
 │              │ ______________________________                  ___________ │ 12 mm
 ├──────────────┴─────────────────────────────────────────────────────────────┤
 │ PROJETO:  Projeto Elétrico Industrial Básico — Galpão 15,00 × 12,00 m      │  9 mm
 ├────────────────────────────────────────────────────────────────────────────┤
 │ CONTEÚDO: Planta Baixa Elétrica · Quadro de Cargas · Diagramas Unifilares  │  9 mm
 ├──────────┬──────────┬──────────┬──────────┬──────────┬─────────┬──────────┤
 │ ESCALA   │ UNIDADE  │ DATA     │ FOLHA    │ DESENHO  │ REV.    │ FORMATO  │  6 mm
 │ 1:50     │ metro(m) │ __/__/__ │ 1 / 1    │ EL-01    │ 00      │ A2       │
 └──────────┴──────────┴──────────┴──────────┴──────────┴─────────┴──────────┘ y=7
   x=409                                                                x=587
```

**Alturas das faixas (de cima para baixo):** 12 + 12 + 12 + 9 + 9 + 6 = **60 mm**.
**Coluna do logo:** 48 mm de largura (x = 409 → 457), abrangendo as três primeiras faixas (36 mm de altura).
**Faixa inferior:** 7 células. Larguras: 26 / 26 / 26 / 24 / 26 / 20 / 30 mm = 178 mm.

Os campos com `______` ficam **em branco para preenchimento manual** (alunos, assinatura, data), conforme pedido.

---

# 6. ESCALAS E DIVISÃO DA PRANCHA A2

## 6.1 Escalas normalizadas de redução

*(NBR 6492 / NBR 8196; confirmadas em "Desenho Arquitetônico – IFMG", Tab. 1.1)*

`1:2 · 1:5 · 1:10 · 1:20 · 1:25 · 1:50 · 1:75 · 1:100 · 1:200 · 1:250 · 1:500`

Prática consagrada em projeto elétrico predial:
- **1:50** — planta baixa elétrica de residências, salas comerciais e galpões pequenos (**padrão**).
- **1:75** — quando 1:50 não cabe na folha.
- **1:100** — plantas de grandes edificações; **perde legibilidade** onde há muita anotação de condutores.
- **1:20 / 1:25** — detalhes construtivos (quadro, caixa de passagem, entrada de energia).
- **1:200 / 1:500** — planta de situação/implantação.

## 6.2 ⭐ Cálculo para o galpão de 15,00 × 12,00 m em A2

| Escala | Planta no papel | Cabe nos 562 × 406 mm úteis? | Veredito |
|---|---|---|---|
| 1:25 | 600 × 480 mm | **NÃO** (maior que a folha) | descartada |
| **1:50** | **300 × 240 mm** | **SIM**, ocupa 53 % × 59 % da área útil | ✅ **RECOMENDADA** |
| 1:75 | 200 × 160 mm | sim, sobra muito espaço | alternativa se precisarmos de mais blocos |
| 1:100 | 150 × 120 mm | sim, mas ilegível para as marcas de condutor | descartada |

### ✅ ESCALA RECOMENDADA: **1:50**

**Justificativa:**
1. Com a planta em 300 × 240 mm restam **262 mm de largura** e **166 mm de altura** de área útil para unifilares, tabela, legenda e rótulo — folgado.
2. A densidade de anotação exigida (marcas de condutor, `-n-`, potências, letras de comando) é altíssima — veja a prancha do ÁLVARO. Em 1:100 os grupos de marcas (que ocupam ~4 mm cada) se sobrepõem e o desenho fica ilegível.
3. Em 1:50, **1 mm no papel = 5 cm reais**: uma parede de 15 cm tem 3 mm, uma porta de 0,80 m tem 16 mm — proporções corretas para desenho arquitetônico.
4. Os símbolos ficam com tamanho real coerente: ponto de luz D = 8 mm = 0,40 m; tomada L = 4,4 mm = 0,22 m.

## 6.3 ⭐ DIVISÃO PROPOSTA DA PRANCHA A2 (594 × 420 mm)

Origem no **canto inferior esquerdo da folha**; X para a direita, Y para cima. Gutter (folga) entre blocos: **4 mm**.

```
 x=0                                                                            x=594
 ┌─────────────────────────────────────────────────────────────────────────────┐ y=420
 │  ← 25 mm →                                                        ← 7 mm →  │
 │   ┌──────────────────────────────────────────┬───────────────────────────┐  │ y=413
 │   │                                          │                           │  │
 │   │            [ A1 ]                        │        [ B1 ]             │  │
 │   │      PLANTA BAIXA ELÉTRICA               │   QUADRO DE CARGAS        │  │
 │   │            esc. 1:50                     │   (Circuitos Terminais)   │  │
 │   │          380 × 282 mm                    │      178 × 133 mm         │  │
 │   │   (planta útil 300×240 centrada)         │                           │  │
 │   │                                          ├───────────────────────────┤  │ y=273
 │   │                                          │                           │  │
 │   │                                          │        [ B2 ]             │  │
 │   │                                          │   DIAGRAMA UNIFILAR       │  │
 │   │                                          │   DO QUADRO DE DISTRIB.   │  │
 │   ├──────────────────┬───────────────────────┤   (QD / QDT / CCM)        │  │
 │   │                  │                       │      178 × 205 mm         │  │
 │   │   [ A2 ]         │      [ A3 ]           │                           │  │
 │   │  LEGENDA DE      │  DIAGRAMA UNIFILAR    │                           │  │
 │   │  SÍMBOLOS        │  DA ENTRADA           │                           │  │
 │   │                  │  (Rede→QM→QDG)        ├───────────────────────────┤  │ y=67
 │   │  190 × 120 mm    │   186 × 120 mm        │        [ B3 ]             │  │
 │   │                  │                       │        RÓTULO            │  │
 │   │                  │                       │      178 × 60 mm          │  │
 │   └──────────────────┴───────────────────────┴───────────────────────────┘  │ y=7
 │                                                                             │
 └─────────────────────────────────────────────────────────────────────────────┘ y=0
 x=0    x=25          x=215  x=219          x=405  x=409                 x=587  x=594
```

### Tabela de coordenadas (mm) — usar diretamente no SVG/DXF

| Bloco | Conteúdo | Canto inf. esq. (x, y) | Canto sup. dir. (x, y) | Dimensões |
|---|---|---|---|---|
| **QUADRO** | moldura da folha (0,70 mm) | (25 ; 7) | (587 ; 413) | 562 × 406 |
| **A1** | **PLANTA BAIXA ELÉTRICA — esc. 1:50** | (25 ; 131) | (405 ; 413) | **380 × 282** |
| ↳ *planta útil* | *retângulo do galpão 15,00 × 12,00 m* | *(65 ; 155)* | *(365 ; 395)* | *300 × 240* |
| **A2** | **LEGENDA DE SÍMBOLOS** | (25 ; 7) | (215 ; 127) | **190 × 120** |
| **A3** | **UNIFILAR DA ENTRADA** (rede → QM → QDG) | (219 ; 7) | (405 ; 127) | **186 × 120** |
| **B1** | **QUADRO DE CARGAS** (tabela) | (409 ; 277) | (587 ; 413) | **178 × 136** |
| **B2** | **UNIFILAR DO QD / QDT / CCM** | (409 ; 71) | (587 ; 273) | **178 × 202** |
| **B3** | **RÓTULO** | (409 ; 7) | (587 ; 67) | **178 × 60** |

**Notas de aproveitamento:**
- **A1:** a planta de 300 × 240 fica centrada horizontalmente com **40 mm** de folga de cada lado (para cotas e chamadas) e **24 mm** abaixo / **18 mm** acima (título do bloco + cota geral). Título do bloco em **5 mm**: `PLANTA BAIXA — INSTALAÇÕES ELÉTRICAS   esc. 1:50`.
- **A2 (legenda):** 120 mm de altura ÷ 13 mm por linha = **9 linhas**, em **2 colunas** de 95 mm (símbolo 15 mm + texto 80 mm) = **até 18 símbolos**. Suficiente. Se precisarmos de mais, usar 3 colunas de 63 mm × 8 linhas = 24 símbolos.
- **A3 (unifilar da entrada):** 186 × 120 mm — comparável aos **140 × 100 mm** que o ÁLVARO usou para o mesmo diagrama. Folgado.
- **B1 (quadro de cargas):** 136 mm de altura. Cabeçalho 2 linhas × 6 mm = 12 mm; **16 linhas de circuito × 6 mm = 96 mm**; 4 linhas de totalização × 6 mm = 24 mm. Total **132 mm** ✓. Largura 178 mm ÷ 11 colunas → `Nº` 10 · `Descrição` 33 · 4 colunas de potência 16 cada (64) · `Fase` 12 · `Cond.` 16 · `Disj.` 14 · `DR` 14 · `Dutos` 15 = 178 ✓. Textos 2,0–2,5 mm.
- **B2 (unifilar do QD):** 202 mm de altura ÷ **14 mm por linha de circuito** = **14 linhas** (≈ 11 circuitos + geral + 3 reservas). Se tivermos mais circuitos, reduzir para 11 mm/linha (18 linhas) ou dividir B2 em dois sub-blocos lado a lado (89 mm cada).

### Alternativa (se o galpão exigir mais espaço de planta)
Trocar **A1** por (25 ; 7)–(405 ; 413) = **380 × 406** (planta em altura plena), mover **A2** e **A3** para a coluna B, e o rótulo continua em B3. Só recorrer a isso se a planta ficar sufocada.

---

# 7. ESPESSURAS DE LINHA E ALTURAS DE TEXTO

## 7.1 Espessuras — série NBR 8403

Série normalizada: `0,13 · 0,18 · 0,25 · 0,35 · 0,50 · 0,70 · 1,00 · 1,40 · 2,00 mm`
Regra de ouro: usar **três níveis** (grosso : médio : fino ≈ 2 : 1 : 0,7).

| Elemento | Espessura | Nível |
|---|---|---|
| **Quadro da folha (A2)** | **0,70 mm** | grosso — *NBR 10068 Tab. 2* |
| **Parede em CORTE** (alvenaria seccionada pelo plano de corte) | **0,70 mm** | grosso |
| **Contorno de blocos** (unifilares, tabela, legenda, rótulo) | **0,50 mm** | grosso |
| **ELETRODUTO** | **0,50 mm** | grosso-médio — *deve se destacar do fundo arquitetônico* |
| **Elementos em PROJEÇÃO / vista** (esquadrias, folhas de porta, arco de abertura, degraus, mobiliário, pilares não cortados) | **0,35 mm** | médio |
| **Símbolos elétricos** (círculos, triângulos, quadrados, retângulos de luminária) | **0,35 mm** | médio |
| **Marcas de condutor** (│ Γ T) | **0,35 mm** | médio |
| **Símbolos de diagrama** (disjuntor, DPS, kWh, contator) | **0,35 mm** | médio |
| **Barramentos** (retângulos pretos) | contorno 0,35 + **preenchimento sólido** | — |
| **Linhas de COTA, extensão, chamada (leader)** | **0,25 mm** | fino |
| **Hachuras, eixos, linhas auxiliares** | **0,25 mm** | fino |
| **Divisórias internas da tabela e do rótulo** | **0,25 mm** | fino |
| **Linhas tracejadas** (eletroduto no piso, elementos ocultos) | 0,50 / 0,25 conforme a categoria | — |

**Estilo do ÁLVARO:** ele usa um contraste mais suave — praticamente tudo em traço médio, com paredes e quadros em traço grosso. Manter a hierarquia acima é uma **melhoria** sobre a prancha dele, não uma divergência.

## 7.2 Alturas de texto — NBR 8402

Série normalizada: `2,5 · 3,5 · 5 · 7 · 10 · 14 · 20 mm`
Largura do traço da letra = **h/10** (escrita tipo B vertical). **2,5 mm é o mínimo absoluto.**

| Uso | Altura |
|---|---|
| Título dos blocos (`PLANTA BAIXA ELÉTRICA`, `QUADRO DE CARGAS`, `LEGENDA`) | **5,0 mm** |
| Nome do projeto no rótulo | **5,0 mm** |
| Nome dos ambientes na planta (`GALPÃO DE PRODUÇÃO`, `ESCRITÓRIO`) | **3,5 mm** |
| Siglas de quadro na planta (`QDG`, `QTi`, `CCM`) — **negrito** | **3,5 mm** |
| Subtítulos e cabeçalho de tabela | **3,5 mm** |
| Conteúdo dos campos do rótulo | **3,5 mm** |
| **Anotação dos pontos** (potência, nº circuito, letra de comando) | **2,5 mm** |
| **`-n-` sobre as marcas de condutor**, códigos de retorno (`2jk`) | **2,5 mm** |
| Corpo da tabela de circuitos, seções (`1,5mm²`), correntes (`10A`) | **2,5 mm** |
| Cotas | **2,5 mm** (nunca menos) |
| Rótulos de campo do carimbo (`ESCALA:`, `DATA:`) | **2,5 mm** |
| Área/perímetro de ambiente, notas de rodapé | **2,5 mm** |

**Fonte:** usar uma fonte técnica de traço monolinear e sem serifa (ISOCPEUR, *ISO 3098*, *osifont*, Technic ou similar). O ÁLVARO usou a família tipo AutoCAD `ISOCPEUR/RomanS` — muito característica e reconhecível. **Não usar Arial/Calibri.**
Textos **sempre horizontais**, exceto rótulos de eixos/ramais verticais, que giram **90° anti-horário** (leitura de baixo para cima) — como o `Rede publica` do ÁLVARO.

## 7.3 Cotagem (NBR 10126)

- **Unidade: metro**, com **2 casas decimais** (`4,50`), declarada no rótulo. Alternativa: centímetro sem unidade.
- Cotas gerais externas: duas linhas de cota paralelas — **cota parcial** (vãos) e **cota total** — afastadas 8 e 16 mm da face externa da parede.
- Terminação: **traço oblíquo a 45°** (padrão arquitetônico) ou seta cheia; escolher um e manter.
- Cotar: dimensões externas do galpão, vãos entre pilares, largura de portas/portões, e a **altura das tomadas fora do padrão**.
- **Não cotar** posições de pontos elétricos individualmente (a norma não exige e polui a prancha) — o ÁLVARO não cota.

---

# 8. CAMADAS (LAYERS) PARA O DXF

Convenção de nomes: `GRUPO-ELEMENTO[-SUBTIPO]`, maiúsculas, sem acento, separador hífen.
`ACI` = índice de cor do AutoCAD. Todos os objetos com `ByLayer` para cor, tipo de linha e espessura.

| # | Layer | ACI | Cor | LineType | Lineweight | Conteúdo |
|---|---|---|---|---|---|---|
| **ARQUITETURA** |
| 1 | `ARQ-PAREDE` | **8** | cinza escuro | CONTINUOUS | 0,70 | Paredes em corte (duplo traço + hachura) |
| 2 | `ARQ-PAREDE-HACHURA` | **9** | cinza claro | CONTINUOUS | 0,25 | Hachura de alvenaria em corte |
| 3 | `ARQ-ESQUADRIA` | **252** | cinza médio | CONTINUOUS | 0,35 | Portas, portões, janelas, arco de abertura |
| 4 | `ARQ-PROJECAO` | **9** | cinza claro | DASHED | 0,25 | Projeção de cobertura, vigas, elementos ocultos |
| 5 | `ARQ-EQUIPAMENTO` | **31** | laranja queimado | CONTINUOUS | 0,35 | Footprint de máquinas (M1, M2, M3), bancadas |
| 6 | `ARQ-TEXTO` | **8** | cinza escuro | CONTINUOUS | 0,25 | Nomes de ambientes, áreas |
| **ELÉTRICA — PONTOS** |
| 7 | `ELE-PONTO-LUZ` | **5** | azul | CONTINUOUS | 0,35 | Círculos de ponto de luz, arandelas, luminárias tubulares |
| 8 | `ELE-TOMADA` | **3** | verde | CONTINUOUS | 0,35 | Triângulos de TUG (baixa/média/alta/piso) |
| 9 | `ELE-TUE` | **30** | laranja | CONTINUOUS | 0,35 | Tomadas de uso específico, chuveiro, A/C, aquecedor |
| 10 | `ELE-INTERRUPTOR` | **6** | magenta | CONTINUOUS | 0,35 | Interruptores, sensor de presença, fotocélula, pulsador |
| 11 | `ELE-MOTOR` | **242** | vermelho escuro | CONTINUOUS | 0,35 | Símbolo `M`, CCM |
| 12 | `ELE-QUADRO` | **4** | ciano | CONTINUOUS | 0,50 | QM, QDG, QDT, CCM (símbolos na planta) |
| 13 | `ELE-CAIXA` | **34** | âmbar | CONTINUOUS | 0,35 | Caixas de passagem/derivação |
| **ELÉTRICA — LINHAS** |
| 14 | `ELE-ELETRODUTO-TETO` | **1** | vermelho | CONTINUOUS | 0,50 | Eletroduto embutido no teto/parede |
| 15 | `ELE-ELETRODUTO-PISO` | **1** | vermelho | DASHED | 0,50 | Eletroduto embutido no piso |
| 16 | `ELE-ELETRODUTO-APAR` | **10** | vermelho claro | CONTINUOUS | 0,70 | Eletroduto aparente / eletrocalha |
| 17 | `ELE-CONDUTOR-MARCA` | **2** | amarelo | CONTINUOUS | 0,35 | Traços transversais (fase, neutro, terra, retorno) |
| 18 | `ELE-ATERRAMENTO` | **82** | verde escuro | CONTINUOUS | 0,35 | Malha/haste/condutor de aterramento |
| **DIAGRAMAS E TABELAS** |
| 19 | `DIA-UNIFILAR` | **4** | ciano | CONTINUOUS | 0,35 | Traçado dos diagramas unifilares |
| 20 | `DIA-SIMBOLO` | **6** | magenta | CONTINUOUS | 0,35 | Disjuntor, DR, DPS, kWh, contator, relé, fusível |
| 21 | `DIA-BARRAMENTO` | **250** | cinza muito escuro | CONTINUOUS | 0,50 | Barramentos (hatch SOLID) |
| 22 | `TAB-GRADE` | **8** | cinza escuro | CONTINUOUS | 0,25 | Grade do quadro de cargas e da legenda |
| 23 | `TAB-CABECALHO` | **40** | ocre | CONTINUOUS | 0,35 | Faixas de cabeçalho (hatch SOLID) |
| **ANOTAÇÃO E FOLHA** |
| 24 | `TEXTO` | **7** | branco/preto | CONTINUOUS | 0,25 | Todo texto geral (2,5 / 3,5 mm) |
| 25 | `TEXTO-TITULO` | **7** | branco/preto | CONTINUOUS | 0,35 | Títulos de bloco (5 mm) |
| 26 | `COTAS` | **8** | cinza escuro | CONTINUOUS | 0,25 | Dimensões, linhas de chamada, leaders |
| 27 | `MOLDURA` | **7** | branco/preto | CONTINUOUS | 0,70 | Quadro da folha, marcas de centro, escala métrica |
| 28 | `ROTULO` | **7** | branco/preto | CONTINUOUS | 0,50 | Retângulo externo do carimbo |
| 29 | `ROTULO-DIV` | **8** | cinza escuro | CONTINUOUS | 0,25 | Divisórias internas do carimbo |
| 30 | `LEGENDA` | **7** | branco/preto | CONTINUOUS | 0,35 | Bloco de legenda de símbolos |
| 31 | `PREENCHIMENTO` | **142 / 92 / 12 / 42** | conforme quadro | CONTINUOUS | 0,00 | Hatches SOLID coloridos (azul QTC / verde QTi / rosa CCM / ocre QDG) — **enviar para o fundo** (`Draworder → Back`) |
| 32 | `DEFPOINTS` | **7** | — | — | — | Construção/auxiliar (não plota) |

**Regras de plotagem:**
- Todo o desenho **plota em PRETO** (CTB monocromático), exceto os hatches da layer `PREENCHIMENTO`, que mantêm cor (usar CTB com cores preservadas nesse índice, ou plotar colorido).
- Cores ACI servem para **trabalhar na tela** e mapear espessuras; o que vale no papel é a coluna Lineweight.
- Ordem de sobreposição (de trás para a frente): `PREENCHIMENTO` → `ARQ-*` → `ELE-ELETRODUTO-*` → `ELE-*` (símbolos) → `ELE-CONDUTOR-MARCA` → `TEXTO*` / `COTAS` → `MOLDURA` / `ROTULO`.
- No **SVG**, mapear cada layer para um `<g id="ELE-PONTO-LUZ" stroke-width="0.35" ...>` e usar `stroke-linecap="round"`, `stroke-linejoin="round"`, `vector-effect="non-scaling-stroke"` desligado (queremos espessura em mm reais). Definir `viewBox="0 0 594 420"` e `width="594mm" height="420mm"` — assim **1 unidade SVG = 1 mm** e todas as coordenadas deste documento entram diretamente. Atenção: no SVG o **Y cresce para baixo** — aplicar `transform="translate(0,420) scale(1,-1)"` no grupo raiz para usar as coordenadas Y deste documento sem conversão (e contra-espelhar os textos com um `scale(1,-1)` local).

---

# 9. DIVERGÊNCIAS E PONTOS EM ABERTO

## 9.1 ⚠ Interruptor paralelo (three-way) — geometria a confirmar
Na prancha do ÁLVARO, os dois interruptores que comandam o mesmo ponto de luz do corredor (ambos rotulados `h`) são desenhados como **círculos PRETOS CHEIOS, sem marca interna**, e **não constam da legenda** dele. Ora, o círculo preto cheio é, na NBR-5444 (7.6/7.7) e na Tabela 1 do Mussoi, o **botão pulsador/campainha** — há **conflito**.
**Decisão adotada:** usar o símbolo normalizado (círculo vazado atravessado por um segmento oblíquo que ultrapassa o perímetro) para o **paralelo**, reservando o círculo preto cheio para o **pulsador**, e **declarar ambos na legenda**. Se for possível confirmar com o professor, prevalece a preferência dele.

## 9.2 ⚠ Margem de arquivamento
O ÁLVARO não usou os 25 mm da margem esquerda (NBR 10068, 3.3.3). **Nós vamos usar.**

## 9.3 ⚠ Posição do rótulo
O ÁLVARO colocou o carimbo no canto **superior direito**. A NBR 10068 (3.2.1) exige **inferior direito**. **Nós vamos usar o inferior direito.**

## 9.4 ⚠ Símbolo de motor
NBR-5444 §4.1.4 diz que o **quadrado** representa "conversor de energia (motor elétrico)", mas a Tabela 7 (item 10.2) mostra o motor como **círculo**. Adotamos o **círculo com `M`**.

## 9.5 ⚠ Símbolos sem norma
**Sensor de presença**, **fotocélula**, **dimmer**, **luminária de emergência**, **CCM**, **eletroduto aparente** e **eletrocalha** não têm símbolo na Tabela 1 nem no Anexo B do Mussoi. Sensor de presença e fotocélula foram tomados **da prancha do ÁLVARO** (e o Mussoi os trata textualmente em §6, Fig. 6-11). Os demais são propostos aqui e **devem obrigatoriamente constar da legenda da prancha**.

## 9.6 Geometrias que permanecem menos certas (verificar antes de fechar o desenho)
1. **Extensão dos traços de condutor abaixo do eixo do eletroduto.** Na ampliação da prancha do ÁLVARO, as marcas de **fase** e **neutro** descem claramente abaixo da linha, enquanto as de **terra (T)** e de **retorno** parecem ficar **só acima**. Não está claro se é intencional ou artefato do bloco de CAD. **Simplificação adotada:** desenhar **todas** as marcas cruzando o eixo simetricamente (metade acima, metade abaixo). Fica legível e coerente.
2. **Direção da barrinha do NEUTRO** (`Γ` para a esquerda ou `¬` para a direita): aparece nas duas direções em pontos diferentes da prancha. **Sem significado semântico** — padronizar numa só direção (adotar barra para a **direita**, vista no sentido de leitura do trecho).
3. **Interruptor triplo**: os três raios do ÁLVARO parecem estar a 0° / 120° / 240° (um horizontal para a direita), mas a resolução não permite cravar. **Adotar 0°/120°/240°.**
4. **Luminária fluorescente/LED tubular**: o ÁLVARO **não usa** esse símbolo (toda a iluminação dele é círculo). A geometria 4D×D com linha longitudinal vem da Tabela 1 do Mussoi e da NBR-5444 8.4, mas **não pôde ser conferida visualmente** (o PDF da apostila não pôde ser rasterizado neste ambiente e os glifos não são extraíveis como texto). **Confirmar contra a p. 9 / p. 105 da apostila antes de desenhar.**
5. **Refletor/projetor (NBR-5444 8.11)** e **luminária de emergência (8.7/8.8/8.15)**: idem — geometrias reconstruídas de memória normativa, **não conferidas visualmente**.
6. **Quadro geral e de medição** (metade cheia + metade hachurada): reconstruído da NBR-5444 Tab. 3; na planta do ÁLVARO não há esse símbolo isolado (o QM aparece só no diagrama, como retângulo com kWh dentro). **Baixo risco.**

---

# 10. CHECKLIST DE EXECUÇÃO DA PRANCHA

- [ ] Folha A2 paisagem 594 × 420; quadro (25;7)–(587;413) em 0,70 mm
- [ ] Marcas de centro nas quatro margens + escala métrica de referência na margem inferior
- [ ] Blocos posicionados conforme a tabela do §6.3
- [ ] Planta em **1:50**, galpão 15,00 × 12,00 m = 300 × 240 mm, centrado em A1
- [ ] Paredes em corte 0,70; esquadrias/projeção 0,35; cotas 0,25
- [ ] Cotas gerais externas em metros, 2 decimais, 2,5 mm
- [ ] Todos os pontos de luz com **potência / circuito / letra** dentro do círculo
- [ ] Todas as tomadas com **`-n-` / potência** ao lado (VA para TUG, **W para TUE**)
- [ ] Todos os interruptores com letra minúscula; sensor de presença e fotocélula com letra
- [ ] Todos os trechos de eletroduto com **grupo de marcas por circuito** + `-n-` + código de retorno
- [ ] Nenhum eletroduto com mais de **4 circuitos** agrupados (Mussoi §18.2-22)
- [ ] Eletroduto no piso em **tracejado**
- [ ] Quadros (QDG, QDT, CCM) desenhados na planta com sigla em negrito 3,5 mm
- [ ] Diagrama unifilar da entrada: rede → QM (disjuntor+DDR+kWh+terra) → QDG (DPS + geral + barramentos N e PE + derivações com seção)
- [ ] Diagrama unifilar do QD: caixa do quadro + geral + barramento preto + uma linha por circuito (fase, marcas, DDR, disjuntor com corrente, nome do circuito acima, seção abaixo)
- [ ] **Circuitos reserva** desenhados (mín. 3 para 7–12 circuitos; 4 para 13–30)
- [ ] Quadro de cargas com as 11 colunas do §3.2.3 + rodapé de totalizações + linha do ramal de alimentação
- [ ] Legenda com **todos** os símbolos usados, inclusive os não normalizados (§9.5)
- [ ] Rótulo 178 × 60 no canto **inferior direito**, com escala, unidade, folha, nº do desenho e revisão
- [ ] Campos de identificação, assinatura e data no rótulo
- [ ] Código de cores por quadro aplicado consistentemente (planta + unifilares + tabela)
