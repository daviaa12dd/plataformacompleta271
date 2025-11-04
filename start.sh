#!/bin/bash

# User credentials (use environment variables if set, otherwise use defaults)
export CLIENT_LOGIN_EMAIL="${CLIENT_LOGIN_EMAIL:-daviemericko@gmail.com}"
export CLIENT_LOGIN_PASSWORD_HASH="${CLIENT_LOGIN_PASSWORD_HASH:-\$2b\$10\$HqfozApCUbsLifSlhig9yOkjZDj4cXDHIrGVRzO4mEl5OAu1IMkLS}"
export CLIENT_USER_NAME="${CLIENT_USER_NAME:-Davi Emerick}"
export CLIENT_COMPANY_NAME="${CLIENT_COMPANY_NAME:-Sua Empresa}"
export CLIENT_PLAN_TYPE="${CLIENT_PLAN_TYPE:-pro}"

# JWT Secret is required - check if it's set
if [ -z "$JWT_SECRET" ]; then
  echo "❌ ERROR: JWT_SECRET environment variable is required"
  echo "Please set JWT_SECRET in your Replit Secrets"
  exit 1
fi

# SESSION_SECRET is auto-configured by Replit, but verify it exists
if [ -z "$SESSION_SECRET" ]; then
  echo "⚠️  WARNING: SESSION_SECRET not set, using auto-generated value"
  export SESSION_SECRET="${SESSION_SECRET:-$(openssl rand -base64 32)}"
fi

# Start the integrated server (includes Vite middleware + Express backend)
echo "🚀 Starting integrated server (Express + Vite) on port 5000..."
echo "👤 User configured: $CLIENT_LOGIN_EMAIL"
PORT=5000 NODE_ENV=development npx tsx server/index.ts
