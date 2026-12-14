#!/bin/bash

echo "===== MENU ====="
echo "1. Display current date"
echo "2. Display current directory"
echo "3. List files"
echo "4. Add two numbers"
echo "5. Exit"

read -p "Enter your choice: " choice

case $choice in
    1)
        date
        ;;
    2)
        pwd
        ;;
    3)
        ls
        ;;
    4)
        read -p "Enter first number: " a
        read -p "Enter second number: " b
        sum=$((a + b))
        echo "Sum = $sum"
        ;;
    5)
        echo "Exiting program..."
        ;;
    *)
        echo "Invalid choice!"
        ;;
esac
