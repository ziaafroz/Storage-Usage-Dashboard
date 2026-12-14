#!/bin/bash



while true

do

clear



echo "================================"

echo "     STORAGE USAGE DASHBOARD"

echo "================================"



echo "1. Disk Storage Overview"

echo "2. Disk Partitions"

echo "3. Folder Storage Analysis"

echo "4. Storage Alert"

echo "5. Exit"



echo "================================"



read -p "Enter your choice: " choice



case $choice in



1)

echo "DISK STORAGE OVERVIEW"



df -hP | awk 'NR>1 && $6=="/" {

total=$2

used=$3

free=$4

percent=$5

gsub("%","",percent)



echo "Total Storage: " total

echo "Used Storage: " used

echo "Free Storage: " free

echo ""

echo "STORAGE GRAPH"

printf "Used: ["



for(i=0;i<percent/5;i++)

printf "#"



for(i=percent/5;i<20;i++)

printf "."



printf "] %s%%\n",percent

}'

;;



2)

clear

echo "DISK PARTITIONS"

lsblk



echo ""

echo "PARTITION STORAGE GRAPH"



df -hP | awk 'NR>1 {

used=$5

gsub("%","",used)



printf "%-15s [", $6



for(i=0;i<used/5;i++)

printf "#"



for(i=used/5;i<20;i++)

printf "."



printf "] %s%%\n",used

}'

;;



3)

echo "FOLDER STORAGE ANALYSIS"

du -sh "$HOME"/* 2>/dev/null

;;



4)

echo "STORAGE ALERT"



df -hP | awk 'NR>1 {

usage=$5

gsub("%","",usage)



if (usage >= 80)

print "WARNING: " $6 " is almost full (" $5 ")"

else

print $6 " - Storage is healthy (" $5 ")"

}'

;;



5)

echo "Thank You!"

exit

;;



*)

echo "Invalid Choice!"

;;



esac



read -p "Press Enter to continue..."

done
