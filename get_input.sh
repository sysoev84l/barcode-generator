#!/bin/bash
echo Начинаем генерацию input.txt
cat /dev/clipboard > input.txt
if [ $? -eq 0 ]; then
    echo "input.txt успешно создан!"
    echo "Это Windows" 
    exit 1
else
    echo "Произошла ошибка: код $?"
fi
xclip -o -sel clip > input.txt
if [ $? -eq 0 ]; then
    echo "input.txt успешно создан!"
    echo "Это Linux" 
    exit 1
else
    echo "Произошла ошибка: код $?"
fi