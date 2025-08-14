#!/bin/bash

# exit on error
set -e
exec > >(tee /var/log/jenkins-install.log) 2>&1
# Constants
JENKINS_KEY_URL="https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key"
JENKINS_KEY_PATH="/usr/share/keyrings/jenkins-keyring.asc"
JENKINS_REPO_LIST="/etc/apt/sources.list.d/jenkins.list"
JAVA_VERSION="openjdk-17-jre"

# Update the package list
sudo apt update

# Install Java 
sudo apt-get install  -y fontconfig "$JAVA_VERSION"


# Verify Java installation
if ! java -version; then
    echo "ERROR: Java installation failed." 
    exit 1
fi

# Install Long Term Support for Jenkins
wget -q -O "$JENKINS_KEY_PATH" "$JENKINS_KEY_URL"
echo "deb [signed-by=$JENKINS_KEY_PATH] https://pkg.jenkins.io/debian-stable binary/" | tee "$JENKINS_REPO_LIST" > /dev/null


# Update the package list again after adding Jenkins repo
sudo apt-get update

# Install Jenkins
sudo apt-get install -y jenkins

# Enable the Jenkins service to start at boot
sudo systemctl enable jenkins

# Start the Jenkins service
sudo systemctl start jenkins
