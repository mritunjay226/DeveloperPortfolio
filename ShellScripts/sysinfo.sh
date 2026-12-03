echo "========================================"
echo "Name: <Mritunjay Mishra> | Roll No: <2601730101>"
echo "Date: $(date)"
echo "========================================"

echo -e "\n--- CPU Information ---"
lscpu | grep -E "Model name|^CPU\(s\):"

echo -e "\n--- Memory Usage ---"
free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}'

echo -e "\n--- Top 3 Processes by CPU ---"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo -e "\nReport generated successfully."
EOF
