# A1 — PREVISÃO / ESTIMATIVA DE CARGAS
## Metodologia do Prof. Fernando Luiz Rosa Mussoi (IFSC)

**Fonte primária:** MUSSOI, Fernando L. R. *Projetos de Instalações Elétricas Prediais*, 5. ed. (em elaboração), IFSC/DAELN, fev. 2024 (última atualização 13/08/2026). Citada como **(Mussoi 2024, p. XX)**.
**Fonte secundária:** ABNT NBR 5410:2004 — *Instalações elétricas de baixa tensão*. Citada como **(NBR-5410, item X.Y.Z)**.

> **Nota sobre paginação:** neste PDF a página impressa coincide exatamente com a página do PDF (offset = 0). Todas as citações abaixo usam a numeração impressa.

**Mapa dos capítulos usados:**
| Capítulo | Título | p. |
|---|---|---|
| 7 | Estimativa de carga da instalação | 22–29 |
| 7.1 | Pontos de Luz | 22–24 |
| 7.2 | Tomadas de Uso Geral (TUG) | 24–25 |
| 7.3 | Tomadas de Uso Específico (TUE) | 25 |
| 7.4 | Potência Instalada Total | 25–26 |
| 7.5 | Fator de Demanda (FD) | 26–27 |
| 7.6 | Potência Demandada | 27–28 |
| 8 | Circuitos de Distribuição e Circuitos Terminais | 30–31 |
| 9 | Quadros Elétricos e Quadro de Cargas | 31–34 |
| 18 | Elaboração do projeto elétrico | 64–68 |
| 18.1 | Levantamento preliminar das cargas (Tabela 26) | 65–66 |
| 18.2 | Quadro de cargas e circuitos terminais (Tabela 27) | 66–68 |
| 20.4 | Circuitos de distribuição (industrial) | 76–77 |
| 20.14 | Determinação de demanda de potência (industrial) | 84–92 |
| Anexo A | Projeto elétrico residencial básico (formulários em branco) | 103–104 |
| Anexo D | Exemplos de Projeto Elétrico (somente pranchas em imagem) | 109–113 |

---

# 1. ROTEIRO DE PREVISÃO DE ILUMINAÇÃO

## 1.1 Quantidade mínima de pontos de luz

Transcrição literal (Mussoi 2024, p. 22):

> "A norma NBR-5410 prescreve uma quantidade mínima de pontos de luz no teto, para cada ambiente interno:
> • Pelo menos um ponto de luz no teto, comandado por um interruptor de parede;
> • Pontos de luz na parede (arandelas) são opcionais. Se houver no banheiro, devem estar distantes, no mínimo, a 60 cm do limite do boxe."

Origem normativa: **NBR-5410, item 9.5.2.1.1** — "Em cada cômodo ou dependência deve ser previsto pelo menos um ponto de luz fixo no teto, comandado por interruptor."
*Nota 2 do mesmo item:* admite-se substituir o ponto no teto por ponto na parede em espaços sob escada, depósitos, despensas, lavabos e varandas de pequenas dimensões, quando a colocação no teto for de difícil execução ou não conveniente.

## 1.2 Critério de potência mínima (REGRA DE OURO)

Transcrição literal (Mussoi 2024, p. 22–23):

> "Segundo a NBR-5410, a estimativa da carga de iluminação deve ser feita em função da área interna de cada ambiente:
> • **Área até 6 m²: atribuir um mínimo de 100 VA ao ambiente;**
> • **Área superior a 6 m²: atribuir um mínimo de 100 VA aos primeiros 6 m², acrescidos de 60 VA para cada aumento de 4 m² inteiros;**"

Origem normativa idêntica: **NBR-5410, item 9.5.2.1.2**, alíneas a) e b) — texto literal da norma:
> "a) em cômodos ou dependências com área igual ou inferior a 6 m², deve ser prevista uma carga mínima de 100 VA;
> b) em cômodo ou dependências com área superior a 6 m², deve ser prevista uma carga mínima de 100 VA para os primeiros 6 m², acrescida de 60 VA para cada aumento de 4 m² inteiros."

**Fórmula operacional:**

```
Se A ≤ 6 m²   →  P_ilum,min = 100 VA
Se A >  6 m²   →  P_ilum,min = 100 + 60 · ⌊(A − 6) / 4⌋      [VA]
```
onde `⌊ ⌋` é a parte inteira (só contam os **4 m² INTEIROS** excedentes — frações são desprezadas).

## 1.3 Potência normativa × potência real das luminárias

Transcrição literal (Mussoi 2024, p. 23):

> "Os valores correspondem à potência prevista dos pontos de iluminação para efeito de **dimensionamento dos circuitos**, e **não necessariamente à potência nominal das lâmpadas que serão utilizadas**. Os pontos de iluminação devem estar uniformemente distribuídos no ambiente. A NBR-5410 não estabelece critérios para iluminação de áreas externas em residências, ficando a decisão por conta do projetista e do cliente."

Confirmado pela **NOTA do item 9.5.2.1.2 da NBR-5410**: "Os valores apurados correspondem à potência destinada a iluminação para efeito de dimensionamento dos circuitos, e não necessariamente à potência nominal das lâmpadas."

**Exemplos resolvidos pelo próprio Mussoi (p. 23):**
> "Uma sala com área de 11 m² terá prevista uma carga de iluminação de 160 VA, ou seja, 100 VA para os primeiros 6 m² e 60 VA para os 5 m² restantes (4 m² inteiros + 1 m²). Um dormitório com área de 9 m² terá prevista uma carga de iluminação de 100 VA, pois aos primeiros 6 m² são atribuídos 100 VA, mas os 3 m² restantes não completam os 4 m² necessários para atribuir mais 60 VA."

## 1.4 Critério alternativo: Densidade de Potência de Iluminação (VA/m²)

(Mussoi 2024, p. 23) — "A estimativa preliminar de carga para iluminação também pode ser feita pela Densidade de Potência de Iluminação (VA/m²) [...] **desde que a potência estimada atenda às prescrições mínimas da NBR-5410**, anteriormente citadas."

**Tabela 5 — Valores de referência para a Densidade de Potência de Iluminação (Mussoi 2024, p. 23)**
*Fonte: LABEEE/UFSC. Relatório técnico do método de avaliação do sistema de iluminação do RTQ-C (2012).*

| Tipo de Local | Densidade de Potência de Iluminação (VA/m²) |
|---|---|
| **Residências** | |
| Salas e Escritórios | 10–12 |
| Dormitórios | 4 |
| Copas e Cozinhas | 10 |
| Banheiros e outras dependências | 6–10 |
| **Diversos** | |
| Escritórios e Salas de Aula | 12–14 |
| Lojas e estabelecimentos comerciais | 9–18 |
| Restaurantes, Refeitórios, Bares e Hotéis (conforme ambiente) | 7–14 |
| Salas de Espera e Áreas de Convivência | 8 |
| **Sala de máquinas e equipamentos** | **6** |
| Bancos e Bibliotecas | 8–18 |
| Igrejas e Templos (conforme ambiente) | 7–16 |
| Laboratórios (conforme atividade) | 13–20 |
| **Corredores, Escadarias, Áreas de Circulação e Vestiários** | **7–8** |
| **Armazéns, Depósitos e Almoxarifados (conforme atividade)** | **7–10** |
| **Lavanderias e oficinas** | **6** |
| Museus, Exposições e Galerias de Arte | 11–15 |
| Auditórios, cinemas e teatros (Plateia) | 8–26 |
| Hospitais (conforme ambiente) | 7–25 |
| Garagens | 2 |
| Ginásios e Academias (conforme ambiente) | 7–32 |
| Terminais de Transporte (conforme ambiente) | 4–12 |

**Exemplo do Mussoi com o conflito entre os dois critérios (p. 23–24):**
> "Dormitório de 10 m² em uma residência: segundo a Tabela 5, deve ter uma densidade de carga de iluminação de 4 VA/m². Pelo critério da densidade de carga esse dormitório terá uma carga de iluminação estimada em 10 m² × 4 VA/m², ou seja, um total de 40 W. Entretanto, pela norma NBR-5410 esse dormitório deverá ter uma carga não inferior a 160 VA (6 m² + 4 m² → 100 VA + 60 VA). **Nesse caso, para a estimativa de carga utiliza-se o valor determinado pela norma.**"

**Exemplo comercial (p. 24):**
> "Sala de aula de 30 m²: segundo a Tabela 5, deve ter uma densidade de carga de iluminação entre 12 e 14 VA/m². Assim a potência prevista deverá ser entre 30 m² × 12 VA/m² e 30 m² × 14 VA/m², ou seja, entre 360 e 420 VA para o sistema de iluminação. Essa potência deverá ser uniformemente distribuída em vários pontos de luz no teto."

**Regra prática consolidada:** adota-se **sempre o MAIOR** entre (a) mínimo da NBR-5410 (§1.2) e (b) densidade × área (Tabela 5).

## 1.5 Projeto luminotécnico e relação lm/m²

(Mussoi 2024, p. 24):
> "No caso de escritórios e estabelecimentos comerciais, institucionais e industriais deve ser feito o **Projeto Luminotécnico**, especialmente se a iluminação for fluorescente ou usar outros tipos de lâmpadas de descarga (vapor de mercúrio ou de sódio). A norma NBR-5413 trata da Iluminação de Interiores e apresenta as prescrições quanto às cargas de iluminação, indicando o nível de iluminamento para os diversos tipos de locais.
> **Observação: O projeto luminotécnico não está no escopo deste material didático.**"

> **RELAÇÃO lm/m² (lúmens por metro quadrado): NÃO LOCALIZADO NA APOSTILA.** Varredura de texto completo do PDF por "lm", "lúmen", "lux", "iluminância", "iluminamento", "8995" não retornou nenhuma tabela ou fórmula de fluxo luminoso. A apostila apenas remete à **NBR-5413** (Iluminação de Interiores) — hoje substituída pela **ABNT NBR ISO/CIE 8995-1:2013**, item 5 e Tabela 1 (níveis de iluminância mantida, em lux, por tipo de tarefa/ambiente) — e declara o projeto luminotécnico fora de escopo. Fonte normativa alternativa a ser usada se o projeto exigir: **NBR-5410, item 4.2.1.2.2 a)** — "as cargas de iluminação devem ser determinadas como resultado da aplicação da ABNT NBR 5413".

## 1.6 Iluminação a descarga (fluorescente / reator) — tratamento industrial

**NBR-5410, item 4.2.1.2.2 b):** "para os aparelhos fixos de iluminação a descarga, a potência nominal a ser considerada deve incluir a **potência das lâmpadas, as perdas e o fator de potência dos equipamentos auxiliares**."

(Mussoi 2024, p. 85, §20.14.2):
> "Tratando-se de projeto de iluminação utilizando lâmpadas à descarga, é conveniente admitir um **fator de multiplicação sobre a potência nominal das lâmpadas**, a fim de compensar as perdas próprias do reator e as correntes harmônicas resultantes. **Esse fator pode ser considerado igual a 1,8** (para reatores eletrônicos de baixo fator de potência, acrescido da corrente de alto conteúdo harmônico e da corrente obtida considerando o rendimento da lâmpada) ou outro valor inferior, em conformidade com a especificação do fabricante dos aparelhos. Alternativamente, pode-se determinar a potência absorvida pelo conjunto lâmpada-reator considerando-se a potência nominal da lâmpada (W), a perda ôhmica nominal do reator (W), o fator de potência do reator e o **rendimento médio do conjunto lâmpada-reator no valor médio de 0,85**."

Fórmulas industriais (Mussoi 2024, p. 85):
```
D_ilum = Σ (n · P_i) · fd_i                            [W]
I_ilum = Σ [ (n · P_i) / (N_F · V_f · fp_i) ] · fd_i   [A por fase]
```
- `n` = número de lâmpadas do grupo; `P_i` = potência de cada lâmpada (W, já somada a perda do reator);
- `fp_i` = fator de potência das lâmpadas; `fd_i` = fator de demanda da iluminação;
- `N_F` = número de fases do circuito; `V_f` = tensão de fase (V).

> **Observação de fator de demanda (Mussoi 2024, p. 86):** "Para instalações industriais, o fator de demanda para iluminação pode ser considerado unitário (FD = 1). Nas instalações comerciais e escritórios, o fator de demanda para iluminação pode ser considerado FD = 1 para os primeiros 20 kW e FD = 0,7 para o excedente de potência."

---

# 2. ROTEIRO DE PREVISÃO DE TUG (TOMADAS DE USO GERAL)

## 2.1 Definição

(Mussoi 2024, p. 24): "As Tomadas de Uso Geral (TUG) são os pontos utilizados para a conexão de diversos equipamentos eletroeletrônicos." Padrão de pinos: **NBR-14136/2002** (3 pinos — fase, neutro e terra), níveis de 10 A e 20 A (Mussoi 2024, p. 18 e p. 24, Figura 6-4).

## 2.2 QUANTIDADE MÍNIMA POR TIPO DE AMBIENTE — transcrição literal

(Mussoi 2024, p. 24):

> "A norma NBR-5410 prescreve uma quantidade mínima de tomadas de uso geral (TUG):
> • **Área até 6 m²: no mínimo uma tomada;**
> • **Área superior a 6 m²: no mínimo uma tomada para cada 5 m ou fração de perímetro;**
> • **Cozinhas, copas, áreas de serviço e locais semelhantes: no mínimo uma tomada para cada 3,5 m ou fração de perímetro, independente da área. Pelo menos duas TUG devem ser posicionadas acima da bancada da pia;**
> • **Banheiros e lavabos: no mínimo uma tomada de altura média junto ao lavatório, a uma distância mínima de 60 cm do limite do boxe;**
> • **Garagens, varandas, halls, escadarias, subsolos e sótãos: no mínimo uma tomada;**
> • **Salas comerciais até 40 m²: uma tomada para cada 3 m de perímetro ou fração, ou uma tomada para cada 4 m² ou fração. O maior dos dois;**
> • **Salas comerciais acima de 40 m²: 10 tomadas para os primeiros 40 m², mais uma tomada para cada 10 m² ou fração.**
> • **Lojas: uma tomada para cada 30 m² ou fração, além das específicas para lâmpadas de vitrines e demonstradores.**"

> "**Atenção:** O posicionamento das tomadas deve ser feito, preferencialmente, em função da provável localização dos pontos de utilização, porém devem estar espaçadas no ambiente de forma mais uniforme possível." (p. 25)

### 2.2.1 Regra específica INDUSTRIAL (§20.14.3)

(Mussoi 2024, p. 86):
> "Nos projetos de instalações elétricas industriais deve-se prever:
> • **No mínimo um ponto de tomada de uso geral (TUG) com potência igual ou superior a 1000 VA em salas de manutenção e salas de equipamentos, tais como casas de máquinas, salas de bombas, barriletes e locais similares;**
> • **Nos ambientes de produção e nos escritórios devem ser previstas TUG conforme as prescrições da NBR 5410. Nos ambientes até 40 m² atribui-se uma TUG para cada 3 m de perímetro ou fração, ou uma TUG para cada 4 m² ou fração (o maior dos dois). Nos ambientes acima de 40 m² atribuem-se 10 TUG para os primeiros 40 m², mais uma TUG para cada 10 m² ou fração.**
> • [...]
> • **Os pontos de tomada destinados à alimentação de mais de 1 (um) equipamentos devem ser providos de uma determinada quantidade de tomadas adequada ao número de equipamentos a serem utilizados.**"

Origem normativa da regra dos 1000 VA: **NBR-5410, item 4.2.1.2.3 b)** — "em halls de serviço, salas de manutenção e salas de equipamentos, tais como casas de máquinas, salas de bombas, barriletes e locais análogos, deve ser previsto no mínimo um ponto de tomada de uso geral. Aos circuitos terminais respectivos deve ser atribuída uma potência de no mínimo 1000 VA".

## 2.3 POTÊNCIA A ATRIBUIR A CADA TUG — transcrição literal

(Mussoi 2024, p. 24):

> "A norma NBR-5410 prescreve uma potência mínima para previsão da carga das tomadas de uso geral (TUG):
> • **Banheiros, Cozinhas, Copas, Áreas de Serviço, Lavanderias e locais semelhantes: atribuir no mínimo 600 VA por tomada para as três primeiras, e atribuir 100 VA para restantes, considerando separadamente cada ambiente desse tipo;**
> • **Outros ambientes: atribuir no mínimo 100 VA por tomada;**
> • **Instalações Comerciais: atribuir no mínimo 200 VA por tomada.**"

**⚠ DIVERGÊNCIA / SIMPLIFICAÇÃO em relação à NBR-5410 — ver §9.**
A NBR-5410, item **9.5.2.2.2 a)**, tem uma segunda parte que Mussoi **omite**:
> "a) em banheiros, cozinhas, copas, copas-cozinhas, áreas de serviço, lavanderias e locais análogos, no mínimo 600 VA por ponto de tomada, **até três pontos**, e 100 VA por ponto para os excedentes, considerando-se cada um desses ambientes separadamente. **Quando o total de tomadas no conjunto desses ambientes for superior a seis pontos, admite-se que o critério de atribuição de potências seja de no mínimo 600 VA por ponto de tomada, até dois pontos, e 100 VA por ponto para os excedentes**, sempre considerando cada um dos ambientes separadamente;
> b) nos demais cômodos ou dependências, no mínimo 100 VA por ponto de tomada."

O valor de **200 VA por tomada em instalações comerciais NÃO consta da NBR-5410** (que trata apenas de locais de habitação em 9.5.2). É um critério de prática de projeto adotado por Mussoi; ele é usado consistentemente nos exemplos industriais do §20.14.6 (p. 88–91), onde todas as TUG — administrativas e de produção — são de 200 VA.

## 2.4 Cálculo da demanda das TUG (industrial, §20.14.3)

(Mussoi 2024, p. 86–87):
```
D_TUG = Σ (S_TUG · fp_TUG) · fd_TUG                    [W]
I_TUG = Σ [ S_TUG / (N_F · V_f) ] · fd_TUG             [A por fase]
```
- `S_TUG` = potência aparente de cada TUG (VA); `fp_TUG` = fator de potência (0,8 — ver §4);
- `fd_TUG` = fator de demanda das TUG.

> "Para instalações industriais, o fator de demanda para TUG pode ser considerado unitário (FD = 1). Nas instalações comerciais e escritórios, o fator de demanda para TUG pode ser considerado FD = 1 para os primeiros 20 kW e FD = 0,7 para o excedente de potência." (p. 86)

---

# 3. ROTEIRO DE PREVISÃO DE TUE (TOMADAS DE USO ESPECÍFICO)

## 3.1 Definição e identificação — transcrição literal

(Mussoi 2024, p. 25):

> "As Tomadas de Uso Específico (TUE) são alimentadas por **circuitos terminais exclusivos** destinados à conexão de **apenas um equipamento fixo ou estacionário**. Requer uma TUE em circuito terminal próprio cada um dos seguintes equipamentos:
> • **Chuveiros e duchas elétricas;**
> • **Torneiras elétricas e aquecedores de água;**
> • **Aparelhos de ar-condicionado;**
> • **Fornos elétricos;**
> • **Fogões elétricos e cooktops de indução;**
> • **Máquinas de lavar roupas/louças e secadoras;**
> • **Motores elétricos (portões, bombas etc.)**"

> "**Além desses, todo aparelho de utilização com corrente nominal superior a 10 A requer uma TUE alimentada por um circuito terminal exclusivo.**"

Origem normativa: **NBR-5410, item 9.5.3.1** — "Todo ponto de utilização previsto para alimentar, de modo exclusivo ou virtualmente dedicado, equipamento **com corrente nominal superior a 10 A** deve constituir um circuito independente."

## 3.2 Potência a atribuir, quantidade e posição — transcrição literal

(Mussoi 2024, p. 25):

> "A norma NBR-5410 também estabelece que:
> • **Deve ser atribuída à TUE, no mínimo, a potência nominal do aparelho de utilização a ela destinado;**
> • **A quantidade de TUE depende do número de aparelhos de utilização que as requeiram;**
> • **Cada TUE deve estar o mais próximo possível do aparelho de utilização a ser acionado, ou no máximo a 1,5 m de distância.**"

> "**Atenção:** o número e os locais onde serão instaladas as TUE deverão ser criteriosamente definidos, de forma a assegurar conforto e segurança ao usuário."

## 3.3 Quando a potência exata não é conhecida (§20.14.3, industrial)

(Mussoi 2024, p. 86):
> "Quando for previsto um ponto de tomada de uso específico (TUE), deve-se atribuir uma potência igual à potência nominal do equipamento que deve utilizar o respectivo ponto de tomada. Quando não for possível conhecer a potência exata do equipamento a ser ligado nesse ponto de tomada, devem ser adotados os seguintes critérios:
> o **Atribuir ao ponto de tomada a potência nominal do equipamento;**
> o **Alternativamente, pode ser atribuída ao ponto de tomada a capacidade do circuito projetado, a partir da tensão do circuito e da corrente de projeto;**
> o **Os pontos de tomada de uso específico devem ser localizados, no máximo, a 1,5 m do ponto onde está prevista a localização dos respectivos equipamentos;**"

Origem normativa: **NBR-5410, itens 4.2.1.2.3 c), d) e e)** (texto literal reproduzido acima em §2.2.1).

## 3.4 Exceção importante: aquecedor de água

**NBR-5410, item 9.5.2.3:** "A conexão do aquecedor elétrico de água ao ponto de utilização deve ser **direta, sem uso de tomada de corrente**." (Ou seja: caixa de ligação, não tomada — mas o circuito terminal continua exclusivo.)
Confirmação em Mussoi (2024, p. 16): "Alguns equipamentos em pontos de utilização específicos não devem ser alimentados por tomadas de corrente, mas por uma **caixa de ligação fechada**, onde os condutores são diretamente conectados a um circuito terminal."

## 3.5 Demanda das TUE (§20.14.3)

(Mussoi 2024, p. 87):
```
D_TUE = Σ (P_TUE) · fd_TUE                              [W]
I_TUE = Σ [ P_TUE / (N_F · V_f · fp_TUE) ] · fd_TUE     [A por fase]
```
> "os fatores de demanda da Tabela 8 também podem ser aplicados para as TUE nas instalações comerciais e industriais. Entretanto, **não se deve confundir as TUE disponíveis para uso eventual na área industrial com os circuitos exclusivos das máquinas utilizadas nos processos produtivos**, os quais requerem uma análise cautelosa dos fatores de demanda." (p. 27 e p. 87)

---

# 4. POTÊNCIA INSTALADA TOTAL — W × VA e fator de potência

## 4.1 Definição (Mussoi 2024, p. 25)

> "A potência instalada total, carga instalada total ou potência nominal de uma instalação, de um setor de utilização ou de um circuito elétrico é a **soma total das potências previstas para os pontos de utilização** a eles pertencentes. Para determinação da potência instalada é necessário que se conheça a **potência ativa nominal prevista (Pn)** de cada ponto de utilização. Para os pontos de utilização em que são conhecidas as potências aparentes (S), deve-se utilizar o fator de potência (cosφ) para determinar a potência ativa nominal:"

```
Pn = Sn · cosφ                         (Mussoi 2024, p. 25)

P_inst = Σ Pn                          (Mussoi 2024, p. 26)
```

## 4.2 Fatores de potência a adotar quando não se conhece o valor exato

Transcrição literal (Mussoi 2024, p. 25):

> "No projeto de instalações elétricas residenciais básicas, caso não se conheça o valor exato, utiliza-se um fator de potência aproximado para os pontos de utilização:
> • **Pontos de Iluminação fluorescente ou LED: cosφ = 0,7;**
> • **TUG: cosφ = 0,8;**
> • **TUE: adotar o fator de potência (cosφ) próprio do aparelho.**"

Esses são exatamente os fatores usados nas notas de rodapé da **Tabela 10** (Quadro de Cargas, p. 33): "(1) Fator de Potência considerado: 0,7; (2) Fator de Potência considerado 0,8".

## 4.3 Tabela 6 — Valores típicos do fator de potência (Mussoi 2024, p. 26)
*Fonte: adaptado de Prysmian, 2010.*

| Equipamento | Fator de Potência (cosφ) |
|---|---|
| **Iluminação** | |
| Lâmpadas Incandescentes | 1,0 |
| Lâmpadas LED e fluorescentes compactas | 0,5 ~ 0,7 |
| Lâmpadas Mistas | ~1,0 |
| Vapor de Sódio baixa pressão: 8 a 180 W | 0,85 |
| **Aparelhos de iluminação BAIXO fator de potência** | |
| Fluorescente com starter: 18 a 65 W | 0,5 |
| Fluorescente partida rápida: 20 a 110 W | 0,5 |
| Vapor de Mercúrio: 50 a 1000 W / 220 V | 0,5 |
| Vapor de Sódio alta pressão: 70 a 1000 W | 0,4 |
| Iodeto Metálico | 0,6 |
| **Aparelhos de iluminação ALTO fator de potência** | |
| Fluorescente com starter: 18 a 65 W | 0,85 |
| Fluorescente partida rápida: 20 a 110 W | 0,85 |
| Vapor de Mercúrio: 50 a 1000 W / 220 V | 0,85 |
| Vapor de Sódio alta pressão: 70 a 1000 W | 0,85 |
| Iodeto Metálico | 0,85 |
| **Motores de Indução Trifásicos** | |
| Até 600 W | 0,5 |
| De 1 a 4 CV | 0,75 |
| De 5 a 50 CV | 0,85 |
| Acima de 50 CV | 0,9 |
| **Aquecimento** | |
| Resistivo | 1,0 |

## 4.4 Regra W × VA — resumo operacional

| Grandeza | Unidade | Onde aparece |
|---|---|---|
| Potência prevista de ponto de luz | **VA** | coluna "Iluminação (VA)" do Quadro de Cargas |
| Potência prevista de TUG | **VA** | coluna "TUG (VA)" do Quadro de Cargas |
| Potência prevista de TUE | **W** (potência ativa nominal do aparelho) | coluna "TUE (W)" do Quadro de Cargas |
| Potência Ativa Total / Instalada | **W** | linha de totalização (`P = S · cosφ`) |
| Potência Demandada | **W** | linha de totalização |
| Potência Aparente Demandada | **VA** | `S_D = P_D / cosφ`, com cosφ médio usual **0,95** (p. 28) |

- (Mussoi 2024, p. 25 e Tabela 1, p. 9): na planta, para tomadas "**a potência aparente (VA) deve ser indicada, exceto se for de 100 VA**"; "**Se for TUE a potência ativa (W) deve ser indicada**".
- (Mussoi 2024, p. 84, §20.14): "Considerar a carga de qualquer equipamento de utilização na **potência nominal (declarada pelo fabricante)** ou calculada de acordo com a tensão e a corrente nominais, expressa em **VA**, ou multiplicar o resultado anterior pelo fator de potência, quando se conhecer, sendo, neste caso, a potência expressa em **W**." E: "Se a potência declarada pelo fabricante for a [potência útil] fornecida pelo equipamento de utilização, como ocorre no caso dos motores, deve-se considerar o **rendimento** do aparelho para se obter a potência absorvida."
- **Cargas com fatores de potência diferentes:** a potência aparente total NÃO é soma escalar. (Mussoi 2024, p. 90): "Como há TUE de diferentes fatores de potência, a potência aparente demandada deve ser totalizada pelas potências ativas e reativas": `S = √(ΣP² + ΣQ²)`, com `Q = P · tgφ`.
- **Rendimento de motores (Mussoi 2024, p. 69):** `Pe = (736 · cv) / (η% / 100)`; `1 cv = 736 W`.

## 4.5 Fatores de demanda (para fechar a cadeia de cálculo)

**Tabela 7 — Fator de Demanda para Pontos de Luz e TUG residenciais (Mussoi 2024, p. 27)** — *Fonte: NBR-5410:2004*

| Faixa de Potência de Iluminação + TUG (W) | FD₁ |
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

> "**Observação:** Para instalações industriais, o fator de demanda para iluminação e TUG pode ser considerado **unitário (FD = 1)**. Nas instalações comerciais e escritórios, o fator de demanda para iluminação e TUG pode ser considerado **FD = 1 para os primeiros 20 kW e FD = 0,7 para o excedente** de potência. Em casos específicos, o fator de demanda deve ser analisado cuidadosamente." (Mussoi 2024, p. 27)

**Tabela 8 — Fator de Demanda das TUE (Mussoi 2024, p. 27)** — *Fonte: Prysmian, 2006*

| Qtd TUE | FD₂ | Qtd TUE | FD₂ |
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
| 13 | 0,46 | ⋮ | ⋮ |

**Encadeamento (Mussoi 2024, p. 27–29):**
```
P_D  = (P_ILUM + P_TUG) · FD₁ + P_TUE · FD₂        [W]
S_D  = P_D / cosφ            (usualmente cosφ = 0,95)   [VA]
I_D  = S_D / (N_F · V_F)                                 [A]
I_D  = P_D / (0,95 · N_F · V_F)                          [A]
I_dim = 1,25 · I_D                                       [A]
I_cond > I_dim   e   I_disj < I_cond
```

**Fatores industriais adicionais (Mussoi 2024, p. 80–84):**
- **Tabela 29 — FD para grupos de motores em operação independente (p. 80, Mamede 2017):** 1 a 10 motores → 0,7~0,8; 11 a 20 → 0,6~0,7; 21 a 50 → 0,55~0,6; 51 a 100 → 0,5~0,6; acima de 100 → 0,45~0,55.
- **Tabela 30 — Fatores de Simultaneidade F_sim (p. 83, Mamede 2017):**

| Equipamentos | 2 | 4 | 5 | 8 | 10 | 15 | 20 | 50 |
|---|---|---|---|---|---|---|---|---|
| Motores 3/4 a 2,5 cv | 0,85 | 0,80 | 0,75 | 0,70 | 0,60 | 0,55 | 0,50 | 0,40 |
| Motores 3 a 15 cv | 0,85 | 0,80 | 0,75 | 0,75 | 0,70 | 0,65 | 0,55 | 0,45 |
| Motores 20 a 40 cv | 0,80 | 0,80 | 0,80 | 0,75 | 0,65 | 0,60 | 0,60 | 0,50 |
| Motores acima de 40 cv | 0,90 | 0,80 | 0,70 | 0,65 | 0,65 | 0,65 | 0,65 | 0,60 |
| Retificadores | 0,90 | 0,90 | 0,85 | 0,80 | 0,75 | 0,70 | 0,70 | 0,70 |
| Soldadores | 0,45 | 0,45 | 0,45 | 0,40 | 0,40 | 0,30 | 0,30 | 0,30 |
| Fornos resistivos | 1,00 | 1,00 | — | — | — | — | — | — |
| Fornos de indução | 1,00 | 1,00 | — | — | — | — | — | — |

*(Nota: no PDF a linha "Motores acima de 40 cv" traz "06,5" na coluna 15 — erro tipográfico evidente por 0,65.)*

- **Tabela 31 — Fatores de utilização F_ut (p. 84, Mamede 2017):** Fornos a resistência 1,00; Secadores/caldeiras 1,00; Fornos de indução 1,00; Motores 3/4 a 2,5 cv **0,70**; Motores 3 a 15 cv **0,83**; Motores 20 a 40 cv **0,85**; Motores (geral) **0,75**; Acima de 40 cv **0,87**; Soldadores 1,00; Retificadores 1,00; **Iluminação 1,00**; **Ar-condicionado 1,00**; **Aquecimento 1,00**.
  > "Na falta de dados mais precisos, pode ser adotado um fator de utilização igual a **0,75 para motores**, enquanto, para aparelhos de iluminação, ar-condicionado e aquecimento, o fator de utilização deve ser **unitário**." (p. 84)

**Tabela 9 — Tipo de fornecimento CELESC (Mussoi 2024, p. 28)** — *Fonte: Celesc, 2025 / Norma E-321.0001*

| Potência Demandada | Tipo de Fornecimento | Nível de tensão |
|---|---|---|
| Até 13 kW | Monofásico (2 fios) | BT 220 V |
| De 13 a 25 kW | Bifásico (3 fios) | BT 220/380 V |
| De 25 a 75 kW | Trifásico (4 fios) | BT 220/380 V |
| Acima de 75 kW | Trifásico | AT (transformador exclusivo) |

Complemento industrial (Mussoi 2024, p. 93, §20.16): carga < 75 kW → tensão secundária; carga > 75 kW e demanda contratada ≤ 2500 kW → tensão primária < 69 kV; carga > 75 kW e demanda > 2500 kW → tensão primária ≥ 69 kV.

---

# 5. DIVISÃO EM CIRCUITOS TERMINAIS (§8, p. 30–31)

## 5.1 Conceitos

(Mussoi 2024, p. 30):
> "Um circuito de uma instalação elétrica é o conjunto de componentes alimentados a partir da mesma origem e protegidos pelo mesmo dispositivo de proteção (não inclui os equipamentos de utilização). Os **Circuitos de Distribuição** alimentam os Quadros de Distribuição (QD) e Quadros Terminais (QT). A norma NBR-5410 estabelece que **cada circuito de distribuição deva alimentar um único quadro (QD ou QT)**. Os **Circuitos Terminais** alimentam os Pontos de Utilização [...]. Os circuitos terminais podem alimentar mais de um ponto de utilização, **exceto os circuitos terminais para TUE que devem possuir circuito exclusivo para cada ponto de utilização**."

## 5.2 Finalidade da divisão (p. 30)

> "A instalação elétrica de uma unidade consumidora deve ser dividida em circuitos terminais com a finalidade de:
> • Não atribuir muitos pontos de utilização a um único circuito;
> • Limitar as consequências de falhas, desligando apenas o circuito defeituoso;
> • Facilitar as inspeções, ensaios e manutenção de cada circuito;
> • Evitar perigos de uma falha geral, incluindo a iluminação, por exemplo."

> "Os circuitos terminais devem ser divididos **por função** (iluminação ou TUG ou TUE) e **por área de utilização** (social, íntima, serviço etc.) [...]. **O número de pontos de utilização em cada circuito terminal deve ser limitado pela capacidade de corrente dos condutores e da proteção desse circuito.**"

> "A norma NBR-5410 recomenda que os **circuitos de tomadas sejam separados dos circuitos de iluminação** [...]. Nas instalações alimentadas por rede bifásica ou trifásica os circuitos devem ser divididos de forma a assegurar o **melhor equilíbrio de cargas entre as fases**."

## 5.3 REGRAS NORMATIVAS DE DIVISÃO — transcrição literal (p. 30–31)

> "A norma NBR-5410 prescreve as seguintes regras para divisão dos circuitos terminais:
> • **Cada circuito terminal deve possuir condutores de fase e neutro próprios. Não é permitido o compartilhamento de condutores entre circuitos diferentes;**
> • **Os circuitos de iluminação devem ser separados dos circuitos de tomadas (TUG);**
> • **Cada tomada de uso específico (TUE) deve ser alimentada por um circuito terminal exclusivo;**
> • **Equipamentos fixos, como chuveiros, torneiras elétricas, aquecedores, motores, aparelhos de ar-condicionado etc., requerem circuitos terminais exclusivos;**
> • **O conjunto de tomadas de cozinhas, copas e áreas de serviço deve ser alimentado por um circuito terminal exclusivo;**
> • **Sempre que possível, os circuitos terminais devem ser divididos por área e tipo de utilização (dependências íntimas, dependências sociais e dependências de serviço);**
> • **Os pontos de utilização (iluminação e tomadas) devem ser agrupados de modo que a carga (potência nominal) dos circuitos terminais seja distribuída da forma mais equilibrada possível, tal que cada fase do ramal de entrada tenha aproximadamente a mesma potência demandada;**
> • **Residências devem ter, no mínimo, um circuito terminal para cada 60 m² ou fração;**
> • **Salas comerciais, lojas e escritórios devem ter, no mínimo, um circuito terminal para cada 50 m² ou fração;**"

## 5.4 RECOMENDAÇÕES PRÁTICAS — transcrição literal (p. 31)

> "**Recomendações Práticas:**
> • **Circuitos Terminais de Iluminação:** devem alimentar um conjunto de pontos de iluminação cuja somatória de potência **não exceda 2200 VA (10 A em 220 V)**. Recomenda-se **no máximo 8 pontos de utilização** em cada circuito terminal de iluminação¹. Geralmente são utilizados condutores de **1,5 mm²**, no mínimo (capacidade de 17,5 A), com **disjuntor de 15 A**;
> • **Circuitos Terminais de Tomadas de Uso Geral (TUG):** devem alimentar um conjunto de pontos de utilização cuja somatória de potência **não exceda 4400 VA (20 A em 220 V)**. Recomenda-se **no máximo 8 pontos de utilização** em cada circuito terminal de TUG. Geralmente são utilizados condutores de **2,5 mm²** no mínimo (capacidade de 24 A), com **disjuntor de 20 A**;
> • **Circuitos Terminais de Tomadas de Uso Específico (TUE):** devem alimentar **um único ponto de utilização**. São circuitos terminais obrigatórios e exclusivos para alimentar chuveiros, aquecedores, condicionadores de ar, motores e **equipamentos que operem com correntes superiores a 10 A**. Os condutores devem ser dimensionados em função da corrente nominal do equipamento a ser conectado e o disjuntor é dimensionado em função da capacidade de corrente dos condutores;"
>
> ¹ *"Recomendação da norma francesa NFC 15-100, utilizada como prática usual nas instalações brasileiras."* (nota de rodapé, p. 31)

## 5.5 Recomendações específicas para instalações INDUSTRIAIS (§20.4.1, p. 76–77)

> "• A **menor seção transversal admissível** de um condutor para circuitos terminais **de motor e de tomadas é de 2,5 mm²**;
> • A menor seção transversal admissível de um condutor para circuitos terminais **de iluminação é de 1,5 mm²**;
> • **Não devem ser utilizados condutores com seção superior a 2,5 mm² em circuitos terminais de iluminação e tomadas de uso geral**, com exceção dos circuitos de iluminação de galpões industriais;
> • Devem-se prever, quando conveniente, uma **capacidade reserva nos circuitos de distribuição** visando ao aumento futuro de novas cargas na instalação;
> • Devem-se dimensionar **circuitos de distribuição distintos para iluminação e potência**;
> • Deve-se dimensionar um **circuito de distribuição distinto para cada carga com capacidade igual ou superior a 10 A**. Também deve-se admitir um circuito individual para cada uma das seguintes cargas: chuveiro elétrico, aparelho de ar-condicionado, torneira elétrica, máquina de lavar roupa e máquina de lavar louça;
> • As **cargas devem ser distribuídas o mais uniformemente possível entre as fases**;
> • A **iluminação, de preferência, deve ser dividida em vários circuitos terminais**;
> • O **comprimento dos circuitos parciais para iluminação deve ser limitado a 30 m**. Podem ser admitidos comprimentos superiores, desde que a queda de tensão seja compatível com os valores estabelecidos pela NBR 5410."

Também (Mussoi 2024, p. 76, §20.3): "Quando um circuito terminal alimentar mais de um motor ou outras cargas, os motores devem receber **proteção de sobrecarga individual**. Neste caso, a proteção contra curtos-circuitos deve ser feita por um dispositivo único localizado no início do circuito terminal capaz de proteger os condutores de alimentação do motor de menor corrente nominal [...]"; "Quanto maior a potência de um motor alimentado por um circuito terminal individual, é recomendável que **cargas de outra natureza sejam alimentadas por outros circuitos**."

E (Mussoi 2024, p. 68, §18.2 item 22): "**Não é recomendável mais de 4 circuitos agrupados no mesmo eletroduto.**"
E (item 7 do §18.2, p. 67): "Totalizar a potência total instalada de cada circuito terminal de iluminação e das TUG e TUE. **Nos circuitos de distribuição e terminais NÃO é utilizado o fator de demanda.**"

## 5.6 Bases normativas correspondentes na NBR-5410

- **4.2.5.1** — a instalação deve ser dividida em tantos circuitos quantos necessários, cada um seccionável sem risco de realimentação inadvertida.
- **4.2.5.2** — divisão por segurança, conservação de energia, funcionais, de produção e de manutenção.
- **4.2.5.4** — "Na divisão da instalação devem ser consideradas também as necessidades futuras. As ampliações previsíveis devem se refletir não só na potência de alimentação [...] como também na **taxa de ocupação dos condutos e dos quadros de distribuição**."
- **4.2.5.5** — "Os circuitos terminais devem ser individualizados pela função dos equipamentos de utilização que alimentam. Em particular, **devem ser previstos circuitos terminais distintos para pontos de iluminação e para pontos de tomada**."
- **4.2.5.6** — "As cargas devem ser distribuídas entre as fases, de modo a obter-se o **maior equilíbrio possível**."
- **9.5.3.1** — carga com corrente nominal > 10 A → circuito independente.
- **9.5.3.2** — "Os pontos de tomada de cozinhas, copas, copas-cozinhas, áreas de serviço, lavanderias e locais análogos devem ser atendidos por **circuitos exclusivamente destinados à alimentação de tomadas desses locais**."
- **9.5.3.3** — exceção **apenas para locais de habitação**: admite-se circuito comum iluminação+tomadas se, simultaneamente: (a) I_B ≤ 16 A; (b) os pontos de iluminação não sejam todos alimentados por esse único circuito; (c) as tomadas (excluídas as de 9.5.3.2) não sejam todas alimentadas por esse único circuito. **Não se aplica a este projeto industrial/comercial.**
- **9.5.4** — todo circuito terminal deve ser protegido contra sobrecorrentes por dispositivo que assegure o **seccionamento simultâneo de todos os condutores de fase** (proteção multipolar quando houver mais de uma fase; polos apenas com alavancas acopladas não valem).

## 5.7 Reserva de circuitos nos quadros (§9, p. 32 e §20.4.3, p. 77)

Transcrição literal (Mussoi 2024, p. 32):
> "A norma NBR-5410 determina que **todo quadro elétrico de distribuição ou terminal deve ser projetado com espaço e capacidade de reserva**, tal que permita ampliações futuras, compatível com a quantidade e tipo de circuitos previstos inicialmente. A previsão de reserva de seguir os seguintes critérios:
> **Capacidade de Reserva:**
> • **Quadros com até 6 circuitos: espaço reserva para 2 circuitos, no mínimo;**
> • **Quadros de 7 a 12 circuitos: espaço reserva para 3 circuitos, no mínimo;**
> • **Quadros de 13 a 30 circuitos: espaço reserva para 4 circuitos, no mínimo;**
> • **Quadros com mais de 30 circuitos: espaço reserva mínimo de 15 % do número de circuitos.**
> • **Importante: a potência da capacidade de reserva deve ser prevista no dimensionamento dos condutores do circuito de alimentação do respectivo quadro elétrico.**"

> "**Atenção:** O dispositivo de proteção de um circuito terminal deve ser dimensionado em função da capacidade de condução de corrente do condutor desse circuito." (p. 32)

*(A mesma lista é repetida em §20.4.3, p. 77, para quadros industriais.)*

---

# 6. QUADRO DE CARGAS — COLUNAS EXATAS (§9 e §18.2)

## 6.1 O que o Quadro de Cargas deve conter (Mussoi 2024, p. 32)

> "O **Quadro de Cargas** deve apresentar o **nome, número e potência de cada circuito terminal**, além da **identificação da(s) fase(s)** em que o circuito está conectado e a **seção transversal (bitola) dos condutores**, a **capacidade dos disjuntores e dispositivos DR** e o **diâmetro dos eletrodutos**."

## 6.2 TABELA 26 — Levantamento preliminar do quadro de cargas (§18.1, Mussoi 2024, p. 66)

**Estrutura de colunas, na ordem exata:**

| Grupo | Coluna | Unidade |
|---|---|---|
| — | **Ambiente** | — |
| **Dimensões** | **Área** | m² |
| **Dimensões** | **Perímetro** | m |
| **Iluminação** | **Potência Mínima\*** | VA |
| **Iluminação** | **Potência Atribuída** | VA |
| **TUG** | **Quant. Mínima\*** | — |
| **TUG** | **Quant. Atribuída** | — |
| **TUG** | **Potência** | VA |
| **TUE** | **Quant.** | — |
| **TUE** | **Identificação** | — |
| **TUE** | **Potência** | W |

*(\*) mínima pela norma NBR-5410*

**Linhas de totalização, na ordem exata em que Mussoi as apresenta (p. 66):**
1. `Total` (por coluna)
2. `Pot Ativa Total (W)` — com as sub-colunas agrupadas em **Iluminação+TUG** e **TUE**
3. `Fator de Demanda` — idem, um para Iluminação+TUG (FD₁) e outro para TUE (FD₂)
4. `Potência Ativa Total Demandada (W)`
5. `Tensão de Alimentação (V)`
6. `Número de Fases`
7. `Potência Aparente Total Demandada (VA)`
8. `Corrente Total Demandada (A)`
9. `Corrente para dimensionamento (A)`
10. `Tipo de instalação do ramal de entrada`
11. `Condutor do ramal de entrada (tipo e mm²)`
12. `Disjuntor do ramal de entrada (A)`

> Rodapés: `(*) mínima pela norma NBR-5410` ; `(**) Norma Técnica Celesc N-321.0001` (a coluna direita das últimas linhas é rotulada **"Padrão Mínimo Celesc**\*\***"**).
> No Anexo A (p. 103) a coluna "Tipo de instalação do ramal de entrada" vem preenchida como exemplo: *"Eletroduto em alvenaria – modo 7 – tipo B1"* e a Tensão de Alimentação como *220 V*.

## 6.3 TABELA 27 / TABELA 10 — QUADRO DE CARGAS DO PROJETO (§18.2, p. 68; §9, p. 33)

**⚠ ESTA É A TABELA A REPRODUZIR NA PRANCHA.** Colunas na ordem exata (Mussoi 2024, p. 33 e p. 68):

| # | Cabeçalho da coluna | Unidade | Observação |
|---|---|---|---|
| 1 | **Circuitos Terminais — N°** | — | numeração do circuito |
| 2 | **Circuitos Terminais — Identificação** | — | nome do circuito (ex.: "Iluminação", "TUG", "Chuveiro") |
| 3 | **Iluminação** ⁽¹⁾ | **VA** | potência aparente dos pontos de luz do circuito |
| 4 | **TUG** ⁽²⁾ | **VA** | potência aparente das TUG do circuito |
| 5 | **TUE** | **W** | potência ativa da TUE do circuito |
| 6 | **Fase** | — | R / S / T ou R/S, S/T etc. (bifásico) |
| 7 | **Condutor** | **mm²** | seção transversal |
| 8 | **Disjuntor** | **A** | corrente nominal |
| 9 | **Proteção DR** | **mA** | corrente diferencial-residual de atuação |
| 10 | **Dutos** ⁽³⁾ | **mm** | diâmetro nominal do eletroduto |

**Notas de rodapé literais (Mussoi 2024, p. 33):**
> "(1) Fator de Potência considerado: 0,7;
> (2) Fator de Potência considerado 0,8;
> (3) Maior bitola requerida nos trechos do circuito;
> (4) O projetista adotou um fornecimento trifásico, embora a potência demandada exija apenas um fornecimento monofásico."

*(Na Tabela 27, p. 68, o rodapé aparece como: "(\*) maior bitola requerida no circuito".)*

**Linhas de totalização — Tabela 10 (p. 33), ordem exata:**
1. `Potência Ativa Total (W)` — três células, uma sob Iluminação, uma sob TUG, uma sob TUE
2. `Potência Ativa Instalada (W)` — célula única (soma das três)
3. `Potência Demandada (W)`
4. `Número de Fases` ⁽⁴⁾
5. `Condutores Ramal de Entrada (mm²)`
6. `Eletroduto Ramal de Entrada (mm)`
7. `Disjuntor DDR do Quadro Geral`

**Linhas de totalização — Tabela 27 (p. 68, versão enxuta em branco):**
1. `Potência Ativa Total (W)`
2. `Potência Demandada (W)`
3. `Ramal de Entrada`

*(Recomendação para nossa prancha: usar a versão completa da Tabela 10, que é a única preenchida na apostila.)*

## 6.4 Convenções gráficas ligadas ao quadro de cargas (Tabela 1, p. 9)

- Tomadas: "O número do circuito terminal correspondente deve ser indicado"; "A potência aparente (VA) deve ser indicada, **exceto se for de 100 VA**"; "**Se for TUE a potência ativa (W) deve ser indicada**"; "Alturas diferentes das padronizadas devem ser indicadas".
- Alturas padronizadas: **Tomada Baixa 0,3 m**; **Tomada Média 1,3 m**; **Tomada Alta 2,0 m** do piso acabado.
- Pontos de luz: "Número indica o circuito terminal"; "Letra minúscula indica o ponto de comando (interruptor)"; "Indicar a potência do ponto de luz [e número de lâmpadas, se fluorescente]"; "Pontos na parede devem indicar a altura".
- Quadros: "Indicar as potências totais (**ativa e aparente**)".
- Eletrodutos: "O diâmetro nominal em milímetros (mm)"; pode ser omitido se estiver na legenda.

---

# 7. TABELA DE POTÊNCIA E PONTOS MÍNIMOS — NBR-5410 (transcrição)

## 7.1 Pontos de tomada — NBR-5410, item 9.5.2.2.1 (locais de habitação)

| Dependência | Quantidade mínima de pontos de tomada | Alínea |
|---|---|---|
| **Banheiros** | pelo menos **1** ponto, próximo ao lavatório (atendidas as restrições de 9.1 — volumes do banheiro) | a) |
| **Cozinhas, copas, copas-cozinhas, áreas de serviço, cozinha-área de serviço, lavanderias e locais análogos** | no mínimo **1 ponto para cada 3,5 m ou fração de perímetro**; **acima da bancada da pia, no mínimo 2 tomadas** (no mesmo ponto ou em pontos distintos) | b) |
| **Varandas** | pelo menos **1** ponto. *NOTA:* admite-se que não seja instalado na própria varanda, mas próximo ao seu acesso, quando a varanda não comportar o ponto, quando sua área for **< 2 m²** ou sua profundidade **< 0,80 m** | c) |
| **Salas e dormitórios** | pelo menos **1 ponto para cada 5 m ou fração de perímetro**, espaçados tão uniformemente quanto possível | d) |
| **Demais cômodos/dependências — área ≤ 2,25 m²** | **1** ponto (admite-se posicioná-lo externamente ao cômodo, a até **0,80 m** no máximo de sua porta de acesso) | e) |
| **Demais cômodos/dependências — 2,25 m² < área ≤ 6 m²** | **1** ponto | e) |
| **Demais cômodos/dependências — área > 6 m²** | **1 ponto para cada 5 m ou fração de perímetro**, espaçados tão uniformemente quanto possível | e) |

Texto de abertura do item: "O número de pontos de tomada deve ser determinado **em função da destinação do local e dos equipamentos elétricos que podem ser aí utilizados**, observando-se no mínimo os seguintes critérios [...]"

## 7.2 Potências atribuíveis aos pontos de tomada — NBR-5410, item 9.5.2.2.2

> "A potência a ser atribuída a cada ponto de tomada é função dos equipamentos que ele poderá vir a alimentar e não deve ser inferior aos seguintes valores mínimos:"

| Dependência | Potência mínima por ponto de tomada |
|---|---|
| **Banheiros, cozinhas, copas, copas-cozinhas, áreas de serviço, lavanderias e locais análogos** | **600 VA** por ponto, **até três pontos**, e **100 VA** por ponto para os excedentes — **considerando-se cada um desses ambientes separadamente** |
| *(idem)* — **quando o total de tomadas no conjunto desses ambientes for superior a 6 pontos* | admite-se **600 VA até dois pontos** e **100 VA** para os excedentes, sempre considerando cada ambiente separadamente |
| **Demais cômodos ou dependências** | **100 VA** por ponto |

## 7.3 Iluminação — NBR-5410, item 9.5.2.1

| Item | Prescrição |
|---|---|
| **9.5.2.1.1** | Em cada cômodo ou dependência, **pelo menos um ponto de luz fixo no teto, comandado por interruptor** |
| **9.5.2.1.2 a)** | Área **≤ 6 m²** → carga mínima **100 VA** |
| **9.5.2.1.2 b)** | Área **> 6 m²** → **100 VA** para os primeiros 6 m², **acrescida de 60 VA para cada aumento de 4 m² inteiros** |
| **NOTA** | Os valores correspondem à potência para **dimensionamento dos circuitos**, não necessariamente à potência nominal das lâmpadas |

## 7.4 Não-habitação — NBR-5410, item 4.2.1.2.3

| Alínea | Prescrição |
|---|---|
| b) | Em **halls de serviço, salas de manutenção e salas de equipamentos** (casas de máquinas, salas de bombas, barriletes e análogos): **no mínimo 1 TUG**, atribuindo ao circuito terminal respectivo **potência mínima de 1000 VA** |
| c) | Ponto de tomada de **uso específico**: potência **igual à potência nominal do equipamento** (ou soma dos equipamentos). Se valores precisos não forem conhecidos: (i) potência do(s) equipamento(s) mais potente(s) que o ponto pode vir a alimentar, **ou** (ii) potência calculada com base na **corrente de projeto e na tensão do circuito** |
| d) | TUE localizadas **no máximo a 1,5 m** do ponto previsto para o equipamento |
| e) | Pontos destinados a alimentar mais de um equipamento: providos com **quantidade adequada de tomadas** |

> **⚠ IMPORTANTE:** a NBR-5410 **não fixa** quantidade mínima de tomadas para salas comerciais, lojas ou ambientes industriais — a seção 9.5 aplica-se apenas a **locais de habitação** (item 9.5.1). As regras de "salas comerciais até/acima de 40 m²", "lojas 1 tomada/30 m²" e "200 VA por tomada comercial" (Mussoi 2024, p. 24) são **critérios de prática de projeto** adotados por Mussoi, não texto normativo. Como o trabalho deve seguir a metodologia do professor, **adotamos os critérios da apostila**, registrando aqui a origem.

---

# 8. EXEMPLO NUMÉRICO RESOLVIDO (GABARITO)

> **Nota:** o **Anexo A (p. 103–104)** contém apenas os formulários **em branco** ("Preencher as tabelas com os mínimos prescritos na NBR-5410 e elaborar a planta elétrica"), com as TUE já indicadas (Ar Condic. 1200 W e Chuveiro 5500 W) e os ambientes Dormitório 1, Dormitório 2, Sala, Cozinha, Banheiro e Circulação. O **Anexo D (p. 109–113)** contém apenas **imagens de pranchas** de projetos de alunos, sem texto extraível. Portanto os exemplos resolvidos com números são os do **§7.6 (p. 28)**, o Quadro de Cargas preenchido da **Tabela 10 (p. 33)** e o exemplo industrial do **§20.14.6 (p. 88–91)**.

## 8.1 Exemplo A — Encadeamento completo residencial (Mussoi 2024, p. 28)

**Enunciado literal:**
> "Uma residência tem previstos 6 pontos de luz de 100 VA cada, com fator de potência 0,7; 3 TUG de 600 VA cada e 15 TUG de 100 VA cada, todas com fator de potência 0,8; uma TUE de 5500 W para chuveiro com fator de potência unitário; e duas TUE de 1000 VA para ar-condicionado com fator de potência de 0,85. Determine a potência demandada na instalação e o tipo de fornecimento."

**Solução (transcrição das contas):**

```
Potência total dos pontos de iluminação:      P = S · cosφ
   P_ILUM = 6 · (100 · 0,7) = 420 W

Potência total das TUG:
   P_TUG = 3 · (600 · 0,8) + 15 · (100 · 0,8) = 2640 W

Potência total das TUE:
   P_TUE = 5500 · 1 + 2 · (1000 · 0,85) = 7200 W

Potência total instalada:
   P_inst = P_ILUM + P_TUG + P_TUE = 420 + 2640 + 7200 = 10260 W

Fator de demanda dos pontos de iluminação e TUG (Tabela 7):
   P_ILUM + P_TUG = 3140 W  →  FD₁ = 0,66      [faixa 3000–4000]

Fator de demanda para três TUE (Tabela 8):
   FD₂ = 0,84

Potência demandada na instalação:
   P_D = (P_ILUM + P_TUG) · FD₁ + P_TUE · FD₂
   P_D = (420 + 2640) · 0,66 + 7200 · 0,84 = 8067,6 W
```
> "Portanto 8067,6 W é a potência provável de uso simultâneo na instalação. De acordo com a Tabela 9, como a potência demandada é menor que 13 kW, o fornecimento de energia deverá ser **monofásico a dois fios (fase e neutro) com tensão de 220 V**."

Continuação da cadeia (fórmulas de §7.7–7.8, p. 28–29) aplicadas a esse resultado:
```
S_D  = P_D / 0,95 = 8067,6 / 0,95 = 8492,2 VA
I_D  = S_D / (N_F · V_F) = 8492,2 / (1 · 220) = 38,6 A
I_dim = 1,25 · I_D = 1,25 · 38,6 = 48,3 A
→ escolher condutor com I_cond > 48,3 A e disjuntor com I_disj < I_cond
```
*(as três últimas linhas são a aplicação direta das fórmulas de p. 28–29; o valor numérico não é dado pela apostila neste exemplo.)*

## 8.2 Exemplo B — Quadro de Cargas preenchido (Tabela 10, Mussoi 2024, p. 33)

Quadro terminal trifásico (R, S, T), correspondente ao diagrama unifilar da Figura 9-4:

| N° | Identificação | Iluminação⁽¹⁾ (VA) | TUG⁽²⁾ (VA) | TUE (W) | Fase | Condutor (mm²) | Disjuntor (A) | Proteção DR (mA) | Dutos⁽³⁾ (mm) |
|---|---|---|---|---|---|---|---|---|---|
| 1 | Iluminação | 1140 | | | R | 1,5 | 15 | | 20 |
| 2 | Iluminação | 860 | | | T | 1,5 | 10 | | 20 |
| 3 | TUG | | 1800 | | T | 2,5 | 20 | | 25 |
| 4 | TUG | | 2000 | | R | 2,5 | 20 | | 25 |
| 5 | TUG | | 1700 | | S | 2,5 | 15 | | 25 |
| 6 | TUG | | 1300 | | T | 2,5 | 15 | | 25 |
| 7 | Chuveiro | | | 6400 | S/T | 6,0 | 30 | 30 | 32 |
| 8 | Aquecedor | | | 4400 | R/S | 4,0 | 25 | 30 | 32 |
| 9 | TUG | | 1900 | | R | 2,5 | 20 | | 25 |
| 10 | TUG | | 1400 | | S | 2,5 | 15 | | 25 |
| 11 | TUG | | 1900 | | R | 2,5 | 15 | | 25 |
| 12 | TUG | | 1800 | | R | 2,5 | 20 | | 25 |
| 13 | **Reserva** | | | | | | | | |

| Totalização | Valor |
|---|---|
| **Potência Ativa Total (W)** | Iluminação **2000** \| TUG **11040** \| TUE **10800** |
| **Potência Ativa Instalada (W)** | **23840** |
| **Potência Demandada (W)** | **13930** |
| **Número de Fases** ⁽⁴⁾ | **3** |
| **Condutores Ramal de Entrada (mm²)** | **25** |
| **Eletroduto Ramal de Entrada (mm)** | **40** |
| **Disjuntor DDR do Quadro Geral** | **70 A / 30 mA** |

**Conferência das contas (encadeamento):**
```
Iluminação:  Σ VA = 1140 + 860 = 2000 VA  →  ⚠ a apostila lança 2000 W direto
             (2000 VA · 0,7 = 1400 W — ver divergência no §9)
TUG:         Σ VA = 1800+2000+1700+1300+1900+1400+1900+1800 = 13800 VA
             13800 · 0,8 = 11040 W  ✔ confere com a tabela
TUE:         6400 + 4400 = 10800 W  ✔ (fp unitário, cargas resistivas)
P_instalada: 2000 + 11040 + 10800 = 23840 W  ✔ confere
```
**Notas de rodapé da tabela (literal):** "(1) Fator de Potência considerado: 0,7; (2) Fator de Potência considerado 0,8; (3) Maior bitola requerida nos trechos do circuito; (4) O projetista adotou um fornecimento trifásico, embora a potência demandada exija apenas um fornecimento monofásico."

**Leituras que este gabarito nos dá:**
- Iluminação: 2 circuitos, com **1140 VA e 860 VA** (abaixo do limite prático de 2200 VA), condutores 1,5 mm², disjuntores 15 A e 10 A, eletroduto 20 mm.
- TUG: 8 circuitos, todos **entre 1300 e 2000 VA** (bem abaixo dos 4400 VA), condutores 2,5 mm², disjuntores 15/20 A, eletroduto 25 mm.
- TUE: circuitos exclusivos, **bifásicos (S/T e R/S)**, com **DR de 30 mA** (chuveiro e aquecedor), condutores 6,0 e 4,0 mm², eletroduto 32 mm.
- **Circuito 13 = "Reserva"** — a reserva aparece como linha explícita no quadro.
- O balanceamento entre fases foi feito distribuindo circuitos entre R, S e T.

## 8.3 Exemplo C — INDUSTRIAL (§20.14.6, Mussoi 2024, p. 88–91) — o mais próximo deste projeto

**Enunciado (cargas):**
- Motor tipo 1: 10 CV; η 90 %; fp 0,85.
- Motor tipo 2: 20 CV; η 95 %; fp 0,90.
- CCM1: 5 motores tipo 1 + carga resistiva trifásica de 9000 W, fd = 0,85.
- CCM2: 3 motores tipo 1 e 2 motores tipo 2.
- **Administração:** 50 TUG (200 VA; fp 0,8; fd 0,9); 5 TUE (2500 W; fp 0,9; fd 1,0); 100 lâmpadas LED (20 W; fp 0,7; fd 1,0).
- **Área de produção:** 30 TUG (200 VA; fp 0,8; fd 0,9); 10 TUE (2000 VA; fp 0,8; fd 1,0) + 2 TUE trifásicas (5500 W; fp 1,0); 200 lâmpadas fluorescentes tubulares (32 W; fp 0,5; fd 1,0; potência do reator 4,8 W; fd 1,0).

**Solução (transcrição das contas relevantes para CARGAS):**

```
── ÁREA ADMINISTRATIVA ──
Iluminação:
  D_ilum_adm = Σ(n·P_i)·fd_i          = 100 · 20 · 1,0                 = 2000 W
  S_ilum_adm = Σ(n·P_i/fp_i)·fd_i     = (100 · 20 / 0,7) · 1,0         = 2857,14 VA
  I_ilum_adm = Σ[n·P_i/(N_F·V_f·fp_i)]·fd_i = 100·20/(3·220·0,7)·1,0   = 4,33 A

TUG:
  D_TUG_adm = Σ(S_TUG·fp_TUG)·fd_TUG  = 50 · 200 · 0,8 · 0,9           = 7200 W
  S_TUG_adm = Σ(S_TUG)·fd_TUG         = 50 · 200 · 0,9                 = 9000 VA
  I_TUG_adm = Σ[S_TUG/(N_F·V_f)]·fd_TUG = 50·200/(3·220) · 0,9         = 13,64 A

TUE:
  D_TUE_adm = Σ(P_TUE)·fd_TUE         = (5 · 2500) · 1,0               = 12500 W
  S_TUE_adm = Σ(P_TUE/fp_TUE)·fd_TUE  = (5 · 2500 / 0,9) · 1,0         = 13888,89 VA
  I_TUE_adm = Σ[P_TUE/(N_F·V_f·fp_TUE)]·fd_TUE = 5·2500/(3·220·0,9)·1,0 = 21,04 A

── ÁREA DE PRODUÇÃO ──
Iluminação (fluorescente 32 W + reator 4,8 W; η = 1; fp = 0,5):
  D_ilum_prod = Σ[(n·P_i)/η]·fd_i         = 200 · (32+4,8) / 1 · 1,0   = 7360 W
  S_ilum_prod = Σ[(n·P_i)/(η·fp)]·fd_i    = 200 · (32+4,8)/(1·0,5)     = 14720 VA
  I_ilum_prod = Σ[(n·P_i)/(N_F·V_f·fp_i)]·fd_i = 200·36,8/(3·220·0,5)  = 22,30 A

TUG:
  D_TUG_prod = 30 · 200 · 0,8 · 0,9                                     = 4320 W
  S_TUG_prod = 30 · 200 · 0,9                                           = 5940 VA
  I_TUG_prod = 30·200/(3·220) · 0,9                                     = 9,0 A

TUE (10 × 2000 VA @ fp 0,8  +  2 × 5500 W @ fp 1,0):
  D_TUE_prod = (10 · 2000 / 0,8)·1,0 + (2 · 5500)·1,0 = 25000 + 11000   = 36000 W
  [fp diferentes → soma vetorial;  φ(0,8) = cos⁻¹0,8 = 36,87°]
  S_TUE_prod = √(36000² + (25000·tg36,87°)²)                            = 36000,20 VA
  I_TUE_prod = S_TUE_prod/(N_F·V_f) = 36000,20/(3·220)                  = 54,55 A

── MOTORES / CCM ──
  D_mot1 = CV·736·F_ut/η = 10·736·0,83/0,90                             = 6787,55 W
  S_mot1 = CV·736·F_ut/(η·fp) = 10·736·0,83/(0,90·0,85)                 = 7985,36 VA
  I_mot1 = D_mot1/(N_F·V_f·fp) = 6787,55/(3·220·0,85)                   = 12,10 A
  D_mot2 = 20·736·0,85/0,95                                             = 13170,53 W
  S_mot2 = 20·736·0,85/(0,95·0,90)                                      = 14633,92 VA
  I_mot2 = 13170,5/(3·220·0,90)                                         = 22,17 A
  Carga resistiva: D_ce = 9000·0,85 = 7650 W ; S_ce = 7650 VA ; I_ce = 11,60 A

  D_CCM1 = (5·6787,55·0,75) + (7650·1) = 25453,31 + 7650                = 33103,31 W
  S_CCM1 = √((25453,31+7650)² + (25453,31·tg31,79°)²)                   = 36670,12 VA
  I_CCM1 = 36670,12/(3·220)                                             = 55,56 A
  D_CCM2 = (3·6787,55·0,85) + (2·13170,53·0,8) = 17308,25 + 21072,85    = 38381,10 W
  S_CCM2 = √(38381,10² + (17308,25·tg31,79° + 21072,85·tg25,84°)²)      = 43718,20 VA
  I_CCM2 = 43718,20/(3·220)                                             = 66,24 A

── QUADRO GERAL ──
  D_QG = D_CCM1 + D_CCM2 + D_ADM + D_PROD
  D_QG = 33103,31 + 38381,10 + (2000+7200+12500) + (7360+4320+36000,20)
  D_QG = 140864,61 W ≅ 141 kW

  I_tot = 55,56 + 66,24 + (4,33+13,64+21,04) + (22,30+9,0+54,55)        = 246,66 A

  S_QG   = √(D_QG² + Q_QG²)   com  Q_QG = ΣQ_i
  S_trafo = 1,25 · S_QG        (excedente de 25 % como fator de segurança)
  P_inst  = Σ P_nom            (soma das potências ativas nominais de tudo)
  FD_instalação = D_QG / P_inst
```

> **Observação importante (denominador `3` nas fórmulas):** na extração do PDF a expressão `N_F · V_f` para o caso trifásico aparece como `3 · 220`. Nas fórmulas do §19.1 (p. 70) Mussoi escreve `I_n = P_n /(√3 · V_n · cosφ)` **com tensão de linha**, mas nos exemplos do §20.14 ele usa `N_F · V_f` = **3 · V_fase** = 3 · 220 = 660. Conferindo numericamente: 6787,55/(3·220·0,85) = **12,10 A** ✔ (bate com o texto). Portanto **nos cálculos de demanda industrial usar N_F · V_fase (= 3 × 220 V)**, e não √3 × V_linha.

**Exercício proposto pelo autor (p. 92)** — calcular Q demandada em cada QD; S total demandada no QG; dimensionar o transformador com fator de segurança de 25 %; calcular o FD da instalação; dimensionar condutores e proteção do ramal de entrada e dos ramais de distribuição QG→CCM1/CCM2/ADM/PROD.

## 8.4 Roteiro-resumo do §18.1 (p. 65–66) — a ordem obrigatória das 17 etapas

1. Identificar os ambientes e determinar **área e perímetro** (planta arquitetônica).
2. Determinar **quantidade e potência aparente (VA) dos pontos de iluminação**, atendendo aos mínimos da NBR-5410 (§7.1). O critério da densidade (Tabela 5) também pode ser usado, mas deve atender ao mínimo da norma.
3. Determinar **quantidade e potência aparente (VA) das TUG**, atendendo aos mínimos (§7.2).
4. Determinar **quantidade e potência ativa (W) das TUE** e **identificar sua destinação**. A obtenção da potência ativa em W deve considerar a potência aparente (VA), o **fator de potência e o rendimento**, quando for o caso (§7.4).
5. **Totalizar** quantidade e potência de cada item (área, pontos de luz, TUG e TUE).
6. Calcular a **potência ativa total instalada (W)** de luz, TUG e TUE, usando os fatores de potência adequados (§7.4).
7. Obter **FD₁** (luz + TUG, Tabela 7) e **FD₂** (TUE, Tabela 8).
8. Calcular a **potência ativa demandada total (W)** (§7.6).
9. Determinar o **tipo de fornecimento** (tensão e nº de fases) conforme a concessionária local.
10. Calcular a **potência aparente demandada total (VA)** com fator de potência médio (§7.7).
11. Calcular a **corrente total demandada (A)**.
12. Calcular a **corrente de dimensionamento** do ramal de entrada.
13. Determinar o **tipo de instalação do ramal de entrada** (padrões da concessionária).
14. Determinar **seção transversal e tipo de condutor** do ramal de entrada.
15. Determinar a **corrente nominal do disjuntor** do ramal de entrada.

*(Numeração original da apostila vai de 1) a 17) com falhas de numeração automática nos itens 7–9; o conteúdo é o acima.)*

---

# 9. DIVERGÊNCIAS E PONTOS DE ATENÇÃO (Mussoi × NBR-5410)

| # | Ponto | Mussoi 2024 | NBR-5410 | Como tratar no projeto |
|---|---|---|---|---|
| 1 | Potência TUG em cozinha/copa/banheiro | "600 VA por tomada para as três primeiras, 100 VA para as restantes" (p. 24) — **sem a regra dos 6 pontos** | 9.5.2.2.2 a) traz a **segunda parte**: se o total no conjunto desses ambientes for **> 6 pontos**, admite-se 600 VA até **dois** pontos e 100 VA aos excedentes | Adota-se MUSSOI (3 primeiras a 600 VA), critério mais conservador |
| 2 | TUG comercial: 200 VA/tomada | p. 24 e exemplos do §20.14.6 | **Não existe** na NBR-5410 (9.5 é só habitação); prática de projeto | Adotar 200 VA (critério do professor) |
| 3 | Quantidade de TUG em salas comerciais/lojas/produção | p. 24 e p. 86 (regras dos 3 m / 4 m² / 40 m² / 30 m²) | **Não existe** na NBR-5410 | Adotar as regras da apostila |
| 4 | Salas de manutenção/equipamentos | p. 86: 1 TUG ≥ 1000 VA | **NBR-5410, 4.2.1.2.3 b)** — idêntico | Coerentes |
| 5 | Máx. 8 pontos por circuito | p. 31 — declarado como **recomendação da norma francesa NFC 15-100** | NBR-5410 **não fixa** número máximo de pontos; limita só por corrente | Usar como limite prático, citando a nota de rodapé |
| 6 | Limites 2200 VA (ilum.) e 4400 VA (TUG) | p. 31 — "Recomendações Práticas" | **Não normativo**; a NBR limita pela capacidade do condutor/proteção | Usar como limite de projeto |
| 7 | Circuito comum iluminação + tomadas | Mussoi apresenta como **regra rígida** de separação (p. 30) | NBR **9.5.3.3** admite exceção **apenas em locais de habitação** (I_B ≤ 16 A e mais 2 condições) | Neste projeto industrial/comercial a separação é obrigatória (4.2.5.5) — sem exceção |
| 8 | 1 circuito por 60 m² (resid.) / 50 m² (comercial) | p. 30 | **Não existe** na NBR-5410 | Adotar (critério do professor) |
| 9 | Tabela 10 (p. 33): totalização da iluminação | Lança **2000 W** na "Potência Ativa Total" da coluna Iluminação, sendo que Σ VA = 2000 VA e a nota (1) manda usar fp = 0,7 → deveria ser **1400 W** | — | **Aparente inconsistência da apostila.** Na nossa prancha aplicaremos coerentemente `P = S · cosφ` (fp 0,7 na iluminação), como faz o exemplo do §7.6 (p. 28) e o §20.14.6 |
| 10 | Fator de demanda em circuitos terminais | p. 67 item 7: "Nos circuitos de distribuição e terminais **não** é utilizado o fator de demanda" | — | FD só entra na totalização geral / dimensionamento do ramal de entrada |
| 11 | FD industrial | p. 27 e p. 86: **FD = 1** para iluminação e TUG industriais; comercial/escritório: FD = 1 até 20 kW e 0,7 no excedente | Tabela 7 (residencial) vem da NBR-5410 | Este projeto é industrial + administrativo → aplicar FD = 1 na produção e o critério 20 kW/0,7 na parte administrativa, justificando |
| 12 | Relação lm/m² | **NÃO LOCALIZADO NA APOSTILA** — projeto luminotécnico declarado fora de escopo (p. 24) | NBR-5410 **4.2.1.2.2 a)** remete à NBR-5413 (hoje **NBR ISO/CIE 8995-1:2013**, Tabela 1 — iluminância em lux) | Se o professor exigir luminotécnico, usar NBR ISO/CIE 8995-1 |
| 13 | Anexo D | Contém apenas **imagens** de pranchas de alunos (p. 109–113), sem texto/números extraíveis | — | Gabarito numérico = §7.6 (p. 28), Tabela 10 (p. 33) e §20.14.6 (p. 88–91) |

---

# APLICAÇÃO A ESTE PROJETO

## Critérios adotados (e sua justificativa)

| Item | Critério adotado | Fonte |
|---|---|---|
| **Iluminação (todos os ambientes)** | `A ≤ 6 → 100 VA` ; `A > 6 → 100 + 60·⌊(A−6)/4⌋` | Mussoi 2024, p. 22–23 / NBR-5410, 9.5.2.1.2 |
| **TUG — Produção (79,38 m² > 40 m²)** | 10 TUG nos primeiros 40 m² + 1 TUG a cada 10 m² ou fração do excedente | Mussoi 2024, p. 24 e p. 86 (§20.14.3) |
| **TUG — Comercial, Técnico, Reunião, Almoxarifado (≤ 40 m²)** | **maior** entre `⌈P/3⌉` e `⌈A/4⌉` | Mussoi 2024, p. 24 e p. 86 |
| **TUG — Copa** | 1 TUG a cada 3,5 m ou fração de perímetro; **mín. 2 acima da bancada da pia** | Mussoi 2024, p. 24 / NBR-5410, 9.5.2.2.1 b) |
| **TUG — Banheiros** | mín. 1 TUG **de altura média** junto ao lavatório, ≥ **60 cm** do limite do boxe | Mussoi 2024, p. 24 / NBR-5410, 9.5.2.2.1 a) e 9.1 |
| **TUG — Circulação (hall/corredor)** | mín. 1 TUG | Mussoi 2024, p. 24 |
| **Potência TUG — ambientes comerciais/produção** | **200 VA** por tomada | Mussoi 2024, p. 24 ("Instalações Comerciais") e exemplos p. 88–91 |
| **Potência TUG — Copa e Banheiros** | **600 VA** as 3 primeiras, **100 VA** as demais (cada ambiente separadamente) | Mussoi 2024, p. 24 / NBR-5410, 9.5.2.2.2 a) |
| **⌈ ⌉** | arredondamento **para cima** ("ou fração") | — |
| **⌊ ⌋** | parte inteira ("4 m² inteiros") | — |

## Tabela-resumo — mínimos normativos por ambiente

| Ambiente | Área (m²) | Perím. (m) | **P_ILUM mín (VA)** | **Qtd TUG mín** | **P_TUG mín (VA)** |
|---|---:|---:|---:|---:|---:|
| Produção | 79,38 | 40,20 | **1180** | **14** | **2800** |
| Dept. Comercial | 24,10 | 20,10 | **340** | **7** | **1400** |
| Dept. Técnico | 28,37 | 21,50 | **400** | **8** | **1600** |
| Reunião | 9,32 | 12,30 | **100** | **5** | **1000** |
| Copa | 5,41 | 9,34 | **100** | **3** | **1800** |
| Almoxarifado | 3,70 | 8,00 | **100** | **3** | **600** |
| Banheiro 1 | 2,70 | 6,70 | **100** | **1** | **600** |
| Banheiro 2 | 4,00 | 8,00 | **100** | **1** | **600** |
| Circulação | 8,00 | 17,90 | **100** | **1** | **200** |
| **TOTAL** | **164,98** | — | **2520 VA** | **43 TUG** | **10600 VA** |

## Memória de cálculo — ambiente por ambiente

### 1. PRODUÇÃO — A = 79,38 m² ; P = 40,20 m
**Iluminação** (A > 6 m²):
```
Excedente = 79,38 − 6 = 73,38 m²
Nº de blocos de 4 m² INTEIROS = ⌊73,38 / 4⌋ = ⌊18,345⌋ = 18   (18 × 4 = 72 m² ≤ 73,38 ✔)
P_ILUM = 100 + 18 × 60 = 100 + 1080 = 1180 VA
```
*Verificação pela densidade (Tabela 5, "Sala de máquinas e equipamentos" 6 VA/m²): 79,38 × 6 = 476 VA < 1180 VA → prevalece o mínimo da norma. Se classificado como "Lavanderias e oficinas" (6 VA/m²) idem. Se for adotado projeto luminotécnico, a potência real das luminárias substitui esta estimativa, desde que ≥ 1180 VA.*

**TUG** (ambiente de produção, A > 40 m² — Mussoi p. 86):
```
Primeiros 40 m²                     → 10 TUG
Excedente = 79,38 − 40 = 39,38 m²
Nº adicional = ⌈39,38 / 10⌉ = ⌈3,938⌉ = 4 TUG
Qtd TUG = 10 + 4 = 14 TUG
P_TUG = 14 × 200 VA = 2800 VA
```
*Conferência pelo critério de perímetro (não aplicável acima de 40 m², apenas informativo): ⌈40,20/3⌉ = 14 TUG — coincide.*

### 2. DEPT. COMERCIAL — A = 24,10 m² ; P = 20,10 m
**Iluminação:**
```
Excedente = 24,10 − 6 = 18,10 m²
⌊18,10 / 4⌋ = ⌊4,525⌋ = 4   (4 × 4 = 16 m² ≤ 18,10 ✔)
P_ILUM = 100 + 4 × 60 = 100 + 240 = 340 VA
```
*Densidade (Tabela 5, "Salas e Escritórios" 10–12 VA/m²): 24,10 × 12 = 289 VA < 340 VA → prevalece a norma.*

**TUG** (sala comercial ≤ 40 m² — o MAIOR dos dois critérios):
```
(a) perímetro:  ⌈20,10 / 3⌉ = ⌈6,70⌉ = 7 TUG
(b) área:       ⌈24,10 / 4⌉ = ⌈6,025⌉ = 7 TUG
Maior = 7 TUG
P_TUG = 7 × 200 VA = 1400 VA
```

### 3. DEPT. TÉCNICO — A = 28,37 m² ; P = 21,50 m
**Iluminação:**
```
Excedente = 28,37 − 6 = 22,37 m²
⌊22,37 / 4⌋ = ⌊5,5925⌋ = 5   (5 × 4 = 20 m² ≤ 22,37 ✔)
P_ILUM = 100 + 5 × 60 = 100 + 300 = 400 VA
```
*Densidade (Escritórios 12–14 VA/m²): 28,37 × 14 = 397 VA ≈ 400 VA → equivalentes; adota-se 400 VA.*

**TUG** (≤ 40 m²):
```
(a) perímetro:  ⌈21,50 / 3⌉ = ⌈7,167⌉ = 8 TUG
(b) área:       ⌈28,37 / 4⌉ = ⌈7,0925⌉ = 8 TUG
Maior = 8 TUG
P_TUG = 8 × 200 VA = 1600 VA
```

### 4. REUNIÃO — A = 9,32 m² ; P = 12,30 m
**Iluminação:**
```
Excedente = 9,32 − 6 = 3,32 m²
⌊3,32 / 4⌋ = 0   (não completa 4 m² inteiros)
P_ILUM = 100 + 0 = 100 VA
```
*⚠ Densidade (Tabela 5, "Escritórios e Salas de Aula" 12–14 VA/m²): 9,32 × 12 = 112 VA a 9,32 × 14 = 130 VA — **MAIOR que o mínimo normativo**. Recomenda-se atribuir **130 VA** (ou a potência real das luminárias) para sala de reunião.*

**TUG** (≤ 40 m²):
```
(a) perímetro:  ⌈12,30 / 3⌉ = ⌈4,10⌉ = 5 TUG
(b) área:       ⌈9,32 / 4⌉  = ⌈2,33⌉ = 3 TUG
Maior = 5 TUG
P_TUG = 5 × 200 VA = 1000 VA
```

### 5. COPA — A = 5,41 m² ; P = 9,34 m
**Iluminação** (A ≤ 6 m²):
```
P_ILUM = 100 VA
```
*Densidade (Tabela 5, "Copas e Cozinhas" 10 VA/m²): 5,41 × 10 = 54 VA < 100 VA → prevalece a norma.*

**TUG** (copa — 1 a cada 3,5 m ou fração, **independente da área**):
```
Qtd TUG = ⌈9,34 / 3,5⌉ = ⌈2,669⌉ = 3 TUG
(mín. 2 delas posicionadas ACIMA DA BANCADA DA PIA)
P_TUG = 3 × 600 VA = 1800 VA        (as três primeiras a 600 VA)
```

### 6. ALMOXARIFADO — A = 3,70 m² ; P = 8,00 m
**Iluminação** (A ≤ 6 m²):
```
P_ILUM = 100 VA
```
*Densidade (Tabela 5, "Armazéns, Depósitos e Almoxarifados" 7–10 VA/m²): 3,70 × 10 = 37 VA < 100 VA → prevalece a norma.*

**TUG** (tratado como ambiente comercial ≤ 40 m²):
```
(a) perímetro:  ⌈8,00 / 3⌉  = ⌈2,667⌉ = 3 TUG
(b) área:       ⌈3,70 / 4⌉  = ⌈0,925⌉ = 1 TUG
Maior = 3 TUG
P_TUG = 3 × 200 VA = 600 VA
```
> **Alternativas a considerar com o professor:**
> - Se o almoxarifado for classificado como **"sala de equipamentos / manutenção"**, aplica-se Mussoi p. 86 e NBR-5410 4.2.1.2.3 b): **mín. 1 TUG com potência ≥ 1000 VA** atribuída ao circuito terminal.
> - Se classificado como **depósito/subsolo/sótão** (Mussoi p. 24): **mín. 1 TUG**.
> - **Adotamos 3 TUG × 200 VA = 600 VA** (critério comercial, mais coerente com a natureza administrativa do prédio), mas **atender também ao mínimo de 1000 VA no circuito** caso o professor classifique o ambiente como sala de equipamentos.

### 7. BANHEIRO 1 — A = 2,70 m² ; P = 6,70 m
**Iluminação** (A ≤ 6 m²):
```
P_ILUM = 100 VA
```
*Densidade (Tabela 5, "Banheiros e outras dependências" 6–10 VA/m²): 2,70 × 10 = 27 VA < 100 VA → prevalece a norma.*

**TUG:**
```
Qtd TUG = 1  (altura MÉDIA, junto ao lavatório, ≥ 60 cm do limite do boxe)
P_TUG = 1 × 600 VA = 600 VA
```

### 8. BANHEIRO 2 — A = 4,00 m² ; P = 8,00 m
**Iluminação** (A ≤ 6 m²):
```
P_ILUM = 100 VA
```
**TUG:**
```
Qtd TUG = 1  (altura MÉDIA, junto ao lavatório, ≥ 60 cm do limite do boxe)
P_TUG = 1 × 600 VA = 600 VA
```

### 9. CIRCULAÇÃO — A = 8,00 m² ; P = 17,90 m
**Iluminação** (A > 6 m²):
```
Excedente = 8,00 − 6 = 2,00 m²
⌊2,00 / 4⌋ = 0   (não completa 4 m² inteiros)
P_ILUM = 100 + 0 = 100 VA
```
*⚠ Densidade (Tabela 5, "Corredores, Escadarias, Áreas de Circulação" 7–8 VA/m²): 8,00 × 8 = 64 VA < 100 VA → prevalece a norma. Atenção: 17,90 m de perímetro para 8 m² indica corredor longo e estreito — recomenda-se distribuir **2 ou 3 pontos de luz** (uniformemente, conforme p. 23), ainda que a potência total mínima seja 100 VA.*

**TUG** (hall/corredor — Mussoi p. 24: "halls, escadarias […]: no mínimo uma tomada"):
```
Qtd TUG = 1
P_TUG = 1 × 200 VA = 200 VA
```
> **Alternativa:** se aplicada a regra geral de sala comercial ≤ 40 m²: maior entre ⌈17,90/3⌉ = 6 e ⌈8,00/4⌉ = 2 → 6 TUG × 200 VA = 1200 VA. **Adotamos 1 TUG** (regra específica de hall/corredor, mais restritiva e explícita na apostila). Recomenda-se, na prática, prever 2 TUG na circulação por conveniência de limpeza/manutenção.

## Totais e desdobramentos imediatos

```
ÁREA TOTAL construída = 79,38+24,10+28,37+9,32+5,41+3,70+2,70+4,00+8,00 = 164,98 m²

Σ P_ILUM (mín. NBR) = 1180+340+400+100+100+100+100+100+100 = 2520 VA
Σ Qtd TUG (mín.)    = 14+7+8+5+3+3+1+1+1                    = 43 TUG
Σ P_TUG (mín.)      = 2800+1400+1600+1000+1800+600+600+600+200 = 10600 VA

Conversão para potência ATIVA (Mussoi 2024, p. 25):
   P_ILUM = 2520 VA × 0,70 =  1764 W
   P_TUG  = 10600 VA × 0,80 = 8480 W
   ─────────────────────────────────
   Subtotal ILUM + TUG      = 10244 W    (ainda SEM as TUE do processo produtivo)
```

**Número mínimo de circuitos terminais** (Mussoi 2024, p. 30 — "Salas comerciais, lojas e escritórios devem ter, no mínimo, um circuito terminal para cada 50 m² ou fração"):
```
⌈164,98 / 50⌉ = ⌈3,30⌉ = 4 circuitos terminais (mínimo absoluto)
```
Na prática, pelos limites de §5.4 (2200 VA/circuito de iluminação; 4400 VA/circuito de TUG; máx. 8 pontos por circuito), o número real será muito maior:
```
Iluminação: 2520 VA → mín. 2 circuitos por potência; mas com o limite de 8 pontos
            por circuito, dependerá da quantidade de luminárias definida na etapa
            de projeto (a Produção sozinha, com 1180 VA, exigirá vários pontos).
TUG:        10600 VA / 4400 VA = 2,4 → mín. 3 circuitos por potência;
            43 TUG / 8 pontos    = 5,4 → mín. 6 circuitos pelo limite de pontos.
            → adotar no mínimo 6 circuitos de TUG.
Copa:       circuito de TUG EXCLUSIVO (Mussoi p. 31 / NBR-5410 9.5.3.2).
TUE:        1 circuito exclusivo para CADA TUE / cada máquina do processo.
Reserva no quadro: conforme §5.7 — com 13 a 30 circuitos → espaço para
            no mínimo 4 circuitos de reserva.
```

## Pendências para as próximas etapas (A2/A3)

1. **TUE / máquinas do processo produtivo** — não constam desta previsão de mínimos. Cada uma exigirá circuito exclusivo (Mussoi p. 31), potência nominal do fabricante (p. 25), posicionamento a ≤ 1,5 m do equipamento (p. 25) e, para motores, `Pe = 736·cv/(η%/100)` com F_ut da Tabela 31 (p. 84).
2. **Ar-condicionado** de Comercial/Técnico/Reunião — TUE em circuito exclusivo (p. 25 e p. 31).
3. **Copa** — verificar se haverá torneira elétrica / micro-ondas / frigobar: cada carga > 10 A vira TUE exclusiva (p. 25 / NBR-5410 9.5.3.1).
4. **Almoxarifado** — confirmar classificação (sala de equipamentos → mín. 1000 VA no circuito).
5. **Projeto luminotécnico** — se exigido, usar NBR ISO/CIE 8995-1:2013 (a apostila declara fora de escopo, p. 24) e substituir as potências mínimas pelas potências reais das luminárias, nunca abaixo dos mínimos da tabela acima.
6. **Fator de demanda** — aplicar FD = 1 na produção (industrial) e FD = 1 até 20 kW / 0,7 no excedente na parte administrativa (p. 27 e p. 86), justificando a escolha no memorial.
