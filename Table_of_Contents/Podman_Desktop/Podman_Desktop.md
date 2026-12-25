# Install Podman Desktop on Debian Linux

I'll provide a complete Bash installation script and step-by-step instructions for your Debian 13 system.

The installation will include:
- Podman container engine
- Podman Desktop graphical interface
- Required Linux dependencies
- Podman machine / container environment verification
- Desktop application launcher

**Important:** On native Linux, Podman runs containers directly through the Linux environment. You generally don't need a Podman virtual machine as you would on Windows or macOS.

## 1. Create the installation script
This script installs Podman, Flatpak, and the official Podman Desktop application using the recommended Flathub method. 


Create the script:
```bash
nano install-podman-desktop.sh
```

Paste the complete script below.

```bash
#!/bin/bash

# ============================================
# Install Podman Desktop on Debian Linux
# Author: John Smith
# ============================================

set -e

echo "=========================================="
echo " Installing Podman Desktop on Debian"
echo "=========================================="

# Check Debian
if ! grep -qi debian /etc/os-release; then
    echo "ERROR: This script is intended for Debian."
    exit 1
fi

# Check sudo
if ! sudo -v; then
    echo "ERROR: Sudo access is required."
    exit 1
fi

echo ""
echo "Step 1: Update Debian packages"

sudo apt update
sudo apt upgrade -y

echo ""
echo "Step 2: Install Podman and dependencies"

sudo apt install -y \
    podman \
    uidmap \
    slirp4netns \
    fuse-overlayfs \
    passt \
    flatpak \
    dbus-user-session \
    curl \
    ca-certificates

echo ""
echo "Step 3: Configure Flathub"

flatpak remote-add \
    --user \
    --if-not-exists \
    flathub \
    https://flathub.org/repo/flathub.flatpakrepo

echo ""
echo "Step 4: Install Podman Desktop"

flatpak install \
    --user \
    --noninteractive \
    -y \
    flathub \
    io.podman_desktop.PodmanDesktop

echo ""
echo "Step 5: Verify Podman"

podman --version

echo ""
echo "Step 6: Test Podman"

podman run --rm docker.io/library/hello-world

echo ""
echo "=========================================="
echo " Installation completed successfully!"
echo "=========================================="

echo ""
echo "Launch Podman Desktop with:"
echo "flatpak run io.podman_desktop.PodmanDesktop"

echo ""
echo "Or find Podman Desktop in your applications menu."
```


## 2. Save and run the script
Save in Nano:
- Press **Ctrl + O**
- Press **Enter**
- Press **Ctrl + X**
Make it executable:
```bash
chmod +x install-podman-desktop.sh
```

Run:
```bash
./install-podman-desktop.sh
```

Enter your Debian password when prompted by sudo.

## 3. Start Podman Desktop
From the terminal:
```bash
flatpak run io.podman_desktop.PodmanDesktop
```

Or open your Debian application menu and search for Podman Desktop.

Official instructions: Podman Desktop Linux installation.

## 4. Verify Podman is working
Run these commands:

```bash
podman --version
```

```bash
podman info
```

Test a container:
```bash
podman run --rm docker.io/library/hello-world
```

List running containers:
```bash
podman ps
```

List all containers:
```bash
podman ps -a
```

## 5. Basic Podman commands
| Docker	            | Podman                               |
|-----------------------|--------------------------------------| 
| docker ps	            | podman ps                            | 
| docker images	        | podman images                        | 
| docker pull nginx	    | podman pull docker.io/library/nginx  | 
| docker run nginx	    | podman run nginx                     | 
| docker stop container	| podman stop container                | 
| docker rm container	| podman rm container                  | 
| docker build -t app .	| podman build -t app .                | 


**Note:** Debian needs your user to have appropriate sudo access for the installation. If you still get the john is not in the sudoers file error from your previous Debian setup, the script will stop until that is fixed.

# Download
[install-podman-desktop.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-podman-desktop.sh)


# [README](./../../README.md)