#!/bin/bash

public_key=~/.ssh/id_rsa.pub

if [ ! -e "$public_key" ]; then
    ssh-keygen -b 2048 -t rsa -f ~/.ssh/id_rsa -q -N ""
fi

echo "⭐ Here is your SSH key! ⭐"
echo ""
cat ${public_key}
cat ${public_key} | pbcopy

echo ""
echo "It has been copied to your clipboard."
echo "Go paste it into GitHub and you'll be ready to clone the project. 🚀"
