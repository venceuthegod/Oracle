#!/data/data/com.termux/files/usr/bin/bash

RED='\033[1;31m'
GREEN='\033[1;32m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
NC='\033[0m'

# PROXY ROTATION SYSTEM

proxies=(
"http://157.90.10.15:6530"
"http://157.90.10.15:3525"
"http://157.90.10.15:5540"
"http://157.90.10.15:57520"
"http://89.58.55.33:80"
"socks4://85.192.29.60:1080"
"socks5://134.122.64.174:1080"
"http://47.91.65.23:3128"
"http://85.121.53.198:80"
"http://185.85.111.18:80"
)

proxy=${proxies[$RANDOM % ${#proxies[@]}]}

export http_proxy="$proxy"
export https_proxy="$proxy"

echo -e "${CYAN}Current Proxy:${NC} $proxy"


USER_AGENT="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/123 Safari/537.36"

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
echo -e "${WHITE}               ORACLE OSINT SYSTEM  ${NC}"
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
}

pause_screen() {
echo ""
read -p "Press ENTER to continue..."
}

loading() {
echo -ne "${CYAN}Loading"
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

echo -e "${GREEN}Dependencies installed successfully.${NC}"

pause_screen
}

username_scanner() {

banner

echo -ne "${GREEN}Username:${WHITE} "
read user

loading

sites=(
"https://github.com/$user"
"https://gitlab.com/$user"
"https://bitbucket.org/$user"
"https://instagram.com/$user"
"https://facebook.com/$user"
"https://discord.com/$user"
"https://x.com/$user"
"https://reddit.com/u/$user"
"https://tiktok.com/@$user"
"https://youtube.com/@$user"
"https://twitch.tv/$user"
"https://kick.com/$user"
"https://steamcommunity.com/id/$user"
"https://steamcommunity.com/profiles/$user"
"https://roblox.com/user.aspx?username=$user"
"https://pinterest.com/$user"
"https://tumblr.com/$user"
"https://medium.com/@$user"
"https://dev.to/$user"
"https://soundcloud.com/$user"
"https://open.spotify.com/user/$user"
"https://last.fm/user/$user"
"https://t.me/$user"
"https://keybase.io/$user"
"https://tryhackme.com/p/$user"
"https://hackthebox.com/profile/$user"
"https://replit.com/@$user"
"https://codepen.io/$user"
"https://kaggle.com/$user"
"https://behance.net/$user"
"https://dribbble.com/$user"
"https://patreon.com/$user"
"https://fiverr.com/$user"
"https://freelancer.com/u/$user"
"https://about.me/$user"
"https://vimeo.com/$user"
"https://deviantart.com/$user"
"https://bandcamp.com/$user"
"https://goodreads.com/$user"
"https://chess.com/member/$user"
"https://lichess.org/@/$user"
"https://producthunt.com/@$user"
"https://docker.com/u/$user"
"https://hub.docker.com/u/$user"
"https://pastebin.com/u/$user"
"https://disqus.com/by/$user"
"https://etsy.com/shop/$user"
"https://ebay.com/usr/$user"
"https://forums.whirlpool.net.au/user/$user"
)

echo ""

total_found=0

for url in "${sites[@]}"; do

code=$(curl -L -s -o /dev/null -w "%{http_code}" -A "Mozilla/5.0" "$url")

if [[ "$code" == "200" || "$code" == "301" || "$code" == "302" ]]; then
echo -e "${GREEN}[FOUND]${NC} $url"
((total_found++))
fi

done

echo ""

echo -e "${CYAN}Profiles Found:${NC} $total_found"

if [[ $total_found -eq 0 ]]; then
echo -e "${RED}No public profiles detected.${NC}"
fi

pause_screen
}

email_check() {

banner

echo -ne "${GREEN}Email:${WHITE} "
read email

loading

domain=$(echo "$email" | cut -d '@' -f2)

echo ""
echo -e "${WHITE}Domain:${NC} $domain"
echo ""

mx=$(dig +short MX "$domain")

if [[ -n "$mx" ]]; then
echo -e "${GREEN}MX Records Found:${NC}"
echo "$mx"
else
echo -e "${RED}No MX records found.${NC}"
fi

pause_screen
}

phone_lookup() {

banner

echo -ne "${GREEN}Phone Number:${WHITE} "
read number

loading

echo ""
echo -e "${WHITE}Number:${NC} $number"
echo ""
echo -e "${CYAN}Suggested Services:${NC}"
echo "• https://truecaller.com"
echo "• https://sync.me"

pause_screen
}

whois_lookup() {

banner

echo -ne "${GREEN}Domain:${WHITE} "
read domain

loading

echo ""

whois "$domain" | grep -iE \
"Registrar|Creation Date|Registry Expiry|Name Server|Country"

pause_screen
}

subdomain_enum() {

banner

echo -ne "${GREEN}Domain:${WHITE} "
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

echo -ne "${GREEN}Domain:${WHITE} "
read domain

loading

echo ""

echo | openssl s_client -connect "$domain:443" -servername "$domain" 2>/dev/null \
| openssl x509 -noout -issuer -subject -dates

pause_screen
}

wayback_scraper() {

banner

echo -ne "${GREEN}Target Domain:${WHITE} "
read target

loading

echo ""

curl -s \
"http://web.archive.org/cdx/search/cdx?url=$target&output=text&limit=15"

pause_screen
}

tech_detector() {

banner

echo -ne "${GREEN}Target URL:${WHITE} "
read url

loading

headers=$(curl -sI "$url")
body=$(curl -sL "$url" | head -c 10000)

echo ""

echo -e "${CYAN}HEADERS:${NC}"
echo "$headers" | grep -iE \
"server|x-powered-by|cf-ray"

echo ""

echo -e "${CYAN}DETECTED TECHNOLOGIES:${NC}"

if echo "$body" | grep -qi "wordpress"; then
echo -e "${GREEN}WordPress Detected${NC}"
fi

if echo "$body" | grep -qi "react"; then
echo -e "${GREEN}React Detected${NC}"
fi

if echo "$body" | grep -qi "vue"; then
echo -e "${GREEN}Vue Detected${NC}"
fi

if echo "$body" | grep -qi "cloudflare"; then
echo -e "${GREEN}Cloudflare Detected${NC}"
fi

pause_screen
}

port_scanner() {

banner

echo -ne "${GREEN}IP / Host:${WHITE} "
read target

loading

ports=(21 22 23 25 53 80 110 139 143 443 445 3306 8080)

echo ""

for port in "${ports[@]}"; do

timeout 1 bash -c "echo >/dev/tcp/$target/$port" 2>/dev/null  

if [[ $? == 0 ]]; then  
    echo -e "${GREEN}[OPEN]${NC} Port $port"  
fi

done

pause_screen
}

ip_info() {

banner

echo -ne "${GREEN}IP or Domain:${WHITE} "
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

echo -ne "${GREEN}Domain:${WHITE} "
read domain

loading

echo ""

headers=$(curl -sI -A "Mozilla/5.0" "https://$domain")

found=0

if echo "$headers" | grep -qi "cloudflare"; then
echo -e "${GREEN}[CDN DETECTED] Cloudflare${NC}"
found=1
fi

if echo "$headers" | grep -qi "cloudfront"; then
echo -e "${GREEN}[CDN DETECTED] Amazon CloudFront${NC}"
found=1
fi

if echo "$headers" | grep -qi "fastly"; then
echo -e "${GREEN}[CDN DETECTED] Fastly${NC}"
found=1
fi

if echo "$headers" | grep -qi "akamai"; then
echo -e "${GREEN}[CDN DETECTED] Akamai${NC}"
found=1
fi

if [[ $found -eq 0 ]]; then
echo -e "${RED}No CDN detected.${NC}"
fi

pause_screen
}

firewall_detector() {

banner

echo -ne "${GREEN}Target URL:${WHITE} "
read url

loading

echo ""

headers=$(curl -sI -A "Mozilla/5.0" "$url")

found=0

if echo "$headers" | grep -qi "cloudflare"; then
echo -e "${GREEN}[WAF DETECTED] Cloudflare${NC}"
found=1
fi

if echo "$headers" | grep -qi "sucuri"; then
echo -e "${GREEN}[WAF DETECTED] Sucuri${NC}"
found=1
fi

if echo "$headers" | grep -qi "incapsula"; then
echo -e "${GREEN}[WAF DETECTED] Incapsula${NC}"
found=1
fi

if echo "$headers" | grep -qi "akamai"; then
echo -e "${GREEN}[WAF DETECTED] Akamai${NC}"
found=1
fi

if [[ $found -eq 0 ]]; then
echo -e "${RED}No firewall detected.${NC}"
fi

pause_screen
}

password_audit() {

banner

echo -ne "${GREEN}Password:${WHITE} "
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
echo -e "${RED}Weak Password${NC}"
elif [[ $score -le 4 ]]; then
echo -e "${YELLOW}Medium Strength Password${NC}"
else
echo -e "${GREEN}Strong Password${NC}"
fi

pause_screen
}

auto_report() {

banner

echo -ne "${GREEN}Report Name:${WHITE} "
read name

loading

mkdir -p reports

file="reports/${name}.txt"

echo "ORACLE REPORT" > "$file"
echo "Generated: $(date)" >> "$file"

echo ""
echo -e "${GREEN}Report saved:${NC} $file"

pause_screen
}

menu() {

echo -e "${WHITE}RECONNAISSANCE${NC}"

printf "${RED}[01]${NC} Username Scanner          "
printf "${RED}[02]${NC} Email Exposure Check\n"

printf "${RED}[03]${NC} Phone Reputation Lookup   "
printf "${RED}[04]${NC} Whois & Domain History\n"

printf "${RED}[05]${NC} Subdomain Enumerator      "
printf "${RED}[06]${NC} SSL Certificate Inspector\n"

printf "${RED}[07]${NC} Wayback Machine Scraper   "
printf "${RED}[08]${NC} Tech Stack Detector\n"

echo ""
echo -e "${WHITE}NETWORK & INFRASTRUCTURE${NC}"

printf "${RED}[09]${NC} Port Scanner              "
printf "${RED}[10]${NC} Domain & IP Intelligence\n"

printf "${RED}[11]${NC} CDN & Hosting Finder      "
printf "${RED}[12]${NC} Firewall Detector\n"

echo ""
echo -e "${WHITE}SECURITY & UTILITIES${NC}"

printf "${RED}[13]${NC} Password Strength Audit   "
printf "${RED}[14]${NC} Auto Report Generator\n"

printf "${RED}[15]${NC} Install Dependencies\n"

printf "${RED}[00]${NC} EXIT\n"

echo ""
echo -e "${GRAY}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

echo -ne "${RED}[Oracle@Oracle]▶ ${NC}"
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

10|10)
ip_info
;;

11|11)
cdn_finder
;;

12|12)
firewall_detector
;;

13|13)
password_audit
;;

14|14)
auto_report
;;

15|15)
install_deps
;;

0|00)
clear
exit
;;

esac

done
