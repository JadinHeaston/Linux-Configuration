#!/bin/bash

sudo apt install -y git

##### Git Configuration

git config --global user.name "$GIT_USER_NAME"
git config --global user.email "$GIT_USER_EMAIL"

###### GPG Key