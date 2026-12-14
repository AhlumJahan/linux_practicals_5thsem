#!/bin/bash
x="ahlum"
y=1
echo "hello $x"
echo "enter your department:"
read dept
echo "ok,you are from the department of $dept"
read -p "enter your city:" z
echo "so,you are from: $z"
echo "your shell script name is $0"
echo "you have also entered command line arguments"
echo "first argument: $1"
echo "second argument: $2"
echo "number of arguments: $#"
echo "all arguments: $@"
echo
echo "your biodata summarised:"
echo "your name: $x"
echo "your roll number: $y"
echo "your department: $dept"
echo "your city: $z"
echo "your entered arguments: $@"
