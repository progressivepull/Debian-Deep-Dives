# Installing GitHub Desktop on Debian Linux
GitHub Desktop does not have an official Linux release. However, you can install a community-maintained Linux version using the Shiftkey GitHub Desktop fork.

This version provides a graphical interface for Git and GitHub, including:
- Cloning GitHub repositories
- Creating and switching branches
- Committing and pushing code
- Pulling changes from remote repositories
- Managing pull requests
- Viewing file changes and commit history
Step 1: Update Debian
Open a terminal and run:
```bash
sudo apt update
sudo apt upgrade -y
```

Step 2: Install required packages
```bash
sudo apt install -y \
  curl \
  wget \
  git \
  gpg \
  ca-certificates
```

Step 3: Install GitHub Desktop
The recommended approach is to use the community project's Debian package repository, provided it is still maintained and compatible with your Debian release.
3.1 Check your system architecture
```bash
dpkg --print-architecture
```

The following APT installation requires amd64.
3.2 Add the repository signing key
```bash
sudo mkdir -p /etc/apt/keyrings

wget -qO - https://mirror.mwt.me/shiftkey-desktop/gpgkey \
  | gpg --dearmor \
  | sudo tee /etc/apt/keyrings/mwt-desktop.gpg > /dev/null
```

This adds a signing key from a third-party package mirror. Verify that you trust the repository before installing software from it.
3.3 Add the GitHub Desktop repository
```bash
echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/mwt-desktop.gpg] https://mirror.mwt.me/shiftkey-desktop/deb/ any main" \
  | sudo tee /etc/apt/sources.list.d/mwt-desktop.list
```

3.4 Install the application
```bash
sudo apt update
apt-cache policy github-desktop
sudo apt install -y github-desktop
```

The apt-cache policy command should show an available candidate version before installation. 
LinuxCapable+1

Step 4: Launch GitHub Desktop
Run:
```bash
github-desktop
```

Or open the Debian application menu and search for GitHub Desktop.
Step 5: Configure Git
Set your Git identity:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Verify the configuration:
```bash
git config --global --list
```

Sign in to GitHub Desktop using your GitHub account, then choose File → Clone repository to download a repository.
Alternative: Install using a .deb file
If the APT repository is unavailable, download the Debian installer from:
GitHub Desktop for Linux — ReleasesDownload the .deb file matching your architecture, then install it:
```bash
cd ~/Downloads
sudo apt install ./GitHubDesktop*.deb
```

This method requires manual updates. 
LinuxCapable+1

Verify installation
```bash
dpkg -l github-desktop
```

You can also check your Debian version:
```bash
cat /etc/os-release
```

Note: The community Linux fork may lag behind official GitHub Desktop releases, including security updates.

# Bash installation script for GitHub Desktop
Here is the complete Bash installation script for GitHub Desktop on Debian 13, with your Git identity already configured:
- Name: john smith
- Email: progressivepull@gmail.com
- Architecture: amd64
- Installation: Shiftkey community-maintained GitHub Desktop fork

# Download Script
[install-github-desktop.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-github-desktop.sh)

# Run Script Instructions

Install and run

## 1. Create the script
```bash
nano install-github-desktop.sh
```

Paste the entire script and save with Ctrl+O, Enter, then Ctrl+X.

## 2. Make it executable
```bash
chmod +x install-github-desktop.sh
```


## 3. Run it
```bash
./install-github-desktop.sh
```


## 4. Launch GitHub Desktop
```bash
github-desktop
```

# Script
```bash

#!/bin/bash

# Install GitHub Desktop on Debian
# Community version maintained by Shiftkey
# Git user: john smith
# Git email: progressivepull@gmail.com

set -euo pipefail

echo "======================================"
echo " GitHub Desktop Installation for Debian"
echo "======================================"

# Step 1: Check system architecture
echo
echo "Step 1: Checking system architecture..."

ARCH=$(dpkg --print-architecture)

echo "System architecture: $ARCH"

if [[ "$ARCH" != "amd64" ]]; then
    echo "ERROR: This installation requires amd64."
    exit 1
fi

# Step 2: Update Debian
echo
echo "Step 2: Updating Debian packages..."

sudo apt update
sudo apt upgrade -y

# Step 3: Install required packages
echo
echo "Step 3: Installing dependencies..."

sudo apt install -y \
    curl \
    wget \
    git \
    gpg \
    ca-certificates

# Step 4: Add repository signing key
echo
echo "Step 4: Adding Shiftkey signing key..."

sudo mkdir -p /etc/apt/keyrings

curl -fsSL \
    https://mirror.mwt.me/shiftkey-desktop/gpgkey \
    | gpg --dearmor \
    | sudo tee /etc/apt/keyrings/mwt-desktop.gpg \
    > /dev/null

sudo chmod 644 /etc/apt/keyrings/mwt-desktop.gpg

# Step 5: Add GitHub Desktop repository
echo
echo "Step 5: Adding GitHub Desktop repository..."

echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/mwt-desktop.gpg] https://mirror.mwt.me/shiftkey-desktop/deb/ any main" \
    | sudo tee /etc/apt/sources.list.d/mwt-desktop.list

# Step 6: Update APT repositories
echo
echo "Step 6: Updating APT repositories..."

sudo apt update

# Step 7: Check package availability
echo
echo "Step 7: Checking GitHub Desktop package..."

apt-cache policy github-desktop

CANDIDATE=$(apt-cache policy github-desktop \
    | awk '/Candidate:/ {print $2}')

if [[ -z "$CANDIDATE" || "$CANDIDATE" == "(none)" ]]; then
    echo "ERROR: No installable GitHub Desktop package found."
    echo "Check the Shiftkey repository."
    exit 1
fi

# Step 8: Install GitHub Desktop
echo
echo "Step 8: Installing GitHub Desktop..."

sudo apt install -y github-desktop

# Step 9: Configure Git identity
echo
echo "Step 9: Configuring Git identity..."

git config --global user.name "john smith"
git config --global user.email "progressivepull@gmail.com"

# Step 10: Verify installation
echo
echo "Step 10: Verifying installation..."

dpkg -l github-desktop

# Step 11: Verify Git configuration
echo
echo "Git configuration:"

git config --global --list

# Step 12: Show Debian version
echo
echo "Debian version:"

cat /etc/os-release

# Step 13: Finish
echo
echo "======================================"
echo " Installation completed successfully!"
echo "======================================"

echo
echo "GitHub Desktop can be launched using:"
echo
echo "    github-desktop"
echo
echo "Or open Debian Applications Menu"
echo "and search for GitHub Desktop."

```

# [README](./../../README.md)
