#!/usr/bin/env bash

set -Eeuo pipefail

if (($# == 0)); then
    printf 'Ошибка: сообщение коммита не указано.\n' >&2
    printf 'Использование: %s <сообщение коммита>\n' "$0" >&2
    exit 1
fi

commit_message="$*"

if [[ -z ${commit_message//[[:space:]]/} ]]; then
    printf 'Ошибка: сообщение коммита не может быть пустым.\n' >&2
    exit 1
fi

if ! git rev-parse --show-toplevel >/dev/null 2>&1; then
    printf 'Ошибка: текущая директория не находится внутри рабочего дерева Git.\n' >&2
    exit 1
fi

printf 'Создаём коммит: %s\n' "$commit_message"

git add --all
git commit -m "$commit_message"
git push -u github master
git push -u gitverse master