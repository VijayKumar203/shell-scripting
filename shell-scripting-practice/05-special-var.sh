#!/bin/bash

echo "All arguments separately: "$@""
echo "All arguments as a single word (when unquoted): "$*""
echo "Total number of arguments: $#"
echo "Script name: $0"
echo "Who is running this currently logged-in user: $USER"
echo "Current directory: $PWD"
echo "Home directory of user: $HOME"
echo "PID of this script: $$"
sleep 50 &
echo "PID of the last command in background: $!"
echo "To Check Exit Status: $?"

# How to run this file for a two word name mention in the double quotes
# sh 05-special-var.sh "any name" "devops"