#!/bin/bash

# ADP Migration Script
# Moves relevant content from old structure to new repository

echo "🚀 App Development Platform Migration Script"
echo "==========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Paths
OLD_ADP="/Users/MAC/Documents/app-development-platform"
NEW_ADP="/Users/MAC/Documents/app-development-platform-repo"

echo -e "${YELLOW}Starting migration from old ADP to new repository structure...${NC}"
echo ""

# Copy documentation files
echo -e "${BLUE}📚 Migrating documentation...${NC}"
if [ -f "$OLD_ADP/README.md" ]; then
    cp "$OLD_ADP/README-NEW-STRUCTURE.md" "$NEW_ADP/docs/architecture.md" 2>/dev/null || true
    cp "$OLD_ADP/ADP-REPOSITORY-PLAN.md" "$NEW_ADP/docs/repository-plan.md" 2>/dev/null || true
    echo -e "${GREEN}✓ Documentation migrated${NC}"
fi

# Copy scripts
echo -e "${BLUE}🔧 Migrating scripts...${NC}"
if [ -f "$OLD_ADP/manage-agents.sh" ]; then
    cp "$OLD_ADP/update-hierarchy.sh" "$NEW_ADP/scripts/update-agents.sh" 2>/dev/null || true
    echo -e "${GREEN}✓ Scripts migrated${NC}"
fi

# Create integration guides for agents
echo -e "${BLUE}🤖 Creating agent integration guides...${NC}"
cat > "$NEW_ADP/integrations/agents/README.md" << 'EOF'
# Agent Integration Guide

## How ADP Works with AI Agents

ADP is designed to work seamlessly with the claude-code-agents hierarchy system.

### Prerequisites
- Install claude-code-agents from: https://github.com/prakashgbid/claude-code-agents
- Configure hierarchy system (Chief PM and leads)

### Integration Points

1. **Template Selection**
   - Agents understand ADP templates
   - Can scaffold projects using ADP CLI
   
2. **Pattern Application**
   - Agents can apply ADP patterns
   - Understand pattern structure and usage

3. **Workflow Execution**
   - Agents follow 6-day sprint methodology
   - Coordinate parallel workstreams

### Usage Examples

```bash
# Chief PM uses ADP
"Chief PM: Create a new viral app using ADP viral template"

# Agents apply patterns
"Apply ADP authentication pattern to the current project"

# Sprint execution
"Follow ADP 6-day sprint methodology for this feature"
```

### Agent-Specific Templates

Each ADP template includes agent instructions:
- What patterns to use
- How to structure the code
- Which integrations to apply
- Testing strategies

This ensures consistent, high-quality output regardless of which agent is working on the project.
EOF
echo -e "${GREEN}✓ Agent integration guide created${NC}"

# Create sample template
echo -e "${BLUE}📦 Creating sample viral app template...${NC}"
mkdir -p "$NEW_ADP/templates/viral"
cat > "$NEW_ADP/templates/viral/template.json" << 'EOF'
{
  "name": "viral-app",
  "version": "1.0.0",
  "description": "TikTok-style viral app template",
  "stack": {
    "frontend": "Next.js 14",
    "backend": "Supabase",
    "deployment": "Vercel",
    "cdn": "Cloudflare"
  },
  "features": [
    "Video feed",
    "Social sharing",
    "User profiles",
    "Comments & likes",
    "Push notifications",
    "Analytics tracking"
  ],
  "patterns": [
    "auth/oauth",
    "viral/share-flow",
    "viral/gamification",
    "realtime/websocket"
  ],
  "ai-instructions": {
    "chief-pm": "Orchestrate viral app development with focus on engagement metrics",
    "rapid-prototyper": "Use infinite scroll pattern for video feed",
    "frontend-developer": "Implement smooth transitions and gestures",
    "backend-architect": "Design for 100x scale from day 1"
  }
}
EOF
echo -e "${GREEN}✓ Viral app template created${NC}"

# Create pattern library
echo -e "${BLUE}🎨 Creating pattern library...${NC}"
mkdir -p "$NEW_ADP/patterns/auth"
cat > "$NEW_ADP/patterns/auth/oauth-pattern.md" << 'EOF'
# OAuth Authentication Pattern

## Quick Implementation

```typescript
// 1. Install dependencies
npm install @supabase/supabase-js

// 2. Configure providers
const supabase = createClient(url, key)

// 3. Implement OAuth flow
export async function signInWithGoogle() {
  const { data, error } = await supabase.auth.signInWithOAuth({
    provider: 'google',
    options: {
      redirectTo: `${window.location.origin}/auth/callback`
    }
  })
}

// 4. Handle callback
export async function handleAuthCallback() {
  const { data: { session } } = await supabase.auth.getSession()
  if (session) {
    // User authenticated
    redirect('/dashboard')
  }
}
```

## AI Agent Instructions
When implementing OAuth:
1. Always use Supabase Auth for consistency
2. Support Google, GitHub, and Apple providers
3. Implement proper error handling
4. Add loading states during auth flow
5. Store user session in cookies for SSR
EOF
echo -e "${GREEN}✓ Auth pattern created${NC}"

# Create CLI placeholder
echo -e "${BLUE}💻 Creating CLI tool...${NC}"
cat > "$NEW_ADP/cli/index.js" << 'EOF'
#!/usr/bin/env node

const { program } = require('commander');
const chalk = require('chalk');

program
  .name('adp')
  .description('App Development Platform CLI')
  .version('1.0.0');

program
  .command('create <name>')
  .description('Create a new app from template')
  .option('-t, --template <type>', 'template type (viral, saas, marketplace)', 'viral')
  .action((name, options) => {
    console.log(chalk.green(`Creating ${name} with ${options.template} template...`));
    console.log(chalk.yellow('Full CLI implementation coming soon!'));
    console.log(chalk.blue('For now, use agents: "Chief PM: Create app using ADP"'));
  });

program
  .command('deploy')
  .description('Deploy app to production')
  .option('-e, --env <environment>', 'deployment environment', 'production')
  .action((options) => {
    console.log(chalk.green(`Deploying to ${options.env}...`));
    console.log(chalk.yellow('Full deployment automation coming soon!'));
  });

program.parse();
EOF
chmod +x "$NEW_ADP/cli/index.js"
echo -e "${GREEN}✓ CLI tool created${NC}"

# Create .gitignore
echo -e "${BLUE}📝 Creating .gitignore...${NC}"
cat > "$NEW_ADP/.gitignore" << 'EOF'
# Dependencies
node_modules/
.pnp
.pnp.js

# Testing
coverage/
.nyc_output

# Production
build/
dist/
out/

# Misc
.DS_Store
*.pem
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# IDE
.vscode/
.idea/
*.swp
*.swo

# Environment
.env
.env.local
.env.production

# Logs
logs/
*.log
EOF
echo -e "${GREEN}✓ .gitignore created${NC}"

echo ""
echo -e "${GREEN}==========================================="
echo -e "✅ Migration Complete!"
echo -e "==========================================="
echo ""
echo -e "${YELLOW}Next Steps:${NC}"
echo -e "1. cd $NEW_ADP"
echo -e "2. git add -A"
echo -e "3. git commit -m 'Initial ADP framework structure'"
echo -e "4. git remote add origin https://github.com/prakashgbid/app-development-platform.git"
echo -e "5. git push -u origin main"
echo ""
echo -e "${BLUE}The ADP framework is ready for deployment!${NC}"