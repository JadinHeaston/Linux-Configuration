#!/bin/bash

# sudo apt install gdebi-core
wget -O ~/discord.deb "https://discordapp.com/api/download?platform=linux&format=deb"
sudo apt install -y ~/discord.deb
sudo rm -rf ~/discord.deb