#include "mainwindow.h"
#include "ui_mainwindow.h"

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent), ui(new Ui::MainWindow) {
  ui->setupUi(this);

  connect(ui->calculateButton, &QPushButton::clicked, this, &MainWindow::onCalculateClicked);

  connect(ui->serviceGuitar, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
  connect(ui->serviceDrums, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
  connect(ui->serviceKeyboard, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
  connect(ui->serviceVocal, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);

  connect(ui->levelBeginner, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
  connect(ui->levelIntermediate, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
  connect(ui->levelProfessional, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);

  connect(ui->duration1hour, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
  connect(ui->duration2hours, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
  connect(ui->duration4hours, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
  connect(ui->duration8hours, &QRadioButton::toggled, this, &MainWindow::onSelectionChanged);
}

MainWindow::~MainWindow() {
  delete ui;
}

void MainWindow::onCalculateClicked() {
  int servicePrice = getServicePrice();
  int levelPrice = getLevelPrice();
  int durationPrice = getDurationPrice();

  int hours = 1;
  if (ui->duration2hours->isChecked()) hours = 2;
  if (ui->duration4hours->isChecked()) hours = 4;
  if (ui->duration8hours->isChecked()) hours = 8;

  int totalPerHour = servicePrice + levelPrice;
  int total = totalPerHour * hours + durationPrice;

  int discount = calculateDiscount(total, hours);
  int finalPrice = total - discount;

  QString result;
  if (discount > 0) {
    result = QString("Итоговая стоимость: %1 руб.\n(Скидка %2 руб. применена за большой заказ!)").arg(finalPrice).arg(discount);
  } else {
    result = QString("Итоговая стоимость: %1 руб.").arg(finalPrice);
  }

  ui->resultLabel->setText(result);
}

void MainWindow::onSelectionChanged() {
  ui->resultLabel->clear();
}

int MainWindow::getServicePrice() const {
  if (ui->serviceGuitar->isChecked()) return 1000;
  if (ui->serviceDrums->isChecked()) return 1200;
  if (ui->serviceKeyboard->isChecked()) return 900;
  if (ui->serviceVocal->isChecked()) return 800;
  return 0;
}

int MainWindow::getLevelPrice() const {
  if (ui->levelBeginner->isChecked()) return 500;
  if (ui->levelIntermediate->isChecked()) return 1000;
  if (ui->levelProfessional->isChecked()) return 2000;
  return 0;
}

int MainWindow::getDurationPrice() const {
  if (ui->duration1hour->isChecked()) return 0;
  if (ui->duration2hours->isChecked()) return 200;
  if (ui->duration4hours->isChecked()) return 500;
  if (ui->duration8hours->isChecked()) return 1200;
  return 0;
}

int MainWindow::calculateDiscount(int total, int hours) const {
  if (hours >= 4) {
    return total * 15 / 100;
  }
  if (hours >= 2) {
    return total * 10 / 100;
  }
  return 0;
}
