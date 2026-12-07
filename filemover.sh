#!/bin/bash

# Запрос исходной и целевой директории у пользователя

# Запрос расширения файлов, которые нужно скопировать
read -p "Enter the file extension without the dot (e.g., txt): " file_extension
while [[ -z "$file_extension" || "$file_extension" == *.* ]]
do
    if [[ -z "$file_extension" ]]
    then
        echo "Error: The request cannot be empty."
    elif [[ "$file_extension" == *.* ]]
    then 
        echo "Error: The file extension cannot contain dots."
    fi

    read -p "Enter the file extension without the dot (e.g., txt): " file_extension
done
# Запросить новое расширение для файлов.

# Проверка существования исходной директории и целевой директории


# Проверка, есть ли файлы с указанным расширением в исходной директории

# Копирование файлов с указанным расширением в целевую директорию

# Архивация исходных файлов.

