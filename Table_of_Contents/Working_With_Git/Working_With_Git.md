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

# [README](./../../README.md)