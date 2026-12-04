#!/bin/bash
echo Начинаем генерацию input.txt

if [[ -e /dev/clipboard && -r /dev/clipboard ]]; then
    echo dfsfd
    cat /dev/clipboard > input.txt

    if [ $? -eq 0 ]; then
        echo "Works Windows"
        echo "input.txt успешно создан!"
        exit 1
    else
        echo "Произошла ошибка: код $?"
        echo "let's try it on Linux"
    fi
    xclip -o -sel clip > input.txt
    if [ $? -eq 0 ]; then
        echo "input.txt успешно создан!"
            exit 1
        else
            echo "Произошла ошибка: код $?"
        fi
fi
# if [ -d /dev/clipboard ]; then
#     echo "/dev/clipboard exists and is a directory"
# else
#     echo "/dev/clipboard does not exist or is not a directory"
# fi

# xclip -o -sel clip > input.txt
# if [ $? -eq 0 ]; then
#    echo "input.txt успешно создан!"
#    exit 1
#else
    echo "Произошла ошибка: код $?"
#fi