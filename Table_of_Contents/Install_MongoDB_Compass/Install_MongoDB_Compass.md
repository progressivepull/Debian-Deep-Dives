# How to install MongoDB Compass on Debian 12 / Debian 13 (AMD64)

The script will:
1. Download the latest MongoDB Compass .deb package.
2. Save it in ~/Downloads.
3. Install MongoDB Compass using apt.
4. Fix missing dependencies automatically.
5. Verify the installation.
6. Create a desktop application entry through the package installer.

## Run the installer
```bash
chmod +x install-mongodb-compass.sh

./install-mongodb-compass.sh
```

Connect MongoDB Compass to your local MongoDB server
After installation, start Compass:
```bash
mongodb-compass
```


Use this connection string for your local MongoDB server:
````
mongodb://localhost:27017
```

**Note:** MongoDB Compass is a graphical database client. It does not install or start MongoDB Server.

Official instructions: [MongoDB Compass Installation Documentation](https://www.mongodb.com/docs/compass/install/).

I can also write a combined Debian installer for MongoDB Server, MongoDB Shell (mongosh), and MongoDB Compass.