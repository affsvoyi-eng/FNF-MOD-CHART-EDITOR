# ==========================================
# GITHUB AUTO UPLOAD
# ==========================================

echo ""
echo "=================================="
echo "GITHUB UPLOAD"
echo "=================================="
echo ""

read -p "Paste your GitHub repository URL: " REPO

git init

git add .

git commit -m "Initial commit"

git branch -M main

git remote add origin "$REPO"

echo ""
echo "Uploading project to GitHub..."
echo ""

git push -u origin main

echo ""
echo "=================================="
echo "Project uploaded successfully!"
echo "=================================="
