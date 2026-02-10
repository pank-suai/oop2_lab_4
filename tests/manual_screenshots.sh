#!/bin/bash

# Простой скрипт для создания скриншотов Qt приложения
# Использует screencapture для создания скриншота всего экрана

echo "=== СОЗДАНИЕ СКРИНШОТОВ ==="
echo ""
echo "Приложение должно быть запущено и видимо на экране."
echo "Пожалуйста, выполните следующие действия и нажмите Enter после каждого:"
echo ""

read -p "1. Откройте приложение и установите начальное состояние. Нажмите Enter для скриншота..." 
screencapture -x images/01_initial_state.png
echo "✓ Скриншот 1 сохранен: 01_initial_state.png"
echo ""

read -p "2. Нажмите кнопку 'Рассчитать стоимость' (минимальный заказ). Нажмите Enter для скриншота..."
screencapture -x images/02_minimal_order.png
echo "✓ Скриншот 2 сохранен: 02_minimal_order.png"
echo ""

read -p "3. Выберите: Барабаны + Средний + 2 часа. Нажмите 'Рассчитать'. Нажмите Enter для скриншота..."
screencapture -x images/03_discount_10percent.png
echo "✓ Скриншот 3 сохранен: 03_discount_10percent.png"
echo ""

read -p "4. Выберите: Вокал + Профессионал + 4 часа. Нажмите 'Рассчитать'. Нажмите Enter для скриншота..."
screencapture -x images/04_discount_15percent.png
echo "✓ Скриншот 4 сохранен: 04_discount_15percent.png"
echo ""

read -p "5. Измените радиокнопку (результат должен очиститься). Нажмите Enter для скриншота..."
screencapture -x images/05_auto_clear.png
echo "✓ Скриншот 5 сохранен: 05_auto_clear.png"
echo ""

echo "✓✓✓ Все скриншоты созданы! ✓✓✓"
echo ""
echo "Проверка созданных файлов:"
ls -lh images/*.png
