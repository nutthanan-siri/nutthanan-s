#!/bin/bash

# 🚀 GitHub Push Script
# Run this script to push your project to GitHub

set -e  # Exit on error

echo "🚀 Starting GitHub Push Process..."
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing Git repository..."
    git init
    echo "✅ Git initialized"
else
    echo "✅ Git repository already exists"
fi

# Add all files
echo ""
echo "📝 Adding all files..."
git add .

# Check if there are changes to commit
if git diff --staged --quiet; then
    echo "⚠️  No changes to commit"
else
    echo "💾 Committing changes..."
    git commit -m "Complete Senior QA Engineer Assignment

- 12 automated tests (auth, cart, inventory)
- Comprehensive documentation (10 files)
- Docker + CI/CD ready
- AI-assisted with full transparency
- Production-ready code quality"
    echo "✅ Changes committed"
fi

# Set main branch
echo ""
echo "🌿 Setting branch to main..."
git branch -M main

# Prompt for GitHub username
echo ""
echo "📝 Please enter your GitHub username:"
read -r GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ Error: GitHub username is required"
    exit 1
fi

# Set remote
REPO_URL="https://github.com/$GITHUB_USERNAME/qa-playwright-assignment.git"
echo ""
echo "🔗 Setting remote to: $REPO_URL"

# Remove existing remote if exists
git remote remove origin 2>/dev/null || true

# Add new remote
git remote add origin "$REPO_URL"
echo "✅ Remote added"

# Push to GitHub
echo ""
echo "⬆️  Pushing to GitHub..."
echo "📌 You may need to enter your GitHub credentials"
echo ""

if git push -u origin main; then
    echo ""
    echo "🎉 SUCCESS! Project pushed to GitHub"
    echo ""
    echo "📍 Your repository URL:"
    echo "   $REPO_URL"
    echo ""
    echo "🔍 Next steps:"
    echo "   1. Visit: https://github.com/$GITHUB_USERNAME/qa-playwright-assignment"
    echo "   2. Verify all files are uploaded"
    echo "   3. Check that README.md displays correctly"
    echo "   4. Send the repository URL to the evaluator"
    echo ""
else
    echo ""
    echo "❌ Push failed. Common issues:"
    echo ""
    echo "1. Repository doesn't exist on GitHub"
    echo "   → Create it at: https://github.com/new"
    echo "   → Name: qa-playwright-assignment"
    echo "   → Visibility: Public"
    echo "   → Don't initialize with README"
    echo ""
    echo "2. Authentication failed"
    echo "   → Use Personal Access Token instead of password"
    echo "   → Create at: https://github.com/settings/tokens"
    echo "   → Select: repo (full control)"
    echo ""
    echo "3. Remote already exists with different URL"
    echo "   → Run: git remote remove origin"
    echo "   → Then run this script again"
    echo ""
    exit 1
fi
