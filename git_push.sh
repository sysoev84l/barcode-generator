#!/usr/bin/env bash

set -Eeuo pipefail

if (($# == 0)); then
    echo "Ошибка: сообщение коммита не указано." >&2
    echo "Использование: $0 <сообщение коммита>" >&2
    exit 1
fi

commit_message="$*"

echo "Создаём коммит: $commit_message"

# При сбое любой команды скрипт завершится, не выполняя последующие шаги.
git add --all
git commit -m "$commit_message"
git push