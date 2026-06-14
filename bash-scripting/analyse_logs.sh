# Find all log files from yesterday
echo "### analysing logs"
echo -e "\n### List of log files updated yersterday ###"
find /home/c7685275/logs -name "*.log" -mtime -1

# Search for ERROR in a log file
echo -e "\n### searching ERROR logs in application logs ###"
grep "ERROR" /home/c7685275/logs/application.log

# Count how many errors are in the file
echo -e "\n### Number of errors found in application logs ###"
grep -c "ERROR" /home/c7685275/logs/application.log

# Find the most recent error
echo -e "\n### The last error from application logs ###"
grep "ERROR" /home/c7685275/logs/application.log | tail -1

# Look for FATAL errors in another log file
echo -e "\n### The FATAL errors from system logs ###"
grep "FATAL" /home/c7685275/logs/system.log

# Count FATAL errors
echo -e "\n### Number of FATAL errors in system logs ###"
grep -c "FATAL" /home/c7685275/logs/system.log
