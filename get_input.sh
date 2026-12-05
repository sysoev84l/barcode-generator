#!/bin/bash
echo Начинаем генерацию input.txt

if [[ -e /dev/clipboard && -r /dev/clipboard ]]; then
    cat /dev/clipboard > input.txt

    if [ $? -eq 0 ]; then
        echo "Works Windows"
        echo "input.txt успешно создан!"
        exit 1
    else
        echo "Произошла ошибка: код $?"
    fi
    else echo "let's try it on Linux"
    xclip -o -sel clip > input.txt
    if [ $? -eq 0 ]; then
        echo "input.txt успешно создан!"
        exit 1
    else
        echo "Произошла ошибка: код $?"
fi
fi    
#xclip -o -sel clip > input.txt
#if [ $? -eq 0 ]; then
#    echo "input.txt успешно создан!"
#        exit 1
#    else
#        echo "Произошла ошибка: код $?"
#fi