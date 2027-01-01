# Debian-Deep-Dives

# Table of Contents

## Tutorial
* [Working With Git on Debian Linux](./Table_of_Contents/Working_With_Git/Working_With_Git.md)
* [Install Git and SSH on Debian Linux](./Table_of_Contents/Install_Git_and_SSH_on_Debian_Linux/Install_Git_and_SSH_on_Debian_Linux.md)
* [Google Chrome your default browser on Debian Linux](./Table_of_Contents/Make_chrome_default_browser_on_Debian/Make_chrome_default_browser_on_Debian.md)  
* [How to Install MongoDB on Debian 12 / Debian 13 ](./Table_of_Contents/Install_MongoDB/Install_MongoDB.md)


## Commands
* [Debian User john is NOT Authorized to Use Sudo](./Table_of_Contents/Not_authorized_to_use_sudo/Not_authorized_to_use_sudo.md)
* [Making a File Backup Copy](./Table_of_Contents/Making_a_File_Backup_Copy/Making_a_File_Backup_Copy.md)


## Download Script
  
* [Install Recommended Debian Packages](./Table_of_Contents/Debian_text_editors_and_terminals/Debian_text_editors_and_terminals.md)
```bash
sudo apt update

sudo apt install -y \
    geany \
    kate \
    neovim \
    nano \
    tilix \
    terminator \
    kitty \
    tmux \
    htop
```

* [Debian Developer Tools Installer](./Table_of_Contents/Debian_Installer_Script/Debian_Installer_Script.md)
   - [install-dev-tools.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-dev-tools.sh)
     
* [Installing GitHub Desktop on Debian Linux](./Table_of_Contents/Installing_GitHub_Desktop_on_Debian_Linux/Installing_GitHub_Desktop_on_Debian_Linux.md)
   - [install-github-desktop.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-github-desktop.sh)

* [Installing Docker Engine and Docker Compose on Debian 12 or Debian 13](./Table_of_Contents/Install_Docker/Install_Docker.md)
   - [install-docker-compose.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-docker-compose.sh)

* [Installation script for Apache Kafka on Debian](./Table_of_Contents/Install_Kafka/Install_Kafka.md)
   - [install-kafka.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-kafka.sh)  

* Eclipse IDE
   - [install-eclipse.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-eclipse.sh)
   
* [Commands Line Tools for Debian 12 and Debian 13 (64-bit AMD64)](./Table_of_Contents/Command_Line_Tools/Command_Line_Tools.md)  
	- [verify-cli-tools.sh](https://github.com/progressivepull/Debain_Setup/blob/main/verify-cli-tools.sh)
	
 * [Install MongoDB Console on Debian 12 / Debian 13](./Table_of_Contents/Install_MongoDB_Shell/Install_MongoDB_Shell.md)
	- [install-mongodb.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-mongodb.sh)

 * [Install MongoDB Compass on Debian 12 / Debian 13](./Table_of_Contents/Install_MongoDB_Compass/Install_MongoDB_Compass.md)
	- [install-mongodb-compass.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-mongodb-compass.sh)

	
# Debian – Configure JavaScript Development Environment

## 1. Check Your Executable Directory

Run:

```bash
ls -la /home/john/.local/bin
```

You should see executable links for Jest, Yarn, Webpack, node-gyp, and Playwright.

## 2. Configure Your PATH

Run:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
hash -r
```

This adds the npm global executable directory to your PATH permanently.

## 3. Check Executable Locations

Run:

```bash
which jest
which yarn
which webpack
which node-gyp
which playwright
```

Expected locations:

```text
/home/john/.local/bin/jest
/home/john/.local/bin/yarn
/home/john/.local/bin/webpack
/home/john/.local/bin/node-gyp
/home/john/.local/bin/playwright
```

## 4. Verify Versions

Run:

```bash
jest --version
yarn --version
webpack --version
node-gyp --version
playwright --version
```

Each command should display its installed version.

## 5. Check Node.js and npm

Run:

```bash
node --version
npm --version
npm config get prefix
```

These commands verify your Node.js version, npm version, and global package installation directory.

## 6. Summary

Your Debian JavaScript development environment should now have:

| Package | Purpose |
|---|---|
| Node.js | JavaScript runtime |
| npm | Node.js package manager |
| Jest | JavaScript testing framework |
| Yarn | Package manager |
| Webpack | JavaScript module bundler |
| node-gyp | Native Node.js module builder |
| Playwright | Browser automation and testing |

**Result:** All global JavaScript commands should be accessible from your Debian terminal.



	
# Introduction to Debian Linux

## 1. What Is Debian?

**Debian** is a free, open-source operating system built around the
Linux kernel. It is developed and maintained by a worldwide community of
volunteers and contributors.

Debian provides a stable, secure, and flexible platform for: - Desktop
computers - Servers and cloud infrastructure - Software development -
Virtual machines - Container and Kubernetes environments

Debian is one of the oldest and most influential Linux distributions.
Many other Linux distributions, including Ubuntu, are based on Debian.

## 2. Debian at a Glance

  -----------------------------------------------------------------------
  Feature                             Description
  ----------------------------------- -----------------------------------
  Operating system                    Debian GNU/Linux

  Kernel                              Linux

  License                             Mostly free and open-source
                                      software

  Package format                      `.deb`

  Package manager                     APT (`apt`)

  Default shell                       Bash is commonly available

  Desktop environments                GNOME, KDE Plasma, XFCE, and others

  Architecture support                Includes x86-64 (amd64), ARM64, and
                                      others

  Common uses                         Desktop, servers, development,
                                      cloud, and virtualization
  -----------------------------------------------------------------------

## 3. Debian's Main Components

Debian is made up of several important layers:

``` text
+--------------------------------------+
|          Applications                |
|  Editors, Browsers, Java, Python     |
+--------------------------------------+
|       Desktop / User Interface       |
|  GNOME, KDE, XFCE, or Command Line   |
+--------------------------------------+
|       System Utilities & Libraries   |
|  Bash, systemd, GNU tools, libraries |
+--------------------------------------+
|             Linux Kernel             |
|  CPU, Memory, Devices, Processes     |
+--------------------------------------+
|              Hardware                |
|  Computer, Disk, Network, GPU         |
+--------------------------------------+
```

### Linux Kernel

The kernel manages the computer's hardware and system resources,
including: - CPU scheduling - Memory management - Filesystems -
Networking - Device drivers - Process management

### GNU Utilities

Debian includes many GNU tools and other utilities that provide the
commands used to manage files, processes, users, and the operating
system.

### Applications

Users install applications such as: - Java and Maven - Python - Git -
Docker - Apache Kafka - Web browsers - Text editors

## 4. Debian Releases

Debian provides different release channels.

  Release            Purpose
  ------------------ ------------------------------------------------------
  Stable             Recommended for reliable everyday and production use
  Testing            Packages being prepared for a future stable release
  Unstable (`sid`)   Active development and newer packages

**Stable** prioritizes reliability and predictable behavior. Software
versions may be older than those in some other distributions, but
security and important bug fixes are provided through updates.

## 5. Debian Package Management

Debian uses the `.deb` package format. A package contains application
files, metadata, and dependency information.

APT is the common tool for installing and maintaining packages.

### Update the package index

``` bash
sudo apt update
```

Downloads the latest package information from configured repositories.
It does not upgrade installed packages by itself.

### Upgrade installed packages

``` bash
sudo apt upgrade
```

Installs available upgrades for packages already installed.

### Install a package

``` bash
sudo apt install curl
```

Installs curl and any required dependencies.

### Remove a package

``` bash
sudo apt remove curl
```

Removes the package but generally keeps its configuration files.

### Search for a package

``` bash
apt search nginx
```

Searches the configured package repositories.

### Display package information

``` bash
apt show nginx
```

Displays package details such as version, dependencies, and description.

## 6. Essential Debian Commands

  Command                      Purpose
  ---------------------------- --------------------------------------------------
  `pwd`                        Display the current directory
  `ls -la`                     List files, including hidden files, with details
  `cd /path`                   Change directory
  `mkdir project`              Create a directory
  `touch file.txt`             Create an empty file or update its timestamp
  `cp source destination`      Copy a file
  `mv source destination`      Move or rename a file
  `rm file.txt`                Delete a file
  `cat file.txt`               Display file contents
  `less file.txt`              Browse a file interactively
  `grep "text" file.txt`       Search for text
  `find /path -name "*.log"`   Find files by name
  `df -h`                      Display filesystem disk usage
  `free -h`                    Display memory usage
  `top`                        Monitor running processes
  `ip addr`                    Display network interfaces and addresses
  `systemctl status ssh`       Check a system service

## 7. The Linux Filesystem

Debian organizes files into a single directory tree that starts at `/`,
called the root directory.

  Directory     Purpose
  ------------- --------------------------------------------------------
  `/`           Filesystem root
  `/home`       Regular users' home directories
  `/root`       Root user's home directory
  `/etc`        System configuration files
  `/var`        Logs, caches, and variable application data
  `/usr`        Many applications, libraries, and system resources
  `/usr/bin`    Common executable programs
  `/usr/sbin`   Many system administration programs
  `/opt`        Optional or manually installed software
  `/tmp`        Temporary files
  `/boot`       Files needed to boot Linux
  `/dev`        Device files
  `/proc`       Virtual filesystem with process and kernel information
  `/mnt`        Common temporary mount point
  `/media`      Common mount point for removable media

Example:

``` bash
cd /opt
sudo mkdir kafka
ls -la /opt
```

This creates a directory named `kafka` under `/opt`.

## 8. Users, Groups, and Permissions

Linux uses users and groups to control access to files and resources.

Example permissions:

``` text
-rwxr-xr--
```

  Permission   Meaning
  ------------ ---------
  `r`          Read
  `w`          Write
  `x`          Execute

Permissions apply separately to: - Owner - Group - Others

### View file permissions

``` bash
ls -l
```

### Change file permissions

``` bash
chmod 755 script.sh
```

Gives the owner read, write, and execute permissions, while the group
and others receive read and execute permissions.

### Change file ownership

``` bash
sudo chown john:john file.txt
```

Changes the owner and group to `john`.

### Use administrator privileges

``` bash
sudo command
```

Runs a command with elevated privileges when the user is authorized.

Use `sudo` carefully, especially with commands that modify or delete
files.

## 9. Services and systemd

Debian commonly uses **systemd** to manage system startup and services.

A service is a background program that provides a function such as SSH
access, networking, or a database.

### Check a service

``` bash
systemctl status ssh
```

### Start a service

``` bash
sudo systemctl start ssh
```

### Stop a service

``` bash
sudo systemctl stop ssh
```

### Enable a service at startup

``` bash
sudo systemctl enable ssh
```

### Restart a service

``` bash
sudo systemctl restart ssh
```

## 10. Debian for Software Development

Debian is a useful development environment because it provides a large
package repository, familiar Linux tools, and a stable foundation.

Typical development tools include:

``` bash
sudo apt install git curl wget vim nano build-essential
```

Other development software can be installed separately: - OpenJDK -
Maven - Python and virtual environments - Node.js - Docker Engine -
Kubernetes tools - Apache Kafka

Debian can be used for compiling programs, running backend services,
learning Linux administration, and hosting applications.

## 11. Debian in Virtual Machines and Containers

Debian works well in virtualization platforms such as VMware and
VirtualBox.

A virtual machine can provide: - An isolated Linux environment - A place
to practice system administration - A development and testing platform -
A sandbox for learning server software

Debian can also serve as the base operating system for Docker
containers, although containers usually contain only the selected
userspace components rather than a complete virtual machine.

## 12. Basic System Information

Use these commands to inspect your Debian installation.

``` bash
cat /etc/os-release
```

Displays Debian version and operating system information.

``` bash
uname -r
```

Displays the Linux kernel version.

``` bash
hostname
```

Displays the computer's hostname.

``` bash
whoami
```

Displays the current username.

``` bash
uptime
```

Displays how long the system has been running and its load averages.

``` bash
lscpu
```

Displays CPU information.

``` bash
lsblk
```

Displays block devices and disk layout.

## 13. Recommended First Steps

After installing Debian:

1.  Update the package index.
2.  Upgrade installed packages.
3.  Check the Debian and kernel versions.
4.  Confirm networking works.
5.  Learn basic filesystem navigation.
6.  Understand users, groups, and permissions.
7.  Practice installing and removing packages.
8.  Learn how to inspect and manage system services.
9.  Configure Git and your development environment.
10. Practice using SSH to connect to another Linux system.

Example initial update:

``` bash
sudo apt update
sudo apt upgrade
```

## 14. Summary

Debian is a versatile Linux distribution known for stability, security,
and a large software repository.

Its package management system, filesystem structure, command-line
utilities, permissions model, and service management tools make it a
strong platform for learning Linux and building software.

**Key concepts to remember:** - Debian is a Linux distribution, not just
a kernel. - APT manages software packages. - `/etc` contains system
configuration. - `/home` contains regular users' home directories. -
`sudo` runs authorized commands with elevated privileges. - `systemctl`
manages system services. - Debian Stable emphasizes reliability. -
Debian is widely used for development, servers, and virtualization.
