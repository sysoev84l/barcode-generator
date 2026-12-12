#!/usr/bin/env bash

set -o nounset
set -o pipefail

output_file="input.txt"

echo "Начинаем генерацию ${output_file}"

if [[ -r /dev/clipboard ]]; then
    clipboard_source="/dev/clipboard"
else
    if ! command -v xclip >/dev/null 2>&1; then
        echo "Ошибка: файл /dev/clipboard недоступен, а утилита xclip не установлена." >&2
        exit 1
    fi
    clipboard_source=""
fi

if [[ -n "$clipboard_source" ]]; then
    if cat "$clipboard_source" > "$output_file"; then
        echo "Данные скопированы из буфера обмена Windows."
    else
        status=$?
        echo "Ошибка при чтении буфера обмена: код ${status}" >&2
        exit "$status"
    fi
else
    if xclip --out --selection clipboard clipboard > "$output_file"; then
        echo "Данные скопированы из буфера обмена Linux."
    else
        status=$?
        echo "Ошибка при чтении буфера обмена: код ${status}" >&2
        exit "$status"
    fi
fi

echo "${output_file} успешно создан!"