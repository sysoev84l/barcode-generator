#!/usr/bin/env bash

# This is an instruction. 
## git remote -v
## git remote remove // все удаленные репозитории
## git branch -M master
## git remote add github git@github.com:sysoev84l/barcode-generator.git
## git remote add gitverse git@gitverse.ru:sysoev84l/barcode-generator.git
## https://github.com/sysoev84l/barcode-generator.git
## https://gitverse.ru/sysoev84l/barcode-generator.git
## https://gitverse.ru/sysoev84l/barcode-generator.git
## https://gitverse.ru/sysoev84l/barcode-generator.git
## git clone --origin github https://github.com/sysoev84l/barcode-generator.git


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