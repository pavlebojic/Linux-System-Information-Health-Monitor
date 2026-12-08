#!/bin/bash

# Logging configuration
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_FILE="reports/system-report-$TIMESTAMP.log"

mkdir -p reports
exec > >(tee "$REPORT_FILE") 2>&1


# Logging function
# Logging function
log_message() {

    # Check required arguments
    if [[ $# -lt 2 ]]; then
        echo "ERROR: log_message requires a level and a message" >&2
        return 1
    fi

    # Validate log level
    case "$1" in
        INFO|WARNING|ERROR)
            ;;
        *)
            echo "ERROR: Invalid log level: $1" >&2
            return 1
            ;;
    esac

    # Print formatted log message
    echo "$(date +"%Y-%m-%d %H:%M:%S") [$1] $2"
}

log_message "INFO" "System monitoring started"

# Linux System Information & Health Monitor
# Project 01 - DevOps Learning Portfolio

echo "=================================="
echo "       LINUX SYSTEM MONITOR"
echo "=================================="

echo ""
echo "System information"
echo "__________________________________"
echo ""

echo "Hostname: $(hostname)"
echo "OS: $(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f 2)"
echo "Kernel: $(uname -r)"
echo "Current User: $(whoami)"
echo "Uptime: $(uptime -p)"

echo ""
echo "=================================="
echo "          CPU MONITORING"
echo "=================================="
echo""

echo "CPU Model: $(lscpu | grep "Model name" | cut -d ':' -f 2 | xargs)"
echo "CPU Architecture: $(uname -m)"
echo "CPU Cores: $(lscpu| grep "Core(s) per socket:" | cut -d ":" -f 2| xargs)"
read -r LOAD_1 LOAD_5 LOAD_15 < <(awk '{print $1, $2, $3}' /proc/loadavg)
echo "CPU Load Average:"
echo "1 minute: $LOAD_1"
echo "5 minutes: $LOAD_5"
echo "15 minutes: $LOAD_15"

echo ""
echo "=================================="
echo "        Memory MONITORING"
echo "=================================="
echo""

echo "Total RAM: $(free -h | awk '/^Mem:/ {print $2}')"
echo "Used RAM: $(free -h | awk '/^Mem:/ {print $3}')"
echo "Available RAM: $(free -h | awk '/^Mem:/ {print $7}')"
echo "Free RAM: $(free -h | awk '/^Mem:/ {print $4}')"
TOTAL_RAM=$(free -b | awk '/^Mem:/ {print $2}')
USED_RAM=$(free -b | awk '/^Mem:/ {print $3}')
RAM_USAGE=$(awk -v USED="$USED_RAM" -v TOTAL="$TOTAL_RAM" 'BEGIN { printf "%.2f", (USED / TOTAL) * 100 }')
echo "RAM Usage: ${RAM_USAGE}%"
echo""
echo "Swap Total: $(free -h | awk '/^Swap:/ {print $2}')"
echo "Swap Used: $(free -h | awk '/^Swap:/ {print $3}')"
echo "Swap Free: $(free -h | awk '/^Swap:/ {print $4}')"
TOTAL_SWAP=$(free -b | awk '/^Swap:/ {print $2}')
USED_SWAP=$(free -b | awk '/^Swap:/ {print $3}')
if [ "$TOTAL_SWAP" -eq 0 ]; then
	SWAP_USAGE=0.00
else
	SWAP_USAGE=$(awk -v SWAPU="$USED_SWAP" -v SWAPT="$TOTAL_SWAP" 'BEGIN { printf "%.2f", (SWAPU / SWAPT) * 100 }')
fi
echo "SWAP Usage: ${SWAP_USAGE}%"

echo ""
echo "=================================="
echo "         Disk MONITORING"
echo "=================================="
echo""

echo "Filesystem: $(df -h | awk 'NR == 2 {print $1}')"
echo "Mount Point: $(df -h | awk 'NR == 2 {print $6}')"
echo "Total Space: $(df -h | awk 'NR == 2 {print $2}')"
echo "Used Space: $(df -h | awk 'NR == 2 {print $3}')"
echo "Available Space: $(df -h | awk 'NR == 2 {print $4}')"
echo "Disk Usage: $(df -h | awk 'NR == 2 {print $5}')"

echo ""
echo "=================================="
echo "       Network MONITORING"
echo "=================================="
echo ""

ACTIVE_INTERFACE=$(ip route show default | awk '
{
    interface = ""
    metric = 0

    for (i = 1; i <= NF; i++) {
        if ($i == "dev")
            interface = $(i+1)

        if ($i == "metric")
            metric = $(i+1)
    }

    if (interface != "" && (NR == 1 || metric < lowest)) {
        lowest = metric
        best_interface = interface
    }
}
END {
    print best_interface
}')
if [[ -z "$ACTIVE_INTERFACE" ]]; then
    INTERNET_RESULT="N/A"
elif ping -c 1 -W 2 1.1.1.1 > /dev/null 2>&1; then
    INTERNET_RESULT="Connected"
else
    INTERNET_RESULT="Disconnected"
fi



if [[ -z "$ACTIVE_INTERFACE" ]]; then
   	 echo "No Active Interface found"
else
  	 echo "Active Interface: $ACTIVE_INTERFACE"
	if [ -d "/sys/class/net/$ACTIVE_INTERFACE/wireless" ]; then
   		 INTERFACE_TYPE="Wi-Fi"
	else
   		 INTERFACE_TYPE="Ethernet"
	fi
	echo "Interface Type: $INTERFACE_TYPE"
	echo "Local IPv4: $(ip -4 addr show "$ACTIVE_INTERFACE" | awk '/inet / {print $2}')"
	DEFAULT_GATEWAY=$(ip route | awk '/default/ {print $3; exit}')
	echo "Default Gateway: $DEFAULT_GATEWAY"
	DNS_SERVER=$(resolvectl dns "$ACTIVE_INTERFACE" | awk -F': ' '{print $2}')
	echo "DNS Server: $DNS_SERVER"
	
	if [[ -z "$ACTIVE_INTERFACE" ]]; then
		INTERNET_HEALTH="Unknown"
	elif [[ "$INTERNET_RESULT" == "Connected" ]]; then
    		INTERNET_HEALTH="Connected"
	else
    		INTERNET_HEALTH="Disconnected"
	fi
	echo "Internet Connectivity: $INTERNET_HEALTH"
fi


echo ""
echo "=================================="
echo "       Process MONITORING"
echo "=================================="
echo""

echo "Total Processes: $(ps -e --no-headers | wc -l)"
echo "Running Processes: $(ps -e -o stat= | awk '$1 ~ /^R/ {count++} END {print count+0}')"
echo "Stopped Processes: $(ps -e -o stat= | awk '$1 ~ /^T/ {count++} END {print count+0}')" 
echo ""
echo "----------------------------------------"
echo "       TOP 5 CPU CONSUMING PROCESSES"
echo "----------------------------------------"

printf "%-10s %-12s %-8s %s\n" "PID" "USER" "CPU%" "COMMAND"

ps -eo pid,user,%cpu,comm --sort=-%cpu --no-headers | head -n 5 |
while read -r PID USER CPU COMMAND; do
    printf "%-10s %-12s %-8s %s\n" "$PID" "$USER" "$CPU" "$COMMAND"
done

echo ""
echo "----------------------------------------"
echo "      TOP 5 MEMORY CONSUMING PROCESSES"
echo "----------------------------------------"

printf "%-10s %-12s %-8s %s\n" "PID" "USER" "MEM%" "COMMAND"

ps -eo pid,user,%mem,comm --sort=-%mem --no-headers | head -n 5 |
while read -r PID USER MEM COMMAND; do
    printf "%-10s %-12s %-8s %s\n" "$PID" "$USER" "$MEM" "$COMMAND"
done


echo ""
echo "=================================="
echo "      System Health Checks"
echo "=================================="
echo""

read -r TOTAL_1 IDLE_1 < <(
    awk '/^cpu / {
        total = 0
        for (i = 2; i <= 9; i++)
            total += $i

        idle = $5 + $6
        print total, idle
    }' /proc/stat
)
sleep 1

read -r TOTAL_2 IDLE_2 < <(
    awk '/^cpu / {
        total = 0
        for (i = 2; i <= 9; i++)
            total += $i

        idle = $5 + $6
        print total, idle
    }' /proc/stat
)
DELTA_TOTAL=$((TOTAL_2 - TOTAL_1))
DELTA_IDLE=$((IDLE_2 - IDLE_1))

if (( DELTA_TOTAL > 0 )); then
    CPU_USAGE=$(awk -v DI="$DELTA_IDLE" -v DT="$DELTA_TOTAL" 'BEGIN { printf "%.2f", ((DT-DI)/DT)*100 }')
else
    CPU_USAGE="N/A"
fi


if [[ "$CPU_USAGE" == "N/A" ]]; then
    CPU_STATUS="UNKNOWN"
elif awk -v CPU="$CPU_USAGE" 'BEGIN {exit !(CPU > 80)}'; then
    CPU_STATUS="WARNING"
else
    CPU_STATUS="HEALTHY"
fi

TOTAL_RAM=$(free -b | awk '/^Mem:/ {print $2}')
USED_RAM=$(free -b | awk '/^Mem:/ {print $3}')
RAM_USAGE=$(awk -v USED="$USED_RAM" -v TOTAL="$TOTAL_RAM" 'BEGIN { printf "%.2f", (USED / TOTAL) * 100 }')
if awk -v RAM="$RAM_USAGE" 'BEGIN {exit !(RAM > 80)}'; then
    RAM_STATUS="WARNING"
else
    RAM_STATUS="HEALTHY"
fi
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
if awk -v DISK="$DISK_USAGE" 'BEGIN {exit !(DISK > 80)}'; then
    DISK_STATUS="WARNING"
else
    DISK_STATUS="HEALTHY"
fi
TOTAL_SWAP=$(free -b | awk '/^Swap:/ {print $2}')
USED_SWAP=$(free -b | awk '/^Swap:/ {print $3}')
if [ "$TOTAL_SWAP" -eq 0 ]; then
        SWAP_USAGE=0.00
else
        SWAP_USAGE=$(awk -v SWAPU="$USED_SWAP" -v SWAPT="$TOTAL_SWAP" 'BEGIN { printf "%.2f", (SWAPU / SWAPT) * 100 }')
fi

if awk -v SWAP="$SWAP_USAGE" 'BEGIN {exit !(SWAP > 80)}'; then
    SWAP_STATUS="WARNING"
else
    SWAP_STATUS="HEALTHY"
fi

if [[ -z "$ACTIVE_INTERFACE" ]]; then
    INTERNET_STATUS="UNKNOWN"
elif [[ "$INTERNET_RESULT" == "Connected" ]]; then
    INTERNET_STATUS="HEALTHY"
else
    INTERNET_STATUS="CRITICAL"
fi

printf "%-20s %-10s [%s]\n" "CPU Usage:" "$CPU_USAGE%" "$CPU_STATUS"
printf "%-20s %-10s [%s]\n" "RAM Usage:" "$RAM_USAGE%" "$RAM_STATUS"
printf "%-20s %-10s [%s]\n" "Disk Usage:" "$DISK_USAGE%" "$DISK_STATUS"
printf "%-20s %-10s [%s]\n" "Swap Usage:" "$SWAP_USAGE%" "$SWAP_STATUS"
printf "%-20s %-10s [%s]\n" "Internet:" "$INTERNET_RESULT" "$INTERNET_STATUS"

echo ""
echo "=================================="
echo "        Dependency Check"
echo "=================================="
echo""

REQUIRED_COMMANDS=("lscpu" "free" "df" "ip" "ps" "awk" "ping" "resolvectl")

MISSING_COUNT=0

for CMD in "${REQUIRED_COMMANDS[@]}"; do
    if command -v "$CMD" > /dev/null 2>&1; then
        printf "%-15s [%s]\n" "$CMD" "OK"
    else
        printf "%-15s [%s]\n" "$CMD" "MISSING"
	MISSING_COUNT=$((MISSING_COUNT + 1))
    fi
done

echo "----------------------------------------"

if [[ "$MISSING_COUNT" -eq 0 ]]; then
    echo "All required commands are available."
else
    echo "WARNING: $MISSING_COUNT command(s) missing."
fi

if [[ "$MISSING_COUNT" -gt 0 ]]; then
    echo "ERROR: Cannot continue. Missing dependencies."
    exit 1
fi

echo ""
echo "=================================="
echo "   SYSTEM INFORMATION COMPLETE"
echo "=================================="


log_message "INFO" "System monitoring completed"
