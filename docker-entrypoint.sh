#!/bin/sh
set -e
echo "=== ENTRYPOINT START ==="

MYSQL_HOST=${MYSQL_HOST:-mysql_dj} 
MYSQL_PORT=${MYSQL_PORT:-3306}

echo "Waiting for MySQL at $MYSQL_HOST:$MYSQL_PORT..."
while ! nc -z "$MYSQL_HOST" "$MYSQL_PORT"; do
  echo "  └─ MySQL not ready yet..."
  sleep 1
done

echo "MySQL is ready!"
echo "Applying migrations..."

python manage.py makemigrations --noinput
python manage.py migrate --noinput

echo "Collecting static files..."
python manage.py collectstatic --noinput

echo "=== END OF ENTRYPOINT ==="


echo "=== "END OF ENTRYPOINT" ==="
# createsuperuser 명령을 사용하여 존재하지 않을 경우에만 계정 생성
# --noinput을 사용하여 사용자 입력을 방지하고, 환경 변수로 비밀번호 설정

exec "$@"