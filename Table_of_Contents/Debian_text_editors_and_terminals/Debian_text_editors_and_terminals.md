# Recommended Debian Text Editors and Terminals

For **Debian 12 (Bookworm)** and **Debian 13 (Trixie)**, a useful development setup combines a full-featured code editor, a lightweight text editor, and a terminal with split panes.

These recommendations are suitable for **Java, Kafka, Docker, Podman, Terraform, Git, Python, YAML, and Bash** workflows.

## 1. Recommended Text Editors

| Editor | Best for | Key features | Installation |
|---|---|---|---|
| **Visual Studio Code** | Main development environment | Extensions, debugging, integrated terminal, Git integration | Official Microsoft Debian package/repository |
| **Kate** | Notepad++ alternative | Tabs, syntax highlighting, search and replace, integrated terminal | `sudo apt install kate` |
| **Geany** | Lightweight development | Fast startup, syntax highlighting, project support | `sudo apt install geany` |
| **Neovim** | Advanced terminal editing | Keyboard-driven editing, plugins, SSH workflows | `sudo apt install neovim` |
| **Nano** | Quick terminal edits | Simple controls, available on many servers | `sudo apt install nano` |

### Visual Studio Code

Recommended for Java, Python, Terraform, Dockerfiles, YAML, and Git. Install from the official download page:

- https://code.visualstudio.com/download

After configuring Microsoft's package repository, you can install or update it with `sudo apt install code`.

### Kate

A strong native Linux alternative to Notepad++ for editing scripts, configuration files, and source code.

```bash
sudo apt install -y kate
```

### Geany

A lightweight editor suited to Bash, Python, and Java files.

```bash
sudo apt install -y geany
```

### Neovim and Nano

Use these for terminal-based editing, especially over SSH.

```bash
sudo apt install -y neovim nano
```

## 2. Recommended Terminal Emulators

| Terminal | Best for | Key features | Installation |
|---|---|---|---|
| **Tilix** | Kafka and Docker development | Split panes, tabs, saved sessions | `sudo apt install tilix` |
| **Terminator** | Running multiple commands | Horizontal and vertical splits, terminal groups | `sudo apt install terminator` |
| **Kitty** | Performance and customization | GPU-accelerated rendering, tabs, splits | `sudo apt install kitty` |
| **tmux** | Persistent terminal sessions | Session detach/reattach, multiplexing, useful over SSH | `sudo apt install tmux` |

### Tilix

Useful for displaying Kafka brokers, producers, consumers, and logs in separate panes.

```bash
sudo apt install -y tilix
```

### Terminator

Useful for monitoring Docker containers, Git commands, and multiple SSH connections.

```bash
sudo apt install -y terminator
```

### Kitty

A fast, customizable terminal emulator for desktop development.

```bash
sudo apt install -y kitty
```

### tmux

Keeps terminal sessions available after disconnecting from SSH (provided the remote host remains running).

```bash
sudo apt install -y tmux
```

## 3. Install Recommended Debian Packages

Run:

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

**Note:** VS Code is not included in the command above because its official Microsoft repository or `.deb` package must be configured separately. Package availability can vary with the enabled Debian repositories and desktop environment.

## 4. Recommended Setup by Task

| Task | Recommended tool |
|---|---|
| Main development editor | Visual Studio Code |
| Notepad++ replacement | Kate |
| Lightweight source-code editing | Geany |
| Quick server configuration edits | Nano |
| Advanced SSH editing | Neovim |
| Kafka and Docker terminals | Tilix |
| Multiple concurrent terminal commands | Terminator |
| Persistent SSH sessions | tmux |
| Process monitoring | htop |

## 5. Suggested Starter Setup

For a practical Debian development workstation, start with:

- **Visual Studio Code** for Java, Terraform, Python, and Git.
- **Kate** for configuration files and general text editing.
- **Nano** for quick edits in a terminal.
- **Tilix** for split-pane Kafka and container workflows.
- **Terminator** as an alternative terminal with flexible layouts.

This native Linux setup avoids requiring Wine for Notepad++ or relying on the discontinued Atom editor.

## References

- [Visual Studio Code downloads](https://code.visualstudio.com/download)
- [Debian packages](https://packages.debian.org/)
- [Neovim](https://neovim.io/)
- [tmux](https://github.com/tmux/tmux/wiki)

# [README](./../../README.md)
