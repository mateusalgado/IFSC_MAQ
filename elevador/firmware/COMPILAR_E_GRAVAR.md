# Compilar e gravar o firmware em outro computador

Guia para baixar o repositório num PC (Windows ou Mac), compilar o firmware do elevador e gravar na Black Pill (STM32F411CEU6, cristal de 25 MHz). A biblioteca da ST, o FreeRTOS e o USB já estão dentro do repositório, em `arquivo/publicacao-mic2/ex_Barry_USB_STM32F411CE`; não é preciso baixar mais nada além das ferramentas abaixo.

## Qual firmware usar

| Firmware | O que faz | Precisa compilar? |
|---|---|---|
| `kit-bancada` | LCD (PCF8574AT em 0x3F), joystick, botões, servos da porta e do indicador, sensores e log USB. A L298N recebe PWM em ENA, mas IN1/IN2 ficam baixos: **o motor não gira**. | Não. O HEX pronto está em [kit-bancada/](kit-bancada/README.md). |
| `kit-operacao` | Tudo do de bancada **e o motor da cabine**: referência, viagens entre os andares, três velocidades e ajuste de PWM pelo painel. | Sim, com o registro de hardware preenchido pela equipe (passo 3). |

Comece pelo de bancada para conferir LCD, entradas e servos. Depois passe para o de operação.

## 1. Instalar as ferramentas

- **Git** e **Python 3.9 ou mais novo**.
  - Windows: `winget install Git.Git Python.Python.3.12`.
  - Mac: já vêm com as ferramentas de linha de comando (`xcode-select --install`).
- **Compilador ARM** (`arm-none-eabi-gcc`).
  - Windows: o que vem com o **STM32CubeIDE** (fica em `C:\ST\STM32CubeIDE_*\...\tools\bin`). Também serve o *Arm GNU Toolchain*.
  - Mac: `brew install --cask gcc-arm-embedded`.
- **STM32CubeProgrammer**, para gravar (ST-LINK ou USB).

## 2. Baixar o repositório

```powershell
git clone https://github.com/mateusalgado/IFSC_MAQ.git
```

```powershell
cd IFSC_MAQ\elevador
```

Se já tiver uma cópia antiga, atualize com `git pull` dentro de `IFSC_MAQ`.

## 3. Registro de hardware (só para o `kit-operacao`)

O firmware de operação só compila com um arquivo JSON preenchido e conferido pela equipe. Ele registra o que foi montado e define os limites do motor. Crie `firmware/kit-operacao/registro_hardware.json` com o conteúdo abaixo, **corrigindo o que não bater com a montagem real**:

```json
{
  "motor": "Motor TT 3-6 V com reducao 1:48",
  "transmissao": "Carretel no eixo do TT enrolando o fio da cabine",
  "fonte": "7-7,5 V na VM da L298N",
  "retencao": "Reducao do TT segura a cabine parada (conferido pela equipe)",
  "corte_independente": "Parada NF em PB10 e fins de curso NF em PB0/PB1; fonte desligada a mao se algo falhar",
  "registro_bancada": "DATA, quem conferiu: LCD PCF8574AT 0x3F e L298N",
  "perfil_verificado": "F411CEU6-25MHz-L298N-1kHz",
  "referencia_pct": 50, "baixa_pct": 60, "viagem_pct": 80, "alta_pct": 100,
  "teto_pct": 100, "rampa_pct_s": 100, "reversao_ms": 300
}
```

Antes de preencher, confira:

- motor, carretel e fonte como descritos;
- a cabine fica parada sozinha com o motor desligado (retenção);
- parada (PB10) e fins de curso (PB0/PB1) ligados como NF para GND. Se ainda não existem, um jumper para GND faz o papel deles na bancada, mas aí **não há parada automática no fim do curso**;
- sensores de andar em PA3 (T), PA4 (1) e PA5 (2), NA para GND. Sem o do térreo, a referência não termina e dá falha E4 em 15 s.

Os percentuais são de PWM em ENA. A L298N perde 2–3 V, por isso os valores são altos; se a cabine ficar rápida, baixe pelo painel (seção 6).

## 4. Compilar

Na pasta `IFSC_MAQ/elevador`.

**Windows (PowerShell)**, usando o compilador do STM32CubeIDE:

```powershell
$cc = (Get-ChildItem C:\ST -Recurse -Filter arm-none-eabi-gcc.exe | Select-Object -First 1).FullName
```

```powershell
python scripts/build_f411.py --cc $cc --profile kit-operacao --hardware firmware/kit-operacao/registro_hardware.json
```

**Mac (Terminal):**

```bash
python3 scripts/build_f411.py --profile kit-operacao --hardware firmware/kit-operacao/registro_hardware.json
```

Para o de bancada, troque por `--profile kit-bancada` e tire o `--hardware`.

O HEX sai em `build/f411/kit-operacao/elevador-kit-operacao.hex` (ou `build/f411/kit-bancada/elevador-kit-bancada.hex`). A última linha deve dizer `POWER PROFILE: built using the supplied hardware record.` Avisos (*warning*) vindos da pasta `arquivo/publicacao-mic2` são da biblioteca da ST e podem ser ignorados; erro no código do elevador para a compilação.

## 5. Gravar na Black Pill

**Com ST-LINK:** ligue SWDIO, SWCLK, GND e 3,3 V. No STM32CubeProgrammer, escolha ST-LINK, *Connect*, abra o HEX, marque *Verify programming* e clique em *Download*.

**Pela USB da própria placa (sem ST-LINK):** segure **BOOT0**, aperte e solte **NRST**, solte BOOT0. O Windows mostra *STM32 BOOTLOADER*. No STM32CubeProgrammer, escolha **USB**, *Connect*, abra o HEX e *Download*. Depois aperte NRST. Se não aparecer, repita segurando BOOT0 por mais tempo ou desligue a placa do resto do circuito. O resistor de 10 kΩ de ENA para GND mantém o motor parado durante a gravação.

## 6. Primeiro teste com o motor

1. Mão na emergência ou na fonte do motor.
2. Abra o terminal serial da USB (qualquer um, 115200). A cada segundo chega uma linha com `state=`, `pwm=`, `lv=`, `lcd=0x3f` e as entradas. `lcd=0x00` = LCD não respondeu (SDA/SCL, 5 V, conversor).
3. O LCD mostra `REF: SEGURE 1s`. Segure o botão do joystick 1 s e solte: a porta fecha e a cabine **desce** até o sensor do térreo (`REF    PWM  50%`). Se ela **subir**, desligue e inverta os fios do motor em OUT1/OUT2 da L298N.
4. Parado e pronto (`PRONTO`), mova o joystick para cima, volte ao centro e clique: a cabine sobe ao 1º andar.
5. Velocidade: joystick para os lados escolhe baixa, média ou alta. Para ajustar o PWM de cada uma, segure o botão 1 s com a cabine parada (tela `AJUSTE`), use cima/baixo de 1 em 1%, clique para sair.
6. Falha aparece como `!E1` a `!E9` (tabela em [TELA_LCD](../docs/TELA_LCD.md)). Corrija a causa, segure o botão 1 s e solte, depois segure de novo para refazer a referência.

Anote o que acontecer e o log USB, principalmente o PWM mínimo que move a cabine e se o ponteiro do indicador gira no sentido do mostrador (senão, recompile com `-DKIT_INDICATOR_MIRROR`).
