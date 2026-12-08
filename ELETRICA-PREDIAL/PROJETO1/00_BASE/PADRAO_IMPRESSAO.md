# PADRÃO DE APRESENTAÇÃO E IMPRESSÃO

Define escala, folha, penas, cores e dobramento de tudo que vai para o papel.

---

## 1. PRANCHA DE DESENHO

| Item | Especificação | Norma |
|---|---|---|
| Formato | **A2 — 594 × 420 mm** (exigência do descritivo: A2 ou A3) | NBR 10068 |
| Margem esquerda (arquivamento) | **25 mm** | NBR 10068 |
| Demais margens | **10 mm** | NBR 10068 |
| Linha do quadro | 0,70 mm | NBR 10068 |
| Rótulo | canto **inferior direito**, 178 mm de largura | NBR 10582 |
| Escala da planta | **1:40** | NBR 8196 |
| Escala gráfica | **barra desenhada** junto à planta, para conferir a escala depois de impressa ou reduzida | — |
| Unidades | milímetros no model space (1 unidade = 1 mm real) | — |

### Dobramento — NBR 13142
A prancha A2 dobra para **A4 (210 × 297 mm)**, que é o formato de arquivamento.
- São desenhadas **marcas de dobra** (traços curtos na margem) nas posições de vinco.
- O rótulo fica posicionado de modo a **aparecer na face frontal** depois de dobrada.
- A margem de 25 mm à esquerda vira a aba de furação/encadernação.

---

## 2. HIERARQUIA DE PENAS — NBR 8403

| Espessura | Uso | Camadas |
|---:|---|---|
| **0,70 mm** | quadro da folha, barramentos do unifilar | `MOLDURA`, `UNI-BARRA` |
| **0,50 mm** | paredes em corte, contorno de quadros elétricos | `ARQ-PAREDE`, `ELE-QUADRO` |
| **0,35 mm** | eletrodutos, símbolos elétricos, linhas do unifilar | `ELE-ELETRODUTO`, `ELE-*` |
| **0,25 mm** | projeções, esquadrias, linhas de tabela, cotas | `ARQ-ESQUADRIA`, `COTAS`, `TABELA` |
| **0,18 mm** | hachuras, textos pequenos, marcas de condutor | `ARQ-HACHURA`, `TEXTO-PEQ` |

As espessuras vão gravadas na **tabela de LAYER do DXF (código 370)**, então o AutoCAD
plota correto mesmo sem arquivo de penas (CTB/STB).

## 3. ALTURAS DE TEXTO — NBR 8402 (medidas no papel, já impresso)

| Altura | Uso |
|---:|---|
| 5,0 mm | título dos blocos (PLANTA BAIXA, LEGENDA…) |
| 3,5 mm | nome dos ambientes, títulos de coluna |
| 2,5 mm | textos gerais, corpo das tabelas |
| 2,0 mm | anotação dos pontos (circuito, potência, comando) |
| 1,8 mm | notas e rodapés |

Como o desenho está em escala 1:40, os textos da planta são criados no model space
com altura **50 ×** maior (ex.: 2,0 mm no papel = 100 mm no modelo).

## 4. COR — DESENHO MONOCROMÁTICO

**Decisão: o desenho é preto-e-branco.** Toda a hierarquia visual está nas **espessuras
de pena** (item 2), não em cores. Vantagens:

- a tela fica **igual** à impressão — não há surpresa no plot;
- imprime bem em qualquer impressora, inclusive laser comum;
- é o padrão de prancha técnica: a NBR 8403 define hierarquia por **espessura**, não por cor.

Todas as camadas usam **cor 7** (preto sobre fundo claro). Os únicos preenchimentos sólidos
são os **normativos**: tomada alta, tomada de uso específico e quadro terminal — que a
NBR-5444 define como símbolo cheio.

**Distinção dos circuitos:** feita pelo **número do circuito anotado sobre o eletroduto**,
no formato `-3-`, exatamente como no projeto-referência. É a forma normativa — e continua
legível em fotocópia.

> No AutoCAD, plotar com **`monochrome.ctb`** ou simplesmente imprimir: como as camadas já
> são cor 7, o resultado é o mesmo.
## 5. MEMORIAIS (texto)

| Item | Especificação |
|---|---|
| Formato | **A4 — 210 × 297 mm**, retrato |
| Margem esquerda | **25 mm** (encadernação) |
| Demais margens | 15 mm direita, 18 mm superior e inferior |
| Corpo de texto | 2,7 mm (≈ 11 pt) |
| Rodapé | título corrente à esquerda, nº da página à direita |
| Tabelas | cabeçalho com fundo, grade 0,25 mm, corpo 2,0–2,3 mm |

---

## 6. ARQUIVOS ENTREGUES

| Arquivo | Para quê |
|---|---|
| `PRANCHA_A2.dxf` | **DXF R2000** com blocos, hachuras e camadas com pena — abre e plota no AutoCAD |
| `PRANCHA_A2.pdf` | PDF vetorial no tamanho exato 594 × 420 mm, pronto para plotar |
| `MEMORIAL_DE_CALCULO.pdf` | A4, pronto para imprimir e encadernar |
| `FUNDAMENTACAO_TEORICA.pdf` | A4, anexo de consulta |

> Ao imprimir o PDF, usar **"Tamanho real" / "100%"** — nunca "ajustar à página",
> senão a escala 1:40 se perde. A escala gráfica desenhada na prancha serve de conferência.
