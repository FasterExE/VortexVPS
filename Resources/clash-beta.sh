#!/bin/sh
#Autor: FasterExE 
#Alias : VortexVPS
#SCRIPT OFICIAL VortexVPS|Plus
# Formato Creado por @FasterExE | '593987072611 Whatsapp Personal
clear&&clear
fun_ip () {
MEU_IP=$(ip addr | grep 'inet' | grep -v inet6 | grep -vE '127\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | grep -o -E '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | head -1)
MEU_IP2=$(wget -qO- ipv4.icanhazip.com)
[[ "$MEU_IP" != "$MEU_IP2" ]] && IP="$MEU_IP2" || IP="$MEU_IP"
trojanport=`lsof -V -i tcp -P -n | grep -v "ESTABLISHED" |grep -v "COMMAND" | grep "LISTEN" | grep trojan | awk '{print substr($9,3); }' > /tmp/trojan.txt && echo | cat /tmp/trojan.txt | tr '\n' ' ' > /bin/vortex/trojanports.txt && cat /bin/vortex/trojanports.txt`;
troport=$(cat /bin/vortex/trojanports.txt  | sed 's/\s\+/,/g' | cut -d , -f1)
portFTP=$(lsof -V -i tcp -P -n | grep apache2 | grep -v "ESTABLISHED" |grep -v "COMMAND" | grep "LISTEN" | cut -d: -f2 | cut -d' ' -f1 | uniq)
portFTP=$(echo ${portFTP} | sed 's/\s\+/,/g' | cut -d , -f1)
}
#FUN_BAR
fun_bar () { 
comando="$1"  
_=$( $comando > /dev/null 2>&1 ) & > /dev/null 
pid=$! 
while [[ -d /proc/$pid ]]; do 
echo -ne " \033[1;33m["    
for((i=0; i<20; i++)); do    
echo -ne "\033[1;31m##"    
sleep 0.5    
done 
echo -ne "\033[1;33m]" 
sleep 1s 
echo tput cuu1 tput dl1 
done 
echo -e " \033[1;33m[\033[1;31m########################################\033[1;33m] - \033[1;32m100%\033[0m" 
sleep 1s 
} 

install_ini () {
add-apt-repository universe
apt update -y; apt upgrade -y
clear
msg -bar3
echo -e "\033[92m        -- INSTALANDO PAQUETES NECESARIOS -- "
msg -bar3
#bc
[[ $(dpkg --get-selections|grep -w "golang-go"|head -1) ]] || apt-get install golang-go -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "golang-go"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "golang-go"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install golang-go............ $ESTATUS "
#jq
[[ $(dpkg --get-selections|grep -w "jq"|head -1) ]] || apt-get install jq -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "jq"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "jq"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install jq................... $ESTATUS "
#curl
[[ $(dpkg --get-selections|grep -w "curl"|head -1) ]] || apt-get install curl -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "curl"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "curl"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install curl................. $ESTATUS "
#npm
[[ $(dpkg --get-selections|grep -w "npm"|head -1) ]] || apt-get install npm -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "npm"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "npm"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install npm.................. $ESTATUS "
#nodejs
[[ $(dpkg --get-selections|grep -w "nodejs"|head -1) ]] || apt-get install nodejs -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "nodejs"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "nodejs"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install nodejs............... $ESTATUS "
#socat
[[ $(dpkg --get-selections|grep -w "socat"|head -1) ]] || apt-get install socat -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "socat"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "socat"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install socat................ $ESTATUS "
#netcat
[[ $(dpkg --get-selections|grep -w "netcat"|head -1) ]] || apt-get install netcat -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "netcat"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "netcat"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install netcat............... $ESTATUS "
#net-tools
[[ $(dpkg --get-selections|grep -w "net-tools"|head -1) ]] || apt-get net-tools -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "net-tools"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "net-tools"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install net-tools............ $ESTATUS "
#figlet
[[ $(dpkg --get-selections|grep -w "figlet"|head -1) ]] || apt-get install figlet -y &>/dev/null
[[ $(dpkg --get-selections|grep -w "figlet"|head -1) ]] || ESTATUS=`echo -e "\033[91mFALLO DE INSTALACION"` &>/dev/null
[[ $(dpkg --get-selections|grep -w "figlet"|head -1) ]] && ESTATUS=`echo -e "\033[92mINSTALADO"` &>/dev/null
echo -e "\033[97m  # apt-get install figlet............... $ESTATUS "
msg -bar3
echo -e "\033[92m La instalacion de paquetes necesarios a finalizado"
msg -bar3
echo -e "\033[97m Si la instalacion de paquetes tiene fallas"
echo -ne "\033[97m Puede intentar de nuevo [s/n]: "
read inst
[[ $inst = @(s|S|y|Y) ]] && install_ini
echo -ne "\033[97m Deseas agregar Menu Clash Rapido [s/n]: "
read insta
[[ $insta = @(s|S|y|Y) ]] && enttrada
}


fun_insta(){
fun_ip
install_ini
msg -bar3
killall clash 1> /dev/null 2> /dev/null
echo -e " ➣ Creando Directorios y Archivos"
msg -bar3 
[[ -d /root/.config ]] && rm -rf /root/.config/* || mkdir /root/.config 
mkdir /root/.config/clash 1> /dev/null 2> /dev/null
last_version=$(curl -Ls "https://api.github.com/repos/FasterExE/clash-core/releases/latest" | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')
arch=$(arch)
if [[ $arch == "x86_64" || $arch == "x64" || $arch == "amd64" ]]; then
  arch="amd64"
elif [[ $arch == "aarch64" || $arch == "arm64" ]]; then
  arch="arm64"
else
  arch="amd64"
fi
wget -N --no-check-certificate -O /root/.config/clash/clash.gz https://github.com/FasterExE/clash-core/releases/download/${last_version}/clash-linux-${arch}-${last_version}.gz
gzip -d /root/.config/clash/clash.gz
chmod +x /root/.config/clash/clash
echo -e " ➣ Clonando Repositorio Original Dreamacro "
go get -u -v github.com/FasterExE/clash-core
clear
}



[[ -e /bin/vortex/msg ]] && source /bin/vortex/msg || source <(curl -sSL https://raw.githubusercontent.com/FasterExE/VortexVPS/main/ui/msg)
numero='^[0-9]+$'
hora=$(printf '%(%H:%M:%S)T') 
fecha=$(printf '%(%D)T')
[[ ! -d /bin/vortex/clashFiles ]] && mkdir /bin/vortex/clashFiles
clashFiles='/bin/vortex/clashFiles/'

INITClash(){
msg -bar
conFIN
read -p "Ingrese Nombre del Poster WEB de la configuracion: " cocolon
[[ -e /root/.config/clash/config.yaml ]] && sed -i "s%_dAtE%${fecha}%g" /root/.config/clash/config.yaml
[[ -e /root/.config/clash/config.yaml ]] && sed -i "s/_h0rA/${hora}/g" /root/.config/clash/config.yaml
cp /root/.config/clash/config.yaml /var/www/html/$cocolon.yaml && chmod +x /var/www/html/$cocolon.yaml
service apache2 restart
echo -e "[\033[1;31m-\033[1;33m]\033[1;31m \033[1;33m"
echo -e "\033[1;33mClash Server Instalado"
echo -e "-------------------------------------------------------"
echo -e "		\033[4;31mNOTA importante\033[0m"
echo -e "Recuerda Descargar el Fichero, o cargarlo como URL!!"
echo -e "-------------------------------------------------------"
echo -e " \033[0;31mSi Usas Clash For Android, Ultima Version  "
echo -e "  Para luego usar el Link del Fichero, y puedas ."
echo -e " Descargarlo desde cualquier sitio con acceso WEB"
echo -e "        Link Clash Valido por 30 minutos "
echo -e "    Link : \033[1;42m  http://$IP:${portFTP}/$cocolon.yaml\033[0m"
echo -e "-------------------------------------------------------"
#read -p "PRESIONA ENTER PARA CARGAR ONLINE"
echo -e "\033[1;32mRuta de Configuracion: /root/.config/clash/config.yaml"
echo -e "\033[1;31mPRESIONE ENTER PARA CONTINUAR\033[0m"
scr=$(echo $(($RANDOM*3))|head -c 3)
unset yesno
echo -e " ENLACE VALIDO POR 30 MINUTOS? " 
while [[ ${yesno} != @(s|S|y|Y|n|N) ]]; do
read -p "[S/N]: " yesno
tput cuu1 && tput dl1
done
[[ ${yesno} = @(s|S|y|Y) ]] &&  { 
killall clash > /dev/null &1>&2
screen -dmS clashse_$cocolon /root/.config/clash/clash
echo '#!/bin/bash -e' > /root/.config/clash/$cocolon.sh
echo "sleep 1800s" >> /root/.config/clash/$cocolon.sh && echo -e " ACTIVO POR 30 MINUTOS "  || echo " Validacion Incorrecta "
echo "mv /var/www/html/$cocolon.yaml ${clashFiles}$cocolon.yaml" >> /root/.config/clash/$cocolon.sh
echo 'echo "Fichero removido a ${clashFiles}$cocolon.yaml"' >> /root/.config/clash/$cocolon.sh
echo "service apache2 restart" >> /root/.config/clash/$cocolon.sh
echo "rm -f /root/.config/clash/$cocolon.sh" >> /root/.config/clash/$cocolon.sh
echo 'exit' >> /root/.config/clash/$cocolon.sh && screen -dmS clash${scr} bash /root/.config/clash/$cocolon.sh
} 
echo -e "Proceso Finalizado"

}

configINIT_rule () {
mode=$1
[[ -z ${mode} ]] && exit
unset tropass
echo '#SCRIPT OFICIAL VortexVPS|Plus
# Formato Creado por @FasterExE | +593987072611 Whatsapp Personal
# Creado el _dAtE - _h0rA
port: 8080
socks-port: 7891
redir-port: 7892
allow-lan: true
bind-address: "*"
mode: rule
log-level: info
external-controller: "0.0.0.0:9090"
secret: ""

dns:
  enable: true
  listen: :53
  enhanced-mode: fake-ip
  nameserver:
    - 114.114.114.114
    - 223.5.5.5
    - 8.8.8.8
    - 45.71.185.100
    - 204.199.156.138
    - 1.1.1.1
  fallback: []
  fake-ip-filter:
    - +.stun.*.*
    - +.stun.*.*.*
    - +.stun.*.*.*.*
    - +.stun.*.*.*.*.*
    - "*.n.n.srv.nintendo.net"
    - +.stun.playstation.net
    - xbox.*.*.microsoft.com
    - "*.*.xboxlive.com"
    - "*.msftncsi.com"
    - "*.msftconnecttest.com"
    - WORKGROUP    
tun:
  enable: true
  stack: gvisor
  auto-route: true
  auto-detect-interface: true
  dns-hijack:
    - any:53

# Clash for Windows
cfw-bypass:
  - qq.com
  - music.163.com
  - "*.music.126.net"
  - localhost
  - 127.*
  - 10.*
  - 172.16.*
  - 172.17.*
  - 172.18.*
  - 172.19.*
  - 172.20.*
  - 172.21.*
  - 172.22.*
  - 172.23.*
  - 172.24.*
  - 172.25.*
  - 172.26.*
  - 172.27.*
  - 172.28.*
  - 172.29.*
  - 172.30.*
  - 172.31.*
  - 192.168.*
  - <local>
cfw-latency-timeout: 5000
    
proxy-groups:
- name: "VortexVPS-ADM"
  type: select
  proxies:    ' > /root/.config/clash/config.yaml
#sed -i "s/+/'/g"  /root/.config/clash/config.yaml
foc=1
[[ -e /usr/local/etc/trojan/config.json ]] && ConfTrojINI
unset yesno
foc=1
[[ -e /etc/v2ray/config.json ]] && ConfV2RINI
unset yesno
foc=1								
[[ -e /etc/xray/config.json ]] && ConfXRINI
}

configINIT_global () {
mode=$1
[[ -z ${mode} ]] && exit
unset tropass
echo '#SCRIPT OFICIAL VortexVPS|Plus
# Formato Creado por @FasterExE | +593987072611 Whatsapp Personal
# Creado el _dAtE - _h0rA
port: 8080
socks-port: 7891
redir-port: 7892
allow-lan: true
bind-address: "*"
mode: global
log-level: info
external-controller: "0.0.0.0:9090"
secret: ""
dns:
  enable: true
  listen: :53
  enhanced-mode: fake-ip
  nameserver:
    - 114.114.114.114
    - 223.5.5.5
    - 8.8.8.8
    - 45.71.185.100
    - 204.199.156.138
    - 1.1.1.1
  fallback: []
  fake-ip-filter:
    - +.stun.*.*
    - +.stun.*.*.*
    - +.stun.*.*.*.*
    - +.stun.*.*.*.*.*
    - "*.n.n.srv.nintendo.net"
    - +.stun.playstation.net
    - xbox.*.*.microsoft.com
    - "*.*.xboxlive.com"
    - "*.msftncsi.com"
    - "*.msftconnecttest.com"
    - WORKGROUP    
tun:
  enable: true
  stack: gvisor
  auto-route: true
  auto-detect-interface: true
  dns-hijack:
    - any:53

# Clash for Windows
cfw-bypass:
  - qq.com
  - music.163.com
  - "*.music.126.net"
  - localhost
  - 127.*
  - 10.*
  - 172.16.*
  - 172.17.*
  - 172.18.*
  - 172.19.*
  - 172.20.*
  - 172.21.*
  - 172.22.*
  - 172.23.*
  - 172.24.*
  - 172.25.*
  - 172.26.*
  - 172.27.*
  - 172.28.*
  - 172.29.*
  - 172.30.*
  - 172.31.*
  - 192.168.*
  - <local>
cfw-latency-timeout: 5000   
 ' > /root/.config/clash/config.yaml
#sed -i "s/+/'/g"  /root/.config/clash/config.yaml
foc=1
[[ -e /usr/local/etc/trojan/config.json ]] && ConfTrojINI
unset yesno
foc=1
[[ -e /etc/v2ray/config.json ]] && ConfV2RINI
unset yesno
foc=1								
[[ -e /etc/xray/config.json ]] && ConfXRINI
}

proxyTRO() {
fun_ip
[[ $mode = 1 ]] && echo -e "    - $1" >> /root/.config/clash/config.yaml
proTRO+="- name: $1\n  type: trojan\n  server: ${IP}\n  port: ${troport}\n  password: "$2"\n  udp: true\n  sni: $3\n  alpn:\n  - h2\n  - http/1.1\n  skip-cert-verify: true\n\n" 
  }

ConfTrojINI() {
echo -e " DESEAS AÑADIR TU ${foc} CONFIG TROJAN " 
while [[ ${yesno} != @(s|S|y|Y|n|N) ]]; do
read -p " [S/N]: " yesno

tput cuu1 && tput dl1
done
[[ ${yesno} = @(s|S|y|Y) ]] &&  { 
unset yesno
foc=$(($foc + 1))
echo -ne "\033[1;33m ➣ PERFIL TROJAN CLASH "
read -p ": " nameperfil
msg -bar3
[[ -z ${UUID} ]] && view_usert || { 
echo -e " USER ${Usr} : ${UUID}"
msg -bar3
}
echo -ne "\033[1;33m ➣ SNI o HOST "
read -p ": " trosni
msg -bar3
proxyTRO ${nameperfil} ${UUID} ${trosni}
ConfTrojINI
								}
}

proxyV2R() {
#proxyV2R ${nameperfil} ${trosni} ${uid} ${aluuiid} ${net} ${parche} ${v2port}
fun_ip
[[ $mode = 1 ]] && echo -e "    - $1" >> /root/.config/clash/config.yaml
proV2R+="- name: $1\n  type: vmess\n  server: ${IP}\n  port: $7\n  uuid: $3\n  alterId: $4\n  cipher: auto\n  udp: true\n  tls: true\n  skip-cert-verify: true\n  servername: $2\n  network: $5\n  ws-opts:  \n       path: $6\n       headers:\n         Host: $2\n  \n\n" 
  }
  
proxyV2Rgprc() {
#config=/usr/local/x-ui/bin/config.json
#cat $config | jq .inbounds[].settings.clients | grep id
#proxyV2R ${nameperfil} ${trosni} ${uid} ${aluuiid} ${net} ${parche} ${v2port}
fun_ip
[[ $mode = 1 ]] && echo -e "    - $1" >> /root/.config/clash/config.yaml
proV2R+="
- name: $1\n  server: ${IP}\n  port: $7\n  type: vmess\n  uuid: $3\n  alterId: $4\n  cipher: auto\n  tls: true\n  skip-cert-verify: true\n  network: grpc\n  servername: $2\n  grpc-opts:\n    grpc-mode: gun\n    grpc-service-name: $6\n  udp: true \n\n"
  }
proxyXR() {
#proxyV2R ${nameperfil} ${trosni} ${uid} ${aluuiid} ${net} ${parche} ${v2port}
fun_ip
[[ $mode = 1 ]] && echo -e "    - $1" >> /root/.config/clash/config.yaml
proXR+="- name: $1\n  type: vmess\n  server: ${IP}\n  port: $7\n  uuid: $3\n  alterId: $4\n  cipher: auto\n  udp: true\n  tls: true\n  skip-cert-verify: true\n  servername: $2\n  network: $5\n  ws-opts:  \n       path: $6\n       headers:\n         Host: $2\n  \n\n" 
  }
  
proxyXRgprc() {
#config=/usr/local/x-ui/bin/config.json
#cat $config | jq .inbounds[].settings.clients | grep id
#proxyV2R ${nameperfil} ${trosni} ${uid} ${aluuiid} ${net} ${parche} ${v2port}
fun_ip
[[ $mode = 1 ]] && echo -e "    - $1" >> /root/.config/clash/config.yaml
proXR+="
- name: $1\n  server: ${IP}\n  port: $7\n  type: vmess\n  uuid: $3\n  alterId: $4\n  cipher: auto\n  tls: true\n  skip-cert-verify: true\n  network: grpc\n  servername: $2\n  grpc-opts:\n    grpc-mode: gun\n    grpc-service-name: $6\n  udp: true \n\n"
  }

ConfV2RINI() {
echo -e " DESEAS AÑADIR TU ${foc} CONFIG V2RAY " 
while [[ ${yesno} != @(s|S|y|Y|n|N) ]]; do
read -p "[S/N]: " yesno
tput cuu1 && tput dl1
done
[[ ${yesno} = @(s|S|y|Y) ]] &&  { 
unset yesno
foc=$(($foc + 1))
echo -ne "\033[1;33m ➣ PERFIL V2RAY CLASH "
read -p ": " nameperfil
msg -bar3
[[ -z ${uid} ]] && view_user || { 
echo -e " USER ${ps}"
msg -bar3
}
echo -ne "\033[1;33m ➣ SNI o HOST "
read -p ": " trosni
msg -bar3

		ps=$(jq .inbounds[].settings.clients[$opcion].email $config) && [[ $ps = null ]] && ps="default"
		uid=$(jq .inbounds[].settings.clients[$opcion].id $config)
		aluuiid=$(jq .inbounds[].settings.clients[$opcion].alterId $config)
		add=$(jq '.inbounds[].domain' $config) && [[ $add = null ]] && add=$(wget -qO- ipv4.icanhazip.com)
		host=$(jq '.inbounds[].streamSettings.wsSettings.headers.Host' $config) && [[ $host = null ]] && host=''
		net=$(jq '.inbounds[].streamSettings.network' $config)
		parche=$(jq -r .inbounds[].streamSettings.wsSettings.path $config) && [[ $path = null ]] && parche='' 
		v2port=$(jq '.inbounds[].port' $config)
		tls=$(jq '.inbounds[].streamSettings.security' $config)
		[[ $net = '"grpc"' ]] && path=$(jq '.inbounds[].streamSettings.grpcSettings.serviceName'  $config) || path=$(jq '.inbounds[].streamSettings.wsSettings.path' $config)
		addip=$(wget -qO- ifconfig.me)

[[ $net = '"grpc"' ]] && {
proxyV2Rgprc ${nameperfil} ${trosni} ${uid} ${aluuiid} ${net} ${path} ${v2port}
} || {
proxyV2R ${nameperfil} ${trosni} ${uid} ${aluuiid} ${net} ${parche} ${v2port}
}

ConfV2RINI
	} 
}

ConfXRINI() {
echo -e " DESEAS AÑADIR TU ${foc} CONFIG XRAY " 
while [[ ${yesno} != @(s|S|y|Y|n|N) ]]; do
read -p "[S/N]: " yesno
tput cuu1 && tput dl1
done
[[ ${yesno} = @(s|S|y|Y) ]] &&  { 
unset yesno
foc=$(($foc + 1))
echo -ne "\033[1;33m ➣ PERFIL XRAY CLASH "
read -p ": " nameperfilX
msg -bar3
[[ -z ${uidX} ]] && _view_userXR || { 
echo -e " USER ${ps} XRAY"
msg -bar3
}
echo -ne "\033[1;33m ➣ SNI o HOST "
read -p ": " trosniX
msg -bar3
		psX=$(jq .inbounds[].settings.clients[$opcion].email $config) && [[ $ps = null ]] && ps="default"
		uidX=$(jq .inbounds[].settings.clients[$opcion].id $config)
		aluuiidX=$(jq .inbounds[].settings.clients[$opcion].alterId $config)
		addX=$(jq '.inbounds[].domain' $config) && [[ $add = null ]] && addX=$(wget -qO- ipv4.icanhazip.com)
		hostX=$(jq '.inbounds[].streamSettings.wsSettings.headers.Host' $config) && [[ $host = null ]] && host=''
		netX=$(jq '.inbounds[].streamSettings.network' $config)
		parcheX=$(jq -r .inbounds[].streamSettings.wsSettings.path $config) && [[ $pathX = null ]] && parcheX='' 
		v2portX=$(jq '.inbounds[].port' $config)
		tlsX=$(jq '.inbounds[].streamSettings.security' $config)
		[[ $netX = '"grpc"' ]] && pathX=$(jq '.inbounds[].streamSettings.grpcSettings.serviceName'  $config) || pathX=$(jq '.inbounds[].streamSettings.wsSettings.path' $config)
		addip=$(wget -qO- ifconfig.me)

[[ $netX = '"grpc"' ]] && {
proxyXRgprc ${nameperfilX} ${trosniX} ${uidX} ${aluuiidX} ${netX} ${pathX} ${v2portX}
} || {
proxyXR ${nameperfilX} ${trosniX} ${uidX} ${aluuiidX} ${netX} ${parcheX} ${v2portX}
}

ConfXRINI
							}
}

confRULE() {
[[ $mode = 1 ]] && echo -e '
  url: http://www.gstatic.com/generate_204
  interval: 300
 
###################################
# VortexVPS-ADM

# By VortexVPS By CGH
- name: "【 ✵ 𝚂𝚎𝚛𝚟𝚎𝚛-𝙿𝚁𝙴𝙼𝙸𝚄𝙼 ✵ 】"
  type: select
  proxies: 
    - "VortexVPS-ADM"

#- name: "【 📱 +593987072611 】"
#  type: select
#  proxies:
#    - "VortexVPS-ADM"

Rule:
# Unbreak
# > Google
- DOMAIN-SUFFIX,googletraveladservices.com,VortexVPS-ADM
- DOMAIN,dl.google.com,VortexVPS-ADM
- DOMAIN,mtalk.google.com,VortexVPS-ADM

# Internet Service Providers VortexVPS-ADM 运营商劫持
- DOMAIN-SUFFIX,17gouwuba.com,VortexVPS-ADM
- DOMAIN-SUFFIX,186078.com,VortexVPS-ADM
- DOMAIN-SUFFIX,189zj.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,285680.com,VortexVPS-ADM
- DOMAIN-SUFFIX,3721zh.com,VortexVPS-ADM
- DOMAIN-SUFFIX,4336wang.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,51chumoping.com,VortexVPS-ADM
- DOMAIN-SUFFIX,51mld.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,51mypc.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,58mingri.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,58mingtian.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,5vl58stm.com,VortexVPS-ADM
- DOMAIN-SUFFIX,6d63d3.com,VortexVPS-ADM
- DOMAIN-SUFFIX,7gg.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,91veg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,9s6q.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,adsame.com,VortexVPS-ADM
- DOMAIN-SUFFIX,aiclk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,akuai.top,VortexVPS-ADM
- DOMAIN-SUFFIX,atplay.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,baiwanchuangyi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,beerto.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,beilamusi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,benshiw.net,VortexVPS-ADM
- DOMAIN-SUFFIX,bianxianmao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bryonypie.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cishantao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cszlks.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cudaojia.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dafapromo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,daitdai.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dsaeerf.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dugesheying.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dv8c1t.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,echatu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,erdoscs.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fan-yong.com,VortexVPS-ADM
- DOMAIN-SUFFIX,feih.com.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,fjlqqc.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fkku194.com,VortexVPS-ADM
- DOMAIN-SUFFIX,freedrive.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,gclick.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,goufanli100.com,VortexVPS-ADM
- DOMAIN-SUFFIX,goupaoerdai.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gouwubang.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gzxnlk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,haoshengtoys.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hyunke.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ichaosheng.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ishop789.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jdkic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jiubuhua.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jsncke.com,VortexVPS-ADM
- DOMAIN-SUFFIX,junkucm.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jwg365.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,kawo77.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kualianyingxiao.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,kumihua.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ltheanine.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,maipinshangmao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,minisplat.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,mkitgfs.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mlnbike.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mobjump.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nbkbgd.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,newapi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pinzhitmall.com,VortexVPS-ADM
- DOMAIN-SUFFIX,poppyta.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qianchuanghr.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qichexin.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qinchugudao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,quanliyouxi.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,qutaobi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ry51w.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sg536.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifubo.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifuce.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifuda.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifufu.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifuge.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifugu.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifuhe.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifuhu.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifuji.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,sifuka.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,smgru.net,VortexVPS-ADM
- DOMAIN-SUFFIX,taoggou.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tcxshop.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tjqonline.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,topitme.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tt3sm4.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,tuia.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,tuipenguin.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tuitiger.com,VortexVPS-ADM
- DOMAIN-SUFFIX,websd8.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wsgblw.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wx16999.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xchmai.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xiaohuau.xyz,VortexVPS-ADM
- DOMAIN-SUFFIX,ygyzx.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,yinmong.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yitaopt.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yjqiqi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yukhj.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zhaozecheng.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,zhenxinet.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zlne800.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zunmi.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,zzd6.com,VortexVPS-ADM
- IP-CIDR,39.107.15.115/32,VortexVPS-ADM,no-resolve
- IP-CIDR,47.89.59.182/32,VortexVPS-ADM,no-resolve
- IP-CIDR,103.49.209.27/32,VortexVPS-ADM,no-resolve
- IP-CIDR,123.56.152.96/32,VortexVPS-ADM,no-resolve
# > ChinaTelecom
- IP-CIDR,61.160.200.223/32,VortexVPS-ADM,no-resolve
- IP-CIDR,61.160.200.242/32,VortexVPS-ADM,no-resolve
- IP-CIDR,61.160.200.252/32,VortexVPS-ADM,no-resolve
- IP-CIDR,61.174.50.214/32,VortexVPS-ADM,no-resolve
- IP-CIDR,111.175.220.163/32,VortexVPS-ADM,no-resolve
- IP-CIDR,111.175.220.164/32,VortexVPS-ADM,no-resolve
- IP-CIDR,122.229.8.47/32,VortexVPS-ADM,no-resolve
- IP-CIDR,122.229.29.89/32,VortexVPS-ADM,no-resolve
- IP-CIDR,124.232.160.178/32,VortexVPS-ADM,no-resolve
- IP-CIDR,175.6.223.15/32,VortexVPS-ADM,no-resolve
- IP-CIDR,183.59.53.237/32,VortexVPS-ADM,no-resolve
- IP-CIDR,218.93.127.37/32,VortexVPS-ADM,no-resolve
- IP-CIDR,221.228.17.152/32,VortexVPS-ADM,no-resolve
- IP-CIDR,221.231.6.79/32,VortexVPS-ADM,no-resolve
- IP-CIDR,222.186.61.91/32,VortexVPS-ADM,no-resolve
- IP-CIDR,222.186.61.95/32,VortexVPS-ADM,no-resolve
- IP-CIDR,222.186.61.96/32,VortexVPS-ADM,no-resolve
- IP-CIDR,222.186.61.97/32,VortexVPS-ADM,no-resolve
# > ChinaUnicom
- IP-CIDR,106.75.231.48/32,VortexVPS-ADM,no-resolve
- IP-CIDR,119.4.249.166/32,VortexVPS-ADM,no-resolve
- IP-CIDR,220.196.52.141/32,VortexVPS-ADM,no-resolve
- IP-CIDR,221.6.4.148/32,VortexVPS-ADM,no-resolve
# > ChinaMobile
- IP-CIDR,114.247.28.96/32,VortexVPS-ADM,no-resolve
- IP-CIDR,221.179.131.72/32,VortexVPS-ADM,no-resolve
- IP-CIDR,221.179.140.145/32,VortexVPS-ADM,no-resolve
# > Dr.Peng
# - IP-CIDR,10.72.25.0/24,VortexVPS-ADM,no-resolve
- IP-CIDR,115.182.16.79/32,VortexVPS-ADM,no-resolve
- IP-CIDR,118.144.88.126/32,VortexVPS-ADM,no-resolve
- IP-CIDR,118.144.88.215/32,VortexVPS-ADM,no-resolve
- IP-CIDR,118.144.88.216/32,VortexVPS-ADM,no-resolve
- IP-CIDR,120.76.189.132/32,VortexVPS-ADM,no-resolve
- IP-CIDR,124.14.21.147/32,VortexVPS-ADM,no-resolve
- IP-CIDR,124.14.21.151/32,VortexVPS-ADM,no-resolve
- IP-CIDR,180.166.52.24/32,VortexVPS-ADM,no-resolve
- IP-CIDR,211.161.101.106/32,VortexVPS-ADM,no-resolve
- IP-CIDR,220.115.251.25/32,VortexVPS-ADM,no-resolve
- IP-CIDR,222.73.156.235/32,VortexVPS-ADM,no-resolve

# Malware 恶意网站
# > 快压
# https://zhuanlan.zhihu.com/p/39534279
- DOMAIN-SUFFIX,kuaizip.com,VortexVPS-ADM
# > MacKeeper
# https://www.lizhi.io/blog/40002904
- DOMAIN-SUFFIX,mackeeper.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zryydi.com,VortexVPS-ADM
# > Adobe Flash China Special Edition
# https://www.zhihu.com/question/281163698/answer/441388130
- DOMAIN-SUFFIX,flash.cn,VortexVPS-ADM
- DOMAIN,geo2.adobe.com,VortexVPS-ADM
# > C&J Marketing 思杰马克丁软件
# https://www.zhihu.com/question/46746200
- DOMAIN-SUFFIX,4009997658.com,VortexVPS-ADM
- DOMAIN-SUFFIX,abbyychina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bartender.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,betterzip.net,VortexVPS-ADM
- DOMAIN-SUFFIX,betterzipcn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,beyondcompare.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,bingdianhuanyuan.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,chemdraw.com.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,cjmakeding.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cjmkt.com,VortexVPS-ADM
- DOMAIN-SUFFIX,codesoftchina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,coreldrawchina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,crossoverchina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dongmansoft.com,VortexVPS-ADM
- DOMAIN-SUFFIX,earmasterchina.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,easyrecoverychina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ediuschina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,flstudiochina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,formysql.com,VortexVPS-ADM
- DOMAIN-SUFFIX,guitarpro.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,huishenghuiying.com.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,hypersnap.net,VortexVPS-ADM
- DOMAIN-SUFFIX,iconworkshop.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,imindmap.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,jihehuaban.com.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,keyshot.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,kingdeecn.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,logoshejishi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,luping.net.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,mairuan.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,mairuan.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mairuan.com.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,mairuan.net,VortexVPS-ADM
- DOMAIN-SUFFIX,mairuanwang.com,VortexVPS-ADM
- DOMAIN-SUFFIX,makeding.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mathtype.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,mindmanager.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,mindmanager.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,mindmapper.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,mycleanmymac.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nicelabel.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,ntfsformac.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,ntfsformac.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,overturechina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,passwordrecovery.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,pdfexpert.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,photozoomchina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,shankejingling.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ultraiso.net,VortexVPS-ADM
- DOMAIN-SUFFIX,vegaschina.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,xmindchina.net,VortexVPS-ADM
- DOMAIN-SUFFIX,xshellcn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yihuifu.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,yuanchengxiezuo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zbrushcn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zhzzx.com,VortexVPS-ADM

# Global Area Network
# (VortexVPS-ADM)
# (Music)
# > Deezer
# USER-AGENT,Deezer*,VortexVPS-ADM
- DOMAIN-SUFFIX,deezer.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dzcdn.net,VortexVPS-ADM
# > KKBOX
- DOMAIN-SUFFIX,kkbox.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kkbox.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,kfs.io,VortexVPS-ADM
# > JOOX
# USER-AGENT,WeMusic*,VortexVPS-ADM
# USER-AGENT,JOOX*,VortexVPS-ADM
- DOMAIN-SUFFIX,joox.com,VortexVPS-ADM
# > Pandora
# USER-AGENT,Pandora*,VortexVPS-ADM
- DOMAIN-SUFFIX,pandora.com,VortexVPS-ADM
# > SoundCloud
# USER-AGENT,SoundCloud*,VortexVPS-ADM
- DOMAIN-SUFFIX,p-cdn.us,VortexVPS-ADM
- DOMAIN-SUFFIX,sndcdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,soundcloud.com,VortexVPS-ADM
# > Spotify
# USER-AGENT,Spotify*,VortexVPS-ADM
- DOMAIN-SUFFIX,pscdn.co,VortexVPS-ADM
- DOMAIN-SUFFIX,scdn.co,VortexVPS-ADM
- DOMAIN-SUFFIX,spotify.com,VortexVPS-ADM
- DOMAIN-SUFFIX,spoti.fi,VortexVPS-ADM
- DOMAIN-KEYWORD,spotify.com,VortexVPS-ADM
- DOMAIN-KEYWORD,-spotify-com,VortexVPS-ADM
# > TIDAL
# USER-AGENT,TIDAL*,VortexVPS-ADM
- DOMAIN-SUFFIX,tidal.com,VortexVPS-ADM
# > YouTubeMusic
# USER-AGENT,com.google.ios.youtubemusic*,VortexVPS-ADM
# USER-AGENT,YouTubeMusic*,VortexVPS-ADM
# (Video)
# > All4
# USER-AGENT,All4*,VortexVPS-ADM
- DOMAIN-SUFFIX,c4assets.com,VortexVPS-ADM
- DOMAIN-SUFFIX,channel4.com,VortexVPS-ADM
# > AbemaTV
# USER-AGENT,AbemaTV*,VortexVPS-ADM
- DOMAIN-SUFFIX,abema.io,VortexVPS-ADM
- DOMAIN-SUFFIX,ameba.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,abema.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,hayabusa.io,VortexVPS-ADM
- DOMAIN,abematv.akamaized.net,VortexVPS-ADM
- DOMAIN,ds-linear-abematv.akamaized.net,VortexVPS-ADM
- DOMAIN,ds-vod-abematv.akamaized.net,VortexVPS-ADM
- DOMAIN,linear-abematv.akamaized.net,VortexVPS-ADM
# > Amazon Prime Video
# USER-AGENT,InstantVideo.US*,VortexVPS-ADM
# USER-AGENT,Prime%20Video*,VortexVPS-ADM
- DOMAIN-SUFFIX,aiv-cdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,aiv-delivery.net,VortexVPS-ADM
- DOMAIN-SUFFIX,amazonvideo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,primevideo.com,VortexVPS-ADM
- DOMAIN,avodmp4s3ww-a.akamaihd.net,VortexVPS-ADM
- DOMAIN,d25xi40x97liuc.cloudfront.net,VortexVPS-ADM
- DOMAIN,dmqdd6hw24ucf.cloudfront.net,VortexVPS-ADM
- DOMAIN,d22qjgkvxw22r6.cloudfront.net,VortexVPS-ADM
- DOMAIN,d1v5ir2lpwr8os.cloudfront.net,VortexVPS-ADM
- DOMAIN-KEYWORD,avoddashs,VortexVPS-ADM
# > Bahamut
# USER-AGENT,Anime*,VortexVPS-ADM
- DOMAIN-SUFFIX,bahamut.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,gamer.com.tw,VortexVPS-ADM
- DOMAIN,gamer-cds.cdn.hinet.net,VortexVPS-ADM
- DOMAIN,gamer2-cds.cdn.hinet.net,VortexVPS-ADM
# > BBC iPlayer
# USER-AGENT,BBCiPlayer*,VortexVPS-ADM
- DOMAIN-SUFFIX,bbc.co.uk,VortexVPS-ADM
- DOMAIN-SUFFIX,bbci.co.uk,VortexVPS-ADM
- DOMAIN-KEYWORD,bbcfmt,VortexVPS-ADM
- DOMAIN-KEYWORD,uk-live,VortexVPS-ADM
# > DAZN
# USER-AGENT,DAZN*,VortexVPS-ADM
- DOMAIN-SUFFIX,dazn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dazn-api.com,VortexVPS-ADM
- DOMAIN,d151l6v8er5bdm.cloudfront.net,VortexVPS-ADM
- DOMAIN-KEYWORD,voddazn,VortexVPS-ADM
# > Disney+
# USER-AGENT,Disney+*,VortexVPS-ADM
- DOMAIN-SUFFIX,bamgrid.com,VortexVPS-ADM
- DOMAIN-SUFFIX,disney-plus.net,VortexVPS-ADM
- DOMAIN-SUFFIX,disneyplus.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dssott.com,VortexVPS-ADM
- DOMAIN,cdn.registerdisney.go.com,VortexVPS-ADM
# > encoreTVB
# USER-AGENT,encoreTVB*,VortexVPS-ADM
- DOMAIN-SUFFIX,encoretvb.com,VortexVPS-ADM
- DOMAIN,edge.api.brightcove.com,VortexVPS-ADM
- DOMAIN,bcbolt446c5271-a.akamaihd.net,VortexVPS-ADM
# > FOX NOW
# USER-AGENT,FOX%20NOW*,VortexVPS-ADM
- DOMAIN-SUFFIX,fox.com,VortexVPS-ADM
- DOMAIN-SUFFIX,foxdcg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,theplatform.com,VortexVPS-ADM
- DOMAIN-SUFFIX,uplynk.com,VortexVPS-ADM
# > HBO NOW
# USER-AGENT,HBO%20NOW*,VortexVPS-ADM
- DOMAIN-SUFFIX,hbo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hbogo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hbonow.com,VortexVPS-ADM
# > HBO GO HKG
# USER-AGENT,HBO%20GO%20PROD%20HKG*,VortexVPS-ADM
- DOMAIN-SUFFIX,hbogoasia.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hbogoasia.hk,VortexVPS-ADM
- DOMAIN,bcbolthboa-a.akamaihd.net,VortexVPS-ADM
- DOMAIN,players.brightcove.net,VortexVPS-ADM
- DOMAIN,s3-ap-southeast-1.amazonaws.com,VortexVPS-ADM
- DOMAIN,dai3fd1oh325y.cloudfront.net,VortexVPS-ADM
- DOMAIN,44wilhpljf.execute-api.ap-southeast-1.amazonaws.com,VortexVPS-ADM
- DOMAIN,hboasia1-i.akamaihd.net,VortexVPS-ADM
- DOMAIN,hboasia2-i.akamaihd.net,VortexVPS-ADM
- DOMAIN,hboasia3-i.akamaihd.net,VortexVPS-ADM
- DOMAIN,hboasia4-i.akamaihd.net,VortexVPS-ADM
- DOMAIN,hboasia5-i.akamaihd.net,VortexVPS-ADM
- DOMAIN,cf-images.ap-southeast-1.prod.boltdns.net,VortexVPS-ADM
# > 华文电视
# USER-AGENT,HWTVMobile*,VortexVPS-ADM
- DOMAIN-SUFFIX,5itv.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,ocnttv.com,VortexVPS-ADM
# > Hulu
- DOMAIN-SUFFIX,hulu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,huluim.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hulustream.com,VortexVPS-ADM
# > Hulu(フールー)
- DOMAIN-SUFFIX,happyon.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,hulu.jp,VortexVPS-ADM
# > ITV
# USER-AGENT,ITV_Player*,VortexVPS-ADM
- DOMAIN-SUFFIX,itv.com,VortexVPS-ADM
- DOMAIN-SUFFIX,itvstatic.com,VortexVPS-ADM
- DOMAIN,itvpnpmobile-a.akamaihd.net,VortexVPS-ADM
# > KKTV
# USER-AGENT,KKTV*,VortexVPS-ADM
# USER-AGENT,com.kktv.ios.kktv*,VortexVPS-ADM
- DOMAIN-SUFFIX,kktv.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,kktv.me,VortexVPS-ADM
- DOMAIN,kktv-theater.kk.stream,VortexVPS-ADM
# > Line TV
# USER-AGENT,LINE%20TV*,VortexVPS-ADM
- DOMAIN-SUFFIX,linetv.tw,VortexVPS-ADM
- DOMAIN,d3c7rimkq79yfu.cloudfront.net,VortexVPS-ADM
# > LiTV
- DOMAIN-SUFFIX,litv.tv,VortexVPS-ADM
- DOMAIN,litvfreemobile-hichannel.cdn.hinet.net,VortexVPS-ADM
# > My5
# USER-AGENT,My5*,VortexVPS-ADM
- DOMAIN-SUFFIX,channel5.com,VortexVPS-ADM
- DOMAIN-SUFFIX,my5.tv,VortexVPS-ADM
- DOMAIN,d349g9zuie06uo.cloudfront.net,VortexVPS-ADM
# > myTV SUPER
# USER-AGENT,mytv*,VortexVPS-ADM
- DOMAIN-SUFFIX,mytvsuper.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tvb.com,VortexVPS-ADM
# > Netflix
# USER-AGENT,Argo*,VortexVPS-ADM
- DOMAIN-SUFFIX,netflix.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflix.net,VortexVPS-ADM
- DOMAIN-SUFFIX,nflxext.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nflximg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nflximg.net,VortexVPS-ADM
- DOMAIN-SUFFIX,nflxso.net,VortexVPS-ADM
- DOMAIN-SUFFIX,nflxvideo.net,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest0.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest1.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest2.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest3.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest4.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest5.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest6.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest7.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest8.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netflixdnstest9.com,VortexVPS-ADM
- IP-CIDR,23.246.0.0/18,VortexVPS-ADM,no-resolve
- IP-CIDR,37.77.184.0/21,VortexVPS-ADM,no-resolve
- IP-CIDR,45.57.0.0/17,VortexVPS-ADM,no-resolve
- IP-CIDR,64.120.128.0/17,VortexVPS-ADM,no-resolve
- IP-CIDR,66.197.128.0/17,VortexVPS-ADM,no-resolve
- IP-CIDR,108.175.32.0/20,VortexVPS-ADM,no-resolve
- IP-CIDR,192.173.64.0/18,VortexVPS-ADM,no-resolve
- IP-CIDR,198.38.96.0/19,VortexVPS-ADM,no-resolve
- IP-CIDR,198.45.48.0/20,VortexVPS-ADM,no-resolve
# > niconico
# USER-AGENT,Niconico*,VortexVPS-ADM
- DOMAIN-SUFFIX,dmc.nico,VortexVPS-ADM
- DOMAIN-SUFFIX,nicovideo.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,nimg.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,socdm.com,VortexVPS-ADM
# > PBS
# USER-AGENT,PBS*,VortexVPS-ADM
- DOMAIN-SUFFIX,pbs.org,VortexVPS-ADM
# > Pornhub
- DOMAIN-SUFFIX,phncdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pornhub.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pornhubpremium.com,VortexVPS-ADM
# > 台湾好
# USER-AGENT,TaiwanGood*,VortexVPS-ADM
- DOMAIN-SUFFIX,skyking.com.tw,VortexVPS-ADM
- DOMAIN,hamifans.emome.net,VortexVPS-ADM
# > Twitch
- DOMAIN-SUFFIX,twitch.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,twitchcdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,ttvnw.net,VortexVPS-ADM
- DOMAIN-SUFFIX,jtvnw.net,VortexVPS-ADM
# > ViuTV
# USER-AGENT,Viu*,VortexVPS-ADM
# USER-AGENT,ViuTV*,VortexVPS-ADM
- DOMAIN-SUFFIX,viu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,viu.tv,VortexVPS-ADM
- DOMAIN,api.viu.now.com,VortexVPS-ADM
- DOMAIN,d1k2us671qcoau.cloudfront.net,VortexVPS-ADM
- DOMAIN,d2anahhhmp1ffz.cloudfront.net,VortexVPS-ADM
- DOMAIN,dfp6rglgjqszk.cloudfront.net,VortexVPS-ADM
# > YouTube
# USER-AGENT,com.google.ios.youtube*,VortexVPS-ADM
# USER-AGENT,YouTube*,VortexVPS-ADM
- DOMAIN-SUFFIX,googlevideo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,youtube.com,VortexVPS-ADM
- DOMAIN,youtubei.googleapis.com,VortexVPS-ADM

# (VortexVPS-ADM)
# > 愛奇藝台灣站
- DOMAIN,cache.video.iqiyi.com,VortexVPS-ADM
# > bilibili
- DOMAIN-SUFFIX,bilibili.com,VortexVPS-ADM
- DOMAIN,upos-hz-mirrorakam.akamaized.net,VortexVPS-ADM

# (DNS Cache Pollution Protection)
# > Google
- DOMAIN-SUFFIX,ampproject.org,VortexVPS-ADM
- DOMAIN-SUFFIX,appspot.com,VortexVPS-ADM
- DOMAIN-SUFFIX,blogger.com,VortexVPS-ADM
- DOMAIN-SUFFIX,getoutline.org,VortexVPS-ADM
- DOMAIN-SUFFIX,gvt0.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gvt1.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gvt3.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xn--ngstr-lra8j.com,VortexVPS-ADM
- DOMAIN-KEYWORD,google,VortexVPS-ADM
- DOMAIN-KEYWORD,blogspot,VortexVPS-ADM
# > Microsoft
- DOMAIN-SUFFIX,onedrive.live.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xboxlive.com,VortexVPS-ADM
# > Facebook
- DOMAIN-SUFFIX,cdninstagram.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fb.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fb.me,VortexVPS-ADM
- DOMAIN-SUFFIX,fbaddins.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fbcdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,fbsbx.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fbworkmail.com,VortexVPS-ADM
- DOMAIN-SUFFIX,instagram.com,VortexVPS-ADM
- DOMAIN-SUFFIX,m.me,VortexVPS-ADM
- DOMAIN-SUFFIX,messenger.com,VortexVPS-ADM
- DOMAIN-SUFFIX,oculus.com,VortexVPS-ADM
- DOMAIN-SUFFIX,oculuscdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,rocksdb.org,VortexVPS-ADM
- DOMAIN-SUFFIX,whatsapp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,whatsapp.net,VortexVPS-ADM
- DOMAIN-KEYWORD,facebook,VortexVPS-ADM
- IP-CIDR,3.123.36.126/32,VortexVPS-ADM,no-resolve
- IP-CIDR,35.157.215.84/32,VortexVPS-ADM,no-resolve
- IP-CIDR,35.157.217.255/32,VortexVPS-ADM,no-resolve
- IP-CIDR,52.58.209.134/32,VortexVPS-ADM,no-resolve
- IP-CIDR,54.93.124.31/32,VortexVPS-ADM,no-resolve
- IP-CIDR,54.162.243.80/32,VortexVPS-ADM,no-resolve
- IP-CIDR,54.173.34.141/32,VortexVPS-ADM,no-resolve
- IP-CIDR,54.235.23.242/32,VortexVPS-ADM,no-resolve
- IP-CIDR,169.45.248.118/32,VortexVPS-ADM,no-resolve
# > Twitter
- DOMAIN-SUFFIX,pscp.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,periscope.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,t.co,VortexVPS-ADM
- DOMAIN-SUFFIX,twimg.co,VortexVPS-ADM
- DOMAIN-SUFFIX,twimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,twitpic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,vine.co,VortexVPS-ADM
- DOMAIN-KEYWORD,twitter,VortexVPS-ADM
# > Telegram
- DOMAIN-SUFFIX,t.me,VortexVPS-ADM
- DOMAIN-SUFFIX,tdesktop.com,VortexVPS-ADM
- DOMAIN-SUFFIX,telegra.ph,VortexVPS-ADM
- DOMAIN-SUFFIX,telegram.me,VortexVPS-ADM
- DOMAIN-SUFFIX,telegram.org,VortexVPS-ADM
- IP-CIDR,91.108.4.0/22,VortexVPS-ADM,no-resolve
- IP-CIDR,91.108.8.0/22,VortexVPS-ADM,no-resolve
- IP-CIDR,91.108.12.0/22,VortexVPS-ADM,no-resolve
- IP-CIDR,91.108.16.0/22,VortexVPS-ADM,no-resolve
- IP-CIDR,91.108.56.0/22,VortexVPS-ADM,no-resolve
- IP-CIDR,149.154.160.0/20,VortexVPS-ADM,no-resolve
# > Line
- DOMAIN-SUFFIX,line.me,VortexVPS-ADM
- DOMAIN-SUFFIX,line-apps.com,VortexVPS-ADM
- DOMAIN-SUFFIX,line-scdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,naver.jp,VortexVPS-ADM
- IP-CIDR,103.2.30.0/23,VortexVPS-ADM,no-resolve
- IP-CIDR,125.209.208.0/20,VortexVPS-ADM,no-resolve
- IP-CIDR,147.92.128.0/17,VortexVPS-ADM,no-resolve
- IP-CIDR,203.104.144.0/21,VortexVPS-ADM,no-resolve
# > Other
- DOMAIN-SUFFIX,4shared.com,VortexVPS-ADM
- DOMAIN-SUFFIX,520cc.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,881903.com,VortexVPS-ADM
- DOMAIN-SUFFIX,9cache.com,VortexVPS-ADM
- DOMAIN-SUFFIX,9gag.com,VortexVPS-ADM
- DOMAIN-SUFFIX,abc.com,VortexVPS-ADM
- DOMAIN-SUFFIX,abc.net.au,VortexVPS-ADM
- DOMAIN-SUFFIX,abebooks.com,VortexVPS-ADM
- DOMAIN-SUFFIX,amazon.co.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,apigee.com,VortexVPS-ADM
- DOMAIN-SUFFIX,apk-dl.com,VortexVPS-ADM
- DOMAIN-SUFFIX,apkfind.com,VortexVPS-ADM
- DOMAIN-SUFFIX,apkmirror.com,VortexVPS-ADM
- DOMAIN-SUFFIX,apkmonk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,apkpure.com,VortexVPS-ADM
- DOMAIN-SUFFIX,aptoide.com,VortexVPS-ADM
- DOMAIN-SUFFIX,archive.is,VortexVPS-ADM
- DOMAIN-SUFFIX,archive.org,VortexVPS-ADM
- DOMAIN-SUFFIX,arte.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,artstation.com,VortexVPS-ADM
- DOMAIN-SUFFIX,arukas.io,VortexVPS-ADM
- DOMAIN-SUFFIX,ask.com,VortexVPS-ADM
- DOMAIN-SUFFIX,avg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,avgle.com,VortexVPS-ADM
- DOMAIN-SUFFIX,badoo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bandwagonhost.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bbc.com,VortexVPS-ADM
- DOMAIN-SUFFIX,behance.net,VortexVPS-ADM
- DOMAIN-SUFFIX,bibox.com,VortexVPS-ADM
- DOMAIN-SUFFIX,biggo.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,binance.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bitcointalk.org,VortexVPS-ADM
- DOMAIN-SUFFIX,bitfinex.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bitmex.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bit-z.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bloglovin.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bloomberg.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,bloomberg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,blubrry.com,VortexVPS-ADM
- DOMAIN-SUFFIX,book.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,booklive.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,books.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,boslife.net,VortexVPS-ADM
- DOMAIN-SUFFIX,box.com,VortexVPS-ADM
- DOMAIN-SUFFIX,businessinsider.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bwh1.net,VortexVPS-ADM
- DOMAIN-SUFFIX,castbox.fm,VortexVPS-ADM
- DOMAIN-SUFFIX,cbc.ca,VortexVPS-ADM
- DOMAIN-SUFFIX,cdw.com,VortexVPS-ADM
- DOMAIN-SUFFIX,change.org,VortexVPS-ADM
- DOMAIN-SUFFIX,channelnewsasia.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ck101.com,VortexVPS-ADM
- DOMAIN-SUFFIX,clarionproject.org,VortexVPS-ADM
- DOMAIN-SUFFIX,clyp.it,VortexVPS-ADM
- DOMAIN-SUFFIX,cna.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,comparitech.com,VortexVPS-ADM
- DOMAIN-SUFFIX,conoha.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,crucial.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cts.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,cw.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,cyberctm.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dailymotion.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dailyview.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,daum.net,VortexVPS-ADM
- DOMAIN-SUFFIX,daumcdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,dcard.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,deepdiscount.com,VortexVPS-ADM
- DOMAIN-SUFFIX,depositphotos.com,VortexVPS-ADM
- DOMAIN-SUFFIX,deviantart.com,VortexVPS-ADM
- DOMAIN-SUFFIX,disconnect.me,VortexVPS-ADM
- DOMAIN-SUFFIX,discordapp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,discordapp.net,VortexVPS-ADM
- DOMAIN-SUFFIX,disqus.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dlercloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dns2go.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dowjones.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dropbox.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dropboxusercontent.com,VortexVPS-ADM
- DOMAIN-SUFFIX,duckduckgo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dw.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dynu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,earthcam.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ebookservice.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,economist.com,VortexVPS-ADM
- DOMAIN-SUFFIX,edgecastcdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,edu,VortexVPS-ADM
- DOMAIN-SUFFIX,elpais.com,VortexVPS-ADM
- DOMAIN-SUFFIX,enanyang.my,VortexVPS-ADM
- DOMAIN-SUFFIX,encyclopedia.com,VortexVPS-ADM
- DOMAIN-SUFFIX,esoir.be,VortexVPS-ADM
- DOMAIN-SUFFIX,etherscan.io,VortexVPS-ADM
- DOMAIN-SUFFIX,euronews.com,VortexVPS-ADM
- DOMAIN-SUFFIX,evozi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,feedly.com,VortexVPS-ADM
- DOMAIN-SUFFIX,firech.at,VortexVPS-ADM
- DOMAIN-SUFFIX,flickr.com,VortexVPS-ADM
- DOMAIN-SUFFIX,flitto.com,VortexVPS-ADM
- DOMAIN-SUFFIX,foreignpolicy.com,VortexVPS-ADM
- DOMAIN-SUFFIX,freebrowser.org,VortexVPS-ADM
- DOMAIN-SUFFIX,freewechat.com,VortexVPS-ADM
- DOMAIN-SUFFIX,freeweibo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,friday.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,ftchinese.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ftimg.net,VortexVPS-ADM
- DOMAIN-SUFFIX,gate.io,VortexVPS-ADM
- DOMAIN-SUFFIX,getlantern.org,VortexVPS-ADM
- DOMAIN-SUFFIX,getsync.com,VortexVPS-ADM
- DOMAIN-SUFFIX,globalvoices.org,VortexVPS-ADM
- DOMAIN-SUFFIX,goo.ne.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,goodreads.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gov,VortexVPS-ADM
- DOMAIN-SUFFIX,gov.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,greatfire.org,VortexVPS-ADM
- DOMAIN-SUFFIX,gumroad.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hbg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,heroku.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hightail.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hk01.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hkbf.org,VortexVPS-ADM
- DOMAIN-SUFFIX,hkbookcity.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hkej.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hket.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hkgolden.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hootsuite.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hudson.org,VortexVPS-ADM
- DOMAIN-SUFFIX,hyread.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,ibtimes.com,VortexVPS-ADM
- DOMAIN-SUFFIX,i-cable.com,VortexVPS-ADM
- DOMAIN-SUFFIX,icij.org,VortexVPS-ADM
- DOMAIN-SUFFIX,icoco.com,VortexVPS-ADM
- DOMAIN-SUFFIX,imgur.com,VortexVPS-ADM
- DOMAIN-SUFFIX,initiummall.com,VortexVPS-ADM
- DOMAIN-SUFFIX,insecam.org,VortexVPS-ADM
- DOMAIN-SUFFIX,ipfs.io,VortexVPS-ADM
- DOMAIN-SUFFIX,issuu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,istockphoto.com,VortexVPS-ADM
- DOMAIN-SUFFIX,japantimes.co.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,jiji.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jinx.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jkforum.net,VortexVPS-ADM
- DOMAIN-SUFFIX,joinmastodon.org,VortexVPS-ADM
- DOMAIN-SUFFIX,justmysocks.net,VortexVPS-ADM
- DOMAIN-SUFFIX,justpaste.it,VortexVPS-ADM
- DOMAIN-SUFFIX,kakao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kakaocorp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kik.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kobo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kobobooks.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kodingen.com,VortexVPS-ADM
- DOMAIN-SUFFIX,lemonde.fr,VortexVPS-ADM
- DOMAIN-SUFFIX,lepoint.fr,VortexVPS-ADM
- DOMAIN-SUFFIX,lihkg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,listennotes.com,VortexVPS-ADM
- DOMAIN-SUFFIX,livestream.com,VortexVPS-ADM
- DOMAIN-SUFFIX,logmein.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mail.ru,VortexVPS-ADM
- DOMAIN-SUFFIX,mailchimp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,marc.info,VortexVPS-ADM
- DOMAIN-SUFFIX,matters.news,VortexVPS-ADM
- DOMAIN-SUFFIX,maying.co,VortexVPS-ADM
- DOMAIN-SUFFIX,medium.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mega.nz,VortexVPS-ADM
- DOMAIN-SUFFIX,mil,VortexVPS-ADM
- DOMAIN-SUFFIX,mingpao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mobile01.com,VortexVPS-ADM
- DOMAIN-SUFFIX,myspace.com,VortexVPS-ADM
- DOMAIN-SUFFIX,myspacecdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nanyang.com,VortexVPS-ADM
- DOMAIN-SUFFIX,naver.com,VortexVPS-ADM
- DOMAIN-SUFFIX,neowin.net,VortexVPS-ADM
- DOMAIN-SUFFIX,newstapa.org,VortexVPS-ADM
- DOMAIN-SUFFIX,nexitally.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nhk.or.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,nicovideo.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,nii.ac.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,nikkei.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nofile.io,VortexVPS-ADM
- DOMAIN-SUFFIX,now.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nrk.no,VortexVPS-ADM
- DOMAIN-SUFFIX,nyt.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nytchina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nytcn.me,VortexVPS-ADM
- DOMAIN-SUFFIX,nytco.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nytimes.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nytimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nytlog.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nytstyle.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ok.ru,VortexVPS-ADM
- DOMAIN-SUFFIX,okex.com,VortexVPS-ADM
- DOMAIN-SUFFIX,on.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,orientaldaily.com.my,VortexVPS-ADM
- DOMAIN-SUFFIX,overcast.fm,VortexVPS-ADM
- DOMAIN-SUFFIX,paltalk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pao-pao.net,VortexVPS-ADM
- DOMAIN-SUFFIX,parsevideo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pbxes.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pcdvd.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,pchome.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,pcloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,picacomic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pinimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pixiv.net,VortexVPS-ADM
- DOMAIN-SUFFIX,player.fm,VortexVPS-ADM
- DOMAIN-SUFFIX,plurk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,po18.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,potato.im,VortexVPS-ADM
- DOMAIN-SUFFIX,potatso.com,VortexVPS-ADM
- DOMAIN-SUFFIX,prism-break.org,VortexVPS-ADM
- DOMAIN-SUFFIX,proxifier.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pt.im,VortexVPS-ADM
- DOMAIN-SUFFIX,pts.org.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,pubu.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,pubu.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,pureapk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,quora.com,VortexVPS-ADM
- DOMAIN-SUFFIX,quoracdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,rakuten.co.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,readingtimes.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,readmoo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,redbubble.com,VortexVPS-ADM
- DOMAIN-SUFFIX,reddit.com,VortexVPS-ADM
- DOMAIN-SUFFIX,redditmedia.com,VortexVPS-ADM
- DOMAIN-SUFFIX,resilio.com,VortexVPS-ADM
- DOMAIN-SUFFIX,reuters.com,VortexVPS-ADM
- DOMAIN-SUFFIX,reutersmedia.net,VortexVPS-ADM
- DOMAIN-SUFFIX,rfi.fr,VortexVPS-ADM
- DOMAIN-SUFFIX,rixcloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,roadshow.hk,VortexVPS-ADM
- DOMAIN-SUFFIX,scmp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,scribd.com,VortexVPS-ADM
- DOMAIN-SUFFIX,seatguru.com,VortexVPS-ADM
- DOMAIN-SUFFIX,shadowsocks.org,VortexVPS-ADM
- DOMAIN-SUFFIX,shopee.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,slideshare.net,VortexVPS-ADM
- DOMAIN-SUFFIX,softfamous.com,VortexVPS-ADM
- DOMAIN-SUFFIX,soundcloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ssrcloud.org,VortexVPS-ADM
- DOMAIN-SUFFIX,startpage.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steamcommunity.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steemit.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steemitwallet.com,VortexVPS-ADM
- DOMAIN-SUFFIX,t66y.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tapatalk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,teco-hk.org,VortexVPS-ADM
- DOMAIN-SUFFIX,teco-mo.org,VortexVPS-ADM
- DOMAIN-SUFFIX,teddysun.com,VortexVPS-ADM
- DOMAIN-SUFFIX,textnow.me,VortexVPS-ADM
- DOMAIN-SUFFIX,theguardian.com,VortexVPS-ADM
- DOMAIN-SUFFIX,theinitium.com,VortexVPS-ADM
- DOMAIN-SUFFIX,thetvdb.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tineye.com,VortexVPS-ADM
- DOMAIN-SUFFIX,torproject.org,VortexVPS-ADM
- DOMAIN-SUFFIX,tumblr.com,VortexVPS-ADM
- DOMAIN-SUFFIX,turbobit.net,VortexVPS-ADM
- DOMAIN-SUFFIX,tutanota.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tvboxnow.com,VortexVPS-ADM
- DOMAIN-SUFFIX,udn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,unseen.is,VortexVPS-ADM
- DOMAIN-SUFFIX,upmedia.mg,VortexVPS-ADM
- DOMAIN-SUFFIX,uptodown.com,VortexVPS-ADM
- DOMAIN-SUFFIX,urbandictionary.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ustream.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,uwants.com,VortexVPS-ADM
- DOMAIN-SUFFIX,v2ray.com,VortexVPS-ADM
- DOMAIN-SUFFIX,viber.com,VortexVPS-ADM
- DOMAIN-SUFFIX,videopress.com,VortexVPS-ADM
- DOMAIN-SUFFIX,vimeo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,voachinese.com,VortexVPS-ADM
- DOMAIN-SUFFIX,voanews.com,VortexVPS-ADM
- DOMAIN-SUFFIX,voxer.com,VortexVPS-ADM
- DOMAIN-SUFFIX,vzw.com,VortexVPS-ADM
- DOMAIN-SUFFIX,w3schools.com,VortexVPS-ADM
- DOMAIN-SUFFIX,washingtonpost.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wattpad.com,VortexVPS-ADM
- DOMAIN-SUFFIX,whoer.net,VortexVPS-ADM
- DOMAIN-SUFFIX,wikimapia.org,VortexVPS-ADM
- DOMAIN-SUFFIX,wikipedia.org,VortexVPS-ADM
- DOMAIN-SUFFIX,wikiquote.org,VortexVPS-ADM
- DOMAIN-SUFFIX,wikiwand.com,VortexVPS-ADM
- DOMAIN-SUFFIX,winudf.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wire.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wordpress.com,VortexVPS-ADM
- DOMAIN-SUFFIX,workflow.is,VortexVPS-ADM
- DOMAIN-SUFFIX,worldcat.org,VortexVPS-ADM
- DOMAIN-SUFFIX,wsj.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wsj.net,VortexVPS-ADM
- DOMAIN-SUFFIX,xhamster.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xn--90wwvt03e.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xn--i2ru8q2qg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xnxx.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xvideos.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yahoo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yandex.ru,VortexVPS-ADM
- DOMAIN-SUFFIX,ycombinator.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yesasia.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yes-news.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yomiuri.co.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,you-get.org,VortexVPS-ADM
- DOMAIN-SUFFIX,zaobao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zb.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zello.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zeronet.io,VortexVPS-ADM
- DOMAIN-SUFFIX,zoom.us,VortexVPS-ADM
- DOMAIN-KEYWORD,github,VortexVPS-ADM
- DOMAIN-KEYWORD,jav,VortexVPS-ADM
- DOMAIN-KEYWORD,pinterest,VortexVPS-ADM
- DOMAIN-KEYWORD,porn,VortexVPS-ADM
- DOMAIN-KEYWORD,wikileaks,VortexVPS-ADM

# (Region-Restricted Access Denied)
- DOMAIN-SUFFIX,apartmentratings.com,VortexVPS-ADM
- DOMAIN-SUFFIX,apartments.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bankmobilevibe.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bing.com,VortexVPS-ADM
- DOMAIN-SUFFIX,booktopia.com.au,VortexVPS-ADM
- DOMAIN-SUFFIX,cccat.io,VortexVPS-ADM
- DOMAIN-SUFFIX,centauro.com.br,VortexVPS-ADM
- DOMAIN-SUFFIX,clearsurance.com,VortexVPS-ADM
- DOMAIN-SUFFIX,costco.com,VortexVPS-ADM
- DOMAIN-SUFFIX,crackle.com,VortexVPS-ADM
- DOMAIN-SUFFIX,depositphotos.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,dish.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dmm.co.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,dmm.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dnvod.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,esurance.com,VortexVPS-ADM
- DOMAIN-SUFFIX,extmatrix.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fastpic.ru,VortexVPS-ADM
- DOMAIN-SUFFIX,flipboard.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fnac.be,VortexVPS-ADM
- DOMAIN-SUFFIX,fnac.com,VortexVPS-ADM
- DOMAIN-SUFFIX,funkyimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fxnetworks.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gettyimages.com,VortexVPS-ADM
- DOMAIN-SUFFIX,go.com,VortexVPS-ADM
- DOMAIN-SUFFIX,here.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jcpenney.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jiehua.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,mailfence.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nationwide.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nbc.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nexon.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nordstrom.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nordstromimage.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nordstromrack.com,VortexVPS-ADM
- DOMAIN-SUFFIX,superpages.com,VortexVPS-ADM
- DOMAIN-SUFFIX,target.com,VortexVPS-ADM
- DOMAIN-SUFFIX,thinkgeek.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tracfone.com,VortexVPS-ADM
- DOMAIN-SUFFIX,unity3d.com,VortexVPS-ADM
- DOMAIN-SUFFIX,uploader.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,vevo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,viu.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,vk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,vsco.co,VortexVPS-ADM
- DOMAIN-SUFFIX,xfinity.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zattoo.com,VortexVPS-ADM
# USER-AGENT,Roam*,VortexVPS-ADM

# (The Most Popular Sites)
# > VortexVPS-ADM
# >> TestFlight
- DOMAIN,testflight.apple.com,VortexVPS-ADM
# >> VortexVPS-ADM URL Shortener
- DOMAIN-SUFFIX,appsto.re,VortexVPS-ADM
# >> iBooks Store download
- DOMAIN,books.itunes.apple.com,VortexVPS-ADM
# >> iTunes Store Moveis Trailers
- DOMAIN,hls.itunes.apple.com,VortexVPS-ADM
# >> App Store Preview
- DOMAIN,apps.apple.com,VortexVPS-ADM
- DOMAIN,itunes.apple.com,VortexVPS-ADM
# >> Spotlight
- DOMAIN,api-glb-sea.smoot.apple.com,VortexVPS-ADM
# >> Dictionary
- DOMAIN,lookup-api.apple.com,VortexVPS-ADM
# > Google
- DOMAIN-SUFFIX,abc.xyz,VortexVPS-ADM
- DOMAIN-SUFFIX,android.com,VortexVPS-ADM
- DOMAIN-SUFFIX,androidify.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dialogflow.com,VortexVPS-ADM
- DOMAIN-SUFFIX,autodraw.com,VortexVPS-ADM
- DOMAIN-SUFFIX,capitalg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,certificate-transparency.org,VortexVPS-ADM
- DOMAIN-SUFFIX,chrome.com,VortexVPS-ADM
- DOMAIN-SUFFIX,chromeexperiments.com,VortexVPS-ADM
- DOMAIN-SUFFIX,chromestatus.com,VortexVPS-ADM
- DOMAIN-SUFFIX,chromium.org,VortexVPS-ADM
- DOMAIN-SUFFIX,creativelab5.com,VortexVPS-ADM
- DOMAIN-SUFFIX,debug.com,VortexVPS-ADM
- DOMAIN-SUFFIX,deepmind.com,VortexVPS-ADM
- DOMAIN-SUFFIX,firebaseio.com,VortexVPS-ADM
- DOMAIN-SUFFIX,getmdl.io,VortexVPS-ADM
- DOMAIN-SUFFIX,ggpht.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gmail.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gmodules.com,VortexVPS-ADM
- DOMAIN-SUFFIX,godoc.org,VortexVPS-ADM
- DOMAIN-SUFFIX,golang.org,VortexVPS-ADM
- DOMAIN-SUFFIX,gstatic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gv.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gwtproject.org,VortexVPS-ADM
- DOMAIN-SUFFIX,itasoftware.com,VortexVPS-ADM
- DOMAIN-SUFFIX,madewithcode.com,VortexVPS-ADM
- DOMAIN-SUFFIX,material.io,VortexVPS-ADM
- DOMAIN-SUFFIX,polymer-project.org,VortexVPS-ADM
- DOMAIN-SUFFIX,admin.recaptcha.net,VortexVPS-ADM
- DOMAIN-SUFFIX,recaptcha.net,VortexVPS-ADM
- DOMAIN-SUFFIX,shattered.io,VortexVPS-ADM
- DOMAIN-SUFFIX,synergyse.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tensorflow.org,VortexVPS-ADM
- DOMAIN-SUFFIX,tfhub.dev,VortexVPS-ADM
- DOMAIN-SUFFIX,tiltbrush.com,VortexVPS-ADM
- DOMAIN-SUFFIX,waveprotocol.org,VortexVPS-ADM
- DOMAIN-SUFFIX,waymo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,webmproject.org,VortexVPS-ADM
- DOMAIN-SUFFIX,webrtc.org,VortexVPS-ADM
- DOMAIN-SUFFIX,whatbrowser.org,VortexVPS-ADM
- DOMAIN-SUFFIX,widevine.com,VortexVPS-ADM
- DOMAIN-SUFFIX,x.company,VortexVPS-ADM
- DOMAIN-SUFFIX,youtu.be,VortexVPS-ADM
- DOMAIN-SUFFIX,yt.be,VortexVPS-ADM
- DOMAIN-SUFFIX,ytimg.com,VortexVPS-ADM
# > Microsoft
# >> Microsoft OneDrive
- DOMAIN-SUFFIX,1drv.com,VortexVPS-ADM
- DOMAIN-SUFFIX,1drv.ms,VortexVPS-ADM
- DOMAIN-SUFFIX,blob.core.windows.net,VortexVPS-ADM
- DOMAIN-SUFFIX,livefilestore.com,VortexVPS-ADM
- DOMAIN-SUFFIX,onedrive.com,VortexVPS-ADM
- DOMAIN-SUFFIX,storage.live.com,VortexVPS-ADM
- DOMAIN-SUFFIX,storage.msn.com,VortexVPS-ADM
- DOMAIN,oneclient.sfx.ms,VortexVPS-ADM
# > Other
- DOMAIN-SUFFIX,0rz.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,4bluestones.biz,VortexVPS-ADM
- DOMAIN-SUFFIX,9bis.net,VortexVPS-ADM
- DOMAIN-SUFFIX,allconnected.co,VortexVPS-ADM
- DOMAIN-SUFFIX,aol.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bcc.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,bit.ly,VortexVPS-ADM
- DOMAIN-SUFFIX,bitshare.com,VortexVPS-ADM
- DOMAIN-SUFFIX,blog.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,blogimg.jp,VortexVPS-ADM
- DOMAIN-SUFFIX,blogtd.org,VortexVPS-ADM
- DOMAIN-SUFFIX,broadcast.co.nz,VortexVPS-ADM
- DOMAIN-SUFFIX,camfrog.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cfos.de,VortexVPS-ADM
- DOMAIN-SUFFIX,citypopulation.de,VortexVPS-ADM
- DOMAIN-SUFFIX,cloudfront.net,VortexVPS-ADM
- DOMAIN-SUFFIX,ctitv.com.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,cuhk.edu.hk,VortexVPS-ADM
- DOMAIN-SUFFIX,cusu.hk,VortexVPS-ADM
- DOMAIN-SUFFIX,discord.gg,VortexVPS-ADM
- DOMAIN-SUFFIX,discuss.com.hk,VortexVPS-ADM
- DOMAIN-SUFFIX,dropboxapi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,duolingo.cn,VortexVPS-ADM
- DOMAIN-SUFFIX,edditstatic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,flickriver.com,VortexVPS-ADM
- DOMAIN-SUFFIX,focustaiwan.tw,VortexVPS-ADM
- DOMAIN-SUFFIX,free.fr,VortexVPS-ADM
- DOMAIN-SUFFIX,gigacircle.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hk-pub.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hosting.co.uk,VortexVPS-ADM
- DOMAIN-SUFFIX,hwcdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,ifixit.com,VortexVPS-ADM
- DOMAIN-SUFFIX,iphone4hongkong.com,VortexVPS-ADM
- DOMAIN-SUFFIX,iphonetaiwan.org,VortexVPS-ADM
- DOMAIN-SUFFIX,iptvbin.com,VortexVPS-ADM
- DOMAIN-SUFFIX,linksalpha.com,VortexVPS-ADM
- DOMAIN-SUFFIX,manyvids.com,VortexVPS-ADM
- DOMAIN-SUFFIX,myactimes.com,VortexVPS-ADM
- DOMAIN-SUFFIX,newsblur.com,VortexVPS-ADM
- DOMAIN-SUFFIX,now.im,VortexVPS-ADM
- DOMAIN-SUFFIX,nowe.com,VortexVPS-ADM
- DOMAIN-SUFFIX,redditlist.com,VortexVPS-ADM
- DOMAIN-SUFFIX,s3.amazonaws.com,VortexVPS-ADM
- DOMAIN-SUFFIX,signal.org,VortexVPS-ADM
- DOMAIN-SUFFIX,smartmailcloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sparknotes.com,VortexVPS-ADM
- DOMAIN-SUFFIX,streetvoice.com,VortexVPS-ADM
- DOMAIN-SUFFIX,supertop.co,VortexVPS-ADM
- DOMAIN-SUFFIX,tv.com,VortexVPS-ADM
- DOMAIN-SUFFIX,typepad.com,VortexVPS-ADM
- DOMAIN-SUFFIX,udnbkk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,urbanairship.com,VortexVPS-ADM
- DOMAIN-SUFFIX,whispersystems.org,VortexVPS-ADM
- DOMAIN-SUFFIX,wikia.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wolframalpha.com,VortexVPS-ADM
- DOMAIN-SUFFIX,x-art.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yimg.com,VortexVPS-ADM
- DOMAIN,api.steampowered.com,VortexVPS-ADM
- DOMAIN,store.steampowered.com,VortexVPS-ADM

# China Area Network
# > 360
- DOMAIN-SUFFIX,qhres.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qhimg.com,VortexVPS-ADM
# > Akamai
- DOMAIN-SUFFIX,akadns.net,VortexVPS-ADM
# - DOMAIN-SUFFIX,akamai.net,VortexVPS-ADM
# - DOMAIN-SUFFIX,akamaiedge.net,VortexVPS-ADM
# - DOMAIN-SUFFIX,akamaihd.net,VortexVPS-ADM
# - DOMAIN-SUFFIX,akamaistream.net,VortexVPS-ADM
# - DOMAIN-SUFFIX,akamaized.net,VortexVPS-ADM
# > Alibaba
# USER-AGENT,%E4%BC%98%E9%85%B7*,VortexVPS-ADM
- DOMAIN-SUFFIX,alibaba.com,VortexVPS-ADM
- DOMAIN-SUFFIX,alicdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,alikunlun.com,VortexVPS-ADM
- DOMAIN-SUFFIX,alipay.com,VortexVPS-ADM
- DOMAIN-SUFFIX,amap.com,VortexVPS-ADM
- DOMAIN-SUFFIX,autonavi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dingtalk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mxhichina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,soku.com,VortexVPS-ADM
- DOMAIN-SUFFIX,taobao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tmall.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tmall.hk,VortexVPS-ADM
- DOMAIN-SUFFIX,ykimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,youku.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xiami.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xiami.net,VortexVPS-ADM
# > Baidu
- DOMAIN-SUFFIX,baidu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,baidubcr.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bdstatic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yunjiasu-cdn.net,VortexVPS-ADM
# > bilibili
- DOMAIN-SUFFIX,acgvideo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,biliapi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,biliapi.net,VortexVPS-ADM
- DOMAIN-SUFFIX,bilibili.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bilibili.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,hdslb.com,VortexVPS-ADM
# > Blizzard
- DOMAIN-SUFFIX,blizzard.com,VortexVPS-ADM
- DOMAIN-SUFFIX,battle.net,VortexVPS-ADM
- DOMAIN,blzddist1-a.akamaihd.net,VortexVPS-ADM
# > ByteDance
- DOMAIN-SUFFIX,feiliao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pstatp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,snssdk.com,VortexVPS-ADM
- DOMAIN-SUFFIX,iesdouyin.com,VortexVPS-ADM
- DOMAIN-SUFFIX,toutiao.com,VortexVPS-ADM
# > CCTV
- DOMAIN-SUFFIX,cctv.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cctvpic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,livechina.com,VortexVPS-ADM
# > DiDi
- DOMAIN-SUFFIX,didialift.com,VortexVPS-ADM
- DOMAIN-SUFFIX,didiglobal.com,VortexVPS-ADM
- DOMAIN-SUFFIX,udache.com,VortexVPS-ADM
# > 蛋蛋赞
- DOMAIN-SUFFIX,343480.com,VortexVPS-ADM
- DOMAIN-SUFFIX,baduziyuan.com,VortexVPS-ADM
- DOMAIN-SUFFIX,com-hs-hkdy.com,VortexVPS-ADM
- DOMAIN-SUFFIX,czybjz.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dandanzan.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fjhps.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kuyunbo.club,VortexVPS-ADM
# > ChinaNet
- DOMAIN-SUFFIX,21cn.com,VortexVPS-ADM
# > HunanTV
- DOMAIN-SUFFIX,hitv.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mgtv.com,VortexVPS-ADM
# > iQiyi
- DOMAIN-SUFFIX,iqiyi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,iqiyipic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,71.am.com,VortexVPS-ADM
# > JD
- DOMAIN-SUFFIX,jd.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jd.hk,VortexVPS-ADM
- DOMAIN-SUFFIX,jdpay.com,VortexVPS-ADM
- DOMAIN-SUFFIX,360buyimg.com,VortexVPS-ADM
# > Kingsoft
- DOMAIN-SUFFIX,iciba.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ksosoft.com,VortexVPS-ADM
# > Meitu
- DOMAIN-SUFFIX,meitu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,meitudata.com,VortexVPS-ADM
- DOMAIN-SUFFIX,meitustat.com,VortexVPS-ADM
- DOMAIN-SUFFIX,meipai.com,VortexVPS-ADM
# > MI
- DOMAIN-SUFFIX,duokan.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mi-img.com,VortexVPS-ADM
- DOMAIN-SUFFIX,miui.com,VortexVPS-ADM
- DOMAIN-SUFFIX,miwifi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xiaomi.com,VortexVPS-ADM
# > Microsoft
- DOMAIN-SUFFIX,microsoft.com,VortexVPS-ADM
- DOMAIN-SUFFIX,msecnd.net,VortexVPS-ADM
- DOMAIN-SUFFIX,office365.com,VortexVPS-ADM
- DOMAIN-SUFFIX,outlook.com,VortexVPS-ADM
- DOMAIN-SUFFIX,s-microsoft.com,VortexVPS-ADM
- DOMAIN-SUFFIX,visualstudio.com,VortexVPS-ADM
- DOMAIN-SUFFIX,windows.com,VortexVPS-ADM
- DOMAIN-SUFFIX,windowsupdate.com,VortexVPS-ADM
- DOMAIN,officecdn-microsoft-com.akamaized.net,VortexVPS-ADM
# > NetEase
# USER-AGENT,NeteaseMusic*,VortexVPS-ADM
# USER-AGENT,%E7%BD%91%E6%98%93%E4%BA%91%E9%9F%B3%E4%B9%90*,VortexVPS-ADM
- DOMAIN-SUFFIX,163.com,VortexVPS-ADM
- DOMAIN-SUFFIX,126.net,VortexVPS-ADM
- DOMAIN-SUFFIX,127.net,VortexVPS-ADM
- DOMAIN-SUFFIX,163yun.com,VortexVPS-ADM
- DOMAIN-SUFFIX,lofter.com,VortexVPS-ADM
- DOMAIN-SUFFIX,netease.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ydstatic.com,VortexVPS-ADM
# > Sina
- DOMAIN-SUFFIX,sina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,weibo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,weibocdn.com,VortexVPS-ADM
# > Sohu
- DOMAIN-SUFFIX,sohu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sohucs.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sohu-inc.com,VortexVPS-ADM
- DOMAIN-SUFFIX,v-56.com,VortexVPS-ADM
# > Sogo
- DOMAIN-SUFFIX,sogo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sogou.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sogoucdn.com,VortexVPS-ADM
# > Steam
- DOMAIN-SUFFIX,steampowered.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steam-chat.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steamgames.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steamusercontent.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steamcontent.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steamstatic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,steamcdn-a.akamaihd.net,VortexVPS-ADM
- DOMAIN-SUFFIX,steamstat.us,VortexVPS-ADM
# > Tencent
# USER-AGENT,MicroMessenger%20Client,VortexVPS-ADM
# USER-AGENT,WeChat*,VortexVPS-ADM
- DOMAIN-SUFFIX,gtimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,idqqimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,igamecj.com,VortexVPS-ADM
- DOMAIN-SUFFIX,myapp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,myqcloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qq.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tencent.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tencent-cloud.net,VortexVPS-ADM
# > YYeTs
# USER-AGENT,YYeTs*,VortexVPS-ADM
- DOMAIN-SUFFIX,jstucdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zimuzu.io,VortexVPS-ADM
- DOMAIN-SUFFIX,zimuzu.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,zmz2019.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zmzapi.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zmzapi.net,VortexVPS-ADM
- DOMAIN-SUFFIX,zmzfile.com,VortexVPS-ADM
# > Content Delivery Network
- DOMAIN-SUFFIX,ccgslb.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ccgslb.net,VortexVPS-ADM
- DOMAIN-SUFFIX,chinanetcenter.com,VortexVPS-ADM
- DOMAIN-SUFFIX,meixincdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ourdvs.com,VortexVPS-ADM
- DOMAIN-SUFFIX,staticdn.net,VortexVPS-ADM
- DOMAIN-SUFFIX,wangsu.com,VortexVPS-ADM
# > IP Query
- DOMAIN-SUFFIX,ipip.net,VortexVPS-ADM
- DOMAIN-SUFFIX,ip.la,VortexVPS-ADM
- DOMAIN-SUFFIX,ip-cdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ipv6-test.com,VortexVPS-ADM
- DOMAIN-SUFFIX,test-ipv6.com,VortexVPS-ADM
- DOMAIN-SUFFIX,whatismyip.com,VortexVPS-ADM
# > Speed Test
# - DOMAIN-SUFFIX,speedtest.net,VortexVPS-ADM
- DOMAIN-SUFFIX,netspeedtestmaster.com,VortexVPS-ADM
- DOMAIN,speedtest.macpaw.com,VortexVPS-ADM
# > Private Tracker
- DOMAIN-SUFFIX,awesome-hd.me,VortexVPS-ADM
- DOMAIN-SUFFIX,broadcasthe.net,VortexVPS-ADM
- DOMAIN-SUFFIX,chdbits.co,VortexVPS-ADM
- DOMAIN-SUFFIX,classix-unlimited.co.uk,VortexVPS-ADM
- DOMAIN-SUFFIX,empornium.me,VortexVPS-ADM
- DOMAIN-SUFFIX,gazellegames.net,VortexVPS-ADM
- DOMAIN-SUFFIX,hdchina.org,VortexVPS-ADM
- DOMAIN-SUFFIX,hdsky.me,VortexVPS-ADM
- DOMAIN-SUFFIX,icetorrent.org,VortexVPS-ADM
- DOMAIN-SUFFIX,jpopsuki.eu,VortexVPS-ADM
- DOMAIN-SUFFIX,keepfrds.com,VortexVPS-ADM
- DOMAIN-SUFFIX,madsrevolution.net,VortexVPS-ADM
- DOMAIN-SUFFIX,m-team.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,nanyangpt.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ncore.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,open.cd,VortexVPS-ADM
- DOMAIN-SUFFIX,ourbits.club,VortexVPS-ADM
- DOMAIN-SUFFIX,passthepopcorn.me,VortexVPS-ADM
- DOMAIN-SUFFIX,privatehd.to,VortexVPS-ADM
- DOMAIN-SUFFIX,redacted.ch,VortexVPS-ADM
- DOMAIN-SUFFIX,springsunday.net,VortexVPS-ADM
- DOMAIN-SUFFIX,tjupt.org,VortexVPS-ADM
- DOMAIN-SUFFIX,totheglory.im,VortexVPS-ADM
# > Scholar
- DOMAIN-SUFFIX,acm.org,VortexVPS-ADM
- DOMAIN-SUFFIX,acs.org,VortexVPS-ADM
- DOMAIN-SUFFIX,aip.org,VortexVPS-ADM
- DOMAIN-SUFFIX,ams.org,VortexVPS-ADM
- DOMAIN-SUFFIX,annualreviews.org,VortexVPS-ADM
- DOMAIN-SUFFIX,aps.org,VortexVPS-ADM
- DOMAIN-SUFFIX,ascelibrary.org,VortexVPS-ADM
- DOMAIN-SUFFIX,asm.org,VortexVPS-ADM
- DOMAIN-SUFFIX,asme.org,VortexVPS-ADM
- DOMAIN-SUFFIX,astm.org,VortexVPS-ADM
- DOMAIN-SUFFIX,bmj.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cambridge.org,VortexVPS-ADM
- DOMAIN-SUFFIX,cas.org,VortexVPS-ADM
- DOMAIN-SUFFIX,clarivate.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ebscohost.com,VortexVPS-ADM
- DOMAIN-SUFFIX,emerald.com,VortexVPS-ADM
- DOMAIN-SUFFIX,engineeringvillage.com,VortexVPS-ADM
- DOMAIN-SUFFIX,icevirtuallibrary.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ieee.org,VortexVPS-ADM
- DOMAIN-SUFFIX,imf.org,VortexVPS-ADM
- DOMAIN-SUFFIX,iop.org,VortexVPS-ADM
- DOMAIN-SUFFIX,jamanetwork.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jhu.edu,VortexVPS-ADM
- DOMAIN-SUFFIX,jstor.org,VortexVPS-ADM
- DOMAIN-SUFFIX,karger.com,VortexVPS-ADM
- DOMAIN-SUFFIX,libguides.com,VortexVPS-ADM
- DOMAIN-SUFFIX,madsrevolution.net,VortexVPS-ADM
- DOMAIN-SUFFIX,mpg.de,VortexVPS-ADM
- DOMAIN-SUFFIX,myilibrary.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nature.com,VortexVPS-ADM
- DOMAIN-SUFFIX,oecd-ilibrary.org,VortexVPS-ADM
- DOMAIN-SUFFIX,osapublishing.org,VortexVPS-ADM
- DOMAIN-SUFFIX,oup.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ovid.com,VortexVPS-ADM
- DOMAIN-SUFFIX,oxfordartonline.com,VortexVPS-ADM
- DOMAIN-SUFFIX,oxfordbibliographies.com,VortexVPS-ADM
- DOMAIN-SUFFIX,oxfordmusiconline.com,VortexVPS-ADM
- DOMAIN-SUFFIX,pnas.org,VortexVPS-ADM
- DOMAIN-SUFFIX,proquest.com,VortexVPS-ADM
- DOMAIN-SUFFIX,rsc.org,VortexVPS-ADM
- DOMAIN-SUFFIX,sagepub.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sciencedirect.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sciencemag.org,VortexVPS-ADM
- DOMAIN-SUFFIX,scopus.com,VortexVPS-ADM
- DOMAIN-SUFFIX,siam.org,VortexVPS-ADM
- DOMAIN-SUFFIX,spiedigitallibrary.org,VortexVPS-ADM
- DOMAIN-SUFFIX,springer.com,VortexVPS-ADM
- DOMAIN-SUFFIX,springerlink.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tandfonline.com,VortexVPS-ADM
- DOMAIN-SUFFIX,un.org,VortexVPS-ADM
- DOMAIN-SUFFIX,uni-bielefeld.de,VortexVPS-ADM
- DOMAIN-SUFFIX,webofknowledge.com,VortexVPS-ADM
- DOMAIN-SUFFIX,westlaw.com,VortexVPS-ADM
- DOMAIN-SUFFIX,wiley.com,VortexVPS-ADM
- DOMAIN-SUFFIX,worldbank.org,VortexVPS-ADM
- DOMAIN-SUFFIX,worldscientific.com,VortexVPS-ADM
# > Plex Media Server
- DOMAIN-SUFFIX,plex.tv,VortexVPS-ADM
# > Other
- DOMAIN-SUFFIX,cn,VortexVPS-ADM
- DOMAIN-SUFFIX,360in.com,VortexVPS-ADM
- DOMAIN-SUFFIX,51ym.me,VortexVPS-ADM
- DOMAIN-SUFFIX,8686c.com,VortexVPS-ADM
- DOMAIN-SUFFIX,abchina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,accuweather.com,VortexVPS-ADM
- DOMAIN-SUFFIX,aicoinstorge.com,VortexVPS-ADM
- DOMAIN-SUFFIX,air-matters.com,VortexVPS-ADM
- DOMAIN-SUFFIX,air-matters.io,VortexVPS-ADM
- DOMAIN-SUFFIX,aixifan.com,VortexVPS-ADM
- DOMAIN-SUFFIX,amd.com,VortexVPS-ADM
- DOMAIN-SUFFIX,b612.net,VortexVPS-ADM
- DOMAIN-SUFFIX,bdatu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,beitaichufang.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bjango.com,VortexVPS-ADM
- DOMAIN-SUFFIX,booking.com,VortexVPS-ADM
- DOMAIN-SUFFIX,bstatic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cailianpress.com,VortexVPS-ADM
- DOMAIN-SUFFIX,camera360.com,VortexVPS-ADM
- DOMAIN-SUFFIX,chinaso.com,VortexVPS-ADM
- DOMAIN-SUFFIX,chua.pro,VortexVPS-ADM
- DOMAIN-SUFFIX,chuimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,chunyu.mobi,VortexVPS-ADM
- DOMAIN-SUFFIX,chushou.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,cmbchina.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cmbimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ctrip.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dfcfw.com,VortexVPS-ADM
- DOMAIN-SUFFIX,docschina.org,VortexVPS-ADM
- DOMAIN-SUFFIX,douban.com,VortexVPS-ADM
- DOMAIN-SUFFIX,doubanio.com,VortexVPS-ADM
- DOMAIN-SUFFIX,douyu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dxycdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,dytt8.net,VortexVPS-ADM
- DOMAIN-SUFFIX,eastmoney.com,VortexVPS-ADM
- DOMAIN-SUFFIX,eudic.net,VortexVPS-ADM
- DOMAIN-SUFFIX,feng.com,VortexVPS-ADM
- DOMAIN-SUFFIX,fengkongcloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,frdic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,futu5.com,VortexVPS-ADM
- DOMAIN-SUFFIX,futunn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gandi.net,VortexVPS-ADM
- DOMAIN-SUFFIX,geilicdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,getpricetag.com,VortexVPS-ADM
- DOMAIN-SUFFIX,gifshow.com,VortexVPS-ADM
- DOMAIN-SUFFIX,godic.net,VortexVPS-ADM
- DOMAIN-SUFFIX,hicloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hongxiu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,hostbuf.com,VortexVPS-ADM
- DOMAIN-SUFFIX,huxiucdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,huya.com,VortexVPS-ADM
- DOMAIN-SUFFIX,infinitynewtab.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ithome.com,VortexVPS-ADM
- DOMAIN-SUFFIX,java.com,VortexVPS-ADM
- DOMAIN-SUFFIX,jidian.im,VortexVPS-ADM
- DOMAIN-SUFFIX,kaiyanapp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kaspersky-labs.com,VortexVPS-ADM
- DOMAIN-SUFFIX,keepcdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,kkmh.com,VortexVPS-ADM
- DOMAIN-SUFFIX,licdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,linkedin.com,VortexVPS-ADM
- DOMAIN-SUFFIX,loli.net,VortexVPS-ADM
- DOMAIN-SUFFIX,luojilab.com,VortexVPS-ADM
- DOMAIN-SUFFIX,maoyan.com,VortexVPS-ADM
- DOMAIN-SUFFIX,maoyun.tv,VortexVPS-ADM
- DOMAIN-SUFFIX,meituan.com,VortexVPS-ADM
- DOMAIN-SUFFIX,meituan.net,VortexVPS-ADM
- DOMAIN-SUFFIX,mobike.com,VortexVPS-ADM
- DOMAIN-SUFFIX,moke.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mubu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,myzaker.com,VortexVPS-ADM
- DOMAIN-SUFFIX,nim-lang-cn.org,VortexVPS-ADM
- DOMAIN-SUFFIX,nvidia.com,VortexVPS-ADM
- DOMAIN-SUFFIX,oracle.com,VortexVPS-ADM
- DOMAIN-SUFFIX,paypal.com,VortexVPS-ADM
- DOMAIN-SUFFIX,paypalobjects.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qdaily.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qidian.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qyer.com,VortexVPS-ADM
- DOMAIN-SUFFIX,qyerstatic.com,VortexVPS-ADM
- DOMAIN-SUFFIX,raychase.net,VortexVPS-ADM
- DOMAIN-SUFFIX,ronghub.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ruguoapp.com,VortexVPS-ADM
- DOMAIN-SUFFIX,s-reader.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sankuai.com,VortexVPS-ADM
- DOMAIN-SUFFIX,scomper.me,VortexVPS-ADM
- DOMAIN-SUFFIX,seafile.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sm.ms,VortexVPS-ADM
- DOMAIN-SUFFIX,smzdm.com,VortexVPS-ADM
- DOMAIN-SUFFIX,snapdrop.net,VortexVPS-ADM
- DOMAIN-SUFFIX,snwx.com,VortexVPS-ADM
- DOMAIN-SUFFIX,sspai.com,VortexVPS-ADM
- DOMAIN-SUFFIX,takungpao.com,VortexVPS-ADM
- DOMAIN-SUFFIX,teamviewer.com,VortexVPS-ADM
- DOMAIN-SUFFIX,tianyancha.com,VortexVPS-ADM
- DOMAIN-SUFFIX,udacity.com,VortexVPS-ADM
- DOMAIN-SUFFIX,uning.com,VortexVPS-ADM
- DOMAIN-SUFFIX,vmware.com,VortexVPS-ADM
- DOMAIN-SUFFIX,weather.com,VortexVPS-ADM
- DOMAIN-SUFFIX,weico.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,weidian.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xiachufang.com,VortexVPS-ADM
- DOMAIN-SUFFIX,ximalaya.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xinhuanet.com,VortexVPS-ADM
- DOMAIN-SUFFIX,xmcdn.com,VortexVPS-ADM
- DOMAIN-SUFFIX,yangkeduo.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zhangzishi.cc,VortexVPS-ADM
- DOMAIN-SUFFIX,zhihu.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zhimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,zhuihd.com,VortexVPS-ADM
- DOMAIN,download.jetbrains.com,VortexVPS-ADM
- DOMAIN,images-cn.ssl-images-amazon.com,VortexVPS-ADM

# > VortexVPS-ADM
- DOMAIN-SUFFIX,aaplimg.com,VortexVPS-ADM
- DOMAIN-SUFFIX,apple.co,VortexVPS-ADM
- DOMAIN-SUFFIX,apple.com,VortexVPS-ADM
- DOMAIN-SUFFIX,apple-cloudkit.com,VortexVPS-ADM
- DOMAIN-SUFFIX,appstore.com,VortexVPS-ADM
- DOMAIN-SUFFIX,cdn-apple.com,VortexVPS-ADM
- DOMAIN-SUFFIX,crashlytics.com,VortexVPS-ADM
- DOMAIN-SUFFIX,icloud.com,VortexVPS-ADM
- DOMAIN-SUFFIX,icloud-content.com,VortexVPS-ADM
- DOMAIN-SUFFIX,me.com,VortexVPS-ADM
- DOMAIN-SUFFIX,mzstatic.com,VortexVPS-ADM
- DOMAIN,www-cdn.icloud.com.akadns.net,VortexVPS-ADM
- DOMAIN,clash.razord.top,VortexVPS-ADM
- DOMAIN,v2ex.com,VortexVPS-ADM
- IP-CIDR,17.0.0.0/8,VortexVPS-ADM,no-resolve

# Local Area Network
- IP-CIDR,192.168.0.0/16,VortexVPS-ADM
- IP-CIDR,10.0.0.0/8,VortexVPS-ADM
- IP-CIDR,172.16.0.0/12,VortexVPS-ADM
- IP-CIDR,127.0.0.0/8,VortexVPS-ADM
- IP-CIDR,100.64.0.0/10,VortexVPS-ADM

# DNSPod Public DNS+
- IP-CIDR,119.28.28.28/32,VortexVPS-ADM,no-resolve
# GeoIP China
- GEOIP,CN,VortexVPS-ADM

- MATCH,VortexVPS-ADM

proxies:' >> /root/.config/clash/config.yaml 
[[ $mode = 2 ]] && echo -e '
proxies:' >> /root/.config/clash/config.yaml 
}

conFIN() {
confRULE
[[ ! -z ${proTRO} ]] && echo -e "${proTRO}" >> /root/.config/clash/config.yaml
[[ ! -z ${proV2R} ]] && echo -e "${proV2R}" >> /root/.config/clash/config.yaml
[[ ! -z ${proXR} ]] && echo -e "${proXR}" >> /root/.config/clash/config.yaml

#echo ''

echo "#POWER BY @FasterExE" >> /root/.config/clash/config.yaml
}

enon(){
		clear
		msg -bar3
		blanco " Se ha agregado un autoejecutor en el Sector de Inicios Rapidos"
		msg -bar3
		blanco "	  Para Acceder al menu Rapido \n	     Utilize * clash.sh * !!!"
		msg -bar3
		echo -e "		\033[4;31mNOTA importante\033[0m"
		echo -e " \033[0;31mSi deseas desabilitar esta opcion, apagala"
		echo -e " Y te recomiendo, no alterar nada en este menu, para"
		echo -e "             Evitar Errores Futuros"
		echo -e " y causar problemas en futuras instalaciones.\033[0m"
		msg -bar3
		continuar
		read foo
}
enoff(){
rm -f /bin/clash.sh
		msg -bar3
		echo -e "		\033[4;31mNOTA importante\033[0m"
		echo -e " \033[0;31mSe ha Desabilitado el menu Rapido de clash.sh"
		echo -e " Y te recomiendo, no alterar nada en este menu, para"
		echo -e "             Evitar Errores Futuros"
		echo -e " y causar problemas en futuras instalaciones.\033[0m"
		msg -bar3
		continuar
		read foo
}

enttrada () {
echo 'source <(curl -sSL https://raw.githubusercontent.com/FasterExE/VortexVPS/main/Resources/ClashForAndroidGLOBAL.sh)' > /bin/clash.sh && chmod +x /bin/clash.sh
}

blanco(){
	[[ !  $2 = 0 ]] && {
		echo -e "\033[1;37m$1\033[0m"
	} || {
		echo -ne " \033[1;37m$1:\033[0m "
	}
}
title(){
	msg -bar3
	blanco "$1"
	msg -bar3
}
col(){
	nom=$(printf '%-55s' "\033[0;92m${1} \033[0;31m>> \033[1;37m${2}")
	echo -e "	$nom\033[0;31m${3}   \033[0;92m${4}\033[0m"
}
col2(){
	echo -e " \033[1;91m$1\033[0m \033[1;37m$2\033[0m"
}
vacio(){
blanco "\n no se puede ingresar campos vacios..."
}
cancelar(){
echo -e "\n \033[3;49;31minstalacion cancelada...\033[0m"
}
continuar(){
echo -e " \033[3;49;32mEnter para continuar...\033[0m"
}
userDat(){
	blanco "	NÂ°    Usuarios 		  fech exp   dias"
	msg -bar3
}
view_usert(){
configt="/usr/local/etc/trojan/config.json"
tempt="/etc/trojan/temp.json"
trojdirt="/etc/trojan" 
user_conf="/etc/trojan/user"
backdirt="/etc/trojan/back" 
tmpdirt="$backdir/tmp"
	unset seg
	seg=$(date +%s)
	while :
	do
	nick="$(cat $configt | grep ',"')"
	users="$(cat $configt | jq -r .password[])"
		title "	ESCOJE USUARIO TROJAN"
		userDat

		n=1
		for i in $users
		do
			unset DateExp
			unset seg_exp
			unset exp

			[[ $i = vortexvpsscript ]] && {
				Usr="Admin"
				DateExp=" Ilimitado"
			} || {
			Usr="$(cat ${user_conf}|grep -w "${i}"|cut -d'|' -f1)"
				DateExp="$(cat ${user_conf}|grep -w "${i}"|cut -d'|' -f3)"
				seg_exp=$(date +%s --date="$DateExp")
				exp="[$(($(($seg_exp - $seg)) / 86400))]"
			}
			col "$n)" "${Usr}" "$DateExp" "$exp"
			let n++
		done
		msg -bar3
		col "0)" "VOLVER"
		msg -bar3
		blanco "SELECCIONA USUARIO" 0
		read opcion
		[[ -z $opcion ]] && vacio && sleep 0.3s && continue
		[[ $opcion = 0 ]] && tropass="user_null" && break
		n=1
		unset i
		for i in $users
		do
		[[ $n = $opcion ]] && tropass=$i
			let n++
		done
		let opcion--
		addip=$(wget -qO- ifconfig.me)
		host=$(cat $configt | jq -r .ssl.sni)
		trojanport=$(cat $configt | jq -r .local_port)
		UUID=$(cat $configt | jq -r .password[$opcion])
		Usr="$(cat ${user_conf}|grep -w "${UUID}"|cut -d'|' -f1)"
		echo "USER ${Usr} : $UUID " 
		break
	done
}

view_user(){
config="/etc/v2ray/config.json"
temp="/etc/v2ray/temp.json"
v2rdir="/etc/v2r" && [[ ! -d $v2rdir ]] && mkdir $v2rdir
user_conf="/etc/v2r/user" && [[ ! -e $user_conf ]] && touch $user_conf
backdir="/etc/v2r/back" && [[ ! -d ${backdir} ]] && mkdir ${backdir}
tmpdir="$backdir/tmp"
	unset seg
	seg=$(date +%s)
	while :
	do
		users=$(cat $config | jq .inbounds[].settings.clients[] | jq -r .email)

		title "	VER USUARIO V2RAY REGISTRADO"
		userDat

		n=1
		for i in $users
		do
			unset DateExp
			unset seg_exp
			unset exp

			[[ $i = null ]] && {
				i="Admin"
				DateExp=" Ilimitado"
			} || {
				DateExp="$(cat ${user_conf}|grep -w "${i}"|cut -d'|' -f3)"
				seg_exp=$(date +%s --date="$DateExp")
				exp="[$(($(($seg_exp - $seg)) / 86400))]"
			}

			col "$n)" "$i" "$DateExp" "$exp"
			let n++
		done

		msg -bar3
		col "0)" "VOLVER"
		msg -bar3
		blanco "Escoje Tu Usuario : " 0
		read opcion
		[[ -z $opcion ]] && vacio && sleep 0.3s && continue
		[[ $opcion = 0 ]] && break
		let opcion--
		ps=$(jq .inbounds[].settings.clients[$opcion].email $config) && [[ $ps = null ]] && ps="default"
		uid=$(jq .inbounds[].settings.clients[$opcion].id $config)
		aluuiid=$(jq .inbounds[].settings.clients[$opcion].alterId $config)
		add=$(jq '.inbounds[].domain' $config) && [[ $add = null ]] && add=$(wget -qO- ipv4.icanhazip.com)
		host=$(jq '.inbounds[].streamSettings.wsSettings.headers.Host' $config) && [[ $host = null ]] && host=''
		net=$(jq '.inbounds[].streamSettings.network' $config)
		parche=$(jq -r .inbounds[].streamSettings.wsSettings.path $config) && [[ $path = null ]] && parche='' 
		v2port=$(jq '.inbounds[].port' $config)
		tls=$(jq '.inbounds[].streamSettings.security' $config)
		[[ $net = '"grpc"' ]] && path=$(jq '.inbounds[].streamSettings.grpcSettings.serviceName'  $config) || path=$(jq '.inbounds[].streamSettings.wsSettings.path' $config)
		addip=$(wget -qO- ifconfig.me)
		echo "Usuario $ps Seleccionado" 
		break
	done
}

_view_userXR(){
config="/etc/xray/config.json"
temp="/etc/xray/temp.json"
v2rdir="/etc/xr" && [[ ! -d $v2rdir ]] && mkdir $v2rdir
user_conf="/etc/xr/user" && [[ ! -e $user_conf ]] && touch $user_conf
backdir="/etc/xr/back" && [[ ! -d ${backdir} ]] && mkdir ${backdir}
tmpdir="$backdir/tmp"
	unset seg
	seg=$(date +%s)
	while :
	do
		users=$(cat $config | jq .inbounds[].settings.clients[] | jq -r .email)

		title "	VER USUARIO XRAY REGISTRADO"
		userDat

		n=1
		for i in $users
		do
			unset DateExp
			unset seg_exp
			unset exp

			[[ $i = null ]] && {
				i="Admin"
				DateExp=" Ilimitado"
			} || {
				DateExp="$(cat ${user_conf}|grep -w "${i}"|cut -d'|' -f3)"
				seg_exp=$(date +%s --date="$DateExp")
				exp="[$(($(($seg_exp - $seg)) / 86400))]"
			}

			col "$n)" "$i" "$DateExp" "$exp"
			let n++
		done

		msg -bar3
		col "0)" "VOLVER"
		msg -bar3
		blanco "Escoje Tu Usuario : " 0
		read opcion
		[[ -z $opcion ]] && vacio && sleep 0.3s && continue
		[[ $opcion = 0 ]] && break
		let opcion--
		psX=$(jq .inbounds[].settings.clients[$opcion].email $config) && [[ $psX = null ]] && ps="default"
		uidX=$(jq .inbounds[].settings.clients[$opcion].id $config)
		aluuiidX=$(jq .inbounds[].settings.clients[$opcion].alterId $config)
		addX=$(jq '.inbounds[].domain' $config) && [[ $addX = null ]] && add=$(wget -qO- ipv4.icanhazip.com)
		hostX=$(jq '.inbounds[].streamSettings.wsSettings.headers.Host' $config) && [[ $hostX = null ]] && hostX=''
		netX=$(jq '.inbounds[].streamSettings.network' $config)
		parcheX=$(jq -r .inbounds[].streamSettings.wsSettings.path $config) && [[ $pathX = null ]] && parcheX='' 
		v2portX=$(jq '.inbounds[].port' $config)
		tlsX=$(jq '.inbounds[].streamSettings.security' $config)
		[[ $netX = '"grpc"' ]] && pathX=$(jq '.inbounds[].streamSettings.grpcSettings.serviceName'  $config) || pathX=$(jq '.inbounds[].streamSettings.wsSettings.path' $config)
		addipX=$(wget -qO- ifconfig.me)
		echo "Usuario XRAY SERA  $psX Seleccionado" 
		break
	done
}

[[ ! -d /root/.config/clash ]] && fun_insta || fun_ip
clear
[[ -e /root/name ]] && figlet -p -f slant < /root/name || echo -e "\033[7;49;35m    =====>>â–ºâ–º ðŸ² New VortexVPSðŸ’¥VPS ðŸ² â—„â—„<<=====      \033[0m"
fileon=$(ls -la /var/www/html | grep "yaml" | wc -l)
filelo=$(ls -la /root/.config/clash | grep "yaml" | wc -l)
cd
msg -bar3
echo -e "\033[1;37m ✬  Linux Dist: $(less /etc/issue.net)\033[0m"
msg -bar3
echo -e "\033[1;37m ✬ Ficheros Online:	$fileon  ✬ Ficheros Locales: $filelo\033[0m"
msg -bar3
echo -e "\033[1;37m - Menu Iterativo Clash for Android - VortexVPS \033[0m"
msg -bar3
echo -e "\033[1;37mSeleccione :    Para Salir Ctrl + C o 0 Para Regresar\033[1;33m"
unset yesno
echo -e " DESEAS CONTINUAR CON LA CARGA DE CONFIG CLASH?"
while [[ ${yesno} != @(s|S|y|Y|n|N) ]]; do
read -p "[S/N]: " yesno
tput cuu1 && tput dl1
done
if [[ ${yesno} = @(s|S|y|Y) ]]; then
unset yesno numwt
#[[ -e /root/name ]] && figlet -p -f slant < /root/name || echo -e "\033[7;49;35m    =====>>â–ºâ–º ðŸ² New VortexVPSðŸ’¥VPS ðŸ² â—„â—„<<=====      \033[0m"
echo -e "[\033[1;31m-\033[1;33m]\033[1;31m \033[1;33m"
echo -e "\033[1;33m ✬ Ingresa tu Whatsapp junto a tu codigo de Pais"
read -p " Ejemplo: +593987072611 : " numwt
if [[ -z $numwt ]]; then
numwt='+593987072611'
fi
echo -e "[\033[1;31m-\033[1;33m]\033[1;31m \033[1;33m"
echo -e "\033[1;33m ✬ Ingresa Clase de Servidor ( Gratis - PREMIUM )"
read -p " Ejemplo: PREMIUM : " srvip
if [[ -z $srvip ]]; then
srvip="NewADM"
fi
	while :
	do
	[[ -z ${opcion} ]] || break
		clear
		echo -e " ESCOJE TU METODO DE SELECCION "
		echo -e "  "
		echo -e " SINO CONOCES DE ESTO, ESCOJE 2 "
		echo -e "  "
		msg -bar
		echo -e "1 - SELECTOR RULES"
		echo -e "2 - SELECTOR GLOBAL"
		msg -bar
		echo -e " 0) CANCELAR"
		msg -bar
		read -p " ESCOJE : " opcion
		case $opcion in
			1)configINIT_rule "$opcion"
			break;;
			2)configINIT_global "$opcion"
			break;;
			0) break;;
			*) echo -e "\n selecione una opcion del 0 al 2" && sleep 0.3s;;
		esac
	done
INITClash
fi