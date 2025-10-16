

# File to store login logs
LOG_FILE="$HOME/user_login_log.csv"

# Color codes for output
GREEN="\033[0;32m"
CYAN="\033[0;36m"
YELLOW="\033[1;33m"
RED="\033[0;31m"
RESET="\033[0m"

# Create log file with header if it doesn't exist
if [ ! -f "$LOG_FILE" ]; then
    echo "Timestamp,User_ID" > "$LOG_FILE"
fi



# 🟦 View recent logins
view_logs() {
    echo -e "${CYAN}📜 Recent logins:${RESET}"
    tail -n 10 "$LOG_FILE" | column -t -s,
    LOG_COUNT=$(($(wc -l < "$LOG_FILE") - 1))
    echo -e "\n${YELLOW}Total logins recorded: $LOG_COUNT${RESET}"
    exit 0
}

# 🟩 View statistics by user
view_stats() {
    echo -e "${CYAN}📊 Login counts by user:${RESET}\n"
    tail -n +2 "$LOG_FILE" | cut -d',' -f2 | sort | uniq -c | sort -nr | awk '{print "User: " $2 " → " $1 " logins"}'
    echo ""
    exit 0
}

log_user_login() {
    USER_ID="$1"
    TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

    echo "$TIMESTAMP,$USER_ID" >> "$LOG_FILE"
    echo -e "${GREEN}[LOGGED] User '$USER_ID' logged in at $TIMESTAMP${RESET}"
    LOG_COUNT=$(($(wc -l < "$LOG_FILE") - 1))
    echo -e "${YELLOW}Total logins recorded so far: $LOG_COUNT${RESET}"
}


case "$1" in
    view)
        view_logs
        ;;
    stats)
        view_stats
        ;;
    "")
        echo -e "${RED}Usage:${RESET}"
        echo "  $0 <user_id>   → Log a user login"
        echo "  $0 view        → View recent logs"
        echo "  $0 stats       → View login statistics"
        exit 1
        ;;
    *)
        log_user_login "$1"
        ;;
esac

