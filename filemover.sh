 #!/bin/bash

# Запрос исходной и целевой директории у пользователя
 while  True; do 
	read -p "Введите исходную директорию: " source_directory
 	if [ -z  "$source_directory" ]; then
         echo "Вы не ввели исходную директорию! Поле не может быть пустым!"
	continue      
	fi
 	if [ ! -d  "$source_directory" ]; then
 	 echo "Вы ввели неправильную исходную директорию!"
	continue 	
	fi
	break
 done	
 while True; do
	read -p "Введите целевую директорию!" target_directory
	 if [ -z  "$target_directory" ]; then
          echo "Введите целевую директорию! Поле не может быть пустым!"
	continue        
  	fi
	if [ ! -d  "$target_directory" ]; then
 	  echo "Вы ввели неправильную целевую директорию!"
	continue
	fi
	break
 done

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
read -p "Введите новое расширение файлов: " new_file_extension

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
matching_files=$(find "$source_directory" -maxdepth 1 -type f -name "*.$file_extension")

if [ -z "$matching_files" ]; then
    echo "В директории '$source_directory' нет файлов с расширением '.$file_extension'."
    exit 1
fi

echo "$matching_files"

# Копирование файлов с указанным расширением в целевую директорию



files=$(find "$source_directory" -type f -name "*.$file_extension")
cp $files "$target_destination"
echo "$files"


# Архивация исходных файлов.

# Получаем текущую дату в формате YYYY-MM-DD
current_date=$(date +%Y-%m-%d)

# Формируем полный путь и имя архива
archive_name="old_files_${current_date}.tar.gz"
archive_path="${target_directory}/${archive_name}"

echo "Архивация файлов..."
tar -czf "$archive_path" "$source_directory" "*.${file_extension}"
find "$source_directory" -maxdepth 1 -type f -name "*.${file_extension}" -delete

echo "Готово! Файлы упакованы в $archive_path и удалены из исходной директории."
