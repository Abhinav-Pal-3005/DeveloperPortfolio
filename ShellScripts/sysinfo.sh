#!/usr/bin/env bash
# sysinfo.sh — System Information Report
# Author: Abhinav Pal (Roll No. 2601010114)
# Course: CSE103 — Developer Ecosystem Portfolio
# Usage:  ./ShellScripts/sysinfo.sh

set -u

STUDENT_NAME="Abhinav Pal"
ROLL_NUMBER="2601010114"

line() {
  printf '%s\n' "------------------------------------------------------------"
}

cpu_model() {
  if command -v lscpu >/dev/null 2>&1; then
    lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}'
  elif command -v sysctl >/dev/null 2>&1; then
    sysctl -n machdep.cpu.brand_string 2>/dev/null || echo "Unknown CPU"
  else
    echo "Unknown CPU"
  fi
}

cpu_cores() {
  if command -v nproc >/dev/null 2>&1; then
    nproc
  elif command -v sysctl >/dev/null 2>&1; then
    sysctl -n hw.ncpu 2>/dev/null || echo "Unknown"
  else
    echo "Unknown"
  fi
}

memory_report() {
  if command -v free >/dev/null 2>&1; then
    free -h | awk 'NR == 1 || /^Mem:/'
  elif command -v vm_stat >/dev/null 2>&1; then
    local total_bytes page_size free_pages inactive_pages spec_pages purge_pages
    local avail_bytes used_bytes
    total_bytes=$(sysctl -n hw.memsize)
    page_size=$(vm_stat | awk -F'[()]' '/page size of/ {gsub(/[^0-9]/, "", $2); print $2}')
    free_pages=$(vm_stat | awk '/Pages free:/ {gsub(/\./, "", $3); print $3}')
    inactive_pages=$(vm_stat | awk '/Pages inactive:/ {gsub(/\./, "", $3); print $3}')
    spec_pages=$(vm_stat | awk '/Pages speculative:/ {gsub(/\./, "", $3); print $3}')
    purge_pages=$(vm_stat | awk '/Pages purgeable:/ {gsub(/\./, "", $3); print $3}')
    avail_bytes=$(( (free_pages + inactive_pages + spec_pages + purge_pages) * page_size ))
    used_bytes=$(( total_bytes - avail_bytes ))
    awk -v t="$total_bytes" -v u="$used_bytes" -v a="$avail_bytes" 'BEGIN {
      printf "%-10s %10s %10s %10s %12s\n", "", "total", "used", "free", "available"
      printf "%-10s %9.1fG %9.1fG %9.1fG %11.1fG\n", "Mem:", t / 1073741824, u / 1073741824, a / 1073741824, a / 1073741824
    }'
  else
    echo "Memory information is unavailable on this system."
  fi
}

top_processes() {
  printf '%-6s %-8s %s\n' "CPU%" "PID" "COMMAND"
  if [ "$(uname -s)" = "Darwin" ]; then
    ps -Ao pcpu,pid,comm -r | head -4 | tail -3
  else
    ps -eo pcpu,pid,comm --sort=-pcpu | head -4 | tail -3
  fi
}

line
printf 'SYSTEM INFORMATION REPORT\n'
printf 'Student : %s\n' "$STUDENT_NAME"
printf 'Roll No : %s\n' "$ROLL_NUMBER"
printf 'Date    : %s\n' "$(date '+%d %B %Y, %H:%M:%S %Z')"
printf 'Host    : %s (%s)\n' "$(hostname)" "$(uname -s)"
line
printf 'CPU MODEL\n'
cpu_model
printf 'CPU CORES: %s\n' "$(cpu_cores)"
line
printf 'MEMORY USAGE\n'
memory_report
line
printf 'TOP 3 PROCESSES BY CPU USAGE\n'
top_processes
line
printf 'Report generated successfully.\n'
line
