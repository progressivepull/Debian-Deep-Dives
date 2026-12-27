# Debian Developer Tools Installer 


This updated Bash script installs all the previously requested software, plus Microsoft Visual Studio Code and Atom Editor.

1. Google Chrome
2. Git
3. GitHub CLI (gh)
4. Microsoft Visual Studio Code
5. Atom Editor (archived version 1.60.0)
6. Apache Maven
7. OpenJDK 21 (JDK)
8. Java environment variables (JAVA_HOME and MAVEN_HOME)

Java and Maven configuration: The script installs OpenJDK 21 and configures Maven to use it. It also configures environment variables for your normal Linux user.

## 1. Complete installation script
Create the file:
```bash
nano install-dev-tools.sh
```

## 2. Run the installer
```bash
chmod +x install-dev-tools.sh
sudo ./install-dev-tools.sh
```

## 3. Verify Java and Maven
Open a new terminal after installation.
```bash
java -version
javac -version
mvn -version
```

Expected environment variables:
```bash
echo $JAVA_HOME
echo $MAVEN_HOME
```

The Java configuration will look similar to:
```
/usr/lib/jvm/java-21-openjdk-amd64
```

Maven will be installed through Debian's package manager, so its installation directory is determined automatically.

Important: Atom 1.60.0 is discontinued and no longer receives security updates. Its installer is included because you specifically requested Atom. 
GitHub+3

## 4. Useful official resources
- Google Chrome
- Git
- GitHub CLI
- Visual Studio Code
- Atom 1.60.0
- Apache Maven
- OpenJDK

## 5. Completed Results

Check the Git Configurations
```bash
git config list
```

Output:
```
==============================================
 INSTALLATION VERSIONS
==============================================
Chrome:                Google Chrome 159.0.8154.112 
Git:                   git version 2.47.3
GitHub CLI:            gh version 2.108.0 (2026-12-16)
You are trying to start Visual Studio Code as a super user which isn't recommended. If this was intended, please add the argument `--no-sandbox` and specify an alternate user data directory using the `--user-data-dir` argument.
VS Code:               
Java:                  openjdk version "21.0.13.1" 2026-11-17
Java Compiler:         javac 21.0.13.1
Maven:                 Apache Maven 3.9.9
JAVA_HOME:             /usr/lib/jvm/java-21-openjdk-amd64
MAVEN_HOME:            /usr/share/maven
Atom:                  Installed

==============================================
 NEXT STEPS
==============================================
1. Authenticate GitHub:
   gh auth login

2. Configure Git identity if needed:
   git config --global user.name "Your Name"
   git config --global user.email "your@email.com"

3. Check Java:
   java -version
   javac -version

4. Check Maven:
   mvn -version

5. Launch VS Code:
   code .

6. Launch Atom:
   atom

Environment variables were configured in:
   /etc/profile.d/java.sh
   /etc/profile.d/maven.sh

==============================================
 INSTALLATION WORKFLOW FINISHED
==============================================
```

Check HTTPS & GitHub CLI Authentication
```bash
gh auth status
```

output
```
github.com
  ✓ Logged in to github.com account progressivepull (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token: gho_************************************
  - Expiring token that gh refreshes automatically
  - Token expires: 2026-12-27T08:44:36Z (in about 8 hours)
  - Refresh token expires: 2027-06-27T00:44:36Z (in about 6 months)
  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'
```


My recommendation: Keep Java 21 as your default JDK for your Java and Maven development projects on Debian.

# [README](./../../README.md)
