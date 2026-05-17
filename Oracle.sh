#!/data/data/com.termux/files/usr/bin/bash

RED='\033[1;31m'
GREEN='\033[1;32m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
NC='\033[0m'

banner() {

clear

echo -e "${RED}"

cat << "EOF"

 ██████╗ ██████╗  █████╗  ██████╗██╗     ███████╗
██╔═══██╗██╔══██╗██╔══██╗██╔════╝██║     ██╔════╝
██║   ██║██████╔╝███████║██║     ██║     █████╗
██║   ██║██╔══██╗██╔══██║██║     ██║     ██╔══╝
╚██████╔╝██║  ██║██║  ██║╚██████╗███████╗███████╗
 ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚══════╝╚══════╝

EOF

echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${WHITE}   ♦ DARK OSINT SYSTEM ♦   v2.0 Termux Edition${NC}"
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
}

pause_screen() {
echo ""
read -p "Pressione ENTER para voltar..."
}

loading() {
echo -ne "${CYAN}Carregando"
for i in {1..3}; do
echo -ne "."
sleep 0.4
done
echo -e "${NC}"
}

install_deps() {

pkg update -y >/dev/null 2>&1

packages=(
curl
wget
whois
dnsutils
nmap
openssl
python
jq
)

for pkgname in "${packages[@]}"; do
pkg install "$pkgname" -y >/dev/null 2>&1
done

pip install requests bs4 >/dev/null 2>&1

echo -e "${GREEN}Dependências instaladas.${NC}"

pause_screen
}

username_scanner() {

banner

echo -ne "${GREEN}Username: ${WHITE}"
read user

loading

sites=(
"https://github.com/$user"
"https://instagram.com/$user"
"https://twitter.com/$user"
"https://reddit.com/u/$user"
"https://tiktok.com/@$user"
"https://youtube.com/@$user"
"https://twitch.tv/$user"
)

echo ""

for url in "${sites[@]}"; do

code=$(curl -s -o /dev/null -w "%{http_code}" "$url")

if [[ "$code" == "200" ]]; then
echo -e "${GREEN}[FOUND]${NC} $url"
else
echo -e "${RED}[NOT FOUND]${NC} $url"
fi

done

pause_screen
}

email_check() {

banner

echo -ne "${GREEN}Email: ${WHITE}"
read email

loading

domain=$(echo "$email" | cut -d '@' -f2)

echo ""
echo -e "${WHITE}Domínio:${NC} $domain"
echo ""

mx=$(dig +short MX "$domain")

if [[ -n "$mx" ]]; then
echo -e "${GREEN}MX Records encontrados:${NC}"
echo "$mx"
else
echo -e "${RED}Nenhum MX encontrado.${NC}"
fi

echo ""
echo -e "${YELLOW}Verificação HIBP removida pois API free morreu.${NC}"

pause_screen
}

phone_lookup() {

banner

echo -ne "${GREEN}Número: ${WHITE}"
read number

loading

echo ""
echo -e "${WHITE}Número:${NC} $number"
echo ""
echo -e "${YELLOW}Use:${NC}"
echo "https://truecaller.com"
echo "https://sync.me"

pause_screen
}

whois_lookup() {

banner

echo -ne "${GREEN}Domínio: ${WHITE}"
read domain

loading

echo ""

whois "$domain" | grep -iE \
"Registrar|Creation Date|Registry Expiry|Name Server|Country"

pause_screen
}

subdomain_enum() {

banner

echo -ne "${GREEN}Domínio: ${WHITE}"
read domain

loading

subs=("www" "mail" "ftp" "api" "dev" "admin" "blog" "cdn" "vpn")

echo ""

for sub in "${subs[@]}"; do

host="$sub.$domain"

ip=$(dig +short "$host" | head -1)

if [[ -n "$ip" ]]; then
echo -e "${GREEN}[FOUND]${NC} $host -> $ip"
fi

done

pause_screen
}

ssl_inspector() {

banner

echo -ne "${GREEN}Domínio: ${WHITE}"
read domain

loading

echo ""

echo | openssl s_client -connect "$domain:443" -servername "$domain" 2>/dev/null \
| openssl x509 -noout -issuer -subject -dates

pause_screen
}

wayback_scraper() {

banner

echo -ne "${GREEN}Domínio: ${WHITE}"
read target

loading

echo ""

curl -s \
"http://web.archive.org/cdx/search/cdx?url=$target&output=text&limit=10"

pause_screen
}

tech_detector() {

banner

echo -ne "${GREEN}URL: ${WHITE}"
read url

loading

headers=$(curl -sI "$url")
body=$(curl -sL "$url" | head -c 10000)

echo ""

echo -e "${CYAN}HEADERS:${NC}"
echo "$headers" | grep -iE \
"server|x-powered-by|cf-ray"

echo ""

echo -e "${CYAN}TECNOLOGIAS:${NC}"

if echo "$body" | grep -qi "wordpress"; then
echo -e "${GREEN}WordPress${NC}"
fi

if echo "$body" | grep -qi "react"; then
echo -e "${GREEN}React${NC}"
fi

if echo "$body" | grep -qi "vue"; then
echo -e "${GREEN}Vue${NC}"
fi

if echo "$body" | grep -qi "cloudflare"; then
echo -e "${GREEN}Cloudflare${NC}"
fi

pause_screen
}

port_scanner() {

banner

echo -ne "${GREEN}IP/Host: ${WHITE}"
read target

loading

ports=(21 22 23 25 53 80 110 139 143 443 445 3306 8080)

echo ""

for port in "${ports[@]}"; do

timeout 1 bash -c "echo >/dev/tcp/$target/$port" 2>/dev/null

if [[ $? == 0 ]]; then
echo -e "${GREEN}[OPEN]${NC} Porta $port"
fi

done

pause_screen
}

ip_info() {

banner

echo -ne "${GREEN}IP ou domínio: ${WHITE}"
read target

loading

ip=$(dig +short "$target" | head -1)

if [[ -z "$ip" ]]; then
ip="$target"
fi

echo ""

curl -s "https://ipinfo.io/$ip"

echo ""

pause_screen
}

cdn_finder() {

banner

echo -ne "${GREEN}Domínio: ${WHITE}"
read domain

loading

headers=$(curl -sI "https://$domain")

echo ""

if echo "$headers" | grep -qi cloudflare; then
echo -e "${GREEN}Cloudflare detectado${NC}"
fi

if echo "$headers" | grep -qi cloudfront; then
echo -e "${GREEN}CloudFront detectado${NC}"
fi

if echo "$headers" | grep -qi fastly; then
echo -e "${GREEN}Fastly detectado${NC}"
fi

pause_screen
}

firewall_detector() {

banner

echo -ne "${GREEN}URL: ${WHITE}"
read url

loading

headers=$(curl -sI "$url")

echo ""

if echo "$headers" | grep -qi cloudflare; then
echo -e "${GREEN}Cloudflare WAF${NC}"
fi

if echo "$headers" | grep -qi sucuri; then
echo -e "${GREEN}Sucuri WAF${NC}"
fi

if echo "$headers" | grep -qi incapsula; then
echo -e "${GREEN}Incapsula WAF${NC}"
fi

pause_screen
}

password_audit() {

banner

echo -ne "${GREEN}Senha: ${WHITE}"
read -s pass

echo ""

loading

score=0

[[ ${#pass} -ge 8 ]] && ((score++))
[[ "$pass" =~ [A-Z] ]] && ((score++))
[[ "$pass" =~ [a-z] ]] && ((score++))
[[ "$pass" =~ [0-9] ]] && ((score++))
[[ "$pass" =~ [^a-zA-Z0-9] ]] && ((score++))

echo ""

if [[ $score -le 2 ]]; then
echo -e "${RED}Senha fraca${NC}"
elif [[ $score -le 4 ]]; then
echo -e "${YELLOW}Senha média${NC}"
else
echo -e "${GREEN}Senha forte${NC}"
fi

pause_screen
}

auto_report() {

banner

echo -ne "${GREEN}Nome do relatório: ${WHITE}"
read name

loading

mkdir -p reports

file="reports/${name}.txt"

echo "ORACLE REPORT" > "$file"
echo "Gerado em: $(date)" >> "$file"

echo ""

echo -e "${GREEN}Relatório salvo:${NC} $file"

pause_screen
}

menu() {

echo -e "${WHITE}RECONHECIMENTO${NC}"

printf "${RED}[01]${NC} Username Scanner          "
printf "${RED}[02]${NC} Email Exposure Check\n"

printf "${RED}[03]${NC} Phone Reputation Lookup   "
printf "${RED}[04]${NC} Whois & Domain History\n"

printf "${RED}[05]${NC} Subdomain Enumerator      "
printf "${RED}[06]${NC} SSL Certificate Inspector\n"

printf "${RED}[07]${NC} Wayback Machine Scraper   "
printf "${RED}[08]${NC} Tech Stack Detector\n"

echo ""
echo -e "${WHITE}REDE & INFRAESTRUTURA${NC}"

printf "${RED}[09]${NC} Port Scanner              "
printf "${RED}[10]${NC} Domain & IP Info\n"

printf "${RED}[11]${NC} CDN & Hosting Finder      "
printf "${RED}[12]${NC} Firewall Detector\n"

echo ""
echo -e "${WHITE}SEGURANÇA & UTILITÁRIOS${NC}"

printf "${RED}[13]${NC} Password Strength Audit   "
printf "${RED}[14]${NC} Auto Report Generator\n"

printf "${RED}[15]${NC} Install Dependencies\n"

printf "${RED}[00]${NC} EXIT HELL\n"

echo ""
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

echo -ne "${RED}[Oracle@Darkness]▶ ${NC}"
}

while true; do

banner
menu

read option

case $option in

1|01)
username_scanner
;;

2|02)
email_check
;;

3|03)
phone_lookup
;;

4|04)
whois_lookup
;;

5|05)
subdomain_enum
;;

6|06)
ssl_inspector
;;

7|07)
wayback_scraper
;;

8|08)
tech_detector
;;

9|09)
port_scanner
;;

10)
ip_info
;;

11)
cdn_finder
;;

12)
firewall_detector
;;

13)
password_audit
;;

14)
auto_report
;;

15)
install_deps
;;

0|00)
clear
exit
;;

*)
echo -e "${RED}Opção inválida.${NC}"
sleep 1
;;

esac

done
