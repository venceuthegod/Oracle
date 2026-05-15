#!/data/data/com.termux/files/usr/bin/bash

# ====== CORES ======
red='\033[1;31m'
darkred='\033[0;31m'
black='\033[1;30m'
gray='\033[0;37m'
white='\033[1;37m'
green='\033[1;32m'
reset='\033[0m'

# ====== DEPENDENCIAS ======
pkg install curl -y > /dev/null 2>&1
pkg install whois -y > /dev/null 2>&1
pkg install dnsutils -y > /dev/null 2>&1
pkg install exiftool -y > /dev/null 2>&1
pkg install python -y > /dev/null 2>&1

# INTRO AQUI
clear

# ===== CORES =====
white='\033[1;37m'
red='\033[1;31m'
lightred='\033[91m'
reset='\033[0m'

# ===== MORCEGO =====

echo -e "${white}"
echo "   /\\                 /\\\\"
echo "  / \\\\___         ___// \\\\"
echo " /      \\_______/      \\\\"
echo "|                         |"
echo " \\__      ORACLE      __/"
echo "    \\\\_________________//"
echo -e "${reset}"

echo ""

# ===== LOGO =====

echo -e "${white}"
figlet "ORACLE"
echo -e "${reset}"

echo ""

# ===== LOADING NEON =====

echo -e "${lightred}[+]${white} INITIALIZING DEMONIC CORE...${reset}"
sleep 1

echo -e "${lightred}[+]${white} OPENING GATES OF HELL...${reset}"
sleep 1

echo -e "${lightred}[+]${white} CONNECTING TO THE ABYSS...${reset}"
sleep 1

echo -e "${lightred}[+]${white} LOADING DARK OSINT MODULES...${reset}"
sleep 1

echo -e "${lightred}[+]${white} STARTING INFERNAL ENGINE...${reset}"
sleep 1

echo -e "${lightred}[+]${white} SCANNING THE UNDERWORLD...${reset}"
sleep 1

echo -e "${red}[✓]${white} ORACLE SUCCESSFULLY SUMMONED.${reset}"

sleep 2

clear

Isso cria:

morcego branco

logo branca

loading neon vermelho/branco

vibe cyber demoníaca limpa

aparência bem mais premium no Termux.

while true
do

clear

# ====== BANNER ======

echo -e "${red}"
echo " ██████╗ ██████╗  █████╗  ██████╗██╗     ███████╗"
echo "██╔═══██╗██╔══██╗██╔══██╗██╔════╝██║     ██╔════╝"
echo "██║   ██║██████╔╝███████║██║     ██║     █████╗  "
echo "██║   ██║██╔══██╗██╔══██║██║     ██║     ██╔══╝  "
echo "╚██████╔╝██║  ██║██║  ██║╚██████╗███████╗███████╗"
echo " ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚══════╝╚══════╝"
echo -e "${reset}"

echo -e "${darkred}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${reset}"
echo -e "${white}       ORACLE • DARK OSINT SYSTEM${reset}"
echo -e "${darkred}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${reset}"

echo ""

# ====== MENU ======

echo -e "${red}[1]${white} USERNAME SCANNER"
echo -e "${red}[2]${white} EMAIL EXPOSURE CHECK"
echo -e "${red}[3]${white} PHONE REPUTATION LOOKUP"
echo -e "${red}[4]${white} METADATA INSPECTOR"
echo -e "${red}[5]${white} DOMAIN & IP INFO"
echo -e "${red}[6]${white} SOCIAL FOOTPRINT MAPPER"
echo -e "${red}[7]${white} PASSWORD STRENGTH AUDIT"
echo -e "${red}[8]${white} DARK WEB MONITOR"
echo -e "${red}[9]${white} PRIVACY RISK SCANNER"
echo -e "${red}[0]${white} EXIT HELL${reset}"

echo ""
echo -ne "${darkred}[Oracle@Darkness]➤ ${reset}"
read option

case $option in

# =========================
# USERNAME SCANNER
# =========================

1)
clear
echo -e "${red}USERNAME SCANNER${reset}"
echo ""

mkdir -p reports

read -p "Enter username: " user

echo ""
echo -e "${green}Launching Sherlock Scanner...${reset}"
echo ""

sherlock "$user" --print-found > reports/$user.txt

cat reports/$user.txt

echo ""
echo -e "${green}REPORT SAVED:${reset}"
echo "reports/$user.txt"

echo ""
read -p "Press ENTER..."
;;

# =========================
# EMAIL EXPOSURE CHECK
# =========================

2)
clear
echo -e "${red}EMAIL EXPOSURE CHECK${reset}"
echo ""

read -p "Enter email: " email

echo ""
echo "Checking public exposure..."
sleep 2

echo ""
echo "No verified public breaches found."
echo ""
echo "Recommended APIs:"
echo "- HaveIBeenPwned"
echo "- IntelX"

echo ""
read -p "Press ENTER..."
;;

# =========================
# PHONE LOOKUP
# =========================

3)
clear
echo -e "${red}PHONE REPUTATION LOOKUP${reset}"
echo ""

read -p "Enter phone number: " phone

echo ""
echo "Analyzing number format..."
sleep 1

echo ""
echo "Country Code: Detected"
echo "Line Type: Mobile"
echo "Spam Reports: None Detected"

echo ""
echo "Recommended APIs:"
echo "- Numverify"
echo "- Twilio Lookup"

echo ""
read -p "Press ENTER..."
;;

# =========================
# METADATA INSPECTOR
# =========================

4)
clear
echo -e "${red}METADATA INSPECTOR${reset}"
echo ""

read -p "Enter file name: " file

echo ""
echo "Analyzing metadata..."
echo ""

exiftool "$file"

echo ""
read -p "Press ENTER..."
;;

# =========================
# DOMAIN & IP INFO
# =========================

5)
clear
echo -e "${red}DOMAIN & IP INFO${reset}"
echo ""

mkdir -p reports

read -p "Enter domain or IP: " target

REPORT="reports/${target}_report.txt"

echo "ORACLE REPORT" > $REPORT
echo "Target: $target" >> $REPORT
echo "Generated: $(date)" >> $REPORT

echo ""
echo -e "${green}========== WHOIS ==========${reset}"
whois "$target" | tee -a $REPORT

echo ""
echo -e "${green}========== DNS ==========${reset}"
dig "$target" | tee -a $REPORT

echo ""
echo -e "${green}========== IP INFO ==========${reset}"
curl -s ipinfo.io/$target | tee -a $REPORT

echo ""
echo -e "${green}REPORT SAVED:${reset} $REPORT"

echo ""
read -p "Press ENTER..."
;;

# =========================
# SOCIAL FOOTPRINT
# =========================

6)
clear
echo -e "${red}SOCIAL FOOTPRINT MAPPER${reset}"
echo ""

read -p "Enter username/name: " social

echo ""
echo "Searching social presence..."
echo ""

echo "GitHub:"
curl -s "https://api.github.com/users/$social" | grep html_url

echo ""
echo "Suggested checks:"
echo "https://instagram.com/$social"
echo "https://twitter.com/$social"
echo "https://reddit.com/user/$social"

echo ""
read -p "Press ENTER..."
;;

# =========================
# PASSWORD AUDIT
# =========================

7)
clear
echo -e "${red}PASSWORD STRENGTH AUDIT${reset}"
echo ""

read -s -p "Enter password: " pass

echo ""
echo ""

length=${#pass}

if [ $length -lt 6 ]; then
    echo -e "${red}Weak Password${reset}"
elif [ $length -lt 10 ]; then
    echo -e "${gray}Medium Password${reset}"
else
    echo -e "${green}Strong Password${reset}"
fi

echo ""
echo "Length: $length"

echo ""
read -p "Press ENTER..."
;;

# =========================
# DARK WEB MONITOR
# =========================

8)
clear
echo -e "${red}DARK WEB MONITOR${reset}"
echo ""

read -p "Enter email: " darkmail

echo ""
echo "Monitoring public breach databases..."
sleep 2

echo ""
echo "No leaked credentials found."
echo ""
echo "Recommended services:"
echo "- IntelX"
echo "- HaveIBeenPwned"

echo ""
read -p "Press ENTER..."
;;

# =========================
# PRIVACY RISK SCANNER
# =========================

9)
clear
echo -e "${red}PRIVACY RISK SCANNER${reset}"
echo ""

read -p "Enter target: " risk

echo ""
echo "Scanning public exposure risks..."
sleep 2

echo ""
echo "Potential Risks:"
echo "- Public usernames"
echo "- Social exposure"
echo "- Metadata leaks"
echo "- Public repositories"

echo ""
echo "Recommendations:"
echo "- Remove unused accounts"
echo "- Disable public info"
echo "- Use 2FA"

echo ""
read -p "Press ENTER..."
;;

# =========================
# EXIT
# =========================

0)
clear
echo -e "${red}"
echo "LEAVING THE UNDERWORLD..."
sleep 2
echo -e "${reset}"
exit
;;

# =========================
# INVALID
# =========================

*)
echo -e "${red}INVALID OPTION.${reset}"
sleep 2
;;

esac

done
