#!/bin/bash

# Мастер-скрипт для запуска всех тестов проекта
# Использование: ./tests/run_all_tests.sh

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║            ЗАПУСК ВСЕХ ТЕСТОВ ПРОЕКТА                          ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Цвета для вывода
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

FAILED=0

# Функция для вывода статуса
print_status() {
    if [ $1 -eq 0 ]; then
        echo -e "${GREEN}✓ $2${NC}"
    else
        echo -e "${RED}✗ $2${NC}"
        ((FAILED++))
    fi
}

echo -e "${BLUE}[1/3] Компиляция проекта...${NC}"
make clean > /dev/null 2>&1
make > /dev/null 2>&1
print_status $? "Компиляция основного приложения"

echo ""
echo -e "${BLUE}[2/3] Unit-тесты логики расчетов...${NC}"
g++ -std=c++23 -Wall -Wextra tests/test_calculations.cpp -o build/test_calculations > /dev/null 2>&1
if [ $? -eq 0 ]; then
    ./build/test_calculations
    print_status $? "Unit-тесты"
else
    print_status 1 "Unit-тесты (компиляция не удалась)"
fi

echo ""
echo -e "${BLUE}[3/3] Консольные тесты...${NC}"
./tests/console_test.sh
CONSOLE_STATUS=$?
print_status $CONSOLE_STATUS "Консольные тесты"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}✓✓✓ ВСЕ ТЕСТЫ ПРОЙДЕНЫ УСПЕШНО ✓✓✓${NC}"
    echo ""
    echo "Для запуска приложения используйте: make run"
    echo "Отчет о тестировании: TEST_SUMMARY.md"
    exit 0
else
    echo -e "${RED}⚠ Обнаружены проблемы в $FAILED категориях${NC}"
    exit 1
fi
