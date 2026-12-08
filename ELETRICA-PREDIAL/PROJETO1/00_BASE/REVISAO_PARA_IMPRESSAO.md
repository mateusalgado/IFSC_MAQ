# REVISÃO DO PROJETO PARA O MODELO FINAL DE IMPRESSÃO

Confronto do que está pronto contra **(a)** o descritivo, **(b)** a apostila/teoria,
**(c)** o projeto-referência corrigido pelo professor (ÁLVARO 2025-1) e **(d)** o padrão
de impressão (`PADRAO_IMPRESSAO.md`).

Legenda: ✅ pronto e conforme · ⚠️ existe mas fora do padrão · ❌ falta

---

## A. CÁLCULO E TEORIA — situação: **aprovado**

| Item | Fonte | Situação |
|---|---|:-:|
| Previsão de iluminação (100 VA + 60 VA/4 m²) | Mussoi p. 22–23 / NBR-5410 9.5.2.1.2 | ✅ |
| Previsão de TUG por ambiente | Mussoi p. 24 / §20.14.3 | ✅ |
| TUE em circuito exclusivo | Mussoi p. 25 | ✅ |
| Divisão em circuitos (máx. 8 pontos, copa exclusiva) | Mussoi §8 p. 30–31 | ✅ |
| Corrente `I = S/(N_F·V_f)` | Mussoi p. 41 | ✅ |
| Capacidade de corrente + f_t + f_a | NBR-5410 tab. 36/40/42 | ✅ |
| Seções mínimas (1,5 / 2,5 / 4,0) | Mussoi tab. 15 | ✅ |
| `I_B ≤ I_N ≤ I_Z` nos 25 circuitos | NBR-5410 5.3.4 | ✅ verificado |
| Queda de tensão com comprimento real | Mussoi §12 + tab. 17 | ✅ máx. 1,28 % |
| Demanda (F_ut, F_sim, FD) | Mussoi tab. 8/29/30/31 | ✅ 25,17 kW |
| Padrão de entrada Celesc | N-321.0001 tab. 01 | ✅ categoria C2 |
| Eletrodutos pela tab. 21 | Mussoi p. 49 | ✅ |
| Equilíbrio de fases | — | ✅ desvio < 7 % |

**Nada a refazer no cálculo.** Os números estão conferidos e rastreáveis.

---

## B. DESENHO — confronto com a referência do professor

Extraí as convenções do projeto do ÁLVARO (que o professor corrigiu e aceitou).
É aqui que está a diferença de padrão:

| Elemento | Padrão da referência | O que eu fiz | |
|---|---|---|:-:|
| **Eletroduto** | **linhas curvas**, com marcas de condutor e o nº do circuito no formato `-3-` sobre o traçado | retas diagonais, marcas genéricas, sem nº do circuito | ⚠️ |
| **Ponto de luz** | círculo dividido: **potência em cima**, `qtd \| letra de comando` embaixo, dentro do símbolo | círculo com o texto solto ao lado | ⚠️ |
| **Tomada** | **triângulo apontando para fora da parede**; vazado = baixa, com haste = média, preenchido = alta, dentro de quadrado = piso | semicírculo colorido por altura | ⚠️ |
| **Interruptor** | círculo + letra; duplo = traço vertical; triplo = X | círculo com hastes inclinadas | ⚠️ |
| **Quadro** | terminal = retângulo **preto cheio**; distribuição = retângulo com meia hachura | retângulo hachurado único | ⚠️ |
| **Unifilar** | barramento → **fase R/S/T** → **símbolo do DR** → "DDR" → **disjuntor em arco** com corrente acima → nome do circuito → **seção abaixo** | barramento → disjuntor → código do circuito | ⚠️ |
| **Tabela de circuitos** | Nº · Descrição · Ilum (VA) · TUG (VA) · TUE (W) · Motores (VA) · **Fase** · Condutor · Disjuntor · **Proteção DR** · **Dutos** | colunas diferentes, sem DR e sem a separação por tipo de carga | ⚠️ |
| **Rótulo** | logo IFSC · Alunos · Unidade Curricular · Campus · Data · Professor · Projeto · Conteúdo | campos próprios, sem logo | ⚠️ |
| **Legenda** | 13 símbolos NBR-5444 | 14 símbolos de desenho próprio | ⚠️ |

## C. EXIGÊNCIAS DO DESCRITIVO AINDA ABERTAS

| Item | Situação | |
|---|---|:-:|
| **DDR desenhado como símbolo** no unifilar | hoje é só uma nota de texto | ❌ |
| **DPS desenhado como símbolo** no unifilar | hoje é só uma nota de texto | ❌ |
| **CCM "dimensionado"** — partida direta por motor (disjuntor-motor + contator + relé térmico) | só o disjuntor, com nota | ❌ |

## D. PADRÃO DE IMPRESSÃO

| Item | Situação | |
|---|---|:-:|
| Margem de arquivamento 25 mm (NBR 10068) | moldura atual é simétrica | ❌ |
| **Marcas de dobra** para A4 (NBR 13142) | não existem | ❌ |
| **Escala gráfica** desenhada na prancha | não existe | ❌ |
| Espessuras de pena na tabela de camadas (cód. 370) | **pronto** no novo DXF R2000 | ✅ |
| Alturas de texto NBR 8402 escaladas 50× no modelo | a implementar no redesenho | ❌ |
| DXF com **blocos reais** (não geometria explodida) | **pronto e validado** | ✅ |
| Hachura de parede em corte | **suportada** pelo novo gerador | ✅ |

---

## E. O QUE JÁ FOI CONSTRUÍDO NESTA ETAPA

1. **`dxf_r2000.ps1`** — escritor DXF R2000 (AC1015) com: tabela de camadas com cor e
   **espessura de pena**, tipos de linha, estilos de texto, **seção BLOCKS com blocos reais**,
   INSERT, LWPOLYLINE, ARC, HATCH, SOLID, e a seção OBJECTS com os dicionários obrigatórios.
2. **`dxf_validar.ps1`** — lê o DXF de volta, confere integridade (handles únicos, owners
   resolvidos, blocos/camadas/estilos referenciados existem) e **re-renderiza em PNG**.
   Como não há AutoCAD nesta máquina, esse teste de ida-e-volta é a garantia de que o
   arquivo está íntegro.
3. **`PADRAO_IMPRESSAO.md`** — escala, folha, penas, cores, dobra e alturas de texto.

**Teste da fundação:** arquivo com bloco + hachura + polilinha + arco + texto →
validação sem erros, blocos reconstruídos nas posições corretas. ✅

---

## F. PLANO PARA FECHAR

| # | Tarefa | Fecha qual item |
|---|---|---|
| 1 | Biblioteca de blocos NBR-5444 (luz, tomadas 4 tipos, interruptores, sensor, quadros, motor, DR, DPS, contator, relé) | B (símbolos) |
| 2 | Redesenhar a planta: eletroduto **em curva**, marcas de condutor, nº `-N-`, anotação dentro do símbolo | B (eletroduto, luz, tomada) |
| 3 | Unifilar no padrão da referência, com **DR e DPS como símbolo** e fase R/S/T | B + C |
| 4 | **Detalhe do CCM**: partida direta por motor | C |
| 5 | Tabela de circuitos nas colunas da referência | B |
| 6 | Rótulo no padrão da referência | B |
| 7 | Moldura NBR 10068 (25 mm à esquerda), marcas de dobra NBR 13142, escala gráfica | D |
| 8 | Exportar DXF R2000 + PDF 594 × 420 mm pronto para plotar | D |
