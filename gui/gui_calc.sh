#!/usr/bin/env bash

num1=$(zenity --entry --title="Linux Calculator" --text="Enter first number:") || exit 0
op=$(zenity --list --title="Operator" --text="Choose an operator:" --column="Op" "+" "-" "*" "/") || exit 0
num2=$(zenity --entry --title="Linux Calculator" --text="Enter second number:") || exit 0

if [ "$op" = "/" ] && [ "$num2" = "0" ]; then
  zenity --error --text="Division by zero is not allowed."
  exit 1
fi

result=$(awk "BEGIN { print $num1 $op $num2 }")
zenity --info --title="Result" --text="$num1 $op $num2 = $result"
