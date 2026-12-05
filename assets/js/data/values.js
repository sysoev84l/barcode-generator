const values = [
"xclip -o -sel clip > input.txt",
"if [ $? -eq 0 ]", " then",
"    echo "input.txt успешно создан!"",
"        exit 1",
"    else",
"        echo "Произошла ошибка: код $?"",
"fi"
]
