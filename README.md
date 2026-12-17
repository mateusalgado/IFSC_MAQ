<img src="elevador/docs/assets/ifsc-logo.png" alt="Instituto Federal de Santa Catarina" width="30%">

# Máquinas e Acionamentos — IFSC

Mini elevador didático de três andares, desenvolvido por Mateus Salgado Barboza Costa com STM32F411CEU6 e FreeRTOS. **Projeto encerrado em 17/12/2026.** Esta é a versão final.

**Para quem vai montar e testar, comece pelo [passo a passo do colega](elevador/docs/INSTRUCOES_COLEGA.md).** Ele explica como baixar os arquivos, separar as peças, montar na protoboard, gravar o código pronto e testar o percurso térreo → 2º → térreo.

- [Diagrama pino a pino](elevador/docs/DIAGRAMA_KIT_BANCADA.svg).
- Firmware pronto para gravar: [bancada](elevador/firmware/kit-bancada/README.md) (motor freado) e [operação](elevador/firmware/kit-operacao/README.md) (move a cabine); [compilar e gravar em outro computador](elevador/firmware/COMPILAR_E_GRAVAR.md).
- [Documentação com análise, projeto, implementação e testes](elevador/README.md).
- [Ficha de levantamento da mecânica e das peças](elevador/docs/FICHA_LEVANTAMENTO_ETAPA_2.md).
- [Peças para impressão 3D](elevador/impressao3d/README.md): torre, cabine, porta, sensores e IHM, tudo impresso, numa base única. [Manual de montagem](elevador/impressao3d/MANUAL_MONTAGEM.md). Versões anteriores ficam em [arquivo/versoes](elevador/arquivo/versoes/README.md).
- [Atendimento aos requisitos do enunciado](elevador/docs/ATENDIMENTO_REQUISITOS.md) e [histórico de validações](elevador/docs/historico/README.md).

O hardware atual usa ponte L298N (ENA em PA8 a 1 kHz), LCD 16×2 com PCF8574AT em 0x3F, servo da porta em PB8, servo do indicador de andar em PA6, botões PB-02 de andar e emergência AV19R. O firmware de bancada mantém o motor freado para conferir as ligações; o de operação move a cabine, com velocidades de 15, 20 e 30% ajustáveis pelo painel de 10 a 100%.

O repositório contém o projeto ativo em `elevador/` e a publicação anterior de MIC2 em `elevador/arquivo/publicacao-mic2/`. A cópia histórica fornece as bibliotecas para recompilar em outro computador e conserva as licenças dos respectivos autores. [Validação da publicação](elevador/docs/historico/VALIDACAO_PUBLICACAO_2026-11-06.md)

## Instalações Elétricas — Projeto 1

Projeto elétrico industrial básico de um galpão de 15,00 × 12,00 m, com previsão de cargas, divisão em 25 circuitos terminais, dimensionamento de condutores e proteções, cálculo de demanda e padrão de entrada Celesc. Demanda de 25,17 kW contra o limite de 75 kW; maior queda de tensão de 1,28 %.

- [Documentação do projeto](ELETRICA-PREDIAL/README.md).
- [Prancha A2 em escala 1:40](ELETRICA-PREDIAL/PROJETO1/03_DESENHO/PRANCHA_A2.pdf), com planta baixa, unifilares, quadro de circuitos, legenda e rótulo numa folha só.
- [Memorial de cálculo](ELETRICA-PREDIAL/PROJETO1/MEMORIAL_DE_CALCULO.pdf) e [fundamentação teórica](ELETRICA-PREDIAL/PROJETO1/FUNDAMENTACAO_TEORICA.pdf).

O desenho é gerado por script: os geradores em `ELETRICA-PREDIAL/PROJETO1/90_SCRIPTS/` escrevem o DXF R2000 e o PDF a partir dos arquivos de geometria, pontos e circuitos.

As normas ABNT e Celesc, a apostila do professor e os desenhos de referência de outros alunos não entram no repositório, por serem material de terceiros.

## Projetos no repositório

| Pasta | Disciplina | Conteúdo |
|---|---|---|
| [`elevador/`](elevador/README.md) | Máquinas e Acionamentos | Mini elevador didático de três andares, STM32F411CEU6 com FreeRTOS |
| [`ELETRICA-PREDIAL/`](ELETRICA-PREDIAL/README.md) | Instalações Elétricas | Projeto elétrico industrial de um galpão de pequeno porte |
| `PWM/` | Máquinas e Acionamentos | Simulação de driver de motor no Proteus |
