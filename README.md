# Polymarket Relayer Monitor

## Requirements

* Ubuntu 22.04+ (or compatible Linux distribution)
* Docker
* Python 3.10+
* PostgreSQL 16 running in Docker

## Installation

### 1. Install Docker

```bash
sudo apt update

curl -fsSL https://get.docker.com | sudo sh

sudo usermod -aG docker $USER
newgrp docker
```

Verify the installation:

```bash
docker --version
```

### 2. Create the PostgreSQL Database

Create a persistent Docker volume:

```bash
docker volume create postgres-data
```

Start PostgreSQL:

```bash
docker run -d \
  --name polymarket-db \
  --restart unless-stopped \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=polymarket \
  -v postgres-data:/var/lib/postgresql/data \
  -p 127.0.0.1:5432:5432 \
  postgres:16
```

### 3. Import the Database Schema

Copy the schema file into the container:

```bash
docker cp schema.sql polymarket-db:/schema.sql
```

Import the schema:

```bash
docker exec -it polymarket-db \
  psql -U postgres -d polymarket \
  -f /schema.sql
```

Verify that the required tables were created:

```bash
docker exec -it polymarket-db \
  psql -U postgres -d polymarket \
  -c "\dt"
```

Expected tables:

* blocks
* transactions
* daily_stats
* monitor_state
* relayer_summary_7d
* relayer_summary_24h
* relayer_summary_30d

### 4. Create a Python Virtual Environment

```bash
sudo apt update
sudo apt install -y python3-venv

python3 -m venv venv
source venv/bin/activate
```

### 5. Install Dependencies

```bash
pip install requests psycopg2-binary web3 python-dotenv
```

### 6. Run the Monitor

```bash
python3 monitor.py
```
# Running as a systemd Service

Create the service file:

```bash
sudo nano /etc/systemd/system/monitor.service
```

Example configuration:

```ini
[Unit]
Description=Polymarket Monitor
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=root
WorkingDirectory=/path/to/project
ExecStart=/path/to/project/venv/bin/python /path/to/project/monitor.py
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

Reload systemd:

```bash
sudo systemctl daemon-reload
```

Enable the service at boot:

```bash
sudo systemctl enable monitor
```

Start the service:

```bash
sudo systemctl start monitor
```

Check service status:

```bash
sudo systemctl status monitor
```

View logs:

```bash
sudo journalctl -u monitor -f
```

## Database Configuration

The default PostgreSQL connection settings are:

```python
DB_CONFIG = {
    "host": "localhost",
    "port": 5432,
    "database": "polymarket",
    "user": "postgres",
    "password": "postgres"
}
```

If you change the PostgreSQL credentials, update the configuration accordingly.

## Verifying the Database

Connect to PostgreSQL:

```bash
docker exec -it polymarket-db psql -U postgres -d polymarket
```

List all tables:

```sql
\dt
```

## Stopping and Starting PostgreSQL

Stop:

```bash
docker stop polymarket-db
```

Start:

```bash
docker start polymarket-db
```

View logs:

```bash
docker logs -f polymarket-db
```
