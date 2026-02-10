#include "mainwindow.h"
#include <QApplication>

// Главная функция программы - точка входа
int main(int argc, char *argv[]) {
  // Создание объекта приложения Qt
  QApplication app(argc, argv);

  // Создание главного окна приложения
  MainWindow window;
  // Отображение окна на экране
  window.show();

  // Запуск цикла обработки событий приложения
  return app.exec();
}
