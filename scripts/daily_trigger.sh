#!/bin/bash
# =============================================================================
# Daily Evolution Scan Trigger
# =============================================================================
# Sends a trigger message to your agent via messaging platform API.
# Configure as a cron job: 0 9 * * * /path/to/daily_trigger.sh
#
# Prerequisites:
#   - Set environment variables (see below)
#   - Ensure curl is available
#   - Ensure the agent service is running
# =============================================================================

set -euo pipefail

# --- Configuration (set these as environment variables) ---
# For Feishu/Lark:
#   FEISHU_APP_ID       - Your Feishu app ID
#   FEISHU_APP_SECRET   - Your Feishu app secret
#   EVOLUTION_CHAT_ID   - The chat ID where your agent listens
#
# For Telegram:
#   TELEGRAM_BOT_TOKEN  - Your bot token
#   TELEGRAM_CHAT_ID    - The chat ID to send to
#
# For other platforms: adapt the send_message function below.

PLATFORM="${EVOLUTION_PLATFORM:-feishu}"  # feishu | telegram | custom

# --- Day-of-week keyword rotation ---
DOW=$(date +%u)  # 1=Monday, 7=Sunday

case $DOW in
    1) FOCUS="skill best practice" ;;
    2) FOCUS="workflow automation" ;;
    3) FOCUS="prompt engineering tips" ;;
    4) FOCUS="agent self-improvement" ;;
    5) FOCUS="integration tips" ;;
    6) FOCUS="automation life hacks" ;;
    7) FOCUS="creative AI use cases" ;;
esac

TRIGGER_MSG="Start daily evolution scan. Today's focus: ${FOCUS}"

# --- Feishu sender ---
send_feishu() {
    if [ -z "${FEISHU_APP_ID:-}" ] || [ -z "${FEISHU_APP_SECRET:-}" ] || [ -z "${EVOLUTION_CHAT_ID:-}" ]; then
        echo "ERROR: FEISHU_APP_ID, FEISHU_APP_SECRET, and EVOLUTION_CHAT_ID must be set"
        exit 1
    fi

    # Get tenant access token
    TOKEN_RESPONSE=$(curl -s -X POST "https://open.feishu.cn/open-apis/auth/v3/tenant_access_token/internal" \
        -H "Content-Type: application/json" \
        -d "{\"app_id\":\"${FEISHU_APP_ID}\",\"app_secret\":\"${FEISHU_APP_SECRET}\"}")

    TOKEN=$(echo "$TOKEN_RESPONSE" | grep -o '"tenant_access_token":"[^"]*"' | cut -d'"' -f4)

    if [ -z "$TOKEN" ]; then
        echo "ERROR: Failed to get Feishu access token"
        echo "$TOKEN_RESPONSE"
        exit 1
    fi

    # Send message
    RESPONSE=$(curl -s -X POST "https://open.feishu.cn/open-apis/im/v1/messages?receive_id_type=chat_id" \
        -H "Authorization: Bearer ${TOKEN}" \
        -H "Content-Type: application/json" \
        -d "{
            \"receive_id\": \"${EVOLUTION_CHAT_ID}\",
            \"msg_type\": \"text\",
            \"content\": \"{\\\"text\\\":\\\"${TRIGGER_MSG}\\\"}\"
        }")

    echo "$(date '+%Y-%m-%d %H:%M:%S') Feishu trigger sent: ${TRIGGER_MSG}"
    echo "Response: ${RESPONSE}"
}

# --- Telegram sender ---
send_telegram() {
    if [ -z "${TELEGRAM_BOT_TOKEN:-}" ] || [ -z "${TELEGRAM_CHAT_ID:-}" ]; then
        echo "ERROR: TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID must be set"
        exit 1
    fi

    RESPONSE=$(curl -s -X POST "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
        -H "Content-Type: application/json" \
        -d "{
            \"chat_id\": \"${TELEGRAM_CHAT_ID}\",
            \"text\": \"${TRIGGER_MSG}\"
        }")

    echo "$(date '+%Y-%m-%d %H:%M:%S') Telegram trigger sent: ${TRIGGER_MSG}"
    echo "Response: ${RESPONSE}"
}

# --- Main ---
case $PLATFORM in
    feishu)   send_feishu ;;
    telegram) send_telegram ;;
    *)
        echo "ERROR: Unknown platform '${PLATFORM}'. Set EVOLUTION_PLATFORM to 'feishu' or 'telegram'."
        exit 1
        ;;
esac
