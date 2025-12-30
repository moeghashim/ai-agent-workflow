#!/bin/bash
# setup.sh - Initialize and push to GitHub
# Run this after downloading the files

set -e

echo "🚀 AI Agent Workflow - GitHub Setup"
echo "===================================="
echo ""

# Check for git
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install git first."
    exit 1
fi

# Check for gh CLI
if ! command -v gh &> /dev/null; then
    echo "⚠️  GitHub CLI (gh) not found."
    echo "   Install it: https://cli.github.com/"
    echo ""
    echo "Manual steps:"
    echo "1. Create repo at https://github.com/new"
    echo "2. Run these commands:"
    echo ""
    echo "   git init"
    echo "   git add ."
    echo "   git commit -m \"feat: initial commit\""
    echo "   git branch -M main"
    echo "   git remote add origin https://github.com/YOUR_USERNAME/ai-agent-workflow.git"
    echo "   git push -u origin main"
    exit 0
fi

# Check gh auth
if ! gh auth status &> /dev/null; then
    echo "❌ Not logged in to GitHub CLI."
    echo "   Run: gh auth login"
    exit 1
fi

echo "✓ GitHub CLI authenticated"
echo ""

# Get repo name
read -p "Repository name [ai-agent-workflow]: " REPO_NAME
REPO_NAME=${REPO_NAME:-ai-agent-workflow}

# Get visibility
echo "Visibility:"
echo "  1) Public"
echo "  2) Private"
read -p "Choice [1]: " VISIBILITY
VISIBILITY=${VISIBILITY:-1}

if [ "$VISIBILITY" = "1" ]; then
    VIS_FLAG="--public"
else
    VIS_FLAG="--private"
fi

# Initialize git
echo ""
echo "Initializing repository..."
git init
git add .
git commit -m "feat: initial commit - AI agent workflow system"

# Create GitHub repo
echo ""
echo "Creating GitHub repository..."
gh repo create "$REPO_NAME" $VIS_FLAG --source=. --push

echo ""
echo "✅ Done!"
echo ""
echo "Your repo: https://github.com/$(gh api user -q .login)/$REPO_NAME"
echo ""
echo "Next steps:"
echo "1. Copy these files to your project"
echo "2. Customize AGENTS.md for your tech stack"
echo "3. Start building with: Use @create-prd.md"
