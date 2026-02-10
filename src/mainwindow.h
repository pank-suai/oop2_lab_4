#pragma once

#include <QMainWindow>

QT_BEGIN_NAMESPACE
namespace Ui {
class MainWindow;
}
QT_END_NAMESPACE

class MainWindow : public QMainWindow {
  Q_OBJECT

public:
  MainWindow(QWidget *parent = nullptr);
  ~MainWindow();

private slots:
  void onCalculateClicked();
  void onSelectionChanged();

private:
  Ui::MainWindow *ui;
  
  int getServicePrice() const;
  int getLevelPrice() const;
  int getDurationPrice() const;
  int calculateDiscount(int total, int hours) const;
};
