#!/bin/bash

#-----------------------------------
#       System Iidentity
#-----------------------------------

echo "==== Sysytem Identity ===="
echo "Current user: $(whoami)"
echo "Hostname:     $(hostname)" # $hostname print the device network name
echo "Date/time:    $(date)"     # $print the current date and time

#-----------------------------------
#         Uptime
#-----------------------------------

echo "==== Uptime ===="
echo "uptime: $(uptime | sed 's/. *up //; s/ , [0-9]* users. *//')"    #uptime shows how long the system has been running
                                                                       #sed is a stream line editor to modify text.
#-------------------------------------
#         Mempry
#-------------------------------------

MEM_TOTAL=$(sysctl -n hw.memsize)
MEM_TOTAL=$((MEM_TOTAL / 1024 / 1024))
MEM_FREE=$(vm_stat | awk '/free/ {print $3}' | sed 's/\.//') # mac version is completely different from windows.
PAGE_SIZE=$(vm_stat | head -n 1 | awk '{print $8}')
MEM_FREE=$((MEM_FREE * PAGE_SIZE / 1024 / 1024))
MEM_USED=$((MEM_TOTAL - MEM_FREE))

echo "Total: $MEM_TOTAL"
echo "Used:  $MEM_USED"
echo "Free:  $MEM_FREE"

#------------------------------------
#           Disk Usage
#------------------------------------
echo "==== Disk Usage ===="

disk_total=$(df -h / | awk 'NR==2 {print $2}')  #df=disk free
disk_used=$(df -h / | awk 'NR==2 {print $3}')   # -h = human readable converts value KB/MB/GB 
disk_free=$(df -h / | awk 'NR==2 {print $4}')

echo "Total disk space: $disk_total"
echo "Used disk space:  $disk_used"
echo "free disk space:  $disk_free"

#----------------------------------------
#            Running Processes           
#----------------------------------------
echo "==== Running processes ===="

TOTAL_PROCS=$(ps aux | wc -l)                 # ps aux=show all running processes, wc -l= count how many line process
echo "Total running processes: $TOTAL_PROCS"
echo "Top 5 memory-consuming processes"
ps aux | sort -nrk 4 | head -n 6               #   head -n 6 = means show only header + fist 5 processes