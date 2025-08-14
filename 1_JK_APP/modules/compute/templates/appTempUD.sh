#!/bin/bash
# update and install required packages
export DEBIAN_FRONTEND=noninteractive # to ensure non-interactive execution of script

sudo apt update
sudo apt-get install -y apache2 # -y to answer with yes for non stopping installation
sudo apt install -y git-all # -y to answer with yes for non stopping installation
sudo systemctl enable apache2


# Clear the web directory and set up your application
if [ -d "/var/www/html" ]; then
    rm -rf /var/www/html/*
else
    echo "/var/www/html does not exist" >> /var/log/script.log
fi

mkdir /var/app
cd /var/app

# Clone your GitHub repository
git clone https://github.com/BaraaMohamed2311/Tasketos.git
cd Tasketos

# Copy the cloned contents to the HTML directory
cp -r . /var/www/html/

# Restart Apache server
sudo systemctl restart apache2
