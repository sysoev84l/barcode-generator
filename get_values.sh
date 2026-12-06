#!/usr/bin/env bash
set -euo pipefail

echo "Генерируем values.js!"

input_file="input.txt"
output_file="./assets/js/data/values.js"
output_dir=$(dirname -- "$output_file")

# Проверяем входные данные и создаём каталог назначения при необходимости.
if [[ ! -r "$input_file" ]]; then
    printf 'Ошибка: файл не найден или недоступен для чтения: %s\n' "$input_file" >&2
    exit 1
fi
mkdir -p -- "$output_dir"

# Формируем JavaScript-строки, экранируя специальные символы и кавычки.
# Точки с запятой сохраняют исходное назначение: разделяют значения.
tmp_file=$(mktemp "${output_file}.tmp.XXXXXX")
trap 'rm -f -- "$tmp_file"' EXIT

awk '
function quote(value,    result, i, char) {
    result = "\""
    for (i = 1; i <= length(value); i++) {
        char = substr(value, i, 1)
        if (char == "\\" || char == "\"") {
            result = result "\\"
        } else if (char == "\r") {
            result = result "\\r"
            continue
        } else if (char == "\t") {
            result = result "\\t"
            continue
        }
        result = result char
    }
    return result "\""
}
{
    count = split($0, values, ";")
    for (i = 1; i <= count; i++) {
        if (emitted++) {
            printf ",\n"
        }
        printf "  %s", quote(values[i])
    }
}
END {
    printf "\n"
}
' "$input_file" > "$tmp_file"

{
    printf 'const values = [\n'
    cat -- "$tmp_file"
    printf '];\n'
} > "${tmp_file}.js"

# Атомарно заменяем результат, чтобы не оставить частично записанный файл.
mv -- "${tmp_file}.js" "$output_file"
rm -f -- "$tmp_file"
trap - EXIT