# PROJETO 1 — PROJETO ELÉTRICO INDUSTRIAL BÁSICO

Galpão industrial de pequeno porte · **15,00 × 12,00 m** (180 m² externos / 165 m² úteis)
Fornecimento **BT 220/380 V trifásico 4 fios**, esquema **TN-S**
Metodologia: **MUSSOI (2024)** *Instalações Elétricas* 5ª ed. · **NBR-5410:2004** · **Celesc N-321.0001**

---

## 📌 O QUE ENTREGAR AO PROFESSOR

| # | Arquivo | O que é |
|---|---|---|
| 1 | **`03_DESENHO/PRANCHA_A2.pdf`** | **A prancha.** A2 exato (594 × 420 mm), monocromática, pronta para plotar |
| 2 | `03_DESENHO/PRANCHA_A2_R2000.dxf` | A mesma prancha em **DXF R2000 com blocos reais** — abre e edita no AutoCAD |
| 3 | **`MEMORIAL_DE_CALCULO.pdf`** | 19 páginas A4 — premissas, geometria, a **tabela do descritivo preenchida**, memorial de cálculo, quadro de cargas e queda de tensão |
| 4 | `FUNDAMENTACAO_TEORICA.pdf` | 113 páginas A4 — a metodologia levantada da apostila e das normas, com a página citada em cada critério (anexo de consulta) |

> **Rótulo preenchido:** MATEUS SALGADO BARBOZA COSTA · 202110810789 · 08/10/2026.

### Como imprimir
- **Prancha:** plotar em A2, **"Tamanho real" / 100 %** — nunca "ajustar à página", senão a escala 1:40 se perde. A **escala gráfica** desenhada ao lado da planta serve de conferência.
- **Dobra:** as **marcas de dobra** na margem seguem a NBR 13142 (A2 → A4 210 × 297), e o rótulo cai na face frontal.
- **Memoriais:** A4, margem de 25 mm à esquerda para encadernar.
- No AutoCAD, plotar com `monochrome.ctb` (ou direto: as camadas já são cor 7 e as espessuras estão na tabela de camadas).

---

## ✅ RESULTADOS

| Grandeza | Valor |
|---|--:|
| Carga instalada | **30,19 kW** (34 433 VA) |
| **Demanda** | **25,17 kW** — limite do descritivo: 75 kW ✔ (34 % do teto) |
| Potência aparente demandada | 26,49 kVA |
| Corrente demandada I_D | 40,14 A |
| Corrente de dimensionamento | 50,18 A |
| Circuitos terminais | **25** (13 QDT-E · 5 QDT-P · 7 CCM) |
| Padrão de entrada Celesc | **Categoria C2** — disjuntor 63 A, ramal 16 mm² Cu, eletroduto 1½", aterramento 16 mm² |
| Maior queda de tensão | **1,28 %** (limite 4 %) ✔ |

Os 25 circuitos atendem **I_B ≤ I_N ≤ I_Z** e o critério da queda de tensão.
Os **15 requisitos mínimos** do descritivo estão atendidos — checklist no fim de
`02_DIMENSIONAMENTO/LEVANTAMENTO_PRELIMINAR.md`.

---

## 🎨 PADRÃO DO DESENHO

- **Simbologia NBR-5444**, com a geometria extraída do projeto-referência corrigido pelo professor
- **Monocromático** — hierarquia pelas espessuras de pena (NBR 8403): 0,70 / 0,50 / 0,35 / 0,25 / 0,13 mm
- **Eletrodutos em curva** com marcas de condutor (fase, neutro, retorno, PE) e o nº do circuito no formato `-E4-`
- **Unifilar** no padrão da referência: barramento → fase R/S/T → símbolo do DR → disjuntor em arco com a corrente → nome do circuito → seção
- **DDR e DPS desenhados como símbolo**; **detalhe da partida direta** do CCM (disjuntor-motor + contator + relé térmico)
- Paredes com **hachura de corte**, portas com **folha e arco de abertura**, **cotas** e **escala gráfica**

---

## 📁 ESTRUTURA

```
00_BASE/              geometria, premissas, padrão de impressão, revisão
01_METODO/            A1..A6 — metodologia (apostila + normas), 6.100 linhas
02_DIMENSIONAMENTO/   circuitos.json, quadro de cargas, queda de tensão,
                      LEVANTAMENTO_PRELIMINAR.md, MEMORIAL_FASE2.md
03_DESENHO/           pontos.json, PRANCHA_A2.pdf, PRANCHA_A2_R2000.dxf,
                      SIMBOLOGIA.dxf (biblioteca de blocos), previews
90_SCRIPTS/           geradores em PowerShell
```

## 🔄 REGERAR

```bash
powershell -ExecutionPolicy Bypass -File 90_SCRIPTS/dimensionar.ps1
```

```bash
powershell -ExecutionPolicy Bypass -File 90_SCRIPTS/gerar_prancha_dxf.ps1
```

```bash
powershell -ExecutionPolicy Bypass -File 90_SCRIPTS/dxf_para_pdf.ps1 -Dxf 03_DESENHO/PRANCHA_A2_R2000.dxf -Pdf 03_DESENHO/PRANCHA_A2.pdf
```

```bash
powershell -ExecutionPolicy Bypass -File 90_SCRIPTS/gerar_memorial.ps1
```

**Validação:** `dxf_validar.ps1` lê o DXF de volta, confere a integridade (handles,
owners, blocos e camadas referenciados, separador decimal) e re-renderiza em PNG.
Como não há AutoCAD nesta máquina, esse teste de ida-e-volta é a garantia de que o
arquivo abre.

---

## 📋 DECISÕES REGISTRADAS

1. **Premissas de escopo — confirmadas** (`00_BASE/PREMISSAS.md`): entrega em PDF+DXF;
   escopo ampliado (3 ar-condicionados e 10 tomadas altas além do mínimo); rótulo com campos
   em branco. O descritivo autoriza a ampliação.
2. **QM na parede externa norte (frente)** — mantido como na planta do descritivo, por decisão
   sua. O requisito Celesc de posto de medição no limite com a via pública (N-321.0001 item
   5.4.8.4 c) fica atendido assumindo que a fachada norte dá para a rua. O dimensionamento
   independe disso.
3. **Prancha única** — exigência literal do descritivo: *"incluindo em uma mesma folha impressa
   (A2 ou A3)"*. Por isso planta, unifilares, tabela, legenda, detalhes e rótulo convivem em
   uma folha só, e não em duas pranchas separadas.
4. **Circulação** não constava na tabela do descritivo; foi acrescentada como linha própria
   porque existe na planta e o descritivo exige sensor de presença nela.
5. **Seletividade parcial** entre QM → QGBT → QDT, declarada no memorial (item 8.3). É o normal
   em instalação pequena com disjuntores termomagnéticos.

## 🔍 QUALIDADE DO TRAÇADO

O roteamento do eletroduto é **geométrico**, não por rótulo de ambiente: cada parede é um
retângulo obstáculo e o trecho só é aceito se nem a corda nem o corpo do arco cortarem
alvenaria. Quando corta, o percurso é refeito pelos vãos de porta reais (Dijkstra sobre o
grafo de visibilidade dos portais). Consequências no desenho final:

- **nenhum eletroduto atravessa parede**;
- circuitos distintos que passam pela mesma porta recebem desvios laterais próprios, para o
  feixe não virar uma estrela em cima do vão;
- o nº do circuito é anotado **a cada 3 trechos**, não em todos — as marcas de condutor
  (fase/neutro/retorno/PE) seguem em todos, como manda a convenção;
- rótulos de ambiente, de máquina e de quadro reservam área: as anotações dos pontos desviam
  deles em vez de imprimir por cima.
