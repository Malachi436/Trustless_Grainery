# macOS Setup Guide — Trustless Granary

## Prerequisites (one-time)

```bash
# 1. Install Homebrew (if not already installed)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. Install Node.js
brew install node

# 3. Install PostgreSQL
brew install postgresql@15
brew services start postgresql@15

# 4. Create the database
createdb trustless_granary

# 5. Install Expo CLI
npm install -g expo-cli

# 6. Install Xcode from the App Store, then install the command-line tools
xcode-select --install
# Open Xcode once to accept the license agreement
```

## First-Time Database Setup

```bash
cd backend

# Run all migrations in order
npx ts-node src/database/migrate.ts
npx ts-node src/database/migrate-v2.ts
npx ts-node src/database/migrate-multi-owner.ts
npx ts-node src/database/migrate-field-agent.ts

# Seed initial data (admin user, sample warehouse)
npx ts-node src/database/seed.ts
```

## Running the App

```bash
# From the project root, run this once to start everything:
./start.sh
```

This opens 4 Terminal tabs:
| Tab | Service | URL |
|-----|---------|-----|
| Backend | Express API | http://localhost:4000 |
| Owner Dashboard | Next.js | http://localhost:3000 |
| Admin Dashboard | Next.js | http://localhost:3001 |
| Mobile App | Expo + iOS Simulator | — |

The iPhone Simulator launches automatically. Press **`i`** in the Expo tab to reopen it.

## Running Services Individually

```bash
# Backend
cd backend && npm run dev

# Owner Dashboard
cd owner-dashboard && npm run dev

# Admin Dashboard
cd admin-dashboard && npm run dev -- --port 3001

# Mobile app (iOS Simulator)
cd frontend && npx expo start --ios
```

## Troubleshooting

**Simulator doesn't open:** Make sure Xcode is installed and you've opened it at least once.

**"Unable to connect to backend":** Confirm the backend is running (`curl http://localhost:4000/health`).

**Database connection error:** Check PostgreSQL is running (`brew services list`) and the DB exists (`psql -l | grep trustless`).

**Port already in use:** Kill the process using the port:
```bash
lsof -ti:4000 | xargs kill -9
```

**Reset everything:**
```bash
dropdb trustless_granary && createdb trustless_granary
# Then re-run migrations
```
