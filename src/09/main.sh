#!/bin/bash

OUTPUT_FILE="/var/www/html/metrics.prom"

while true; do
    # ===== CPU =====
    CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | sed 's/,/./')
    CPU_USAGE=$(echo "100 - $CPU_IDLE" | bc)

    # ===== RAM =====
    MEM_TOTAL=$(grep MemTotal /proc/meminfo | awk '{print $2}')
    MEM_AVAILABLE=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
    MEM_USED=$(echo "$MEM_TOTAL - $MEM_AVAILABLE" | bc)

    # ===== Disk (root /) =====
    DISK_TOTAL=$(df -B1 / | tail -1 | awk '{print $2}')
    DISK_USED=$(df -B1 / | tail -1 | awk '{print $3}')
    DISK_AVAILABLE=$(df -B1 / | tail -1 | awk '{print $4}')

    # ===== Формирование Prometheus файла =====
    cat <<EOF > $OUTPUT_FILE
# HELP system_cpu_usage_percent CPU usage in percent
# TYPE system_cpu_usage_percent gauge
system_cpu_usage_percent $CPU_USAGE

# HELP system_memory_total_bytes Total system memory in bytes
# TYPE system_memory_total_bytes gauge
system_memory_total_bytes $(($MEM_TOTAL * 1024))

# HELP system_memory_used_bytes Used system memory in bytes
# TYPE system_memory_used_bytes gauge
system_memory_used_bytes $(($MEM_USED * 1024))

# HELP system_disk_total_bytes Total disk size in bytes
# TYPE system_disk_total_bytes gauge
system_disk_total_bytes $DISK_TOTAL

# HELP system_disk_used_bytes Used disk size in bytes
# TYPE system_disk_used_bytes gauge
system_disk_used_bytes $DISK_USED

# HELP system_disk_available_bytes Available disk size in bytes
# TYPE system_disk_available_bytes gauge
system_disk_available_bytes $DISK_AVAILABLE
EOF

    sleep 3
done
