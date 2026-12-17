# Manual de montagem da parte mecânica

Montagem do mini elevador a partir das peças impressas desta pasta: base com a IHM, torre, cabine com porta, sensores, motor e linha. A eletrônica entra no fim, ao fechar a IHM. Revisão de 10/12/2026, com caixa compacta e servo do indicador integrado na tampa, baseada no modelo 3D, **ainda não validada numa montagem real**. Anote o que não encaixar e onde a ordem puder melhorar.

Nas figuras, a peça do passo aparece em **laranja**, afastada do encaixe. O que já foi montado aparece em **cinza**, e os parafusos do passo em **dourado**.

![Elevador montado](img/montagem.png)

## Antes de começar

**Ferramentas:** chave Phillips pequena e média, chave Allen se os parafusos forem de sextavado interno, alicate de bico, lixa d’água 220 a 400, estilete, paquímetro e multímetro (para conferir as microchaves).

**Confira as peças impressas** contra a tabela do [README](README.md#peças-para-imprimir): 1 base, 2 segmentos, 1 emenda, 1 cabeça, 1 cabine, 1 porta, 5 grampos, 1 tambor, 1 fundo e 4 paredes da caixa da IHM (frente, trás, esquerda e direita), 1 tampa da IHM com apoios do servo integrados, 1 anel amarelo de 32 mm e 1 ponteiro. Retire rebarbas e fios de plástico, principalmente nos trilhos e nas sapatas da cabine.

**Separe os parafusos por passo.** Os M3 abrem rosca direto no plástico, sem porca: aperte até encostar e pare. Apertar demais espana o furo.

| Parafuso | Qtde | Passos |
|---|---:|---|
| M3 × 6 | 8 | 11 (LCD e joystick) |
| M3 × 8 | 13 | 2, 3, 4, 8 |
| M3 × 10 | 23 | 0 (16), 1, 11 |
| M3 × 25 | 2 | 7 |
| M2 × 12 com porca | 10 | 4 |
| Do servo SG90 (2 das abas e 1 do braço) | 6 | 5, 12 (3 de cada servo) |
| Da ponta do eixo do motor TT | 1 | 7 |

Também: cerca de 1 m de linha de pesca trançada de 0,3 a 0,5 mm e, se quiser, lubrificante seco de PTFE em spray.

---

## Passo 0 · Montar a caixa da IHM

![Passo 0](img/manual/passo_00.png)

1. Apoie o fundo na mesa, com as quatro colunas de canto para cima.
2. Desça cada parede por cima, com a face lisa para fora, até ela entrar no rebaixo das duas colunas e encostar no trilho baixo do fundo. A parede com dois furos redondos (jaques) vai atrás; a com o furo retangular (USB), à esquerda; a com três furos pequenos e a abertura dos cabos, à direita, do lado da torre.
3. Prenda cada parede com quatro **M3 × 10** por fora, dois em cada coluna. Aperte até encostar: o furo da coluna abre rosca no plástico.
4. Confira que as paredes ficam rentes ao topo das colunas. A tampa apoia ali no passo 11.

Se a parede entrar apertada no rebaixo, lixe as bordas da parede, não a coluna.

## Passo 1 · Unir a base da torre e a caixa da IHM

![Passo 1](img/manual/passo_01.png)

1. Use base e caixa da revisão compacta juntas. Apoie-as lado a lado numa mesa plana, com a flange da base encostada na parede direita da caixa. A caixa tem 140 mm de profundidade, fica centralizada na base de 170 mm e deixa 15 mm de base expostos na frente e atrás.
2. Por dentro da caixa, passe três **M3 × 10** pelos furos da parede e aperte na flange.
3. Confira que as duas peças apoiam por igual na mesa, sem balançar, e que a passagem de cabos da flange fica alinhada com a da parede.

## Passo 2 · Encaixar o segmento de baixo da coluna

![Passo 2](img/manual/passo_02.png)

1. Encaixe um segmento no encaixe da base, com os trilhos para a frente (lado da IHM à esquerda). Deve entrar justo, sem martelar. Se estiver apertado, lixe as laterais do encaixe, não os trilhos.
2. Pelas costas da base, aperte dois **M3 × 8** nos furos que entram no segmento.
3. Confira com um esquadro que o segmento ficou em pé, perpendicular à base.

## Passo 3 · Segmento de cima e emenda

![Passo 3](img/manual/passo_03.png)

1. Apoie o segundo segmento sobre o primeiro, com os trilhos alinhados.
2. Encoste a emenda nas costas da coluna, cobrindo a junção, e aperte quatro **M3 × 8**: dois em cada segmento.
3. Passe o dedo nos trilhos sobre a junção. Se sentir degrau, lixe até ficar liso: **um degrau aqui trava a cabine**.

## Passo 4 · Grampos e microchaves

![Passo 4](img/manual/passo_04.png)

1. Prenda uma microchave em cada grampo com dois **M2 × 12** e porca, pelos rasgos da aba, com o rolete virado para a cabine e os **terminais virados para fora**, no vão livre entre a chave e a haste do grampo. Solde os fios antes, se preferir: o vão tem espaço para a solda. Deixe os parafusos só encostados: a posição se ajusta no passo 10.

   ![Grampo com a KW12 visto de cima: terminais (dourado) no vão livre](img/grampo_chave.png)
2. Encaixe três grampos na borda **direita** da coluna, um perto de cada andar. São as chaves dos andares.
3. Encaixe dois grampos de cabeça para baixo na borda **esquerda**: um abaixo do térreo e outro acima do 2º andar. São os fins de curso.
4. Coloque um **M3 × 8** na garra de trás de cada grampo, sem apertar. Ele aperta a coluna e trava o grampo na altura.
5. Antes de seguir, com o multímetro em continuidade, identifique em cada microchave os terminais COM, NA e NF.

## Passo 5 · Servo e porta na cabine

![Passo 5](img/manual/passo_05.png)

1. Encaixe o servo de cima para baixo no alojamento da lateral direita da cabine, com o eixo para cima e do lado da frente da cabine. Prenda pelas abas com os dois parafusos que vêm com o servo.
2. Leve o servo à posição de **porta fechada** antes de montar a porta. O jeito seguro é ligar só o servo à eletrônica com o firmware de bancada: ao ligar, ele vai para a posição fechada (pulso de 1,0 ms). Se ainda não tiver a eletrônica, encaixe a porta sem o parafuso central e acerte a posição depois.
3. Encaixe o braço reto do servo no rebaixo da porta, com a porta cobrindo a frente da cabine, e prenda pelo parafuso central.
4. Gire a porta com a mão, devagar, até a posição aberta e volte. Ela não pode raspar na cabine.
5. Deixe o cabo do servo solto, sem prender ainda.

## Passo 6 · Cabine nos trilhos

![Passo 6](img/manual/passo_06.png)

1. Com a cabeça ainda fora, encaixe as sapatas da cabine nos trilhos pelo topo da coluna.
2. Solte a cabine: **ela deve descer sozinha** até apoiar na base. Se prender em algum ponto, marque o lugar, tire a cabine e lixe o trilho ali.
3. Suba e desça a cabine com a mão algumas vezes. Se ficar áspera, aplique uma camada fina de PTFE seco nos trilhos.

## Passo 7 · Motor e tambor na cabeça

![Passo 7](img/manual/passo_07.png)

1. Vire a cabeça de cabeça para baixo na mesa.
2. Encoste o motor TT na frente do encaixe, sob o teto, com o eixo do lado da abertura do teto. Aperte dois **M3 × 25** pelos furos do motor até a cabeça.
3. Encaixe o tambor no eixo do motor, com a flange reta encostada no motor, e prenda com o parafuso da ponta do eixo.
4. Gire o tambor com a mão: ele não pode raspar na abertura do teto.

## Passo 8 · Cabeça no topo da coluna

![Passo 8](img/manual/passo_08.png)

1. Passe os fios do motor para trás e encaixe a cabeça no topo da coluna.
2. Pelas costas, aperte dois **M3 × 8** nos furos que entram no segmento de cima.

## Passo 9 · Linha do tambor à cabine

![Passo 9](img/manual/passo_09.png)

1. Com a cabine apoiada na base, amarre uma ponta da linha no furo de ancoragem do tambor. Use um nó que não desliza (nó de pescador ou volta do fiel com meia-volta).
2. Passe a linha pela abertura do teto e amarre a outra ponta no furo da alça da cabine, com a linha esticada.
3. Gire o tambor com a mão, enrolando de modo que **a linha desça pelo lado do centro da torre**. A cabine deve subir reta.
4. Antes de seguir, pendure na cabine o dobro da carga que vai usar nos ensaios e confira que os nós não correm.

## Passo 10 · Ajustar as microchaves

![Passo 10](img/manual/passo_10.png)

1. Leve a cabine com a mão até o nível exato do térreo.
2. Deslize o grampo do térreo até o rolete da microchave ficar no **meio** do ressalto da lateral da cabine e ouvir o clique. Aperte o M3 de trás do grampo.
3. Ajuste a distância entre a microchave e o ressalto pelos rasgos da aba e aperte os M2. O rolete deve afundar sem forçar a cabine para o lado.
4. Repita no 1º e no 2º andar.
5. Coloque os fins de curso cerca de **8 mm** além do térreo (abaixo) e do 2º andar (acima). Confira que a cabine aciona cada um antes de bater na base ou na cabeça.
6. Com o multímetro, confira que cada chave de andar fecha só no seu andar e que os fins de curso ficam fechados (NF) em todo o curso normal.

## Passo 11 · Fiação e fechamento da IHM

![Passo 11](img/manual/passo_11.png)

1. Passe os cabos da torre (motor, servo e 5 microchaves) pela passagem da junção para dentro da caixa. Prenda o cabo do servo na cabine e no meio da coluna com abraçadeiras, num laço por trás, com folga para todo o curso.
2. Cole as protoboards de 400 e de 170 pontos nos encaixes do fundo e monte a eletrônica conforme o [passo a passo do colega](../docs/INSTRUCOES_COLEGA.md) e o [diagrama pino a pino](../docs/DIAGRAMA_KIT_BANCADA.svg).
3. Na tampa: prenda o LCD e o joystick nos pilares com **M3 × 6**. A escala do indicador já está gravada nela. Instale os três PB-02 na fila T/1/2 e o AV19R no furo PARADA, com o anel amarelo por cima. Aperte as porcas por baixo sem esmagar o plástico. Furos: 16,4 mm (PB-02) e 19,4 mm (AV19R).
4. Ainda não feche a tampa: o servo do indicador (passo 12) é preso por baixo dela. Ligue o contato NF do AV19R a PB10 e GND e os contatos NA dos PB-02 a PB3/PB4/PB15 e GND. Ao acionar PARADA, o NF deve abrir. O AV19R é alternado com retenção; não confundir com o cogumelo AV19-ER2.

## Passo 12 · Indicador de andar

![Passo 12](img/manual/passo_12.png)

1. Use a tampa compacta desta revisão. Ela já tem dois apoios internos, o furo do ressalto do eixo e a escala de 162°; a antiga caixa elevada do indicador não é usada.
2. Com a tampa virada, apresente o SG90 por dentro da caixa: eixo no furo circular e corpo estendido para a direita de quem olha o painel por cima. Encoste as abas na face inferior dos apoios e aperte os dois parafusos do servo **de baixo para cima**. Os apoios ficam 8 mm abaixo da tampa; os furos cegos têm 6,5 mm úteis. Confira a penetração dos parafusos reais para não atravessar o painel.
3. Deixe o cabo inteiramente dentro da IHM, com folga para abrir a tampa. Reserve a região abaixo do servo; a L298N fica atrás, à direita, à frente do servo (volume reservado de 50 × 45 × 30 mm). Confira conectores e dissipador antes de fechar.
4. Grave o firmware atualizado de 10/12/2026 e teste inicialmente sem ponteiro. Os pulsos de “?”, T, 1 e 2 são 600, 1200, 1800 e 2400 µs, respectivamente. O ângulo real depende do SG90: confira que chega às quatro posições sem forçar os batentes.
5. Na posição “?”, encaixe o braço reto no rebaixo inferior do ponteiro e fixe no eixo, apontando para a marca “?”. O ponteiro deve ficar cerca de 2,5 mm acima da tampa e não tocar nas letras.
6. Faça a referência e confira T, 1 e 2. Se o sentido estiver invertido, use `KIT_INDICATOR_MIRROR`; os pulsos passam a 2400, 1800, 1200 e 600 µs. Se os intervalos não coincidirem, calibre os pulsos em `kit_signals.h` e as marcas em `ihm.scad` antes de imprimir a versão final. Os HEX antigos não correspondem à escala ampliada.
7. Feche a tampa com quatro **M3 × 10** nos pilares dos cantos.

---

## Conferência final

- [ ] A base completa apoia sem balançar e não tomba quando a cabine está no 2º andar.
- [ ] A cabine desce sozinha por todo o curso, sem prender na emenda.
- [ ] A porta abre e fecha sem raspar, com a cabine em qualquer andar.
- [ ] Cada chave de andar clica no meio do ressalto; os fins de curso atuam antes dos batentes.
- [ ] A linha enrola pelo lado do centro e os nós aguentam o dobro da carga.
- [ ] Nenhum cabo fica no caminho da cabine ou da porta.
- [ ] O AV19R interrompe o movimento e exige reset; T/1/2 chamam os andares corretos.
- [ ] O ponteiro mostra “?” ao ligar, T depois da referência e acompanha a cabine até o 2º andar.

Depois da conferência, siga o [roteiro de bancada](../docs/KIT_BANCADA.md) com o firmware de bancada, que mantém o motor desligado. O primeiro movimento com o motor só acontece depois de preencher o registro de hardware, como descreve a [revisão do projeto](../docs/historico/REVISAO_PROJETO_2026-11-25.md#firmware).

## Problemas comuns

| Problema | Causa provável | O que fazer |
|---|---|---|
| A cabine prende num ponto | Degrau na emenda ou rebarba no trilho | Lixar o trilho no ponto; conferir a emenda |
| A cabine prende em todo o curso | Folga do trilho pequena para a impressora | Aumentar `fit_slide` em `elevador.scad` e reimprimir a cabine |
| A cabine inclina e trava | Peso do servo e da porta de um lado | Deslocar a alça da linha para o lado do servo |
| A cabine desce sozinha com o motor parado | A redução do TT não segura o peso | Ver a revisão: freio ao parar ou motor com rosca sem-fim |
| O grampo escorrega na coluna | M3 de trás frouxo | Apertar mais; se espanou, usar M3 × 10 |
| A microchave não clica | Rolete longe do ressalto | Aproximar a chave pelos rasgos da aba |
| Furo espanado | Aperto demais | Usar um parafuso um pouco mais longo ou uma gota de cola no furo |
