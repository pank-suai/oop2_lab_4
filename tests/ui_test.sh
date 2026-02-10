#!/bin/bash

# Скрипт автоматизированного UI-тестирования с созданием скриншотов
# Использует AppleScript для управления окном Qt приложения на macOS

APP_NAME="MusicOrder"
IMAGES_DIR="images"

echo "=== UI-ТЕСТИРОВАНИЕ Qt ПРИЛОЖЕНИЯ ==="
echo ""

# Проверка наличия процесса
if ! pgrep -f "$APP_NAME" > /dev/null; then
    echo "Запуск приложения..."
    ./build/$APP_NAME &
    sleep 3
fi

echo "Создание тестовых скриншотов..."
echo ""

# Функция для создания скриншота окна приложения
take_screenshot() {
    local filename="$1"
    local description="$2"
    
    echo "📸 $description"
    
    # AppleScript для активации окна и создания скриншота
    osascript <<EOF
    tell application "System Events"
        set frontmost of first process whose name contains "MusicOrder" to true
        delay 0.5
    end tell
    
    do shell script "screencapture -l\$(osascript -e 'tell application \"System Events\" to get id of first window of first process whose name contains \"MusicOrder\"') '$IMAGES_DIR/$filename'"
EOF
    
    sleep 0.5
}

# Скриншот 1: Начальное состояние (по умолчанию)
take_screenshot "01_initial_state.png" "Начальное состояние формы"

# Проверка работы приложения через UI Automation
echo ""
echo "Выполнение UI-тестов..."
echo ""

# Тест 1: Минимальный заказ (1 час, без скидки)
echo "Тест 1: Минимальный заказ (гитара + начинающий + 1 час)"
osascript <<'EOF'
tell application "System Events"
    tell process "MusicOrder"
        click button "Рассчитать стоимость" of window 1
        delay 0.5
    end tell
end tell
EOF

take_screenshot "02_minimal_order.png" "Минимальный заказ без скидки"

# Тест 2: Заказ с 10% скидкой (2 часа)
echo "Тест 2: Заказ с 10% скидкой (барабаны + средний + 2 часа)"
osascript <<'EOF'
tell application "System Events"
    tell process "MusicOrder"
        -- Выбор барабанов
        click radio button "Уроки барабанов - 1200 руб/час" of group box "Тип музыкальной услуги" of scroll area 1 of window 1
        delay 0.3
        
        -- Выбор среднего уровня
        click radio button "Средний - 1000 руб/час" of group box "Уровень подготовки преподавателя" of scroll area 1 of window 1
        delay 0.3
        
        -- Выбор 2 часов
        click radio button "2 часа (доплата 200 руб)" of group box "Продолжительность занятий" of scroll area 1 of window 1
        delay 0.5
        
        -- Расчет
        click button "Рассчитать стоимость" of window 1
        delay 0.5
    end tell
end tell
EOF

take_screenshot "03_discount_10percent.png" "Заказ с 10% скидкой (2 часа)"

# Тест 3: Заказ с 15% скидкой (4 часа)
echo "Тест 3: Заказ с 15% скидкой (вокал + профессионал + 4 часа)"
osascript <<'EOF'
tell application "System Events"
    tell process "MusicOrder"
        -- Выбор вокала
        click radio button "Уроки вокала - 800 руб/час" of group box "Тип музыкальной услуги" of scroll area 1 of window 1
        delay 0.3
        
        -- Выбор профессионального уровня
        click radio button "Профессиональный - 2000 руб/час" of group box "Уровень подготовки преподавателя" of scroll area 1 of window 1
        delay 0.3
        
        -- Выбор 4 часов
        click radio button "4 часа (доплата 500 руб)" of group box "Продолжительность занятий" of scroll area 1 of window 1
        delay 0.5
        
        -- Расчет
        click button "Рассчитать стоимость" of window 1
        delay 0.5
    end tell
end tell
EOF

take_screenshot "04_discount_15percent.png" "Заказ с 15% скидкой (4 часа)"

# Тест 4: Максимальный заказ (8 часов)
echo "Тест 4: Максимальный заказ (клавишные + профессионал + 8 часов)"
osascript <<'EOF'
tell application "System Events"
    tell process "MusicOrder"
        -- Выбор клавишных
        click radio button "Уроки клавишных - 900 руб/час" of group box "Тип музыкальной услуги" of scroll area 1 of window 1
        delay 0.3
        
        -- 8 часов
        click radio button "8 часов (доплата 1200 руб)" of group box "Продолжительность занятий" of scroll area 1 of window 1
        delay 0.5
        
        -- Расчет
        click button "Рассчитать стоимость" of window 1
        delay 0.5
    end tell
end tell
EOF

take_screenshot "05_maximum_order.png" "Максимальный заказ (8 часов)"

# Тест 5: Проверка автоочистки результата
echo "Тест 5: Проверка автоочистки при изменении параметров"
osascript <<'EOF'
tell application "System Events"
    tell process "MusicOrder"
        -- Изменяем радиокнопку - результат должен очиститься
        click radio button "Уроки гитары - 1000 руб/час" of group box "Тип музыкальной услуги" of scroll area 1 of window 1
        delay 0.5
    end tell
end tell
EOF

take_screenshot "06_auto_clear.png" "Автоматическая очистка результата"

echo ""
echo "✓ Все UI-тесты выполнены"
echo "✓ Скриншоты сохранены в директории: $IMAGES_DIR/"
echo ""

# Проверка создания файлов
echo "Созданные скриншоты:"
ls -lh $IMAGES_DIR/*.png

echo ""
echo "=== UI-ТЕСТИРОВАНИЕ ЗАВЕРШЕНО ==="
