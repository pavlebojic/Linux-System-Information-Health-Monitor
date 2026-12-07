# My-First-DevOps-Project

# Linux System Information & Health Monitor

Project Overview

Linux System Information & Health Monitor is a Bash-based tool designed to collect and display essential information about the hardware and operating environment on which it runs.

The script monitors various system resources, including CPU usage, RAM and swap memory, disk space, network connectivity, and running processes. It also performs basic system health checks and verifies the availability of required system dependencies.

Monitored Resources

System Information – Hostname, operating system, kernel version, current user, and uptime.

CPU Monitoring – CPU model, architecture, core count, and usage.

Memory Monitoring – RAM and swap usage.

Disk Monitoring – Filesystem storage utilization.

Network Monitoring – Network interfaces, IP address, gateway, DNS, and internet connectivity.

Process Monitoring – Running, sleeping, and stopped processes, including top CPU and memory consumers.

System Health Checks – Basic resource threshold monitoring and status reporting.

Dependency Checks – Verification of required system commands.

Project Motivation

This project was created as a practical learning exercise to develop Linux administration and Bash scripting skills through hands-on experience with system monitoring, resource management, command-line utilities, and automation.


##Technologies Used

Programming & Scripting

Bash – Main scripting language used to develop the system monitoring tool.

GNU Awk (gawk) – Used for text processing, data extraction, and numerical calculations.

Operating System & Filesystem

Linux (CachyOS) – Development and execution environment.

/proc filesystem – Used to retrieve CPU statistics and system information.

/sys filesystem – Used to inspect network interface properties.

Linux System Utilities

Coreutils – Utilities such as cut, head, wc, and whoami.

iproute2 – Network interface and routing information.

procps-ng – Process and memory monitoring utilities.

util-linux – System information utilities such as lscpu.

Version Control

Git – Source code version control.

GitHub – Remote repository hosting and project management.


#### Requirements

### System Requirements
- A Linux-based operating system.
- Bash 5.0 or newer.
- Access to standard Linux system utilities.
- Network connectivity for internet availability checks.

### Required Dependencies

The following system utilities are required:

| Utility | Package (Arch Linux) | Purpose |
|---|---|---|
| `awk` | gawk | Data processing and calculations |
| `ip` | iproute2 | Network monitoring |
| `ps`, `free` | procps-ng | Process and memory monitoring |
| `ping` | iputils | Network connectivity checks |
| `lscpu` | util-linux | CPU information |
| `resolvectl` | systemd | DNS information |
| Standard utilities | coreutils, grep | Text processing and system information |

**Note:** The project is developed and tested on CachyOS Linux. Package names may differ across Linux distributions.
