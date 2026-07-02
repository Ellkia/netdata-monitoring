# Netdata Monitoring

Project: https://roadmap.sh/projects/simple-monitoring-dashboard

## Description
Setting up a basic monitoring dashboard using Netdata on a Linux server (GCP, Ubuntu 22.04 LTS).
Includes CPU, memory, disk I/O, network and Nginx monitoring, plus automated scripts.

## Requirements
- Remote Linux server with SSH access
- Nginx installed and running
- curl installed

## Installation

### 1. Run the setup script
```bash
bash setup.sh
```

This will:
- Install Netdata
- Configure Nginx monitoring
- Set up a custom CPU alert (warning > 80%, critical > 90%)
- Restart Netdata

### 2. Access the dashboard
Use an SSH tunnel to access the dashboard securely:
```bash
ssh -L 19999:localhost:19999 your-server
```

Then open your browser at: http://localhost:19999

## Scripts

### setup.sh
Installs and configures Netdata on a fresh Ubuntu 22.04 server.
```bash
bash setup.sh
```

### test_dashboard.sh
Puts load on the system to test the monitoring dashboard.
Runs 4 tests: CPU stress, memory stress, disk I/O and HTTP requests.
```bash
bash test_dashboard.sh
```

### cleanup.sh
Removes Netdata and all its configuration files.
```bash
bash cleanup.sh
```

## Monitoring Configuration

### Nginx monitoring
Netdata monitors Nginx via the `stub_status` module.
Configuration in `/etc/netdata/go.d/nginx.conf`.

### Custom CPU Alert
- WARNING: CPU usage > 80% for 1 minute
- CRITICAL: CPU usage > 90% for 1 minute
Configuration in `/etc/netdata/health.d/cpu_custom.conf`.

## Key Learnings
- How to install and configure Netdata
- Real-time system monitoring (CPU, RAM, disk, network)
- SSH tunneling to access services securely without exposing ports
- Nginx monitoring via stub_status
- Custom alerts in Netdata
- Shell scripting for DevOps automation (setup, test, cleanup)
