# Making a File Backup Copy

To make a backup copy of Kafka's server.properties file on Debian, use the following command.
**Create a backup**
```bash
sudo cp /opt/kafka/config/server.properties /opt/kafka/config/server.properties.bak
```
**Verify the backup**
```bash
ls -l /opt/kafka/config/server.properties*
```
You should see:

```
server.properties
server.properties.bak
```

**Edit the configuration**
```bash
sudo nano /opt/kafka/config/server.properties
```

**Restore the backup if needed**
```bash
If something goes wrong, restore the original:
sudo cp /opt/kafka/config/server.properties.bak /opt/kafka/config/server.properties
```

**Recommended: Create a timestamped backup**
This lets you keep multiple backups without overwriting previous ones.

```bash
sudo cp /opt/kafka/config/server.properties \
/opt/kafka/config/server.properties.$(date +%Y%m%d_%H%M%S).bak
```
My recommendation: Use timestamped backups before making changes to Kafka configuration files.

# [README](./../../README.md)