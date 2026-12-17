#!/bin/bash

[[ -e /etc/vortex/ShellBot.sh ]] && rm /etc/vortex/ShellBot.sh 
[[ -e /etc/vortex/ultimatebot ]] && rm /etc/vortex/ultimatebot 
wget -q -O /etc/vortex/ShellBot.sh https://raw.githubusercontent.com/FasterExE/VortexVPS/main/Resources/usercodes/telebot-sh/ShellBot.sh && chmod +x /etc/vortex/ShellBot.sh > /dev/null
#wget -q -O /etc/vortex/ShellBot.sh https://raw.githubusercontent.com/FasterExE/VortexVPS/main/ShellBot.sh && chmod +x /etc/vortex/ShellBot.sh > /dev/null
#wget -q -O /etc/vortex/ultimatebot https://www.dropbox.com/s/6hzvja2mhgknl02/ultimatebot && chmod +x /etc/vortex/ultimatebot > /dev/null
wget -q -O /etc/vortex/ultimatebot https://raw.githubusercontent.com/FasterExE/VortexVPS/main/Resources/usercodes/telebot-sh/ultimatebot-ant.sh && chmod +x /etc/vortex/ultimatebot > /dev/null
#wget -q -O /etc/vortex/bot_codes https://www.dropbox.com/s/wj53654gm0lhuja/bot_codes && chmod +x /etc/vortex/bot_codes > /dev/null
wget -q -O /etc/vortex/bot_codes https://raw.githubusercontent.com/FasterExE/VortexVPS/main/Resources/usercodes/telebot-sh/bot_codes-ant.sh && chmod +x /etc/vortex/bot_codes > /dev/null
telegran_bot () {
cd /etc/vortex
if [[ "$(ps x | grep "ultimatebot" | grep -v "grep")" = "" ]]; then
echo -e "${barra}"
echo -e " INGRESA TUS CREDENCIALES DE ACCESO AL BOT"
echo -e "${barra}"
read -p " TELEGRAN BOT TOKEN: " tokenxx
read -p " TELEGRAN BOT LOGUIN: " loguin
read -p " TELEGRAN BOT PASS: " pass
#read -p " IDIOMA DEL BOT [ES]: " lang
[[ -z $lang ]] && lang="es"
echo -e "${barra}"
echo -e "${loguin}:${pass}" > ./bottokens
screen -dmS telebotusr bash ./ultimatebot "$tokenxx" "$lang" > /dev/null 2>&1
echo -e " INICIANDO CONFIGURACION DEL BOT, ESPERE"
sleep 2s
[[ $(ps x | grep "ultimatebot" | grep -v "grep" | awk '{print $1}') ]] && echo -e " RUNNING" || echo -e "BOT NO INICIADO"
echo -e "${barra}"
echo -e " COLOCA TUS CREDENCIALES EN EL BOT HACI :"
echo -e "   /access $loguin $pass"
echo -e "${barra}"
read -p " PRESIONA ENTER PARA CONTINUAR"
else
kill -9 $(ps x | grep "ultimatebot" | grep -v "grep" | awk '{print $1}') > /dev/null 2>&1
kill $(ps x | grep "telebotusr" | grep -v "grep" | awk '{print $1}') > /dev/null 2>&1
[[ -e ./bottokens ]] && rm ./bottokens
echo -e "${barra}"
echo -e " ESTAMOS DETENIENDO EL BOT"
echo -e "${barra}"
[[ -e /etc/vortex/ShellBot.sh ]] && rm /etc/vortex/ShellBot.sh 
[[ -e /etc/vortex/ultimatebot ]] && rm /etc/vortex/ultimatebot 
[[ -e /etc/vortex/bot_codes ]] && rm /etc/vortex/bot_codes
fi
cd $HOME
exit
}
telegran_bot
return 