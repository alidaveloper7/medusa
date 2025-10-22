#!/bin/sh

echo "Running database migrations..."
npx medusa db:migrate

echo "Seeding database (optional)..."
yarn seed || echo "Seeding skipped or failed."

echo "Starting Medusa development server..."
yarn dev