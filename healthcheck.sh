#!/bin/bash
# System Health Check Script
# Generates CPU, Memory, and Disk usage report

OUTPUT="health_report.html"

{
echo "<html><head><title>System Health Report</title></head><body>"
echo "<h2>System Health Report - $(date)</h2>"

echo "<h3>CPU Usage</h3><pre>"
mpstat 1 1
echo "</pre>"

echo "<h3>Memory Usage</h3><pre>"
free -h
echo "</pre>"

echo "<h3>Disk Usage</h3><pre>"
df -hT
echo "</pre>"

echo "</body></html>"
} > $OUTPUT

echo "Report generated at $OUTPUT"
