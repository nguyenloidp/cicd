#!/bin/bash
set -e

PROJECT_NAME="my-app"

echo "🚀 Initializing DevOps project: $PROJECT_NAME"

mkdir -p $PROJECT_NAME/.github/workflows
cd $PROJECT_NAME

cat <<'EOF' > app.js
const express = require("express");
const app = express();

app.get("/", (req, res) => {
  res.send("Hello DevOps CI/CD 🚀");
});

app.listen(3000, () => {
  console.log("Server running on port 3000");
});
EOF

cat <<'EOF' > package.json
{
  "name": "devops-ci-cd",
  "version": "1.0.0",
  "scripts": {
    "start": "node app.js",
    "test": "echo \"No tests yet\""
  },
  "dependencies": {
    "express": "^4.18.2"
  }
}
EOF

cat <<'EOF' > Dockerfile
FROM node:18

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 3000
CMD ["npm", "start"]
EOF

cat <<'EOF' > .github/workflows/ci-cd.yml
name: CI/CD Pipeline

on:
  push:
    branches: [ "main" ]
  pull_request:

jobs:
  build-and-test:
    runs-on: ubuntu-latest

    steps:
    - name: Checkout source code
      uses: actions/checkout@v4

    - name: Setup Node.js
      uses: actions/setup-node@v4
      with:
        node-version: 18

    - name: Install dependencies
      run: npm install

    - name: Run tests
      run: npm test

    - name: Build Docker image
      run: docker build -t my-app:latest .
EOF

cat <<'EOF' > .gitignore
node_modules
.env
EOF

# 🔐 GIT – tương thích mọi phiên bản
git init
git add .
git commit -m "Initial DevOps CI/CD project"
git branch -M main

echo "✅ Project created successfully!"
echo "👉 Next steps:"
echo "cd $PROJECT_NAME"
echo "npm install"
echo "git remote add origin https://github.com/USERNAME/my-app.git"
echo "git push -u origin main"

