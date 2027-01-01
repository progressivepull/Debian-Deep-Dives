# Install MongoDB Console on Debian 12 / Debian 13

Below is a complete **MongoDB 9.0 installer for Debian 12 / Debian 13**, following the structure and formatting of your Development Tools Installer.

The script includes:
- Colored terminal messages.
- Numbered installation steps.
- Root and sudo verification.
- Debian and AMD64 architecture checks.
- Disk-space verification.
- MongoDB 9.0 GPG key configuration.
- MongoDB APT repository configuration.
- MongoDB server installation.
- MongoDB service configuration.
- Installation verification.
- MongoDB shell (mongosh) verification.
Important version detail: MongoDB 9.0 supports Debian 12 and Debian 13 on AMD64 according to MongoDB's support matrix. The script below detects the Debian release and installs MongoDB 9.0.

## Installation instructions
Run these commands from your Debian terminal:
```bash
chmod +x install-mongodb.sh

./install-mongodb.sh
```

Verify MongoDB
Connect to MongoDB:
```bash
mongosh
```

Test the database:
```javascript
show dbs

use testdb

db.users.insertOne({
    name: "John",
    role: "Developer"
})

db.users.find()
```

Expected result:
```javascript
{
  acknowledged: true,
  insertedId: ObjectId("...")
}
```

## MongoDB service commands
| Command	                    | Description       | 
|-------------------------------|-------------------|
| sudo systemctl start mongod	| Start MongoDB     | 
| sudo systemctl stop mongod	| Stop MongoDB      | 
| sudo systemctl restart mongod	| Restart MongoDB   | 
| sudo systemctl status mongod	| Check status      | 
| sudo systemctl enable mongod	| Start at boot     | 
| mongosh	                    | Open MongoDB shell| 


**Security note:** This installs MongoDB with its default localhost binding. It does not enable authentication or expose MongoDB to your network. Keep that default unless you deliberately configure network access and security.
Official documentation
- [MongoDB supported platforms](https://www.mongodb.com/docs/community-platform-support/)
- [MongoDB Community downloads](https://www.mongodb.com/try/download/community-edition/releases)
- [MongoDB Debian installation documentation](https://www.mongodb.com/docs/v8.0/tutorial/install-mongodb-on-debian/)
A useful next step would be installing **MongoDB Compass (the graphical database interface)** so you can manage databases and collections without using only the terminal.

# [README](./../../README.md)