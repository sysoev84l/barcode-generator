#!/usr/bin/env bash

# Завершаться при ошибке команды, использовании необъявленной переменной
# или ошибке в конвейере.
set -Eeuo pipefail

if ./get_barcodes.sh; then
    echo "Штрихкоды успешно сгенерированы!"
else
    status=$?
    echo "Произошла ошибка при генерации штрихкодов: код ${status}" >&2
    exit "$status"
fi

if google-chrome "index.html"; then
    echo "The barcodes are ready from Linux!!"
else
    start chrome "$(pwd)/index.html"
    echo "The barcodes are ready from Windows!!"
fi


# start chrome "$(pwd)/index.html"
# if [ $? -eq 0 ]; then
#     echo "The barcodes are ready!"
# else
#     google-chrome "$pwd/index.html"
#     echo "The barcodes are ready!"
# fi



if (($# == 0)) || [[ -z "$1" ]]; then
    echo "Ошибка: первый параметр отсутствует" >&2
    echo "Скрипт ./git_push.sh не будет запущен" >&2
    echo "Для создания коммита необходимо указать текст" >&2
    echo "Использование: ./start.sh <текст>" >&2
    exit 1
fi

commit_message="$*"
echo "Запускаем ./git_push.sh с текстом коммита"
if ./git_push.sh "$commit_message"; then
    echo "Коммит «$commit_message» успешно создан!"
else
    status=$?
    echo "Произошла ошибка при создании коммита: код ${status}" >&2
    exit "$status"
fi