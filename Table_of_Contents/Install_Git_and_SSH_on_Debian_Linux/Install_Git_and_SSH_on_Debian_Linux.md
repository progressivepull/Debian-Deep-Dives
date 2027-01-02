# Install Git and SSH on Debian Linux
Follow these steps to install Git, configure SSH, and connect securely to GitHub on Debian 12 or Debian 13.
## Step 1: Update Debian packages
```bash
sudo apt update
sudo apt upgrade -y
```

## Step 2: Install Git and SSH
```bash
sudo apt install -y git openssh-client
```

If you also want to allow remote SSH connections into your Debian machine, install the SSH server:
```bash
sudo apt install -y openssh-server
sudo systemctl enable --now ssh
```

The SSH server is optional for GitHub access.
## Step 3: Verify installation
Check Git:
```bash
git --version
```

Check SSH:
```bash
ssh -V
```

Check SSH server status (if installed):
```bash
sudo systemctl status ssh
```

## Step 4: Configure Git
Set your Git username and email:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Verify:
```bash
git config --global --list
```

## Step 5: Generate an SSH key for GitHub
Generate a secure Ed25519 SSH key:
```bash
ssh-keygen -t ed25519 -C "your.email@example.com"
```

Press Enter to accept the default location:
```
/home/youruser/.ssh/id_ed25519
```
Example:
```
john@debian:~$  cd /home/john/.ssh
john@debian:~/.ssh$ ls -la
total 16
drwx------  2 john john 4096 Jan  2 00:11 .
drwx------ 33 john john 4096 Jan  2 00:11 ..
-rw-------  1 john john  419 Jan  2 00:11 id_ed25519
-rw-r--r--  1 john john  107 Jan  2 00:11 id_ed25519.pub
```

Enter a passphrase when prompted.
## Step 6: Start SSH Agent
```bash
eval "$(ssh-agent -s)"
```
Example:
```
john@debian:~$ eval "$(ssh-agent -s)"
Agent pid 9039
```

Add your private key:
```bash
ssh-add ~/.ssh/id_ed25519
```

Example:
```
john@debian:~$ ssh-add ~/.ssh/id_ed25519
Identity added: /home/john/.ssh/id_ed25519 (progressivepull@gmail.com)

```

Verify:
```bash
ssh-add -l
```

<img src="Install_Git_and_SSH_on_Debian_Linux_media/media/image2.png" style="width:16.0in;height:1.0in" />

## Step 7: Add your SSH public key to GitHub
Display your public key:
```bash
cat ~/.ssh/id_ed25519.pub
```

Copy the entire output.

Open GitHub SSH settings:
GitHub SSH and GPG keysSelect New SSH key, paste your public key, and save it.

Never upload or share your private key (id_ed25519).

This creates two files:
| File	                   | Purpose                    | 
|--------------------------|----------------------------| 
| ~/.ssh/id_ed25519	       | Private key (never share)  | 
| ~/.ssh/id_ed25519.pub	   | Public key (safe to share) | 

Set SSH permissions
```
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

## Step 8. Start SSH agent

```bash
eval "$(ssh-agent -s)"
```

Add your private key:
```
ssh-add ~/.ssh/id_ed25519
```

Verify:
```
ssh-add -l
```

## Step 9. Display your public key
```bash
cat ~/.ssh/id_ed25519.pub
```

Copy the entire output.

## Step 10. Configure GitHub SSH
Since you're working with GitHub repositories, you can configure SSH authentication.
1. Open GitHub SSH and GPG Keys.
2. Select New SSH key.
3. Enter a title, such as Debian 13 VMware.
4. Select Authentication Key.
5. Paste your public key.
6. Click Add SSH key.

<img src="Install_Git_and_SSH_on_Debian_Linux_media/media/image1.png" style="width:8.0in;height:7.0in" />

## Step 11: Test GitHub SSH connection
Run:
```bash
ssh -T git@github.com
```

When connecting for the first time, verify GitHub's SSH host-key fingerprint against its published fingerprints before accepting it.

Successful authentication produces a message similar to:
Hi username! You've successfully authenticated,
but GitHub does not provide shell access.


## Step 12: Clone a GitHub repository using SSH
```bash
git clone git@github.com:USERNAME/REPOSITORY.git
```

Replace USERNAME and REPOSITORY with your GitHub repository details.
Git and SSH command summary

| Command	                                | Description                   |
|-------------------------------------------|-------------------------------|
| git --version	                            | Check Git installation        |
| ssh -V	                                | Check SSH installation        |
| ssh-keygen -t ed25519	                    | Generate an SSH key           |
| ssh-add ~/.ssh/id_ed25519	                | Add SSH private key to agent  |
| ssh-add -l	                            | List loaded SSH keys          |
| ssh -T git@github.com	                    | Test GitHub authentication    |
| git clone git@github.com:USER/REPO.git	| Clone repository over SSH     |
| git remote -v	                            | View remote repository URLs   |

**Important:** You do not need openssh-server to clone, pull, or push GitHub repositories. openssh-client is sufficient.

# [README](./../../README.md)
