#!/bin/sh

if [ -f /app/.env ]; then
    set -a
    . /app/.env
    set +a
fi

exec java -Djava.awt.headless=true --enable-native-access=ALL-UNNAMED -jar /app/app.jar
