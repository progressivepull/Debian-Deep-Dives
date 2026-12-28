# Debian user john is not authorized to use sudo

Error Message:
```bash
[sudo] password for john: 
john is not in the sudoers file.
```

The error means your Debian user john is not authorized to use sudo.

You need to log in as root and add john to the sudo group.

## Step 1: Switch to root
In Debian terminal, enter:
```bash
su -
```

Enter the root password (not John's password).

## Step 2: Add john to sudo group
Run:
```bash
sudo usermod -aG sudo john
```

Verify:
```bash
groups john
```

You should see sudo in the list.

## Step 3: Apply the change
Exit root:
```bash
exit
```

Log out of Debian and log back in, or reboot:
```bash
sudo reboot
```

## Step 4: Test sudo
```bash
sudo whoami
```

Expected output:
```bash
root
```

If su - says authentication failure: tell me whether you have a root password or only John's password, and I'll show you how to fix sudo access in Debian.






























# [README](./../../README.md)
