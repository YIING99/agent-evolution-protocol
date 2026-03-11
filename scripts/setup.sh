#!/bin/bash
# =============================================================================
# Agent Evolution Protocol — Interactive Setup
# =============================================================================
# Guides you through setting up AEP for your agent.
# Run: bash scripts/setup.sh
# =============================================================================

set -euo pipefail

echo "============================================"
echo "  Agent Evolution Protocol — Setup"
echo "============================================"
echo ""

# --- Step 1: Locate workspace ---
read -p "Enter your agent's workspace path (e.g., /root/.openclaw/workspace): " WORKSPACE

if [ ! -d "$WORKSPACE" ]; then
    echo "ERROR: Directory '$WORKSPACE' does not exist."
    exit 1
fi

SOUL_FILE="$WORKSPACE/SOUL.md"

if [ ! -f "$SOUL_FILE" ]; then
    echo "WARNING: SOUL.md not found at $SOUL_FILE"
    read -p "Create it? (y/n): " CREATE_SOUL
    if [ "$CREATE_SOUL" = "y" ]; then
        touch "$SOUL_FILE"
        echo "Created $SOUL_FILE"
    else
        echo "Please create SOUL.md first, then re-run setup."
        exit 1
    fi
fi

# --- Step 2: Backup existing SOUL.md ---
BACKUP="$SOUL_FILE.bak.$(date +%Y%m%d%H%M%S)"
cp "$SOUL_FILE" "$BACKUP"
echo "Backup created: $BACKUP"

# --- Step 3: Append evolution protocol ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE="$SCRIPT_DIR/../templates/SOUL_EVOLUTION_PROTOCOL.md"

if [ ! -f "$TEMPLATE" ]; then
    echo "ERROR: Template not found at $TEMPLATE"
    exit 1
fi

echo ""
echo "Appending evolution protocol to SOUL.md..."
echo "" >> "$SOUL_FILE"
cat "$TEMPLATE" >> "$SOUL_FILE"
echo "Done. Evolution protocol added to $SOUL_FILE"

# --- Step 4: Create evolution log ---
EVOLUTION_LOG="$WORKSPACE/EVOLUTION_LOG.md"
if [ ! -f "$EVOLUTION_LOG" ]; then
    cp "$SCRIPT_DIR/../templates/EVOLUTION_LOG.md" "$EVOLUTION_LOG"
    echo "Created $EVOLUTION_LOG"
fi

# --- Step 5: Storage backend ---
echo ""
echo "Choose your candidate storage backend:"
echo "  1) Local JSON file (zero setup, recommended for testing)"
echo "  2) Feishu Bitable (requires Feishu app)"
echo "  3) Other (Notion, Airtable, etc.)"
read -p "Enter choice (1/2/3): " STORAGE

case $STORAGE in
    1)
        CANDIDATES_FILE="$WORKSPACE/evolution-candidates.json"
        if [ ! -f "$CANDIDATES_FILE" ]; then
            echo '{"candidates":[],"metadata":{"last_scan":null,"total_scans":0,"next_evo_id":1}}' > "$CANDIDATES_FILE"
            echo "Created $CANDIDATES_FILE"
        fi
        echo "Storage: Local JSON at $CANDIDATES_FILE"
        ;;
    2)
        echo ""
        echo "For Feishu setup, see: examples/feishu-setup.md"
        echo "You'll need to create a Bitable with 19 fields matching templates/table-schema.md"
        ;;
    3)
        echo ""
        echo "Adapt the API calls for your platform."
        echo "Schema: templates/table-schema.md"
        ;;
esac

# --- Step 6: Cron setup (optional) ---
echo ""
read -p "Set up daily cron trigger? (y/n): " SETUP_CRON

if [ "$SETUP_CRON" = "y" ]; then
    echo ""
    echo "To set up cron, add this line to your crontab (crontab -e):"
    echo ""
    echo "  0 9 * * * EVOLUTION_PLATFORM=feishu FEISHU_APP_ID=YOUR_APP_ID FEISHU_APP_SECRET=YOUR_SECRET EVOLUTION_CHAT_ID=YOUR_CHAT_ID $SCRIPT_DIR/daily_trigger.sh >> /var/log/evolution-trigger.log 2>&1"
    echo ""
    echo "Adjust the time (0 9 = UTC 9:00) and platform variables as needed."
fi

# --- Done ---
echo ""
echo "============================================"
echo "  Setup complete!"
echo "============================================"
echo ""
echo "Next steps:"
echo "  1. Review the evolution protocol in your SOUL.md"
echo "  2. Customize scan sources and keywords for your domain"
echo "  3. Restart your agent service"
echo "  4. Send 'evolution scan' to trigger the first scan"
echo ""
echo "Documentation: docs/"
echo "Examples: examples/"
echo ""
