# Local Branch Named Main

This Git error usually means Git cannot find a local branch named main or you haven't made your first commit yet.

Let's fix it on your Debian system.
## 1. Check your current branch
```bash
git branch
```


Check whether you are on master or main.
## 2. Check your Git status
```bash
git status
```

If you see No commits yet, you need to create your first commit.
## 3. Add and commit your files
```bash
git add .
git commit -m "Initial commit"
```

## 4. Rename your branch to main
```bash
git branch -M main
```

## 5. Push to GitHub
```bash
git push -u origin main
```
# Delete .git
This lists the contents of the hidden .git directory.

If .git exists, you should see entries such as:
```bash
ls -la
```

To remove the Git repository information from your current project, use:
```bash
rm -rf .git
```

# Pull Exist Code to GitHub
You are either in the wrong directory or Git has not been initialized.

To initialize Git in your Kafka project:
```bash
git init
git branch -M main
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/progressivepull/Kafka_Producer_Consumer.git
git push -u origin main
```
# Commit was Created on the Master Branch but Trying to Push the Main Branch
Your commit was created on the master branch, but you are trying to push the main branch.

Your terminal confirms:
```
[master (root-commit) c6035bb] first commit
```

You have two options. I recommend renaming master to main.
## Step 1. Rename master to main
Run:
```bash
git branch -M main
```

## Step 2. Push to GitHub
```bash
git push -u origin main
```

## Step 3. Verify
```bash
git branch
git status
```


You should see:
```
* main
```


Important: Clean up your Maven project
I noticed that you committed files inside the target/ directory:
```
target/classes/META-INF/MANIFEST.MF
target/classes/META-INF/maven/...
```


Maven's target/ directory contains generated build files. You generally should not commit these to GitHub.

Create a .gitignore file:
```bash
nano .gitignore
```


Add:
```
# Maven build directory
target/

# Eclipse
.classpath
.project
.settings/

# IntelliJ
.idea/
*.iml

# Logs
*.log

```
Then remove the already-tracked target files:
```bash
git rm -r --cached target/
git add .gitignore
git commit -m "Add gitignore and exclude Maven target"
git push
```


Your final Git workflow should be:
```bash
git add .
git commit -m "Your commit message"
git push
```

You won't need to specify main every time because -u origin main establishes the upstream branch.

# [README](./../../README.md)