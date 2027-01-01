# How to Install MongoDB on Debian 12 / Debian 13
These instructions will help you install **MongoDB Community Edition** directly on Debian, configure the database service, connect using the **MongoDB Shell (mongosh)**, and test your installation.

We'll use the official MongoDB APT repository rather than an unofficial package.

## 1. Update Debian
Open a terminal:
```bash
sudo apt update
sudo apt upgrade -y
sudo apt install -y curl gnupg
```


Check your Debian version:
```bash
cat /etc/debian_version
```


Check your processor architecture:
```bash
uname -m
```


For a standard 64-bit Intel/AMD installation, the result should be x86_64.
## 2. Add the MongoDB repository
The repository configuration depends on your Debian release. MongoDB's official packages are preferable to Debian's potentially older mongodb packages.
Identify your Debian codename
```bash
. /etc/os-release
echo "$VERSION_CODENAME"
```

Expected results:
- Debian 12: bookworm
- Debian 13: trixie

**Install MongoDB 9.0**
MongoDB 9.0 is the current release series. The official support matrix lists Debian 12 and Debian 13 for MongoDB 9.x on x86_64. 
MongoDB Docs+1


Run:
**Import MongoDB GPG key**
```bash

curl -fsSL https://pgp.mongodb.com/server-9.0.asc | \
sudo gpg --dearmor -o /usr/share/keyrings/mongodb-server-9.0.gpg
```

**Detect Debian codename**
```bash
. /etc/os-release
```

**Add MongoDB repository**
```bash
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/mongodb-server-9.0.gpg] https://repo.mongodb.org/apt/debian ${VERSION_CODENAME}/mongodb-org/9.0 main" | \
sudo tee /etc/apt/sources.list.d/mongodb-org-9.0.list
```

**Update repositories**
```bash
sudo apt update
```

**Install MongoDB**
```bash
sudo apt install -y mongodb-org
```


Important: These instructions assume a fresh installation. If you already have MongoDB installed or existing database files, back them up before replacing packages.
## 3. Start MongoDB
Start the MongoDB service:
```bash
sudo systemctl start mongod
```

Enable MongoDB to start automatically:
```bash
sudo systemctl enable mongod
```

Or do both at once:
```bash
sudo systemctl enable --now mongod
```

Check service status:
```bash
sudo systemctl status mongod
```

You should see:
```
Active: active (running)
```

## 4. Connect to MongoDB
Start MongoDB Shell:
```bash
mongosh
```

You should see a connection to:
```
mongodb://127.0.0.1:27017
```

Check the MongoDB version:
```javascript
db.version()
```

Check server status:
```javascript
db.runCommand({ ping: 1 })
```

Expected result:
```javascript
{ ok: 1 }
```

## 5. Create a database
Inside mongosh, execute:
```javascript
use mydatabase
```

Create a collection:
```javascript
db.createCollection("employees")
```

Insert a document:
```javascript
db.employees.insertOne({
    name: "John",
    department: "Software Engineering",
    position: "Developer",
    experience: 10
})
```

Display records:
```javascript
db.employees.find()
```

Find one employee:
```javascript
db.employees.findOne({ name: "John" })
```

Update a record:
```javascript
db.employees.updateOne(
    { name: "John" },
    { $set: { department: "IT" } }
)
```

Delete a record:
```javascript
db.employees.deleteOne({ name: "John" })
```

Exit:
```bash
exit
```

## 6. MongoDB configuration
The default MongoDB configuration file is:
```
/etc/mongod.conf
```

Important directories:
| Purpose	        | Location          | 
|-------------------|-------------------|
| Configuration	    | /etc/mongod.conf  | 
| Database files	| /var/lib/mongodb  | 
| Log files	        | /var/log/mongodb  | 
| Default port	    | 27017             | 
| Service	        | mongod            | 

View the configuration:
```bash
sudo nano /etc/mongod.conf
```

Default network configuration:
```yaml
net:
  port: 27017
  bindIp: 127.0.0.1
```

This restricts connections to your local machine, which is a good starting point.

Restart after changing configuration:
```bash
sudo systemctl restart mongod
```

## 7. Install MongoDB Compass


MongoDB Compass

Graphical interface for managing databases, collections, documents, and queries.

Official graphical database client


Download Compass:
Download MongoDB CompassAfter downloading the Debian .deb package, install it:
```bash
cd ~/Downloads

sudo apt install ./mongodb-compass_*_amd64.deb
```


Launch:
```bash
mongodb-compass
```

Use this connection string:
```bash
mongodb://localhost:27017
```

## 8. Useful MongoDB commands
| Command	                    | Description                     | 
|-------------------------------|---------------------------------| 
| sudo systemctl start mongod	| Start MongoDB                   | 
| sudo systemctl stop mongod	| Stop MongoDB                    | 
| sudo systemctl restart mongod	| Restart MongoDB                 | 
| sudo systemctl enable mongod	| Enable automatic startup        | 
| sudo systemctl status mongod	| Check service status            | 
| mongosh	                    | Open MongoDB Shell              | 
| mongosh --version	            | Check shell version             | 
| mongod --version	            | Check server version            | 
| sudo journalctl -u mongod -f	| Monitor MongoDB logs            | 


## 9. Verify installation
Run these commands:
```bash
mongod --version
mongosh --version
sudo systemctl is-active mongod
```

Test database connectivity:
```
mongosh --quiet --eval 'db.runCommand({ping: 1})'
```

Expected:
```
{ ok: 1 }
```

Official documentation
- [MongoDB 9.0 Installation Documentation](https://www.mongodb.com/docs/manual/administration/install-community-linux/)
- [MongoDB Supported Platforms](https://www.mongodb.com/docs/community-platform-support/)
- [MongoDB Shell Documentation](https://www.mongodb.com/docs/mongodb-shell/)
- [MongoDB Compass Documentation](https://www.mongodb.com/docs/compass/)
My recommendation: Install MongoDB Server and Compass on your Debian development machine. Compass will make it easier to manage databases while developing your Angular and Node.js applications.

I can also create a complete Bash installer (install-mongodb.sh) for Debian 12/13 that automates these installation steps and verifies the service.

For ongoing maintenance, you can also set up weekly MongoDB backup checks.

# [README](./../../README.md)