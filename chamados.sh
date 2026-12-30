#!/bin/bash
# captura posicao do mouse xdotool getmouselocation

# coordenadas "X Y" de cada clique; ajuste aqui se a tela mudar
# (usadas sem aspas de proposito, para virarem dois argumentos)
POS_CLIQUE_1="605 414"          # primeiro clique, no inicio da rotina
POS_CLIQUE_2="336 232"          # segundo clique
POS_CLIQUE_3="1139 336"         # terceiro clique
POS_CAMPO_TEXTO="1647 362"      # campo que recebe "normalizado!"
POS_AREA_PAGINA="363 605"       # foco na pagina antes do Page_Down
POS_RODAPE_1="345 1045"         # primeiro clique depois do Page_Down
POS_RODAPE_2="114 1009"         # segundo clique depois do Page_Down
POS_CAMPO_RES="1659 426"        # campo que recebe "res"
POS_OPCAO_RES="1609 459"        # opcao da lista filtrada por "res"
POS_BOTAO_LATERAL="1808 420"    # clicado duas vezes: antes e depois dos campos abaixo
POS_CAMPO_SEM="413 535"         # campo que recebe "sem"
POS_OPCAO_SEM="387 594"         # opcao da lista filtrada por "sem"
POS_CAMPO_INFRA="220 605"       # campo que recebe "infra"
POS_OPCAO_INFRA="121 664"       # opcao da lista filtrada por "infra"
POS_CLIQUE_FINAL="278 113"      # ultimo clique, antes do F5

xdotool mousemove $POS_CLIQUE_1 click 1
sleep 5 

xdotool mousemove $POS_CLIQUE_2 click 1
sleep 1 
xdotool mousemove $POS_CLIQUE_3 click 1
sleep 1 

xdotool mousemove $POS_CAMPO_TEXTO click 1
sleep 1
xdotool key Ctrl+a
sleep 1
xdotool type "normalizado!"
sleep 1 

xdotool mousemove $POS_AREA_PAGINA click 1
sleep 1  
xdotool key Page_Down
sleep 1
xdotool mousemove $POS_RODAPE_1 click 1
sleep 2
xdotool mousemove $POS_RODAPE_2 click 1
sleep 1

xdotool mousemove $POS_CAMPO_RES click 1
sleep 1
xdotool type "res"
sleep 1
xdotool mousemove $POS_OPCAO_RES click 1
sleep 1

xdotool mousemove $POS_BOTAO_LATERAL click 1
sleep 1 

xdotool mousemove $POS_CAMPO_SEM click 1
sleep 3 

xdotool type "sem"
sleep 1 
xdotool mousemove $POS_OPCAO_SEM click 1
sleep 1 

xdotool mousemove $POS_CAMPO_INFRA click 1
sleep 1

xdotool type "infra"
sleep 3

xdotool mousemove $POS_OPCAO_INFRA click 1
sleep 2


xdotool mousemove $POS_BOTAO_LATERAL click 1

sleep 3

xdotool mousemove $POS_CLIQUE_FINAL click 1
sleep 5 


xdotool key F5

sleep 5 
