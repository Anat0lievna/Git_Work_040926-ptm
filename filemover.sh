#!/bin/bash

# Запрос исходной и целевой директории у пользователя

# Запрос расширения файлов, которые нужно скопировать

# Запросить новое расширение для файлов.

# Проверка существования исходной директории и целевой директории

if [ ! -d "$source_directory" ]; then
  echo "Source dir doesn't exist"
  exit 1
fi

if [ ! -r "$source_directory" ]; then
  echo "Source dir is not Read permissions"
  exit 1
fi

if [ ! -d "$target_directory" ]; then
  echo "Target dir doesn't exist"
  exit 1
fi

if [ ! -w "$target_directory" ]; then
  echo "Target dir has now Write permissions"
  exit 1
fi



# Проверка, есть ли файлы с указанным расширением в исходной директории

# Копирование файлов с указанным расширением в целевую директорию

# Архивация исходных файлов.

