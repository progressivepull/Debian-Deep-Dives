# Installation script for Apache Kafka on Debian

Below is a Bash installation script for Apache Kafka on Debian, installed directly on your system at:

```bash
/opt/kafka/
```

It installs Kafka directly into /opt/kafka/, configures KRaft mode (no ZooKeeper), creates a systemd service, and starts Kafka automatically.

The installer is designed to:
- Install Java if it is missing.
- Download and install Kafka.
- Configure a single-node broker and controller.
- Generate a Kafka cluster ID and format storage.
- Configure Kafka to listen on port 9092.
- Start Kafka at boot using systemd.
- Avoid formatting Kafka storage again if it already exists.


The script also checks whether /opt/kafka/ already exists. If Kafka is already installed, it reuses that installation instead of downloading another copy.


## Run the installation
Make it executable:
```bash
chmod +x install-kafka.sh
```

Run:
```bash
sudo ./install-kafka.sh
```

Important: The script backs up your existing server.properties, but configures Kafka to use /var/lib/kafka/data. Your old Kafka data is not deleted, but it will not automatically be reused. Stop any manually running Kafka broker before running the script.

##  Kafka management commands
| Task	            | Command                          | 
|-------------------|----------------------------------|
| Start Kafka	    | sudo systemctl start kafka       | 
| Stop Kafka	    | sudo systemctl stop kafka        | 
| Restart Kafka	    | sudo systemctl restart kafka     | 
| Check status	    | sudo systemctl status kafka      | 
| Enable startup	| sudo systemctl enable kafka      | 
| View logs	        | sudo journalctl -u kafka -f      | 

##  Verify Kafka
Check that port 9092 is listening:
```bash
sudo ss -lntp | grep 9092
```

Run the installer:
```bash
chmod +x install-kafka.sh

sudo ./install-kafka.sh
```

Verify Kafka:
```bash
# Check service
sudo systemctl status kafka

# Check listening port
sudo ss -lntp | grep 9092

# Check Kafka version
/opt/kafka/bin/kafka-topics.sh --version

# View Kafka logs
sudo journalctl -u kafka -f
```

List Kafka topics:
```bash
cd /opt/kafka

bin/kafka-topics.sh \
  --bootstrap-server localhost:9092 \
  --list
```

Create a topic and test:
```bash
# Create topic
/opt/kafka/bin/kafka-topics.sh \
  --create \
  --topic test-topic \
  --bootstrap-server localhost:9092

# List topics
/opt/kafka/bin/kafka-topics.sh \
  --list \
  --bootstrap-server localhost:9092

# Produce messages
/opt/kafka/bin/kafka-console-producer.sh \
  --topic test-topic \
  --bootstrap-server localhost:9092
```

## Installation architecture
Your broker address will be:

<img src="Install_Kafka_media/media/image1.png" style="width:5.0in;height:4.0in" />

```
localhost:9092
```

This is suitable for local Kafka clients and testing. If you want Conduktor running inside Docker to connect to this Debian-hosted Kafka broker, its advertised listener will need to use the Debian host's reachable IP address instead of localhost.

## Install Kafka Output

```
========================================
 Kafka Installation Complete
========================================
Kafka directory: /opt/kafka
Kafka service:   kafka.service
Kafka port:      9092
Controller:      9093
Bootstrap:       localhost:9092

Useful commands:
systemctl status kafka
systemctl restart kafka
systemctl stop kafka
journalctl -u kafka -f
========================================

```



# [README](./../../README.md)