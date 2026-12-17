# Mini elevador · peças para impressão 3D

Modelo completo do mini elevador, com a estrutura toda impressa: torre, cabine, porta, suportes dos sensores e a IHM (caixa de comando) presa na base. Não há varões, perfis nem tábua. Do material comprado sobram só parafusos, a linha do tambor e os componentes eletrônicos. Revisão mecânica de 10/12/2026, **ainda não impressa**. As cotas dos componentes são nominais: imprima o gabarito antes das peças grandes.

| Conjunto | Vista de trás | IHM |
|---|---|---|
| ![Elevador montado com a IHM à esquerda da torre](img/montagem.png) | ![Vista de trás, com a junção entre a base da torre e a IHM](img/montagem_fundo.png) | ![Painel da IHM](img/ihm.png) |

## Como é

- **Base única.** O conjunto ocupa 325 × 170 mm e não cabe inteira na mesa da impressora, por isso sai em dois módulos: a base da torre (170 × 170 mm) e a caixa da IHM (155 × 140 mm, centralizada na profundidade da torre). Uma flange na borda esquerda da base da torre se aparafusa por dentro da caixa da IHM com três M3. Depois de montadas, as duas formam um bloco rígido que fica em pé sozinho.
- **Torre.** Coluna de 400 mm em dois segmentos iguais com dois trilhos em cauda de andorinha na frente, unidos por uma emenda nas costas. Encaixa na base embaixo e na cabeça em cima.
- **Acionamento.** O motor TT fica deitado sob o teto da cabeça. O tambor de 20 mm no eixo enrola a linha, que desce até a alça da cabine.
- **Cabine.** Corre nos trilhos por quatro sapatas, na frente da coluna. Tem um ressalto em cada lateral para acionar as microchaves.
- **Porta.** Um servo SG90 encaixa por cima na lateral direita da cabine e gira a porta 90°. [Fechada](img/porta_fechada.png) · [aberta](img/porta_aberta.png)
- **Sensores.** Cinco grampos deslizam nas bordas da coluna, cada um com uma microchave KW12: três de andar à direita e dois fins de curso à esquerda. Os terminais da chave ficam voltados para fora da coluna, num vão livre de 12 mm. [Grampo com a chave, visto de cima](img/grampo_chave.png)
- **IHM compacta.** Na tampa ficam LCD 1602, joystick, indicador de andar, três PB-02 (T, 1, 2) e o AV19R para parada. O segundo SG90 é fixado por baixo da própria tampa, em dois apoios integrados; só o eixo e o ponteiro ficam para fora. A escala “?”, T, 1, 2 é gravada na tampa, com 162° nominais de abertura (54° entre marcas). Não há caixa elevada do indicador nem LED adicional. Os PB-02 ficam em fila na frente e o AV19R no canto de trás à esquerda, sobre anel amarelo. [Detalhe da montagem](img/indicador.png). Dentro: protoboards de 400 e 170 pontos na frente; espaço para a L298N atrás, à direita, à frente do servo. USB na parede esquerda e dois jaques P4 atrás. Os cabos entram pela junção com a torre.
- **Percurso.** 110 mm entre andares, 220 mm no total.

Os PB-02 usam contatos NA para os andares T/1/2 (PB3/PB4/PB15). Ligue o COM e o contato NF do AV19R a GND e PB10, verificando que o contato abre ao acionar a parada. O joystick continua fazendo seleção, confirmação, referência e reset. Confira os contatos com multímetro antes de energizar.

Furos modelados com 0,4 mm de folga diametral: **16,4 mm para PB-02** e **19,4 mm para AV19R**. Os nominais são 16 e 19 mm. [PB-02](https://www.switchelectronics.co.uk/products/black-off-on-metal-low-profile-16mm-round-momentary-push-button-switch-3a-spst) · [Metaltex AV19R](https://arquivo.metaltex.com.br/produtos/pdf/avi.pdf#page=11). O catálogo identifica AV19R como botão alternado com retenção; o cogumelo de emergência é AV19-ER2. O modelo segue o AV19R solicitado, identificado como PARADA, sem presumir equivalência com o botão de emergência de ruptura positiva. [Catálogo Metaltex](https://arquivo.metaltex.com.br/produtos/pdf/avim_rgb.pdf#page=8).

## Peças para imprimir

Imprima nesta ordem. Todas cabem numa mesa de 220 × 220 mm e foram desenhadas para imprimir sem suportes.

| # | Arquivo | Qtde | Tamanho (mm) | Massa aprox. | Posição na mesa |
|---|---|---|---|---|---|
| 1 | [gabarito.stl](stl/gabarito.stl) | 1 | 64 × 89 × 19 | 27 g | Como está. **Imprimir primeiro e testar.** |
| 2 | [base.stl](stl/base.stl) | 1 | 170 × 170 × 26 | 255,1 g | Placa na mesa |
| 3 | [segmento.stl](stl/segmento.stl) | 2 | 100 × 195 × 19 | 169 g cada | Costas na mesa, trilhos para cima. Use aba (brim) |
| 4 | [emenda.stl](stl/emenda.stl) | 1 | 80 × 80 × 10 | 35 g | Face lisa na mesa |
| 5 | [cabeca.stl](stl/cabeca.stl) | 1 | 116 × 80 × 30 | 124 g | Teto na mesa (o STL já vem virado) |
| 6 | [cabine.stl](stl/cabine.stl) | 1 | 103 × 64 × 83 | 57 g | Piso na mesa |
| 7 | [porta.stl](stl/porta.stl) | 1 | 81 × 70 × 19 | 13 g | Como está |
| 8 | [grampo.stl](stl/grampo.stl) | 5 | 27 × 30 × 26 | 5 g cada | Como está |
| 9 | [tambor.stl](stl/tambor.stl) | 1 | Ø28 × 14 | 7 g | Flange reta na mesa |
| 10 | [ihm_fundo.stl](stl/ihm_fundo.stl) | 1 | 155 × 140 × 50 | 96,9 g | Placa na mesa, colunas para cima |
| 10a | [ihm_parede_frente.stl](stl/ihm_parede_frente.stl) | 1 | 142,4 × 47,5 × 2,5 | 20,9 g | Deitada, como está |
| 10b | [ihm_parede_tras.stl](stl/ihm_parede_tras.stl) | 1 | 142,4 × 47,5 × 2,5 | 20,3 g | Deitada, como está (furos dos jaques) |
| 10c | [ihm_parede_esq.stl](stl/ihm_parede_esq.stl) | 1 | 127,4 × 47,5 × 2,5 | 18,1 g | Deitada, como está (furo do USB) |
| 10d | [ihm_parede_dir.stl](stl/ihm_parede_dir.stl) | 1 | 127,4 × 47,5 × 2,5 | 17,5 g | Deitada, como está (junção com a torre) |
| 11 | [ihm_tampa.stl](stl/ihm_tampa.stl) | 1 | 155 × 140 × 11 | 70,2 g | Face de cima na mesa (o STL já vem virado) |
| 12 | [anel_parada.stl](stl/anel_parada.stl) | 1 | 32 × 32 × 1,2 | 0,8 g | Filamento amarelo, como está |
| 13 | [ponteiro.stl](stl/ponteiro.stl) | 1 | 26,75 × 11 × 3 | 0,4 g | Face lisa na mesa. De preferência em cor forte |

As massas são estimativas de peças maciças em PLA (1,24 g/cm³), um limite superior. Use o fatiador para calcular o consumo real com perímetros e preenchimento.

Sugestão de partida: PLA, camada de 0,2 mm, 3 perímetros, 20% de preenchimento. O segmento ocupa quase toda a mesa no comprimento: se as pontas levantarem, os trilhos empenam e a cabine prende.

## Antes de imprimir as peças grandes

O gabarito testa os encaixes de que o projeto depende:

1. **Trilho e sapata.** A sapata deve correr pelo trecho de trilho com o próprio peso, sem folga lateral perceptível. Este é o teste mais importante.
2. **Barra.** O eixo do motor deve entrar firme no furo de dois chanfros. Um M3 deve passar no segundo furo e abrir rosca no terceiro. Um M2 deve passar no quarto. A fenda na ponta deve entrar justa na espessura do trecho de coluna.
3. **Chapa.** O furo grande e os dois pequenos devem coincidir com o eixo e os furos de fixação do motor real.

O gabarito ainda não testa o servo, os botões, o LCD e o joystick. Meça essas peças com paquímetro antes de imprimir a cabine e a IHM.

Se algo não servir, ajuste os parâmetros no começo dos arquivos e gere de novo com `.\gerar.ps1`:

- [elevador.scad](elevador.scad): `fit_slide`, `fit_sock`, `tt_flat`, `tt_hole_dx`, `tt_hole_sp`, `sw_hole_sp`, `servo_l`, `servo_w`, `servo_horn_z`.
- [ihm.scad](ihm.scad): `bb1`, `bb2`, `lcd_sp`, `lcd_win`, `joy_sp`, `sg_mount_z`, `sg_tab_sp`, `sg_shaft_d`, `btn_d`, `stop_d`, `dc_d`, `usb_z0`, `usb_z1`.
- [comum.scad](comum.scad): tamanho da base e posição da junção, usados pelos dois arquivos.

## Material comprado

**Fixação e transmissão:**

- Parafusos M3: 2 × 25 (motor TT), 3 × 10 (junção base–IHM), 16 × 10 (paredes da caixa da IHM nas colunas), 8 × 8 (coluna na base, na emenda e na cabeça), 5 × 8 (grampos), 4 × 10 (tampa da IHM) e 8 × 6 (LCD e joystick). Abrem rosca no plástico, sem porca.
- Parafusos M2 × 12 com porca: 10 (microchaves).
- 1 parafuso pequeno para a ponta do eixo do motor.
- Cerca de 1 m de linha de pesca trançada de 0,3 a 0,5 mm.

**Componentes que encaixam nas peças:** motor TT, 2 servos SG90 (porta e indicador), 5 microchaves KW12 com rolete, LCD 1602 com backpack I²C, joystick KY-023, três PB-02 de 16 mm, um AV19R de 19 mm, protoboards de 400 e de 170 pontos e 2 jaques P4 de painel. A lista completa de eletrônica está no [hardware](../docs/HARDWARE.md).

## Montagem

O passo a passo completo, com uma figura por etapa, parafusos de cada passo, ajuste das microchaves e problemas comuns, está no **[manual de montagem](MANUAL_MONTAGEM.md)**. Resumo:

0. Monte a caixa da IHM: encaixe as quatro paredes no rebaixo das colunas do fundo, por cima, e prenda cada uma com quatro M3 × 10 por fora.
1. Aparafuse a caixa da IHM na flange da base da torre com três M3 × 10, por dentro da caixa. Confira que as duas peças ficam apoiadas por igual na mesa.
2. Encaixe um segmento na base e trave com dois M3 pelas costas.
3. Apoie o segundo segmento sobre o primeiro e parafuse a emenda nas costas com quatro M3. Passe o dedo nos trilhos sobre a junção; se houver degrau, lixe até ficar liso.
4. Coloque os cinco grampos nas bordas da coluna, sem apertar.
5. Encaixe o servo no alojamento da cabine, com o eixo para cima, e prenda com os dois parafusos. Com o servo na posição de porta fechada, encaixe o braço no rebaixo da porta apontando para a frente e prenda pelo parafuso central. Deixe folga no cabo para todo o curso.
6. Enfie a cabine nos trilhos por cima. Ela deve descer sozinha até a base.
7. Parafuse o motor na cabeça com os dois M3 × 25, encaixe o tambor e prenda a cabeça no topo da coluna com dois M3.
8. Amarre a linha no furo do tambor e na alça da cabine, com a cabine apoiada na base. Enrole de modo que a linha desça pelo lado do centro da torre.
9. Com a cabine no nível de cada andar, deslize o grampo até a microchave clicar no meio do ressalto e aperte o parafuso. Ponha os fins de curso cerca de 8 mm além do térreo e do 2º andar.
10. Passe os cabos da torre pela abertura da junção para dentro da IHM. Monte a eletrônica nas protoboards, prenda LCD, joystick, PB-02 e AV19R na tampa, fixe o servo do indicador por baixo nos apoios integrados e encaixe o ponteiro por cima e feche a caixa com quatro M3.

## O que falta verificar

- **Deslizamento.** Plástico correndo em plástico é o maior risco desta estrutura. Só o gabarito diz se a folga de 0,35 mm serve. Um pouco de lubrificante seco de PTFE nos trilhos ajuda.
- **Cabine em balanço.** O peso do servo e da porta fica na frente e de um lado, o que tende a inclinar a cabine e prender as sapatas. Se acontecer, deslocar a alça da linha para o lado do servo.
- **Retenção.** A redução do motor TT não é autotravante: a cabine pode descer sozinha quando o motor para. Testar com carga; a [revisão](../docs/historico/REVISAO_PROJETO_2026-11-25.md) traz as correções.
- **Cabo do servo.** Acompanha a cabine e ainda não tem guia nem presilha.
- **Cotas.** Motor, servo, microchave, LCD, joystick e botões usam valores nominais, não medidos.

## Verificar colisões

`part = "colisao"` gera só as interferências entre a cabine, com a porta fechada e aberta, e as peças fixas ao longo de todo o curso:

```powershell
& "C:\Program Files\OpenSCAD\openscad.com" -o colisao.stl -D 'part=\"colisao\"' elevador.scad
```

Em 26/11/2026 o resultado só teve contatos de volume zero: a cabine apoiada no batente da base. Repita depois de mudar qualquer parâmetro.

## Revisões

Verificação digital de 10/12/2026: os nove STLs alterados (base, fundo, quatro paredes, tampa, anel e ponteiro) são malhas fechadas, orientadas e de um único componente, com a face de impressão em Z = 0. A interseção entre tampa, servo, envelope do ponteiro, botões, caixa e volumes nominais das placas teve volume zero; restaram somente superfícies de contato. Conferidos também o afastamento da passagem dos cabos em relação às colunas e aos parafusos da união. Os 33 grupos de testes do núcleo, o teste do kit e a variante de giro invertido passaram; os HEX de bancada e operação foram recompilados. Isso não substitui medir as peças reais, conferir a fiação e calibrar o servo na bancada.

- **10/12/2026 · IHM compacta e servo na tampa.** Caixa de 155 × 140 × 50 mm (17,6% menos área que os 155 × 170 mm do modelo em edição; 36,2% menos que a versão de 200 × 170 mm descrita anteriormente). Tampa com LCD, joystick, indicador, três PB-02 e AV19R; apoio do SG90 integrado por baixo, sem `indicador.stl` separado. Escala ampliada de 108° para 162° nominais; firmware atualizado para 600/1200/1800/2400 µs. Fundo, quatro paredes, tampa, anel da parada, ponteiro e base da torre precisam dos STLs desta revisão: os furos da união e a passagem dos cabos mudaram. Não misture a base antiga com a nova parede direita sem adaptar os furos.

- **09/12/2026 · caixa da IHM em faces.** A caixa deixou de ser uma peça só de 200 × 170 × 50 mm. Agora são cinco: o fundo com as quatro colunas de canto e quatro paredes retas que imprimem deitadas, em menos tempo e sem suporte. As paredes encaixam num rebaixo das colunas, apoiam num trilho baixo do fundo e levam quatro M3 × 10 cada. Furos, USB, jaques e junção com a torre ficam nos mesmos lugares. A tampa não mudou.
- **08/12/2026 · indicador de andar.** Terceiro motor do projeto: um servo SG90 sobre a tampa da IHM move um ponteiro. Peças novas: `indicador.stl` e `ponteiro.stl`. A `ihm_tampa.stl` ganhou dois furos de 3,4 mm e um de 8 mm para fixar o indicador e passar o cabo. **Se a tampa já foi impressa, não reimprima:** apoie o indicador na posição do passo 12 do manual, marque os furos por ele e fure a tampa. As outras peças não mudaram. O ventilador da cabine, que existiu entre 02/12 e 08/12, saiu do projeto.
- **01/12/2026 · grampo das microchaves.** Na primeira impressão, os terminais da KW12 batiam na haste do grampo e impediam alinhar a chave para pôr os parafusos. A haste foi afastada e agora deixa 12 mm livres na frente dos terminais (parâmetro `term_folga`). Só o `grampo.stl` mudou: reimprima os cinco.

Versões anteriores, como a torre com varões de aço, a IHM separada e o grampo antigo, estão em [arquivo/versoes](../arquivo/versoes/README.md).
