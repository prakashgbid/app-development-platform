#!/bin/bash

# Jira Integration Setup for 3-Layer Architecture

echo "🎯 Jira Integration Setup"
echo "========================="
echo ""

# Load Jira credentials
if [ -f ~/.env.jira ]; then
    source ~/.env.jira
    echo "✅ Jira credentials loaded"
else
    echo "❌ Missing ~/.env.jira file"
    echo "Please update ~/.env.jira with:"
    echo "  JIRA_EMAIL=your-email@example.com"
    echo "  JIRA_DOMAIN=your-domain.atlassian.net"
    exit 1
fi

# Check for required info
if [ -z "$JIRA_EMAIL" ] || [ "$JIRA_EMAIL" == "your-email@example.com" ]; then
    echo ""
    echo "⚠️  Please update JIRA_EMAIL in ~/.env.jira"
    echo "Example: JIRA_EMAIL=prakash@example.com"
    echo ""
fi

if [ -z "$JIRA_DOMAIN" ] || [ "$JIRA_DOMAIN" == "your-domain.atlassian.net" ]; then
    echo "⚠️  Please update JIRA_DOMAIN in ~/.env.jira"
    echo "Example: JIRA_DOMAIN=prakashgbid.atlassian.net"
    echo ""
fi

echo ""
echo "📋 Next Steps:"
echo "=============="
echo ""
echo "1. Update ~/.env.jira with your email and domain"
echo ""
echo "2. Test Jira connection:"
echo "   curl -u $JIRA_EMAIL:$JIRA_API_TOKEN \\"
echo "     https://$JIRA_DOMAIN/rest/api/3/myself"
echo ""
echo "3. Use with agents:"
echo '   "Jira-automation agent: Create project for my new app"'
echo ""
echo "4. Full workflow:"
echo '   "Chief PM: Create Jira project and plan sprint for viral TikTok app"'
echo ""
echo "Ready to integrate Jira with your 3-layer architecture!"