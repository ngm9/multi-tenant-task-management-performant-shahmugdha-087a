#!/bin/bash
set -e

echo "Starting Utkrusht TaskMgr MERN stack..."
docker-compose -f /root/task/docker-compose.yml up -d

echo "Waiting for MongoDB..."
until docker exec utkrusht-mongo mongosh --quiet --eval 'db.runCommand({ ping: 1 })' >/dev/null 2>&1; do
  sleep 2
done

echo "Checking backend health..."
until curl -sf -o /dev/null http://localhost:5000/api/health; do sleep 3; done
echo "Backend is up."

echo "Checking frontend..."
until curl -sf -o /dev/null http://localhost:3000; do sleep 3; done
echo "Frontend is up."

echo "Utkrusht TaskMgr application is running."
