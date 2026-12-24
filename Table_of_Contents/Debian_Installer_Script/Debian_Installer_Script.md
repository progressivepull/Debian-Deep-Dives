# Debian Developer Tools Installer — Complete Script

[install-dev-tools.sh](./install-dev-tools.sh)

This updated Bash script installs all the previously requested software, plus Microsoft Visual Studio Code, Notepad++, and Atom Editor.

| Software	                    | Installation method                   | 
|-------------------------------|---------------------------------------| 
| Google Chrome	                | Official Google repository            | 
| Podman	                    | Debian APT                            | 
| Docker Engine	                | Official Docker repository            | 
| Docker Compose v2	            | Docker APT plugin                     | 
| Git	                        | Debian APT                            | 
| GitHub CLI	                | Official GitHub CLI repository        | 
| Microsoft Visual Studio Code	| Official Microsoft repository         | 
| Notepad++	                    | Wine (Windows application)            | 
| Atom Editor	                | Archived release, optional            | 

**Important:** Notepad++ is primarily a Windows application, so Debian requires Wine to run it. Atom was discontinued in 2022, so I recommend VS Code as your primary editor. The script will treat Atom as optional and won't silently install an outdated editor.
Download the complete script
Download install-dev-tools.sh




The script includes the visual progress indicators, colored status messages, error handling, official repositories, and installation verification.
Run on Debian
```bash
chmod +x install-dev-tools.sh
sudo ./install-dev-tools.sh
```

To also install the archived Atom editor:
```bash
sudo INSTALL_ATOM=1 ./install-dev-tools.sh
```

Notes: Atom is discontinued and may have compatibility or security issues. Notepad++ uses a community-maintained Snap package and may require a reboot for Snap services to initialize. The script attempts to install Notepad++, but reports a warning rather than stopping if that installation fails.

The script was checked for Bash syntax, but the actual package installations have not been tested on your Debian machine.

# [README](./../../README.md)