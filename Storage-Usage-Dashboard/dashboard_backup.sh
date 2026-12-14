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

df -h

;;



2)

echo "DISK PARTITIONS"

lsblk

;;



3)

echo "FOLDER STORAGE ANALYSIS"

du -sh "$HOME"/* 2>/dev/null

;;



4)

echo "STORAGE ALERT"

df -h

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
