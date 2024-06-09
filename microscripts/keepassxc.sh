#!/bin/bash

## Importing Variables

ENV_PATH="./../.env"

if [ -f "${ENV_PATH}" ]; then
	while IFS= read -r line || [[ -n "${line}" ]]; do
		if [[ ! $line =~ ^\ *# && $line =~ .*= ]]; then
			# Split the value into the two pairs, delimited by the equals sign (=).
			key=$(echo "${line}" | cut -d= -f1)
			value=$(echo "${line}" | cut -d= -f2-)
			# Trim leading/trailing whitespace and quotations from the value
			value=$(echo "${value}" | sed -e 's/^[[:space:]"]*//' -e 's/[[:space:]"]*$//')
			export "${key}=${value}";
		fi
	done < "${ENV_PATH}"
else
	echo 'INSTALLATION CANCELLED.';
	echo 'No .env file found. Get the example from: https://github.com/jadinheaston/Linux-Configuration/blob/main/.env.example';
	exit;
fi

## Installation

sudo add-apt-repository -y ppa:phoerious/keepassxc;
sudo apt update;
sudo apt install -y keepassxc

## Enabling auto-type

### Enabling WebDav support

sudo apt install -y davfs2
#sudo dpkg-reconfigure davfs2
sudo mkdir -p "$KEEPASS_WEBDAV_MOUNT_PATH"
sudo mkdir ~/.davfs2
sudo touch ~/.davfs2/secrets
sudo chown $USER:$USER -R ~/.davfs2
echo "$KEEPASS_WEBDAV_URL	$KEEPASS_WEBDAV_USERNAME	$KEEPASS_WEBDAV_PASSWORD" >> ~/.davfs2/secrets #Tab delimited (# act as comments, escape them)
sudo chmod 600 ~/.davfs2/secrets
sudo su -c "echo \"$KEEPASS_WEBDAV_URL \"$KEEPASS_WEBDAV_MOUNT_PATH\" davfs user,_netdev,auto,file_mode=600,dir_mode=700 0 1\" >> /etc/fstab"
sudo usermod -a -G davfs2 $USER
sudo systemctl enable NetworkManager-wait-online.service #Disable for a potential boot improvement.
touch ~/.bash_profile
echo "mount \"$KEEPASS_WEBDAV_MOUNT_PATH\"" > ~/.bash_profile #Running on login.
mount "$KEEPASS_WEBDAV_MOUNT_PATH"