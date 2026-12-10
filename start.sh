#!/usr/bin/env bash

# Завершаться при ошибке команды, использовании необъявленной переменной
# или ошибке в конвейере.
set -Eeuo pipefail

if (($# == 0)) || [[ -z "$1" ]]; then
    echo "Ошибка: первый параметр отсутствует" >&2
    echo "Скрипт ./git_push.sh не будет запущен" >&2
    echo "Для создания коммита необходимо указать текст" >&2
    echo "Использование: ./start.sh <текст>" >&2
    exit 1
fi

if ! ./get_barcodes.sh; then
    status=$?
    echo "Произошла ошибка при генерации штрихкодов: код ${status}" >&2
    exit "$status"
fi
echo "Штрихкоды успешно сгенерированы!"

# Открываем HTML-файл в доступном браузере.
if command -v google-chrome >/dev/null 2>&1; then
    echo "Google Chrome is installed"
    nohup google-chrome index.html > /dev/null 2>&1 &
    
    if [ $? -eq 0 ]; then
        echo "Штрихкоды открыты в Linux."
    else
        echo "Не удалось открыть index.html в Google Chrome." >&2
    fi

else

    if command -v start >/dev/null 2>&1; then
        
        if start chrome "$(pwd)/index.html"; then
            echo "Штрихкоды открыты в браузере Windows."
        else
            echo "Не удалось открыть index.html в браузере Windows." >&2
        fi
    else
        echo "Браузер не найден. Откройте файл $(pwd)/index.html вручную." >&2
    fi
   
fi

# if google-chrome "index.html"; then
#     echo "Штрихкоды открыты в Linux."
# else
#     echo "Не удалось открыть index.html в Google Chrome." >&2
# fi

# elif command -v start >/dev/null 2>&1; then




# Сохраняем все аргументы как единый текст сообщения коммита.
commit_message="$*"

echo "Запускаем ./git_push.sh с текстом коммита"
if ./git_push.sh "$commit_message"; then
    echo "Коммит «$commit_message» успешно создан!"
else
    status=$?
    echo "Произошла ошибка при создании коммита: код ${status}" >&2
    exit "$status"
fi