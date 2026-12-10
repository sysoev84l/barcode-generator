#!/usr/bin/env bash
set -u

if ./get_input.sh && ./get_values.sh; then
    echo "values.js успешно сгенерирован!"
else
    echo "Произошла ошибка: код $?"
fi