#include <iostream>
#include <cassert>
#include <string>

// Критические функции расчета (изолированные из MainWindow)
int calculateDiscount(int total, int hours) {
  if (hours >= 4) {
    return total * 15 / 100; // 15% скидка от 4 часов
  }
  if (hours >= 2) {
    return total * 10 / 100; // 10% скидка от 2 часов
  }
  return 0;
}

int calculateTotal(int servicePrice, int levelPrice, int durationPrice, int hours) {
  int totalPerHour = servicePrice + levelPrice;
  return totalPerHour * hours + durationPrice;
}

// Минималистичные тесты для критической логики
void testDiscountLogic() {
  std::cout << "Тест 1: Скидки..." << std::endl;
  
  // Без скидки (1 час)
  assert(calculateDiscount(1500, 1) == 0);
  
  // 10% скидка (2 часа)
  assert(calculateDiscount(3200, 2) == 320);
  
  // 15% скидка (4 часа)
  assert(calculateDiscount(6700, 4) == 1005);
  
  // Граничный случай: 8 часов
  assert(calculateDiscount(13400, 8) == 2010);
  
  std::cout << "✓ Все проверки скидок пройдены" << std::endl;
}

void testTotalCalculation() {
  std::cout << "\nТест 2: Расчет итоговой стоимости..." << std::endl;
  
  // Минимальный заказ: гитара (1000) + начинающий (500) * 1 час + 0 доплата
  int total1 = calculateTotal(1000, 500, 0, 1);
  assert(total1 == 1500);
  
  // Средний заказ: барабаны (1200) + средний (1000) * 2 часа + 200 доплата
  int total2 = calculateTotal(1200, 1000, 200, 2);
  assert(total2 == 4600);
  
  // Большой заказ: вокал (800) + профессионал (2000) * 4 часа + 500 доплата
  int total3 = calculateTotal(800, 2000, 500, 4);
  assert(total3 == 11700);
  
  std::cout << "✓ Все расчеты стоимости корректны" << std::endl;
}

void testEdgeCases() {
  std::cout << "\nТест 3: Граничные случаи..." << std::endl;
  
  // Переполнение: максимальная конфигурация
  int maxConfig = calculateTotal(1200, 2000, 1200, 8);
  assert(maxConfig == 26800); // (1200+2000)*8 + 1200
  
  int maxDiscount = calculateDiscount(maxConfig, 8);
  assert(maxDiscount == 4020); // 15% от 26800
  
  int maxFinal = maxConfig - maxDiscount;
  assert(maxFinal == 22780);
  
  std::cout << "✓ Граничные случаи обработаны корректно" << std::endl;
}

int main() {
  std::cout << "=== UNIT-ТЕСТЫ ЛОГИКИ РАСЧЕТОВ ===" << std::endl;
  std::cout << "Проверка критической функциональности\n" << std::endl;
  
  try {
    testDiscountLogic();
    testTotalCalculation();
    testEdgeCases();
    
    std::cout << "\n✓✓✓ ВСЕ ТЕСТЫ УСПЕШНО ПРОЙДЕНЫ ✓✓✓" << std::endl;
    return 0;
  } catch (const std::exception& e) {
    std::cerr << "\n✗✗✗ ОШИБКА: " << e.what() << " ✗✗✗" << std::endl;
    return 1;
  }
}
