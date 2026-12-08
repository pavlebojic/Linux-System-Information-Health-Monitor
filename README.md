# Linux System Information & Health Monitor

A Bash-based system monitoring tool that collects and displays essential Linux system information, resource usage, network connectivity, running processes, and basic system health indicators.

This project was developed as a hands-on learning exercise in Linux system administration, Bash scripting, and DevOps fundamentals.

## Features

The script provides the following monitoring capabilities:

### 1. System Information
- Hostname
- Operating system
- Kernel version
- Current user
- System uptime

### 2. CPU Monitoring
- CPU model
- CPU architecture
- Number of CPU cores
- System load average (1, 5, and 15 minutes)

### 3. Memory & Swap Monitoring
- Total RAM
- Used and available RAM
- Free RAM
- RAM usage percentage
- Total and used swap
- Swap usage percentage

### 4. Disk Monitoring
- Filesystem information
- Mount point
- Total disk space
- Used and available space
- Disk usage percentage

### 5. Network Monitoring
- Active network interface detection
- Interface type (Ethernet/Wi-Fi)
- Local IPv4 address
- Default gateway
- DNS server
- Internet connectivity check

### 6. Process Monitoring
- Total number of processes
- Running processes
- Stopped processes
- Top 5 CPU-consuming processes
- Top 5 memory-consuming processes

### 7. System Health Checks
The script evaluates basic system health indicators and assigns a status:

- `HEALTHY` – resource usage is within the configured threshold.
- `WARNING` – resource usage exceeds the configured warning threshold.
- `CRITICAL` – a critical condition has been detected.
- `UNKNOWN` – a health status cannot be determined.

### 8. Dependency Check
Checks whether the required system commands are available before relying on them.

## Technologies Used

- **Bash** – scripting and automation
- **Linux CLI** – system administration and monitoring
- **AWK** – text processing and calculations
- **procfs** – retrieving kernel and system information
- **ShellCheck** – static analysis and script quality
- **Git & GitHub** – version control and project management

## Requirements

The script is designed for Linux systems and requires Bash 4.0 or newer.

Required commands:

- `lscpu`
- `free`
- `df`
- `ip`
- `ps`
- `awk`
- `ping`
- `resolvectl`

On CachyOS and other Arch-based distributions, these commands are provided by packages such as `util-linux`, `procps-ng`, `coreutils`, `iproute2`, `gawk`, `iputils`, and `systemd`.

## Installation & Usage

Clone the repository:

```bash
git clone https://github.com/paylebojic/My-First-DevOps-Project.git
```

Navigate to the project directory:

```bash
cd My-First-DevOps-Project
```

Make the script executable:

```bash
chmod +x system-monitor.sh
```

Run the monitoring script:

```bash
./system-monitor.sh
```

Alternatively, run it directly with Bash:

```bash
bash system-monitor.sh
```

## Code Validation

Validate Bash syntax:

```bash
bash -n system-monitor.sh
```

Run ShellCheck:

```bash
shellcheck system-monitor.sh
```

## Project Structure

```text
linux-system-monitor/
│
├── docs/
│
├── reports/
│
├── system-monitor.sh
│
└── README.md
```

## Learning Objectives

Through this project, I practiced:

- Working with the Linux command line.
- Understanding Linux system resources and processes.
- Writing Bash scripts using variables, conditionals, loops, and functions.
- Collecting system information through Linux utilities and `/proc`.
- Processing command output using AWK.
- Detecting network interfaces dynamically.
- Implementing basic health checks and status reporting.
- Debugging and validating scripts using ShellCheck.
- Managing projects with Git and GitHub.

## Future Improvements

Planned features and improvements:

- Logging monitoring results to files.
- Generating timestamped system reports.
- Configurable CPU, RAM, and disk usage thresholds.
- Historical monitoring and resource usage tracking.
- Automated periodic monitoring.
- Improved error handling and support for different Linux distributions.

## Screenshots

### System Overview
![System Overview](docs/screenshots/system-overview.png)

### Network and Process Monitoring
![Network and Processes](docs/screenshots/network-processes.png)

### System Health Checks
![System Health](docs/screenshots/system-health.png)

## Project Status

**Version:** 0.1.0 – Initial Development

This project is actively being developed as part of my journey toward Linux System Administration and DevOps engineering.

---

**Author:** GitHub – [@paylebojic](https://github.com/paylebojic)
