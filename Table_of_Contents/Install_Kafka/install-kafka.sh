```bash
#!/usr/bin/env bash
#
# Apache Kafka 4.4.0 Installation for Debian
# Installation: /opt/kafka
# Mode: KRaft Dynamic Quorum
# ZooKeeper: Not required
# Service: kafka.service
# Data: /var/lib/kafka/data
#

set -Eeuo pipefail

# --------------------------------------------------
# Configuration
# --------------------------------------------------

KAFKA_VERSION="4.4.0"
SCALA_VERSION="2.13"

KAFKA_HOME="/opt/kafka"
KAFKA_USER="kafka"
KAFKA_GROUP="kafka"

KAFKA_DATA="/var/lib/kafka/data"
KAFKA_CONFIG="/etc/kafka"
CLUSTER_ID_FILE="/etc/kafka/cluster.id"

DOWNLOAD_URL="https://downloads.apache.org/kafka/${KAFKA_VERSION}/kafka_${SCALA_VERSION}-${KAFKA_VERSION}.tgz"

TEMP_DIR=""

# --------------------------------------------------
# Cleanup
# --------------------------------------------------

cleanup() {
    if [[ -n "$TEMP_DIR" && -d "$TEMP_DIR" ]]; then
        rm -rf "$TEMP_DIR"
    fi
}

trap cleanup EXIT

# --------------------------------------------------
# Root check
# --------------------------------------------------

if [[ "$EUID" -ne 0 ]]; then
    echo "Please run this script using sudo:"
    echo "sudo bash install-kafka.sh"
    exit 1
fi

echo "=========================================="
echo " Apache Kafka Debian Installation"
echo " Version: $KAFKA_VERSION"
echo " Installation: $KAFKA_HOME"
echo " KRaft Dynamic Quorum"
echo "=========================================="

# --------------------------------------------------
# 1. Install dependencies
# --------------------------------------------------

echo
echo "[1/10] Installing Debian dependencies..."

apt-get update

apt-get install -y \
    default-jdk-headless \
    curl \
    wget \
    tar \
    gzip \
    ca-certificates \
    procps

# --------------------------------------------------
# 2. Verify Java
# --------------------------------------------------

echo
echo "[2/10] Checking Java..."

if ! command -v java >/dev/null 2>&1; then
    echo "ERROR: Java installation failed."
    exit 1
fi

JAVA_VERSION=$(
    java -XshowSettings:properties -version 2>&1 |
    awk -F'= ' '/java.specification.version/ {print $2; exit}'
)

if [[ "$JAVA_VERSION" == 1.* ]]; then
    JAVA_MAJOR="${JAVA_VERSION#1.}"
else
    JAVA_MAJOR="${JAVA_VERSION%%.*}"
fi

if (( JAVA_MAJOR < 17 )); then
    echo "ERROR: Kafka requires Java 17 or newer."
    exit 1
fi

JAVA_PATH="$(readlink -f "$(command -v java)")"
JAVA_HOME="$(dirname "$(dirname "$JAVA_PATH")")"

echo "Java version: $JAVA_VERSION"
echo "JAVA_HOME: $JAVA_HOME"

# --------------------------------------------------
# 3. Create Kafka system account
# --------------------------------------------------

echo
echo "[3/10] Creating Kafka system account..."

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

# --------------------------------------------------
# 4. Install or reuse Kafka
# --------------------------------------------------

echo
echo "[4/10] Checking Kafka installation..."

if [[ -x "$KAFKA_HOME/bin/kafka-server-start.sh" ]]; then

    echo "Existing Kafka installation found."
    echo "Reusing: $KAFKA_HOME"

else

    if [[ -e "$KAFKA_HOME" ]]; then
        echo "ERROR: $KAFKA_HOME exists but is not a valid Kafka installation."
        echo "Inspect the directory before proceeding."
        exit 1
    fi

    echo "Downloading Apache Kafka $KAFKA_VERSION..."

    TEMP_DIR="$(mktemp -d)"

    ARCHIVE="kafka_${SCALA_VERSION}-${KAFKA_VERSION}.tgz"

    wget -O "$TEMP_DIR/$ARCHIVE" "$DOWNLOAD_URL"

    echo "Extracting Kafka..."

    tar -xzf "$TEMP_DIR/$ARCHIVE" -C "$TEMP_DIR"

    mv "$TEMP_DIR/kafka_${SCALA_VERSION}-${KAFKA_VERSION}" "$KAFKA_HOME"

fi

# --------------------------------------------------
# 5. Stop existing Kafka service
# --------------------------------------------------

echo
echo "[5/10] Checking existing Kafka service..."

if systemctl is-active --quiet kafka.service 2>/dev/null; then
    echo "Stopping existing Kafka service..."
    systemctl stop kafka.service
fi

if command -v ss >/dev/null 2>&1; then
    if ss -lnt | grep -Eq ':(9092|9093)[[:space:]]'; then
        echo "ERROR: Ports 9092 or 9093 are already in use."
        echo "Stop manually running Kafka processes before continuing."
        ss -lntp | grep -E ':(9092|9093)[[:space:]]' || true
        exit 1
    fi
fi

# --------------------------------------------------
# 6. Create directories and back up configuration
# --------------------------------------------------

echo
echo "[6/10] Creating Kafka directories..."

mkdir -p "$KAFKA_CONFIG"
mkdir -p "$KAFKA_DATA"
mkdir -p /var/log/kafka

# Protect existing static-quorum clusters.
if [[ -f "$KAFKA_DATA/meta.properties" ]] &&
   grep -qE '^[[:space:]]*controller\.quorum\.voters[[:space:]]*=' \
   "$KAFKA_HOME/config/server.properties" 2>/dev/null; then

    echo "ERROR: Existing storage appears to use static KRaft quorum."
    echo "This script will not automatically convert an existing cluster."
    echo "Back up your data and plan a supported migration first."
    exit 1
fi

# Never format an unexplained non-empty data directory.
if [[ ! -f "$KAFKA_DATA/meta.properties" ]] &&
   [[ -n "$(find "$KAFKA_DATA" -mindepth 1 -print -quit)" ]]; then

    echo "ERROR: Kafka data directory is not empty but has no meta.properties."
    echo "Inspect the data directory before continuing."
    exit 1
fi

if [[ -f "$KAFKA_HOME/config/server.properties" ]]; then

    BACKUP_FILE="$KAFKA_HOME/config/server.properties.backup.$(date +%Y%m%d%H%M%S)"

    cp -a "$KAFKA_HOME/config/server.properties" "$BACKUP_FILE"

    echo "Configuration backup: $BACKUP_FILE"

fi

# --------------------------------------------------
# 7. Configure KRaft Dynamic Quorum
# --------------------------------------------------

echo
echo "[7/10] Configuring Kafka KRaft Dynamic Quorum..."

cat > "$KAFKA_HOME/config/server.properties" <<EOF
# Apache Kafka KRaft Configuration
# Single-node Dynamic Quorum
# No ZooKeeper

process.roles=broker,controller
node.id=1

# Dynamic quorum configuration
controller.quorum.bootstrap.servers=localhost:9093

# Network listeners
listeners=PLAINTEXT://0.0.0.0:9092,CONTROLLER://localhost:9093

advertised.listeners=PLAINTEXT://localhost:9092

listener.security.protocol.map=CONTROLLER:PLAINTEXT,PLAINTEXT:PLAINTEXT

controller.listener.names=CONTROLLER
inter.broker.listener.name=PLAINTEXT

# Network performance
num.network.threads=3
num.io.threads=8

socket.send.buffer.bytes=102400
socket.receive.buffer.bytes=102400
socket.request.max.bytes=104857600

# Kafka storage
log.dirs=$KAFKA_DATA

# Topic defaults
num.partitions=1
default.replication.factor=1
min.insync.replicas=1

# Internal topic replication
offsets.topic.replication.factor=1
transaction.state.log.replication.factor=1
transaction.state.log.min.isr=1

group.initial.rebalance.delay.ms=0

# Log retention
log.retention.hours=168
log.segment.bytes=1073741824
log.retention.check.interval.ms=300000
EOF

# --------------------------------------------------
# 8. Initialize KRaft storage
# --------------------------------------------------

echo
echo "[8/10] Initializing Kafka storage..."

if [[ ! -f "$CLUSTER_ID_FILE" ]]; then

    echo "Generating Kafka cluster ID..."

    "$KAFKA_HOME/bin/kafka-storage.sh" random-uuid \
        > "$CLUSTER_ID_FILE"

fi

KAFKA_CLUSTER_ID="$(tr -d '[:space:]' < "$CLUSTER_ID_FILE")"

if [[ -f "$KAFKA_DATA/meta.properties" ]]; then

    echo "Existing Kafka storage detected."
    echo "Skipping storage formatting."

else

    echo "Formatting new Kafka storage using standalone mode..."

    "$KAFKA_HOME/bin/kafka-storage.sh" format \
        --standalone \
        --cluster-id "$KAFKA_CLUSTER_ID" \
        --config "$KAFKA_HOME/config/server.properties"

fi

# --------------------------------------------------
# 9. Set permissions
# --------------------------------------------------

echo
echo "[9/10] Setting Kafka permissions..."

chown -R "$KAFKA_USER:$KAFKA_GROUP" "$KAFKA_HOME"
chown -R "$KAFKA_USER:$KAFKA_GROUP" "$KAFKA_DATA"
chown -R "$KAFKA_USER:$KAFKA_GROUP" /var/log/kafka

chmod 755 "$KAFKA_HOME"
chmod 755 "$KAFKA_HOME/bin"

# --------------------------------------------------
# 10. Create systemd service
# --------------------------------------------------

echo
echo "[10/10] Creating Kafka systemd service..."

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

Restart=on-failure
RestartSec=10

TimeoutStartSec=180
TimeoutStopSec=180

LimitNOFILE=100000

[Install]
WantedBy=multi-user.target
EOF

# --------------------------------------------------
# Enable and start Kafka
# --------------------------------------------------

echo
echo "Enabling Kafka service..."

systemctl daemon-reload

systemctl enable kafka.service

echo "Starting Kafka..."

systemctl restart kafka.service

sleep 5

# --------------------------------------------------
# Verify installation
# --------------------------------------------------

echo
echo "=========================================="
echo " Kafka Installation Results"
echo "=========================================="

echo
echo "Kafka version:"
"$KAFKA_HOME/bin/kafka-topics.sh" --version

echo
echo "Java:"
java -version

echo
echo "Kafka service:"
systemctl --no-pager status kafka.service || true

echo
echo "Kafka cluster ID:"
echo "$KAFKA_CLUSTER_ID"

echo
echo "Kafka directory: $KAFKA_HOME"
echo "Kafka data:      $KAFKA_DATA"
echo "Java home:       $JAVA_HOME"
echo "Broker address:  localhost:9092"

echo
echo "=========================================="
echo " Installation completed!"
echo "=========================================="

echo
echo "Useful commands:"
echo
echo "Start:   sudo systemctl start kafka"
echo "Stop:    sudo systemctl stop kafka"
echo "Restart: sudo systemctl restart kafka"
echo "Status:  sudo systemctl status kafka"
echo "Logs:    sudo journalctl -u kafka -f"
echo "Topics:  $KAFKA_HOME/bin/kafka-topics.sh --bootstrap-server localhost:9092 --list"
echo
```