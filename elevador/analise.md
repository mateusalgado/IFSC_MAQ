<img src="docs/assets/ifsc-logo.png" alt="IFSC" width="30%">

# 1. Análise do sistema

> Página 1 de 4 · [Sumário](README.md)

## Problema e operação

O operador tem uma cabine guiada, três paradas e um único comando de destino. Ao ligar, o controlador desconhece a altura da cabine. A primeira ação longa no botão solicita referência ao térreo. A partir daí, um movimento do joystick altera a seleção em um andar e um clique confirma o destino. A porta da cabine fecha antes da partida e abre depois da chegada. Durante a viagem, a interface informa o último andar confirmado e o destino.

## Requisitos verificáveis

- **RF01 · Referenciar.** Encontrar o sensor do térreo ou reconhecer que a cabine já está nele. O fim de curso inferior interrompe a busca.
- **RF02 · Viajar.** Atender um destino por vez e observar os sensores na sequência física. Na chegada, zerar o comando e confirmar a permanência no andar.
- **RF07 · IHM.** Uma caixa de comando reúne LCD, joystick, um botão por andar (T, 1, 2), botão de emergência e LED de falha. Com a cabine parada e referenciada, o botão de outro andar inicia a viagem até ele. Pedidos durante movimento são recusados.
- **RF06 · Porta.** Um servomotor abre a porta com a cabine parada num andar e fecha antes de qualquer movimento. O motor da cabine só recebe comando depois do tempo de fechamento. Em falha, a porta permanece onde estava.
- **RF08 · Velocidade.** Com a cabine parada, o eixo lateral do joystick escolhe uma de três velocidades de viagem (baixa, média e alta). A escolhida aparece no LCD e vale para as viagens seguintes. A referência ao térreo usa sempre o comando mais baixo.
- **RF09 · Indicador de andar.** Um servomotor na IHM gira um ponteiro sobre um mostrador com as posições “?”, T, 1 e 2. O ponteiro mostra o último andar confirmado e vai para “?” antes da referência e em falha.
- **RF03 · Interromper.** Parada, limite, sensores incoerentes ou prazo vencido cortam o comando. Após corrigir a causa, uma pressão longa reconhece a falha e outra solicita referência.
- **RF04 · Observar.** Exibir estado e destino no LCD e fornecer diagnóstico USB para identificar entrada, sensor e comando durante o teste.
- **RF05 · Investigar o acionamento.** Com carga conhecida, comparar subida e descida no mesmo trecho. Registrar corrente, tempo e ultrapassagem em cada repetição. Na bancada inicial esses valores físicos ficam pendentes.

O levantamento distingue massa medida, geometria do desenho e especificação elétrica do fabricante. Essas três fontes sustentam a escolha do conjunto que moverá a cabine. [Ficha de levantamento](docs/FICHA_LEVANTAMENTO_ETAPA_2.md) · [Plano de MAQ](docs/historico/PLANO_DE_RETOMADA_MAQ.md)

[← Retroceder](README.md) · [Sumário](README.md) · [Avançar →](projeto.md)
