# Google Chrome your default browser on Debian Linux

# Method 1: Using Terminal (Recommended)
## Step 1: Open Terminal

Press **Ctrl + Alt + T**.

## Step 2: Set Chrome as the default browser

Run:

```bash
xdg-settings set default-web-browser google-chrome.desktop
```

This sets Google Chrome as your default browser.

## Step 3: Verify the change

Run:
```bash
xdg-settings get default-web-browser
```

Expected output:

```
google-chrome.desktop
```

## Step 4: Test Chrome

Run:

```bash
xdg-open https://www.google.com
```

# Google Chrome should open automatically.

## Method 2: Using Debian Settings (GUI)

If you're using Debian with the GNOME desktop:

1. Open **Settings**.
2. Select **Apps → Default Applications** (the exact menu may vary).
3. Find **Web**.
4. Select **Google Chrome**.
5. Close Settings.

Chrome is now your default browser.

## Method 3: Using Chrome Settings

Open Google Chrome.

Enter this address:

```bash
chrome://settings/defaultBrowser
```

Click **Make default**, if available.

## Check whether Chrome is installed

If the commands don't work, run:

```bash
google-chrome --version
```

# [README](./../../README.md)

