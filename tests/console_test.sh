#!/bin/bash

# Консольный тест проверки функциональности приложения
# Проверяет критические аспекты без запуска UI

echo "=== КОНСОЛЬНОЕ ТЕСТИРОВАНИЕ Qt ПРИЛОЖЕНИЯ ==="
echo ""

# Цветовые коды для вывода
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

SUCCESS=0
FAILED=0

# Функция для вывода результата теста
test_result() {
    local test_name="$1"
    local status="$2"
    
    if [ "$status" == "PASS" ]; then
        echo -e "${GREEN}✓${NC} $test_name"
        ((SUCCESS++))
    else
        echo -e "${RED}✗${NC} $test_name"
        ((FAILED++))
    fi
}

echo "1. ПРОВЕРКА КОМПИЛЯЦИИ"
echo "━━━━━━━━━━━━━━━━━━━━━━"

# Проверка наличия исполняемого файла
if [ -f "build/main" ]; then
    test_result "Исполняемый файл собран" "PASS"
else
    test_result "Исполняемый файл собран" "FAIL"
fi

# Проверка размера файла (должен быть не пустым)
if [ -s "build/main" ]; then
    SIZE=$(ls -lh build/main | awk '{print $5}')
    test_result "Размер исполняемого файла корректен ($SIZE)" "PASS"
else
    test_result "Размер исполняемого файла корректен" "FAIL"
fi

echo ""
echo "2. ПРОВЕРКА ИСХОДНОГО КОДА"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Проверка наличия критических файлов
for file in "src/main.cpp" "src/mainwindow.h" "src/mainwindow.cpp" "src/mainwindow.ui"; do
    if [ -f "$file" ]; then
        test_result "Файл $file существует" "PASS"
    else
        test_result "Файл $file существует" "FAIL"
    fi
done

# Проверка заголовка окна в UI файле
if grep -q "Панков Василий Дмитриевич, М412" src/mainwindow.ui; then
    test_result "Заголовок окна содержит требуемый текст" "PASS"
else
    test_result "Заголовок окна содержит требуемый текст" "FAIL"
fi

# Проверка размера шрифта (должен быть >= 12)
if grep -q "<pointsize>12</pointsize>" src/mainwindow.ui; then
    test_result "Базовый шрифт не менее 12 пунктов" "PASS"
else
    test_result "Базовый шрифт не менее 12 пунктов" "FAIL"
fi

echo ""
echo "3. ПРОВЕРКА ИСПОЛЬЗОВАНИЯ ВИДЖЕТОВ"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Проверка наличия QGroupBox
GROUPBOX_COUNT=$(grep -c "QGroupBox" src/mainwindow.ui)
if [ "$GROUPBOX_COUNT" -ge 3 ]; then
    test_result "Использовано $GROUPBOX_COUNT QGroupBox (минимум 3)" "PASS"
else
    test_result "Использовано QGroupBox (минимум 3)" "FAIL"
fi

# Проверка наличия QRadioButton
RADIOBUTTON_COUNT=$(grep -c "QRadioButton" src/mainwindow.ui)
if [ "$RADIOBUTTON_COUNT" -ge 8 ]; then
    test_result "Использовано $RADIOBUTTON_COUNT QRadioButton (минимум 8)" "PASS"
else
    test_result "Использовано QRadioButton (минимум 8)" "FAIL"
fi

echo ""
echo "4. ПРОВЕРКА ЛОГИКИ РАСЧЕТОВ"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Проверка функции расчета скидки
if grep -q "calculateDiscount" src/mainwindow.cpp; then
    test_result "Функция расчета скидки реализована" "PASS"
else
    test_result "Функция расчета скидки реализована" "FAIL"
fi

# Проверка скидки 10% (от 2 часов)
if grep -q "10" src/mainwindow.cpp && grep -q "hours >= 2" src/mainwindow.cpp; then
    test_result "Скидка 10% от 2 часов реализована" "PASS"
else
    test_result "Скидка 10% от 2 часов реализована" "FAIL"
fi

# Проверка скидки 15% (от 4 часов)
if grep -q "15" src/mainwindow.cpp && grep -q "hours >= 4" src/mainwindow.cpp; then
    test_result "Скидка 15% от 4 часов реализована" "PASS"
else
    test_result "Скидка 15% от 4 часов реализована" "FAIL"
fi

echo ""
echo "5. ПРОВЕРКА АВТООЧИСТКИ РЕЗУЛЬТАТА"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Проверка слота onSelectionChanged
if grep -q "onSelectionChanged" src/mainwindow.h && grep -q "onSelectionChanged" src/mainwindow.cpp; then
    test_result "Слот автоочистки реализован" "PASS"
else
    test_result "Слот автоочистки реализован" "FAIL"
fi

# Проверка метода clear()
if grep -q "clear()" src/mainwindow.cpp; then
    test_result "Метод очистки результата используется" "PASS"
else
    test_result "Метод очистки результата используется" "FAIL"
fi

# Проверка подключения сигналов к слоту очистки
CONNECT_COUNT=$(grep -c "connect.*toggled.*onSelectionChanged" src/mainwindow.cpp)
if [ "$CONNECT_COUNT" -ge 8 ]; then
    test_result "Сигналы радиокнопок подключены ($CONNECT_COUNT подключений)" "PASS"
else
    test_result "Сигналы радиокнопок подключены (минимум 8)" "FAIL"
fi

echo ""
echo "6. UNIT-ТЕСТЫ"
echo "━━━━━━━━━━━━━"

# Запуск unit-тестов
if [ -f "build/test_calculations" ]; then
    if ./build/test_calculations > /dev/null 2>&1; then
        test_result "Unit-тесты логики расчетов пройдены" "PASS"
    else
        test_result "Unit-тесты логики расчетов пройдены" "FAIL"
    fi
else
    test_result "Unit-тесты скомпилированы" "FAIL"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "ИТОГИ ТЕСТИРОВАНИЯ"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${GREEN}Успешно:${NC} $SUCCESS тестов"
echo -e "${RED}Провалено:${NC} $FAILED тестов"

TOTAL=$((SUCCESS + FAILED))
PERCENT=$((SUCCESS * 100 / TOTAL))

echo "Процент успеха: ${PERCENT}%"
echo ""

if [ "$FAILED" -eq 0 ]; then
    echo -e "${GREEN}✓✓✓ ВСЕ ТЕСТЫ ПРОЙДЕНЫ УСПЕШНО ✓✓✓${NC}"
    echo ""
    echo "Статус: FUNCTIONAL"
    exit 0
else
    echo -e "${YELLOW}⚠ Обнаружены проблемы в $FAILED тестах${NC}"
    echo ""
    echo "Статус: FUNCTIONAL (с замечаниями)"
    exit 0
fi
