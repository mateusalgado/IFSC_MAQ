# Instalações Elétricas — Projeto 1

Projeto elétrico industrial básico de um galpão de pequeno porte, 15,00 × 12,00 m
(180 m² externos / 165 m² úteis), com fornecimento em baixa tensão 220/380 V
trifásico a 4 fios e esquema de aterramento TN-S.

Metodologia: MUSSOI (2024), *Instalações Elétricas*, 5ª ed. · ABNT NBR-5410:2004 ·
Celesc N-321.0001.

## Resultados

| Grandeza | Valor |
|---|--:|
| Carga instalada | 34 433 VA / 30,19 kW |
| Demanda | 25,17 kW — limite do programa: 75 kW |
| Corrente de dimensionamento | 50,18 A |
| Circuitos terminais | 25 (13 QDT-E · 5 QDT-P · 7 CCM) |
| Maior queda de tensão | 1,28 % (circuito E8) — limite 4 % |
| Padrão de entrada Celesc | Categoria C2, disjuntor 63 A, ramal 16 mm² |

## Entrega

| Arquivo | Conteúdo |
|---|---|
| [`PROJETO1/03_DESENHO/PRANCHA_A2.pdf`](PROJETO1/03_DESENHO/PRANCHA_A2.pdf) | Prancha A2 (594 × 420 mm), escala 1:40, monocromática |
| [`PROJETO1/MEMORIAL_DE_CALCULO.pdf`](PROJETO1/MEMORIAL_DE_CALCULO.pdf) | 25 páginas A4 — premissas, memorial, quadro de cargas, queda de tensão |
| [`PROJETO1/03_DESENHO/PRANCHA_A2_R2000.dxf`](PROJETO1/03_DESENHO/PRANCHA_A2_R2000.dxf) | A mesma prancha em DXF R2000, com blocos, editável em CAD |
| [`PROJETO1/FUNDAMENTACAO_TEORICA.pdf`](PROJETO1/FUNDAMENTACAO_TEORICA.pdf) | 113 páginas — metodologia, com a página de origem de cada critério |

A prancha reúne, numa folha só, planta baixa, diagramas unifilares (entrada, QGBT,
QDT-E, QDT-P e CCM), quadro dos circuitos terminais, legenda, detalhes e rótulo.
Imprimir em **"Tamanho real" / 100 %**; a escala gráfica ao lado da planta serve de
conferência. As marcas de dobra seguem a NBR 13142.

## Organização

```
PROJETO1/
  00_BASE/              geometria, premissas, padrão de impressão, resumo, referências
  01_METODO/            A1..A6 — metodologia levantada da apostila e das normas
  02_DIMENSIONAMENTO/   circuitos.json, quadro de cargas, queda de tensão, memorial
  03_DESENHO/           pontos.json, prancha e planta em DXF/PDF, biblioteca de blocos
  90_SCRIPTS/           geradores em PowerShell
```

O desenho não foi feito à mão em CAD: os scripts de `90_SCRIPTS/` escrevem o DXF R2000
e o PDF diretamente, a partir de `arquitetura.json` (geometria), `pontos.json` (pontos
elétricos) e `circuitos.json` (dimensionamento).

```powershell
powershell -ExecutionPolicy Bypass -File PROJETO1/90_SCRIPTS/gerar_prancha_dxf.ps1
powershell -ExecutionPolicy Bypass -File PROJETO1/90_SCRIPTS/dxf_para_pdf.ps1 `
  -Dxf PROJETO1/03_DESENHO/PRANCHA_A2_R2000.dxf `
  -Pdf PROJETO1/03_DESENHO/PRANCHA_A2.pdf -Escala 40
powershell -ExecutionPolicy Bypass -File PROJETO1/90_SCRIPTS/gerar_memorial.ps1
```

`dxf_validar.ps1` lê o DXF de volta e confere handles, owners, blocos e camadas
referenciados e o separador decimal, re-renderizando em PNG. Como não há AutoCAD na
máquina onde o projeto foi gerado, esse teste de ida-e-volta é a garantia de que o
arquivo abre.

## Material de apoio

As normas ABNT e Celesc, a apostila e as apresentações do professor e os desenhos de
referência de outros alunos **não estão no repositório** — são material de terceiros.
Ficam apenas na cópia local, em `NORMAS/`, `MATERIAL/` e `DESENHOS_REF/`. As citações
no memorial trazem norma, item e página, e dispensam o arquivo.
