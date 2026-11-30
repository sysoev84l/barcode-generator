#!/bin/bash
./get_input.sh
if [ $? -eq 0 ]; then
    echo "input.txt успешно сгенерирован!"
# else
#    echo "Произошла ошибка: код $?"
fi
./get_values.sh
if [ $? -eq 0 ]; then
    echo "values.js успешно сгенерирован!"
else
    echo "Произошла ошибка: код $?"
fi
if [ -z "$1" ]; then
    echo "Ошибка: первый параметр отсутствует."
    echo "Использование: ./barcodes.sh <текст>"
    echo "Скрипт ./git_pull.sh не отработает"
    exit 1
fi
./git_pull.sh $1
if [ $? -eq 0 ]; then
    echo "Коммит $1 успешно создан!"
else
    echo "Произошла ошибка: код $?"
fi