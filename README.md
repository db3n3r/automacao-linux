# automacao-linux
Automação para execução de rotinas no linux usando xdotool

## Requisitos

- Linux com sessão gráfica **X11**. No Wayland o `xdotool` não controla o mouse e o teclado de forma confiável.
- `xdotool` instalado:

```bash
# Debian / Ubuntu / Mint
sudo apt install xdotool

# Fedora
sudo dnf install xdotool

# Arch
sudo pacman -S xdotool
```

- Resolução de tela compatível com as coordenadas dos scripts. Elas chegam a X = 1808 e Y = 1045, o que corresponde a uma tela **1920x1080**. Em outra resolução, ou com zoom diferente no navegador, os cliques caem no lugar errado e as coordenadas precisam ser capturadas de novo.

Para conferir a resolução atual:

```bash
xdotool getdisplaygeometry
```

## Como capturar coordenadas

1. Deixe a janela na posição e no zoom em que o script será usado.
2. Rode o comando abaixo e, em até 3 segundos, posicione o mouse sobre o ponto desejado:

```bash
sleep 3; xdotool getmouselocation
```

3. A saída traz a posição do mouse:

```
x:605 y:414 screen:0 window:12345678
```

4. Use os valores de `x` e `y` no script:
   - `chamados.sh`: nas variáveis `POS_...` do início do arquivo, no formato `"X Y"`.
   - `tags.sh`: nas linhas `xdotool mousemove X Y click 1`.

## Uso

```bash
bash chamados.sh
bash tags.sh
```

Os scripts clicam e digitam na janela que estiver aberta, então deixe a página certa visível antes de rodar e não use o mouse nem o teclado durante a execução.
