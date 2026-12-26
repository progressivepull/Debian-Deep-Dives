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

My recommendation: Keep Java 21 as your default JDK for your Java and Maven development projects on Debian.

# [README](./../../README.md)
