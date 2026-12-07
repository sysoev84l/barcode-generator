#!/usr/bin/env bash
set -u

if ./get_input.sh && ./get_values.sh; then
    echo "values.js успешно сгенерирован!"
else
    echo "Произошла ошибка: код $?"
fi

# if [ -z "$1" ]; then
#     echo "Ошибка: первый параметр отсутствует."
#     echo "Использование: ./barcodes.sh <текст>"
#     echo "Скрипт ./git_push.sh не отработает"
#     exit 1
# fi


# ./git_push.sh $1
# if [ $? -eq 0 ]; then
#     echo "Коммит $1 успешно создан!"
# else
#     echo "Произошла ошибка: код $?"
# fi