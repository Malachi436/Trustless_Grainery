#!/bin/bash
# Trustless Granary - macOS startup script
# Opens each service in a new Terminal tab

ROOT="$(cd "$(dirname "$0")" && pwd)"

open_tab() {
  local title=$1
  local cmd=$2
  osascript <<EOF
tell application "Terminal"
  activate
  tell application "System Events" to keystroke "t" using command down
  delay 0.3
  do script "printf '\\033]0;${title}\\007'; cd '${ROOT}'; ${cmd}" in front window
end tell
EOF
}

echo "Starting Trustless Granary services..."
echo ""

# Backend API
open_tab "Backend :4000" "cd backend && npm install --silent && npm run dev"

sleep 1

# Owner Dashboard
open_tab "Owner Dashboard :3000" "cd owner-dashboard && npm install --silent && npm run dev"

sleep 1

# Admin Dashboard
open_tab "Admin Dashboard :3001" "cd admin-dashboard && npm install --silent && npm run dev -- --port 3001"

sleep 1

# Mobile app - iOS simulator
open_tab "Mobile App (Expo)" "cd frontend && npm install --silent && npx expo start --ios"

echo "All services starting in Terminal tabs."
echo ""
echo "Ports:"
echo "  Backend API:       http://localhost:4000"
echo "  Owner Dashboard:   http://localhost:3000"
echo "  Admin Dashboard:   http://localhost:3001"
echo "  Expo Dev Server:   http://localhost:8081"
echo ""
echo "The iPhone Simulator will launch automatically."
echo "Press 'i' in the Expo tab at any time to reopen it."
