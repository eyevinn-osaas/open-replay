#!/bin/bash
set -e

# === DATABASE_URL -> COUCHDB_URL + COUCHDB_NAME ===
# DATABASE_URL: http(s)://[user:password@]host[:port][/dbname]
# Credentials stay in COUCHDB_URL (the app accepts them there). The database name is optional.
if [ -n "$DATABASE_URL" ]; then
  rest="${DATABASE_URL#*://}"
  scheme="${DATABASE_URL%%://*}"
  if [[ "$rest" == */* ]]; then
    hostpart="${rest%%/*}"
    dbname="${rest#*/}"
    dbname="${dbname%%/*}"
  else
    hostpart="$rest"
    dbname=""
  fi
  export COUCHDB_URL="${scheme}://${hostpart}"
  if [ -n "$dbname" ]; then
    export COUCHDB_NAME="$dbname"
  fi
fi

# === Port ===
export PORT="${PORT:-8080}"

# The app has no public-URL variable (the Studio calls its own origin), and API_KEY stays
# unset: the Studio sends no key and the platform proxy already closes the instance.

exec "$@"
