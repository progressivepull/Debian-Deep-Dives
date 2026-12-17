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

# [README](./../../README.md)