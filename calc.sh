#!/usr/bin/env bash
echo "=== Simple Linux Calculator ==="
read -r -p "Enter first number: " num1
read -r -p "Enter operator (+, -, *, /): " op
read -r -p "Enter second number: " num2
case "$op" in
  +) awk "BEGIN { print $num1 + $num2 }" ;;
  -) awk "BEGIN { print $num1 - $num2 }" ;;
  \*) awk "BEGIN { print $num1 * $num2 }" ;;
  /) if [ "$num2" = "0" ]; then echo "Cannot divide by zero"; exit 1; fi; awk "BEGIN { print $num1 / $num2 }" ;;
  *) echo "Invalid operator"; exit 1 ;;
esac
