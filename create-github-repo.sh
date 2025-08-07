#!/bin/bash

# Script to create GitHub repository for ADP

echo "🚀 Creating App Development Platform Repository on GitHub"
echo "========================================================"
echo ""
echo "This script will help you create the repository."
echo ""

# Check if GitHub CLI is installed
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI detected. Creating repository..."
    gh repo create app-development-platform \
        --public \
        --description "6-day sprint framework for rapid web app development with AI orchestration" \
        --source . \
        --remote origin \
        --push
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "✅ Repository created and code pushed successfully!"
        echo "🔗 Visit: https://github.com/prakashgbid/app-development-platform"
    else
        echo "❌ Failed to create repository with GitHub CLI"
    fi
else
    echo "GitHub CLI not found. Please choose an option:"
    echo ""
    echo "Option 1: Install GitHub CLI"
    echo "========================================="
    echo "Run: brew install gh"
    echo "Then: gh auth login"
    echo "Finally: Run this script again"
    echo ""
    echo "Option 2: Create manually on GitHub"
    echo "========================================="
    echo "1. Go to: https://github.com/new"
    echo "2. Repository name: app-development-platform"
    echo "3. Description: 6-day sprint framework for rapid web app development with AI orchestration"
    echo "4. Make it Public"
    echo "5. DON'T initialize with README"
    echo "6. Click 'Create repository'"
    echo ""
    echo "Then run these commands:"
    echo "git push -u origin main"
    echo ""
    echo "Option 3: Use git with token"
    echo "========================================="
    echo "1. Go to: https://github.com/settings/tokens"
    echo "2. Generate new token (classic)"
    echo "3. Select 'repo' scope"
    echo "4. Copy the token"
    echo "5. Run: git push https://YOUR_TOKEN@github.com/prakashgbid/app-development-platform.git main"
fi

echo ""
echo "Current repository status:"
git remote -v
echo ""
echo "Ready to push these commits:"
git log --oneline -5