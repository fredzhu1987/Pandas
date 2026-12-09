#!/bin/sh
set -e

APP=/opt/pandas
DEF=/opt/pandas-defaults
DATA=/data

echo "[pandas-docker] Initializing /data external volume..."
mkdir -p "$DATA/conf/import" "$DATA/db/import" "$DATA/npc/custom" "$DATA/override" "$DATA/log"

if [ -z "$(ls -A "$DATA/conf/import" 2>/dev/null)" ]; then
    echo "[pandas-docker] Seeding default /data/conf/import..."
    cp -a "$DEF/conf/import/." "$DATA/conf/import/"
fi
if [ -z "$(ls -A "$DATA/db/import" 2>/dev/null)" ]; then
    echo "[pandas-docker] Seeding default /data/db/import..."
    cp -a "$DEF/db/import/." "$DATA/db/import/"
fi
if [ -z "$(ls -A "$DATA/npc/custom" 2>/dev/null)" ]; then
    echo "[pandas-docker] Seeding default /data/npc/custom..."
    cp -a "$DEF/npc/custom/." "$DATA/npc/custom/"
fi
if [ ! -f "$DATA/npc/scripts_custom.conf" ]; then
    echo "[pandas-docker] Seeding default /data/npc/scripts_custom.conf..."
    cp -a "$DEF/npc/scripts_custom.conf" "$DATA/npc/scripts_custom.conf"
fi

rm -rf "$APP/conf/import" "$APP/db/import" "$APP/npc/custom" "$APP/npc/scripts_custom.conf" "$APP/log"
ln -s "$DATA/conf/import" "$APP/conf/import"
ln -s "$DATA/db/import" "$APP/db/import"
ln -s "$DATA/npc/custom" "$APP/npc/custom"
ln -s "$DATA/npc/scripts_custom.conf" "$APP/npc/scripts_custom.conf"
ln -s "$DATA/log" "$APP/log"

if [ -n "$(ls -A "$DATA/override" 2>/dev/null)" ]; then
    echo "[pandas-docker] Applying user overrides from /data/override..."
    cp -af "$DATA/override/." "$APP/"
fi

DB_HOST="${DB_HOST:-127.0.0.1}"
DB_PORT="${DB_PORT:-3306}"
DB_USER="${DB_USER:-ragnarok}"
DB_PASS="${DB_PASS:-ragnarok}"
DB_NAME="${DB_NAME:-ragnarok}"
PUBLIC_IP="${PUBLIC_IP:-127.0.0.1}"
INTER_USER="${INTER_USER:-s1}"
INTER_PASS="${INTER_PASS:-p1}"
LOGIN_PORT="${LOGIN_PORT:-6900}"
CHAR_PORT="${CHAR_PORT:-6121}"
MAP_PORT="${MAP_PORT:-5121}"
START_WEB_SERVER="${START_WEB_SERVER:-false}"

sed -i \
    -e "s|^login_server_ip:.*|login_server_ip: ${DB_HOST}|" \
    -e "s|^login_server_port:.*|login_server_port: ${DB_PORT}|" \
    -e "s|^login_server_id:.*|login_server_id: ${DB_USER}|" \
    -e "s|^login_server_pw:.*|login_server_pw: ${DB_PASS}|" \
    -e "s|^login_server_db:.*|login_server_db: ${DB_NAME}|" \
    -e "s|^ipban_db_ip:.*|ipban_db_ip: ${DB_HOST}|" \
    -e "s|^ipban_db_port:.*|ipban_db_port: ${DB_PORT}|" \
    -e "s|^ipban_db_id:.*|ipban_db_id: ${DB_USER}|" \
    -e "s|^ipban_db_pw:.*|ipban_db_pw: ${DB_PASS}|" \
    -e "s|^ipban_db_db:.*|ipban_db_db: ${DB_NAME}|" \
    -e "s|^char_server_ip:.*|char_server_ip: ${DB_HOST}|" \
    -e "s|^char_server_port:.*|char_server_port: ${DB_PORT}|" \
    -e "s|^char_server_id:.*|char_server_id: ${DB_USER}|" \
    -e "s|^char_server_pw:.*|char_server_pw: ${DB_PASS}|" \
    -e "s|^char_server_db:.*|char_server_db: ${DB_NAME}|" \
    -e "s|^map_server_ip:.*|map_server_ip: ${DB_HOST}|" \
    -e "s|^map_server_port:.*|map_server_port: ${DB_PORT}|" \
    -e "s|^map_server_id:.*|map_server_id: ${DB_USER}|" \
    -e "s|^map_server_pw:.*|map_server_pw: ${DB_PASS}|" \
    -e "s|^map_server_db:.*|map_server_db: ${DB_NAME}|" \
    -e "s|^web_server_ip:.*|web_server_ip: ${DB_HOST}|" \
    -e "s|^web_server_port:.*|web_server_port: ${DB_PORT}|" \
    -e "s|^web_server_id:.*|web_server_id: ${DB_USER}|" \
    -e "s|^web_server_pw:.*|web_server_pw: ${DB_PASS}|" \
    -e "s|^web_server_db:.*|web_server_db: ${DB_NAME}|" \
    -e "s|^log_db_ip:.*|log_db_ip: ${DB_HOST}|" \
    -e "s|^log_db_port:.*|log_db_port: ${DB_PORT}|" \
    -e "s|^log_db_id:.*|log_db_id: ${DB_USER}|" \
    -e "s|^log_db_pw:.*|log_db_pw: ${DB_PASS}|" \
    -e "s|^log_db_db:.*|log_db_db: ${DB_NAME}|" \
    "$APP/conf/inter_athena.conf"

sed -i -e "s|^login_port:.*|login_port: ${LOGIN_PORT}|" "$APP/conf/login_athena.conf"

sed -i \
    -e "s|^userid:.*|userid: ${INTER_USER}|" \
    -e "s|^passwd:.*|passwd: ${INTER_PASS}|" \
    -e "s|^//*login_ip:.*|login_ip: 127.0.0.1|" \
    -e "s|^login_port:.*|login_port: ${LOGIN_PORT}|" \
    -e "s|^//*char_ip:.*|char_ip: ${PUBLIC_IP}|" \
    -e "s|^char_port:.*|char_port: ${CHAR_PORT}|" \
    "$APP/conf/char_athena.conf"

sed -i \
    -e "s|^userid:.*|userid: ${INTER_USER}|" \
    -e "s|^passwd:.*|passwd: ${INTER_PASS}|" \
    -e "s|^//*char_ip:.*|char_ip: 127.0.0.1|" \
    -e "s|^char_port:.*|char_port: ${CHAR_PORT}|" \
    -e "s|^//*map_ip:.*|map_ip: ${PUBLIC_IP}|" \
    -e "s|^map_port:.*|map_port: ${MAP_PORT}|" \
    "$APP/conf/map_athena.conf"

echo "[pandas-docker] DB=${DB_USER}@${DB_HOST}:${DB_PORT}/${DB_NAME} | PUBLIC_IP=${PUBLIC_IP} | PORTS=${LOGIN_PORT}/${CHAR_PORT}/${MAP_PORT}"

cd "$APP"

shutdown_handler() {
    echo "[pandas-docker] Caught shutdown signal, stopping servers gracefully..."
    [ -n "$MAP_PID" ] && kill -TERM "$MAP_PID" 2>/dev/null && wait "$MAP_PID" 2>/dev/null || true
    [ -n "$WEB_PID" ] && kill -TERM "$WEB_PID" 2>/dev/null && wait "$WEB_PID" 2>/dev/null || true
    [ -n "$CHAR_PID" ] && kill -TERM "$CHAR_PID" 2>/dev/null && wait "$CHAR_PID" 2>/dev/null || true
    [ -n "$LOGIN_PID" ] && kill -TERM "$LOGIN_PID" 2>/dev/null && wait "$LOGIN_PID" 2>/dev/null || true
    exit 0
}
trap shutdown_handler TERM INT

echo "[pandas-docker] Starting login-server..."
./login-server &
LOGIN_PID=$!
sleep 2

echo "[pandas-docker] Starting char-server..."
./char-server &
CHAR_PID=$!
sleep 2

if [ "$START_WEB_SERVER" = "true" ]; then
    echo "[pandas-docker] Starting web-server..."
    ./web-server &
    WEB_PID=$!
fi

echo "[pandas-docker] Starting map-server..."
./map-server &
MAP_PID=$!

while kill -0 "$LOGIN_PID" 2>/dev/null && kill -0 "$CHAR_PID" 2>/dev/null && kill -0 "$MAP_PID" 2>/dev/null; do
    sleep 2
done

echo "[pandas-docker] One of the core servers exited unexpectedly, shutting down..."
shutdown_handler
exit 1
