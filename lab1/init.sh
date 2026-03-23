(
  initdb --encoding=$PGENCODE
) && (
  echo "=== Кластер инициализирован в $PGDATA ==="
  ls -la $PGDATA
) || echo "Ошибка при выполнении"