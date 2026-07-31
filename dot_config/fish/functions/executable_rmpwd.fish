# Remove current directory
function rmpwd
    # Запоминаем текущую директорию
    set current_dir (pwd)
    # Запрашиваем подтверждение у пользователя
    read -P "Вы уверены, что хотите удалить '$current_dir'? (y/n): " answer
    # Проверяем ответ
    if test "$answer" = y -o "$answer" = Y
        # Переходим на родительскую директорию
        cd ..
        # Удаляем директорию
        rm -rf "$current_dir"
        echo "Директория '$current_dir' удалена."
    else
        echo "Операция отменена."
    end
end
