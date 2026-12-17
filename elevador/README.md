<img src="docs/assets/ifsc-logo.png" alt="Instituto Federal de Santa Catarina" width="30%">

# Mini elevador didático de três andares

## Máquinas e Acionamentos · Cabine com motor CC, porta e indicador de andar com servomotores, STM32F411 e FreeRTOS

> Aluno: Mateus Salgado Barboza Costa  
> Instituto Federal de Santa Catarina · 04/11/2026  
> **Projeto encerrado em 17/12/2026 · versão final**

A cabine atende térreo, primeiro e segundo andar. O projeto usa três motores de dois tipos: um motor CC com redução sobe e desce a cabine em três velocidades, um servomotor abre e fecha a porta e outro servomotor move o ponteiro do indicador de andar na IHM, como nos elevadores antigos. O operador usa uma IHM ao lado da torre: escolhe o destino pelo joystick ou por um botão de andar, escolhe a velocidade pelo eixo lateral do joystick, acompanha a viagem no LCD e tem um botão de emergência. O [atendimento a cada requisito do enunciado](docs/ATENDIMENTO_REQUISITOS.md) está num documento próprio. O experimento de MAQ compara como carga e sentido afetam corrente, tempo e deslocamento após a detecção do andar.

**Para montar agora:** siga o [passo a passo do colega](docs/INSTRUCOES_COLEGA.md), desde o download até a montagem, gravação e percurso com chaves manuais. O [HEX de bancada pronto](firmware/kit-bancada/README.md) acompanha o repositório. Para compilar e gravar em outro computador, inclusive o firmware de operação que move o motor: [COMPILAR_E_GRAVAR](firmware/COMPILAR_E_GRAVAR.md). A ponte H é um módulo L298N. Nesse perfil o PWM chega ao ENA, IN1 e IN2 ficam baixos (motor freado), o sinal do servo da porta sai em PB8, o sinal do servo do indicador sai em PA6, o eixo de velocidade do joystick entra em PA1 e os botões de andar da IHM entram em PB3, PB4 e PB15. O fechamento da mecânica e da alimentação está na [ficha da etapa 2](docs/FICHA_LEVANTAMENTO_ETAPA_2.md).

<p align="center"><strong>SUMÁRIO</strong></p>

[**1. Análise do sistema**](analise.md) · [**2. Projeto do sistema**](projeto.md) · [**3. Implementação em C e FreeRTOS**](implementacao.md) · [**4. Testes e montagem**](testes.md)

## Começar pelos testes

Linux, WSL ou ambiente com GCC e Make, dentro desta pasta:

```sh
make test
make sanitize
```

No PowerShell:

```powershell
wsl -d Ubuntu -- make -C /mnt/c/Users/mateu/IFSC/MAQ/elevador test
```

Os testes não dependem de HAL, placa, internet ou FreeRTOS. Simulam sensores,
comandos e relógio. `sanitize` acrescenta verificações de memória e comportamento
indefinido. Não usar `-DNDEBUG`, pois os testes empregam `assert`.

## Documentação

- [Relatório técnico e vínculo com a disciplina](docs/RELATORIO.md).
- [Arquitetura, estados e operação](docs/ARQUITETURA.md).
- [Compilação ARM e integração no STM32CubeIDE](docs/INTEGRACAO.md).
- [Componentes, pinagem provisória e decisões pendentes](docs/HARDWARE.md).
- [Montagem, calibração e roteiro de bancada](docs/BANCADA.md).
- [Evidências e limites da validação](docs/VALIDACAO.md).
- [Peças para impressão 3D: torre, cabine e IHM numa base única](impressao3d/README.md) e [manual de montagem](impressao3d/MANUAL_MONTAGEM.md).
- [Versões anteriores de 3D e hardware](arquivo/versoes/README.md).
- [Tela do LCD 16×2 e códigos de falha](docs/TELA_LCD.md).
- [Firmware pronto: bancada](firmware/kit-bancada/README.md) e [operação](firmware/kit-operacao/README.md); [compilar e gravar em outro computador](firmware/COMPILAR_E_GRAVAR.md).
- [Histórico de validações e revisões datadas](docs/historico/README.md).

## Organização

```text
include/              Contratos e parâmetros
src/                  FSM, entradas, motor e formatação LCD, sem HAL
tests/                Testes determinísticos no computador
ports/stm32f411/      Tarefas FreeRTOS, USB e perfil do kit (L298N, LCD, servos)
scripts/              Compilação ARM reproduzível
firmware/             HEX prontos (bancada e operação) e guia de gravação
impressao3d/          Modelos OpenSCAD, STLs, imagens e manual de montagem
docs/                 Relatório, montagem, decisões e evidências atuais
docs/historico/       Validações e revisões datadas
arquivo/              Versões anteriores das peças e publicação de MIC2 (dependência do build)
```

## Operação prevista

1. Após ligar, o motor permanece inativo. Soltar o botão antes de usá-lo.
2. Segurar o botão do joystick por pelo menos 1 s e soltar para iniciar referência.
3. A cabine desce com comando limitado até confirmar o sensor do térreo.
4. Ao confirmar a chegada, a porta abre e fica aberta enquanto a cabine está parada.
5. Com a cabine parada, mover o joystick uma vez para selecionar o andar;
   voltar ao centro antes de outra seleção. Clique curto confirma. Os botões
   T, 1 e 2 da IHM têm o mesmo efeito que selecionar e confirmar aquele andar.
   Com a cabine parada, mover o joystick para a esquerda ou para a direita
   escolhe a velocidade da viagem: baixa, média (ao ligar) ou alta. O LCD mostra
   `[T] →2   P▯ V██_` e `PRONTO ↕AND ↔VEL` (legenda em [docs/TELA_LCD.md](docs/TELA_LCD.md)).
   Segurar o botão do joystick por 1 s com a cabine parada abre o ajuste do PWM de
   cada nível, de 1 em 1%, entre 10% e 100%. Clique curto sai. Os valores valem até desligar.
6. A porta fecha e, 0,8 s depois, a viagem começa. O motor da cabine nunca
   recebe comando com a porta comandada aberta.
   O ponteiro da IHM acompanha o último andar confirmado, inclusive ao passar
   pelo 1º andar, e volta para “?” sem referência ou em falha.
7. Pedidos pelos botões durante referência, fechamento, viagem ou chegada são descartados e o LCD mostra `OCUPADO` por 1,5 s. Movimentos do joystick nesses estados são ignorados.
8. Em falha, a porta fica onde estava. Corrigir a causa, liberar a parada/limites e
   segurar/soltar para reconhecer. Isso fecha a porta e retorna à inicialização sem
   mover a cabine. Uma nova ação longa solicita outra referência. O destino anterior
   não é retomado.

O LCD mostra o último andar confirmado, a seta com o destino, a porta e a velocidade na linha de cima; entre dois andares a linha de baixo mostra `ENTRE`. Falhas aparecem como `E1` a `E9`.
O servo da porta não tem sensor: “fechada” significa comandada fechada há 0,8 s. PWM é percentual de comando, não velocidade medida. A primeira versão para no
sensor, em movimento lento; não estima distância contínua nem desaceleração precisa.

## Dependências e preservação

O build ARM usa por padrão a cópia de `ex_Barry_USB_STM32F411CE` em
`arquivo/publicacao-mic2/`, incluída neste repositório e tratada como dependência
de leitura. O script também reconhece a base externa em `../../MIC2/labRTOS/`.
HAL STM32F4, CMSIS, FreeRTOS 10.3.1, USB CDC, startup e linker permanecem na base
original. A configuração FreeRTOS local foi derivada dela, conservando a licença.
`washmachine` foi consultado como referência de FSM, sem importar HAL, pinagem,
startup ou configuração STM32F103. Os slides foram consultados localmente; não são
duplicados nesta entrega.

O elevador passou de MIC2 para MAQ em 27/10/2026. A publicação anterior está preservada em `arquivo/publicacao-mic2/`. O relatório original registra essa origem. A capa, o sumário e a navegação seguem [MIC2](https://github.com/mateusalgado/IFSC_MIC2/tree/main/projeto-jogo) e [PROGOO](https://github.com/mateusalgado/IFSC_PROGOO_PROJECT). O logotipo foi reutilizado do material local de MIC2.
