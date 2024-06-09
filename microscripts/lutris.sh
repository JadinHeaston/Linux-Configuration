#!/bin/bash

sh ./microscripts/lutris.sh
sudo add-apt-repository -y ppa:lutris-team/lutris;
sudo apt update
sudo apt install -y lutris