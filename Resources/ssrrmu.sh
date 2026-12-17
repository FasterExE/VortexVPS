#!/bin/bash
echo ""
wget -q -O /tmp/ssr https://raw.githubusercontent.com/FasterExE/VortexVPS/main/ui/msg 
cat /tmp/ssr > /tmp/ssrrmu.sh
wget -q -O /tmp/ssr https://raw.githubusercontent.com/FasterExE/VortexVPS/main/Resources/menu_inst/C-SSR.sh
cat /tmp/ssr >> /tmp/ssrrmu.sh
#curl  https://www.dropbox.com/s/re3lbbkxro23h4g/C-SSR.sh >> 
sed -i "s;VPS•MX;VortexVPS-ADM;g" /tmp/ssrrmu.sh
sed -i "s;@Kalix1;VortexVPS;g" /tmp/ssrrmu.sh
sed -i "s;VPS-MX;vortexvps;g" /tmp/ssrrmu.sh
chmod +x /tmp/ssrrmu.sh && bash /tmp/ssrrmu.sh
#sed '/gnula.sh/ d' /tmp/ssrrmu.sh > /bin/vortex/crontab
