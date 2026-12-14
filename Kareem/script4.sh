#!/bin/bash

{
    echo "========== SYSTEM INFORMATION REPORT =========="

    echo -e "\n--- Current User ---"
    whoami

    echo -e "\n--- Current Date and Time ---"
    date

    echo -e "\n--- Hostname ---"
    hostname

    echo -e "\n--- Current Directory ---"
    pwd

    echo -e "\n--- Disk Usage ---"
    df -h

    echo -e "\n--- Memory Usage ---"
    free -h

    echo -e "\n--- Running Processes ---"
    ps aux

    echo -e "\n========== END OF REPORT =========="

} > system_report.txt

echo "System report created successfully!"



cat system_report.txt



