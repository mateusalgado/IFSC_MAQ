# Hardware e decisões para a montagem

A montagem provisória de 04/11/2026 está no [guia do kit de bancada](KIT_BANCADA.md). A identificação das peças disponíveis e as medidas da cabine ficam na [ficha da etapa 2](FICHA_LEVANTAMENTO_ETAPA_2.md). As referências abaixo registram a origem das escolhas.

## Confirmado no material, ainda não na bancada

O projeto do laboratório seleciona STM32F411CEU6/UFQFPN48, HSE de 25 MHz,
SYSCLK de 96 MHz, USB de 48 MHz e TIM4 como timebase da HAL. São premissas
extraídas do `.ioc` e de `main.c`, não identificação da placa que será montada.
FreeRTOS usa SysTick. Não utilizar configuração F103 de `washmachine`.

## Componentes por função

- **Controle:** placa STM32F411CEU6 e ST-LINK/SWD; confirmar MCU, cristal,
  regulador, pinout dos conectores e USB de dados real.
- **Movimento:** motor CC com redução é a proposta. Definir tensão nominal,
  corrente em vazio, nominal, partida e bloqueio, torque, redução e eixo.
- **Botões de andar:** três PB-02 de pulso NA, furação nominal de 16 mm (T, 1, 2), ligados a PB3/PB4/PB15 e GND. A tampa usa furos de 16,4 mm.
- **Parada da IHM:** AV19R com retenção, furação nominal de 19 mm (19,4 mm no STL). Ligar COM/NF entre GND e PB10; conferir que abre quando acionado. AV19R é alternado plano, diferente do cogumelo de emergência AV19-ER2. Referências dimensionais e distinção no [guia mecânico](../impressao3d/README.md).
- **Porta:** servomotor de posição pequeno, tipo SG90 (9 g), alimentado em 5 V.
  Sinal de 50 Hz com pulso de 1,0 a 2,0 ms. Confirmar modelo, curso, corrente
  de pico e sentido de giro. Não alimentar o servo pelo regulador de 3,3 V.
- **Indicador de andar:** segundo servo SG90, preso por baixo da própria tampa da IHM, com ponteiro por cima e escala gravada de 162° nominais.
  Sinal em PA6 (TIM3_CH1, 50 Hz), pulsos de 600/1200/1800/2400 µs. Alimentar em 5 V pela mesma
  fonte do servo da porta, com GND comum.
- **Potência:** módulo de ponte H dupla L298N. Canal A: ENA em PA8 (PWM de 1 kHz),
  IN1 em PB12, IN2 em PB13, OUT1/OUT2 no motor TT. Tirar o jumper de ENA e pôr um
  resistor de 10 kΩ de ENA para GND (o canal B fica livre, com o jumper): durante o reset os pinos do STM32
  flutuam e a entrada da L298 lida como alta ligaria a ponte. Entradas aceitam 3,3 V
  (nível alto mínimo de 2,3 V). GND da ponte comum com a lógica. VM de 7 a 7,5 V no
  borne de 12 V, com o jumper do regulador colocado; não usar a saída de 5 V do módulo
  para o STM32 nem para o servo. Parada normal e falha deixam ENA baixo, com o motor
  solto (sem freio). A ponte não mede nem limita corrente.
- **Alimentação:** fonte do motor dimensionada após a escolha do motor;
  alimentação regulada da lógica, desacoplamento, proteção e retorno de corrente.
- **Interface:** joystick analógico de dois eixos com botão (Y escolhe o andar, X a velocidade); LCD 16×2 e módulo I²C a confirmar.
  Ficam na tampa da [IHM](../impressao3d/README.md), com os botões de andar e a emergência.
  Backpack I²C do projeto: PCF8574AT, A0–A2 abertos, endereço 0x3F fixo no firmware. Conferir tensão e mapeamento do expansor.
- **Posição:** três sensores pontuais, um por andar; escolher contato, óptico ou
  magnético, faixa de detecção, polaridade, repetibilidade e montagem.
- **Limites:** dois fins de curso independentes dos sensores dos andares.
- **Parada:** botão acessível; definir circuito de corte da potência independente
  do software e interface de diagnóstico para o MCU.
- **Sinalização:** LED com resistor e buzzer com acionamento compatível com sua
  corrente. Não alimentar cargas desconhecidas diretamente pelo GPIO.
- **Mecânica:** guias, transmissão, fixadores, cabine leve e sistema de retenção
  contra queda; definir massa, curso, carga máxima e ponto de referência.
- **Etapa futura:** sensor de corrente e encoder. Não estão medindo nem
  protegendo contra sobrecorrente nesta versão.

## Pinagem candidata — não é esquema para ligação

A comparação inicial foi feita com o `.ioc` existente e com as tabelas de pinos
e funções alternativas do [datasheet ST, DS10314 Rev. 8](https://www.st.com/resource/en/datasheet/stm32f411ce.pdf).
As funções abaixo não se sobrepõem na proposta. A exposição nos headers da placa,
pull-ups, polaridades e conflitos do esquema físico continuam pendentes.

- PA0: eixo Y do joystick (andar), ADC1 canal 0; PA1: eixo X (velocidade), ADC1 canal 1.
  Um canal é convertido por ciclo de controle, alternando os dois.
- PA2: botão do joystick, GPIO.
- PA3, PA4, PA5: sensores dos andares 0, 1 e 2, GPIO.
- PB0 e PB1: limites inferior e superior, GPIO/EXTI0 e EXTI1 se necessário.
- PB10: parada, GPIO/EXTI10 se necessário.
- PA8: ENA da L298N, PWM TIM1_CH1, AF1, 1 kHz (PSC 5, ARR 19200 a 96 MHz), como os exemplos de analogWrite. Fica em saída
  baixa desde o início do boot até o TIM1 assumir.
- PB12/PB13: IN1/IN2 da L298N (direção). PB14 fica livre: a L298 não tem pino de espera.
- PB6/PB7: I²C1 SCL/SDA, AF4, para o LCD.
- PB5: buzzer ativo com driver externo, se necessário.
- PB3, PB4, PB15: botões T, 1 e 2 da IHM, GPIO com pull-up.
  PB3 e PB4 deixam a função JTAG; a gravação por SWD (PA13/PA14) continua igual.
- PB8: sinal do servo da porta, TIM10_CH1, AF3, 50 Hz. Implementado no perfil
  de bancada. PA6: sinal do servo do indicador de andar, TIM3_CH1, AF2, 50 Hz (até 09/12/2026 era PB9). PB9 fica livre.
- PC13: LED da base, polaridade/corrente a verificar.
- PA7: livre (TIM3_CH2, se precisar de outro PWM).
- PA11/PA12: preservar USB DM/DP; PA13/PA14: preservar SWD.
- PH0/PH1: preservar HSE; reservar NRST, BOOT0 e condicionamento de boot.

PB6/PB7 também oferecem TIM4, mas nesta proposta são I²C. Não configurar PWM
TIM4: o timer já atende à HAL. PA8 não pode exercer simultaneamente PWM e MCO
ou USB SOF. PB12 não será TIM1_BKIN se usado como direção: uma futura entrada
de corte via BKIN exige rever esse sinal. EXTI compartilha linhas por número;
não atribuir dois ports à mesma linha. DMA ainda não foi atribuído: verificar
stream/canal e prioridade de ADC/I²C após a geração CubeMX. PA9 deve continuar
disponível se a implementação USB da placa exigir detecção de VBUS.

Alimentar o joystick de forma que o ADC não ultrapasse VDDA. Tolerância a 5 V
em determinados GPIOs não autoriza 5 V em entrada analógica. Verificar pull-ups
do backpack LCD e usar adaptação de nível quando exigida pelos datasheets.
Nenhuma ponte H, fonte, corrente limite ou frequência PWM foi fechada aqui.

O servo consome picos de corrente ao partir. Alimentá-lo por uma fonte de 5 V
capaz de fornecê-los, com capacitor próximo ao conector e GND comum com a lógica.
O sinal de 3,3 V do STM32 costuma ser aceito por servos de 5 V, mas isso deve ser
conferido no modelo usado. O cabo do servo acompanha a cabine e precisa de folga
em todo o curso.

## Referência mecânica

O modelo [Elevator Lift Arduino](https://www.printables.com/model/1353500-elevator-lift-arduino)
é descrito no resultado público do próprio Printables como “DYI Elevator with
Nema 17 motor and Arduino”. A página completa não pôde ser recuperada nesta
consulta em 27/10/2026; STLs, rolamentos, transmissão e acoplamento não foram
inspecionados. Não é possível afirmar adaptação direta a motor CC.

Antes de imprimir, inspecionar arquivos e medir: fixação e eixo do motor,
transmissão (fuso/correia/cabo), folgas, curso útil, espaço para sensores, torque
e retenção ao desligar. NEMA 17 é uma referência de formato de motor de passo;
a interface PWM/direção de motor CC desta base não é um driver STEP/DIR.
Se o grupo escolher motor de passo, preservar FSM e entradas e substituir a
interface de acionamento com requisitos e testes próprios. O segundo tipo de
motor do projeto é o servo da porta, e o terceiro é o servo do indicador de andar,
ambos descritos acima.

## Uso do material de MAQ

`MAQ/PWM/DriverDeMotor.pdsprj` foi aberto como contêiner; contém PROJECT.XML,
ROOT.CDB e ROOT.DSN. No conteúdo binário foi identificada referência ao modelo
“Simple DC Motor model”. Isso confirma apenas uma referência a motor CC no
projeto: não permite certificar topologia, componentes ou ligações do esquema.
É necessário abri-lo no Proteus para revisão elétrica antes de reaproveitar.
Não foi realizada simulação Proteus nesta entrega. Os materiais de instalações
prediais/transformadores não foram usados como fórmulas de acionamento CC.

## Critério de liberação do hardware

Definir primeiro motor + transmissão + retenção + massa. Depois dimensionar
ponte/fonte/proteções, fechar esquema e mapa CubeMX, implementar o port e executar
o roteiro de bancada. Não há controle de velocidade PI nem frenagem regenerativa
implementados. Uma partida gradual em PWM limita comando; não limita corrente
de forma medida e não substitui proteção elétrica.
