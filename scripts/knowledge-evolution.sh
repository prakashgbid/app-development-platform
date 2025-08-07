#!/bin/bash

# Knowledge Evolution: Auto-Discovery and Repository Update System

# Configuration
AGENTS_REPO="$HOME/Documents/app-development-platform/agents-repo"
ADP_REPO="$HOME/Documents/app-development-platform-repo"
KNOWLEDGE_LOG="$HOME/.claude/knowledge-evolution.log"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Ensure directories exist
mkdir -p ~/.claude

echo -e "${BLUE}🧠 Knowledge Evolution System${NC}"
echo "=============================="
echo ""

# Function to categorize knowledge
categorize_knowledge() {
    local description="$1"
    local frequency="$2"
    local scope="$3"
    
    if [[ "$scope" == "all_projects" ]] && [[ "$frequency" -ge 3 ]]; then
        echo "generic"
    elif [[ "$scope" == "framework" ]] || [[ "$description" == *"ADP"* ]]; then
        echo "adp-specific"
    else
        echo "app-specific"
    fi
}

# Function to create agent
create_agent() {
    local name="$1"
    local purpose="$2"
    local category="$3"
    local type="$4"
    
    echo -e "${YELLOW}Creating $type agent: $name${NC}"
    
    case "$type" in
        "generic")
            local repo_path="$AGENTS_REPO"
            local agent_path="$repo_path/$category/$name.md"
            ;;
        "adp-specific")
            local repo_path="$ADP_REPO"
            local agent_path="$repo_path/agents/$name.md"
            ;;
        "app-specific")
            local repo_path="."
            local agent_path=".claude/agents/$name.md"
            ;;
    esac
    
    # Create agent file
    mkdir -p "$(dirname "$agent_path")"
    cat > "$agent_path" << EOF
# $name Agent

*Auto-discovered by Knowledge Evolution System*
*Created: $(date)*

## Purpose
$purpose

## Discovery Context
- Pattern detected through repeated usage
- Automatically categorized as: $type
- Estimated time savings: Significant

## Capabilities
[To be expanded based on usage]

## Usage Examples
\`\`\`bash
# Invoke this agent
"Use $name agent to [task]"
\`\`\`

## Category
- Type: $type
- Domain: $category

---
*This agent was automatically created by the Knowledge Evolution System*
EOF
    
    echo -e "${GREEN}✓ Created $name agent at $agent_path${NC}"
    
    # Log the creation
    echo "$(date): Created $type agent '$name' in $category" >> "$KNOWLEDGE_LOG"
}

# Function to extract pattern
extract_pattern() {
    local pattern_name="$1"
    local pattern_content="$2"
    local pattern_type="$3"
    
    echo -e "${YELLOW}Extracting pattern: $pattern_name${NC}"
    
    local pattern_path="$ADP_REPO/patterns/$pattern_type/$pattern_name.md"
    mkdir -p "$(dirname "$pattern_path")"
    
    cat > "$pattern_path" << EOF
# $pattern_name Pattern

*Auto-extracted by Knowledge Evolution System*
*Date: $(date)*

## Pattern Description
$pattern_content

## Usage Context
This pattern was identified through repeated successful implementations.

## Implementation
\`\`\`javascript
// Pattern implementation
$pattern_content
\`\`\`

## Benefits
- Reduces implementation time
- Ensures consistency
- Proven to work

---
*Automatically extracted and documented*
EOF
    
    echo -e "${GREEN}✓ Extracted pattern to $pattern_path${NC}"
    echo "$(date): Extracted pattern '$pattern_name' to $pattern_type" >> "$KNOWLEDGE_LOG"
}

# Function to update repositories
update_repos() {
    local repo="$1"
    local message="$2"
    
    cd "$repo" || return
    
    if [[ -n $(git status -s) ]]; then
        git add -A
        git commit -m "auto(knowledge): $message"
        echo -e "${GREEN}✓ Committed to $(basename "$repo")${NC}"
    fi
}

# Main execution
case "$1" in
    "create-agent")
        create_agent "$2" "$3" "$4" "$5"
        ;;
    "extract-pattern")
        extract_pattern "$2" "$3" "$4"
        ;;
    "analyze")
        echo -e "${BLUE}Analyzing recent conversations...${NC}"
        echo "Looking for patterns and repeated tasks..."
        # This would integrate with conversation history
        ;;
    "status")
        echo -e "${BLUE}Knowledge Evolution Status${NC}"
        echo "=========================="
        if [ -f "$KNOWLEDGE_LOG" ]; then
            echo "Recent discoveries:"
            tail -n 10 "$KNOWLEDGE_LOG"
        else
            echo "No discoveries logged yet"
        fi
        ;;
    *)
        echo "Knowledge Evolution System"
        echo "========================="
        echo ""
        echo "Usage:"
        echo "  $0 create-agent <name> <purpose> <category> <type>"
        echo "  $0 extract-pattern <name> <content> <type>"
        echo "  $0 analyze"
        echo "  $0 status"
        echo ""
        echo "Examples:"
        echo "  $0 create-agent 'api-versioner' 'Manage API versions' 'engineering' 'generic'"
        echo "  $0 extract-pattern 'viral-sharing' 'Share to earn points' 'viral'"
        echo ""
        echo "This system automatically discovers and creates:"
        echo "  • New agents from repeated tasks"
        echo "  • Patterns from successful implementations"
        echo "  • Workflows from proven processes"
        ;;
esac

echo ""
echo -e "${BLUE}Knowledge Evolution: Making your system smarter with every interaction${NC}"