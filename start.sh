#!/usr/bin/env bash

if ./get_barcodes.sh; then
    echo "Штрихкоды успешно сгенерирированы!"
else
    echo "Произошла ошибка: код $?"
fi

if [ -z "$1" ]; then
    echo "Ошибка: первый параметр отсутствует"
    echo "Скрипт ./git_push.sh не отработает"
    echo "Для создания коммита необхдимо"
    echo "Использование: ./start.sh <текст>"
    exit 1
else
    echo "Запускаем ./git_push.sh $1"
    ./git_push.sh $1
    if [ $? -eq 0 ]; then
        echo "Коммит $1 успешно создан!"
    else
        echo "Произошла ошибка: код $?"
    fi
fi

