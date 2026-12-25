# Installation script for Apache Kafka on Debian

Below is a Bash installation script for Apache Kafka on Debian, installed directly on your system at:

```bash
/opt/kafka/
```

The script will:
1. Install required Debian packages (Java, curl, wget, etc.).
2. Download Apache Kafka.
3. Extract Kafka into /opt/kafka/.
4. Configure Kafka to run in KRaft mode (no ZooKeeper).
5. Generate a Kafka cluster ID.
6. Format Kafka storage.
7. Create a systemd service to start and stop Kafka.
8. Enable Kafka to start automatically when Debian boots.

This uses Apache Kafka 4.4.0, the latest release listed on the official Apache download page, and requires Java 17 or newer. 
Apache Kafka+1


The script also checks whether /opt/kafka/ already exists. If Kafka is already installed, it reuses that installation instead of downloading another copy.
## Dowload Script
[install-kafka.sh](https://github.com/progressivepull/Debain_Setup/blob/main/install-kafka.sh)

## 1. Create install-kafka.sh
```bash


#!/usr/bin/env bash
#
# Apache Kafka installation for Debian
# Installation directory: /opt/kafka
# Mode: KRaft (no ZooKeeper)
# Service: kafka.service
#

set -Eeuo pipefail

if [[ "$EUID" -ne 0 ]]; then
    echo "Please run this script with sudo:"
    echo "sudo bash ./install-kafka.sh"
    exit 1
fi

KAFKA_VERSION="4.4.0"
SCALA_VERSION="2.13"
KAFKA_HOME="/opt/kafka"
KAFKA_USER="kafka"
KAFKA_GROUP="kafka"
KAFKA_DATA="/var/lib/kafka/data"
KAFKA_CONFIG="/etc/kafka"
CLUSTER_ID_FILE="/etc/kafka/cluster.id"

echo "======================================"
echo " Apache Kafka Debian Installation"
echo "======================================"

if [[ $EUID -ne 0 ]]; then
    echo "Run this script using sudo:"
    echo "sudo bash install-kafka.sh"
    exit 1
fi

# 1. Install dependencies
echo "[1/9] Installing dependencies..."

if apt-cache show openjdk-21-jdk >/dev/null 2>&1; then
    JAVA_PACKAGE="openjdk-21-jdk"
elif apt-cache show openjdk-17-jdk >/dev/null 2>&1; then
    JAVA_PACKAGE="openjdk-17-jdk"
else
    echo "ERROR: No supported OpenJDK package found."
    exit 1
fi

apt-get install -y "$JAVA_PACKAGE"

apt-get update
apt-get install -y \
    curl \
    wget \
    tar \
    gzip \
    ca-certificates \
    procps

# 2. Verify Java
echo "[2/9] Checking Java..."

java -version

JAVA_PATH="$(readlink -f "$(command -v java)")"
JAVA_HOME="$(dirname "$(dirname "$JAVA_PATH")")"

echo "JAVA_HOME=$JAVA_HOME"

# 3. Create Kafka system account
echo "[3/9] Creating Kafka user..."

if ! getent group "$KAFKA_GROUP" >/dev/null; then
    groupadd --system "$KAFKA_GROUP"
fi

if ! id "$KAFKA_USER" >/dev/null 2>&1; then
    useradd --system \
        --gid "$KAFKA_GROUP" \
        --home-dir "$KAFKA_HOME" \
        --shell /usr/sbin/nologin \
        "$KAFKA_USER"
fi

# 4. Install Kafka if not already installed
echo "[4/9] Checking Kafka installation..."

if [[ -x "$KAFKA_HOME/bin/kafka-server-start.sh" ]]; then
    echo "Existing Kafka installation found."
    echo "Reusing $KAFKA_HOME"
else
    echo "Downloading Apache Kafka $KAFKA_VERSION..."

    TEMP_DIR="$(mktemp -d)"
    trap 'rm -rf "$TEMP_DIR"' EXIT

    ARCHIVE="kafka_${SCALA_VERSION}-${KAFKA_VERSION}.tgz"

    DOWNLOAD_URL="https://downloads.apache.org/kafka/${KAFKA_VERSION}/${ARCHIVE}"

    wget -O "$TEMP_DIR/$ARCHIVE" "$DOWNLOAD_URL"

    tar -xzf "$TEMP_DIR/$ARCHIVE" -C "$TEMP_DIR"

    if [[ -e "$KAFKA_HOME" ]]; then
        echo "ERROR: $KAFKA_HOME exists but is not a valid Kafka installation."
        echo "Please inspect it before proceeding."
        exit 1
    fi

    mv "$TEMP_DIR/kafka_${SCALA_VERSION}-${KAFKA_VERSION}" "$KAFKA_HOME"
fi

# 5. Create directories
echo "[5/9] Creating directories..."

mkdir -p "$KAFKA_CONFIG"
mkdir -p "$KAFKA_DATA"
mkdir -p /var/log/kafka

# Backup existing configuration
if [[ -f "$KAFKA_HOME/config/server.properties" ]]; then
    cp -a "$KAFKA_HOME/config/server.properties" \
        "$KAFKA_HOME/config/server.properties.backup.$(date +%Y%m%d%H%M%S)"
fi

# 6. Configure Kafka KRaft
echo "[6/9] Configuring Kafka KRaft..."

cat > "$KAFKA_HOME/config/server.properties" <<EOF
# Kafka KRaft Configuration

process.roles=broker,controller
node.id=1

controller.quorum.voters=1@localhost:9093

listeners=PLAINTEXT://0.0.0.0:9092,CONTROLLER://localhost:9093

advertised.listeners=PLAINTEXT://localhost:9092

listener.security.protocol.map=CONTROLLER:PLAINTEXT,PLAINTEXT:PLAINTEXT

controller.listener.names=CONTROLLER
inter.broker.listener.name=PLAINTEXT

num.network.threads=3
num.io.threads=8

socket.send.buffer.bytes=102400
socket.receive.buffer.bytes=102400
socket.request.max.bytes=104857600

log.dirs=$KAFKA_DATA

num.partitions=1
default.replication.factor=1
min.insync.replicas=1

offsets.topic.replication.factor=1
transaction.state.log.replication.factor=1
transaction.state.log.min.isr=1

group.initial.rebalance.delay.ms=0

log.retention.hours=168
log.segment.bytes=1073741824
log.retention.check.interval.ms=300000
EOF

# 7. Initialize KRaft storage
echo "[7/9] Initializing Kafka storage..."

if [[ ! -f "$CLUSTER_ID_FILE" ]]; then
    "$KAFKA_HOME/bin/kafka-storage.sh" random-uuid > "$CLUSTER_ID_FILE"
fi

KAFKA_CLUSTER_ID="$(cat "$CLUSTER_ID_FILE")"

if [[ ! -f "$KAFKA_DATA/meta.properties" ]]; then
    "$KAFKA_HOME/bin/kafka-storage.sh" format \
        --standalone \
        -t "$KAFKA_CLUSTER_ID" \
        -c "$KAFKA_HOME/config/server.properties"
else
    echo "Existing Kafka storage detected. Skipping formatting."
fi

# 8. Set permissions
echo "[8/9] Setting permissions..."

chown -R "$KAFKA_USER:$KAFKA_GROUP" "$KAFKA_HOME"
chown -R "$KAFKA_USER:$KAFKA_GROUP" "$KAFKA_DATA"
chown -R "$KAFKA_USER:$KAFKA_GROUP" /var/log/kafka
chown -R "$KAFKA_USER:$KAFKA_GROUP" "$KAFKA_CONFIG"

# 9. Create systemd service
echo "[9/9] Creating systemd service..."

cat > /etc/systemd/system/kafka.service <<EOF
[Unit]
Description=Apache Kafka Server
Documentation=https://kafka.apache.org/documentation/
After=network.target

[Service]
Type=simple
User=$KAFKA_USER
Group=$KAFKA_GROUP

Environment="JAVA_HOME=$JAVA_HOME"

ExecStart=$KAFKA_HOME/bin/kafka-server-start.sh $KAFKA_HOME/config/server.properties
ExecStop=$KAFKA_HOME/bin/kafka-server-stop.sh

Restart=on-failure
RestartSec=10

LimitNOFILE=100000

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable kafka
systemctl restart kafka

echo
echo "======================================"
echo " Kafka installation completed!"
echo "======================================"
echo
echo "Kafka directory: $KAFKA_HOME"
echo "Kafka version:   $KAFKA_VERSION (or existing version)"
echo "Java:            $JAVA_HOME"
echo "Data directory:  $KAFKA_DATA"
echo "Cluster ID:      $KAFKA_CLUSTER_ID"
echo "Broker address:  localhost:9092"
echo
echo "Check Kafka:"
echo "sudo systemctl status kafka"
echo
echo "View logs:"
echo "sudo journalctl -u kafka -f"
echo

```

## 2. Run the installation
Save the script:
```bash
nano install-kafka.sh
```

Make it executable:
```bash
chmod +x install-kafka.sh
```

Run:
```bash
sudo ./install-kafka.sh
```

Important: The script backs up your existing server.properties, but configures Kafka to use /var/lib/kafka/data. Your old Kafka data is not deleted, but it will not automatically be reused. Stop any manually running Kafka broker before running the script.

## 3. Kafka management commands
Task	Command
Start Kafka	sudo systemctl start kafka
Stop Kafka	sudo systemctl stop kafka
Restart Kafka	sudo systemctl restart kafka
Check status	sudo systemctl status kafka
Enable startup	sudo systemctl enable kafka
View logs	sudo journalctl -u kafka -f

## 4. Verify Kafka
Check that port 9092 is listening:
```bash
sudo ss -lntp | grep 9092
```

List Kafka topics:
```bash
cd /opt/kafka

bin/kafka-topics.sh \
  --bootstrap-server localhost:9092 \
  --list
```

Create a test topic:
```bash
bin/kafka-topics.sh \
  --bootstrap-server localhost:9092 \
  --create \
  --topic test-topic \
  --partitions 1 \
  --replication-factor 1
```

## 5. Installation architecture
Your broker address will be:

<img src="Install_Kafka_media/media/image1.png" style="width:5.0in;height:4.0in" />

```
localhost:9092
```

This is suitable for local Kafka clients and testing. If you want Conduktor running inside Docker to connect to this Debian-hosted Kafka broker, its advertised listener will need to use the Debian host's reachable IP address instead of localhost.

# [README](./../../README.md)