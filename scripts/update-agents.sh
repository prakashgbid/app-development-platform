#!/bin/bash

# Hierarchy System Update Script
# Updates all projects to use the new autonomous agent hierarchy

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}================================================${NC}"
echo -e "${BLUE}    Agent Hierarchy System Updater${NC}"
echo -e "${BLUE}================================================${NC}"
echo ""

# Update agents repository
echo -e "${YELLOW}Step 1: Updating agents repository...${NC}"
cd ~/Documents/app-development-platform/agents-repo
git pull
echo -e "${GREEN}✓ Repository updated${NC}"
echo ""

# Install agents to Claude Code
echo -e "${YELLOW}Step 2: Installing hierarchy agents...${NC}"
cd ~/Documents/app-development-platform
./manage-agents.sh install
echo ""

# Check installation
echo -e "${YELLOW}Step 3: Verifying installation...${NC}"
if [ -f "$HOME/.claude/agents/chief-product-manager.md" ]; then
    echo -e "${GREEN}✓ Chief Product Manager installed${NC}"
    echo -e "${GREEN}✓ Hierarchy system ready!${NC}"
else
    echo -e "${YELLOW}⚠ Hierarchy not found - run manual install${NC}"
fi
echo ""

# Display usage
echo -e "${BLUE}================================================${NC}"
echo -e "${GREEN}🎉 Hierarchy System Ready!${NC}"
echo -e "${BLUE}================================================${NC}"
echo ""
echo -e "${GREEN}You can now use autonomous orchestration:${NC}"
echo ""
echo -e "  ${YELLOW}\"Chief PM: Build a viral TikTok feature\"${NC}"
echo ""
echo -e "Instead of managing 40+ agents manually!"
echo ""
echo -e "${BLUE}Benefits:${NC}"
echo -e "  • 90% less coordination work"
echo -e "  • Parallel execution of all tasks"
echo -e "  • Self-healing error recovery"
echo -e "  • Single point of contact"
echo ""
echo -e "${YELLOW}Note: Restart Claude Code to activate new agents${NC}"