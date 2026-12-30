#!/bin/bash
# captura posicao do mouse xdotool getmouselocation

# seleciona a primeira opcao da lista em foco
selecionar_primeira_opcao() {
  xdotool key Return
  xdotool key Down
  xdotool key Return
}

# adiciona uma tag pela posicao dela na lista
# uso: adicionar_tag POSICAO ESPERA_INICIAL TABS ESPERA_LISTA
#   POSICAO         quantas vezes descer na lista ate chegar na tag
#   ESPERA_INICIAL  segundos de espera antes de comecar
#   TABS            quantos Tab ate o campo da nova tag
#   ESPERA_LISTA    segundos de espera antes de abrir a lista de tags
adicionar_tag() {
  local posicao=$1 espera_inicial=$2 tabs=$3 espera_lista=$4

  sleep "$espera_inicial"
  xdotool key --repeat "$tabs" Tab
  selecionar_primeira_opcao
  xdotool key Tab
  sleep "$espera_lista"
  xdotool key Return
  xdotool key --repeat "$posicao" Down
  xdotool key Return
}

#abre a janela de tags
xdotool mousemove 757 364 click 1
xdotool mousemove 785 845 click 1

# adiciona as tags
xdotool mousemove 1318 504 click 1
xdotool mousemove 1350 566 click 1
xdotool mousemove 1338 609 click 1
xdotool mousemove 1318 671 click 1
xdotool mousemove 1318 721 click 1
xdotool mousemove 1318 780 click 1
xdotool mousemove 1318 893 click 1
xdotool mousemove 1318 953 click 1
xdotool mousemove 1340 833 click 1
xdotool mousemove 1335 890 click 1
xdotool mousemove 1322 889 click 1
xdotool mousemove 1315 949 click 1

# Tag 1 (so a primeira lista)
xdotool key --repeat 6 Tab
selecionar_primeira_opcao

# Tags 2 e 3
adicionar_tag 1 4 4 4
adicionar_tag 2 3 3 0

# Tag 4 (fluxo proprio, com um campo a mais)
sleep 3
xdotool key --repeat 3 Tab
selecionar_primeira_opcao
sleep 2
xdotool key Tab
xdotool key Return
sleep 2 
xdotool key Tab
xdotool key Return
sleep 2
xdotool key --repeat 3 Down
xdotool key Return
sleep 2
xdotool key Tab
sleep 2
xdotool key Return
#xdotool key --repeat 50 Down
xdotool key --repeat 10 Page_Down
sleep 1
xdotool key Return

# Tags 5 a 10
adicionar_tag 4 3 2 2
adicionar_tag 5 3 3 3
adicionar_tag 6 5 3 1
adicionar_tag 7 1 3 3
adicionar_tag 8 5 3 1
adicionar_tag 9 5 3 5

sleep 2 
#xdotool mousemove 561 972 click 1
