#!/bin/bash

clear

# Open Facebook and Telegram
xdg-open https://www.facebook.com/AnonymousBDpage1 > /dev/null 2>&1
xdg-open https://t.me/anonymousBdX > /dev/null 2>&1

# Banner
echo -e "\e[1;96m==============================\e[0m"
echo -e "\e[1;93m     IP Tracker by ANYMS BD\e[0m"
echo -e "\e[1;96m==============================\e[0m"

echo -e "\e[1;32m"
echo "██╗     ██╗██╗   ██╗███████╗"
echo "██║     ██║██║   ██║██╔════╝"
echo "██║     ██║██║   ██║█████╗  "
echo "██║     ██║╚██╗ ██╔╝██╔══╝  "
echo "███████╗██║ ╚████╔╝ ███████╗"
echo "╚══════╝╚═╝  ╚═══╝  ╚══════╝ v1.5"
echo -e "\e[0m"

echo -e "\e[1;31m░█▀▀█ ▒█▄░▒█ ▒█░░▒█ ▒█▀▄▀█ ▒█▀▀▀█"
echo -e "\e[1;32m▒█▄▄█ ▒█▒█▒█ ▒█▄▄▄█ ▒█▒█▒█ ░▀▀▀▄▄"
echo -e "\e[1;33m▒█░▒█ ▒█░░▀█ ░░▒█░░ ▒█░░▒█ ▒█▄▄▄█\e[0m"

echo -e "\n\e[1;96m=============================================="
echo -e "[+] DEVELOP  : ANONYMOUS BD"
echo -e "[+] TELEGRAM : https://t.me/anonymousBdX"
echo -e "==============================================\e[0m"

# User input
read -p $'\e[1;92mEnter IP address or domain: \e[0m' ip

# Check for required packages
if ! command -v curl &> /dev/null; then
    echo -e "\e[1;91mcurl not found! Installing...\e[0m"
    pkg install curl -y
fi

if ! command -v jq &> /dev/null; then
    echo -e "\e[1;91mjq not found! Installing...\e[0m"
    pkg install jq -y
fi

# Get IP info
info=$(curl -s https://ipinfo.io/$ip/json)

ip_addr=$(echo "$info" | jq -r '.ip')
city=$(echo "$info" | jq -r '.city')
region=$(echo "$info" | jq -r '.region')
country=$(echo "$info" | jq -r '.country')
loc=$(echo "$info" | jq -r '.loc')
org=$(echo "$info" | jq -r '.org')
timezone=$(echo "$info" | jq -r '.timezone')

# Display info
echo -e "\n\e[1;94mTracking Result for: $ip_addr\e[0m"
echo -e "\e[1;96m--------------------------------\e[0m"
echo -e "\e[1;92mLocation : $city, $region, $country"
echo -e "Org      : $org"
echo -e "Timezone : $timezone"
echo -e "Lat,Long : $loc\e[0m"

# Generate Google Maps Link
maps_link="https://www.google.com/maps/search/?api=1&query=$loc"
echo -e "\n\e[1;93mGoogle Maps: \e[1;94m$maps_link\e[0m"
echo -e "\e[1;96m--------------------------------\e[0m"
echo -e "\e[1;92m        Tracking Done ✅\e[0m""
