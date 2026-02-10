TARGET = main
CXX = g++
CXXFLAGS = -std=c++23 -Wall -Wextra -g -fPIC
MOC = /opt/homebrew/share/qt/libexec/moc
UIC = /opt/homebrew/share/qt/libexec/uic

QT_FRAMEWORKS = /opt/homebrew/lib
QT_INCLUDE = -F$(QT_FRAMEWORKS) -I$(QT_FRAMEWORKS)/QtWidgets.framework/Headers -I$(QT_FRAMEWORKS)/QtGui.framework/Headers -I$(QT_FRAMEWORKS)/QtCore.framework/Headers
QT_LIBS = -F$(QT_FRAMEWORKS) -framework QtWidgets -framework QtGui -framework QtCore

SRC_DIR = src
BUILD_DIR = build
DOCS_DIR = docs

CPP_SOURCES = $(wildcard $(SRC_DIR)/*.cpp)
UI_FILES = $(wildcard $(SRC_DIR)/*.ui)
HEADERS = $(wildcard $(SRC_DIR)/*.h)

UI_HEADERS = $(patsubst $(SRC_DIR)/%.ui, $(BUILD_DIR)/ui_%.h, $(UI_FILES))
MOC_SOURCES = $(patsubst $(SRC_DIR)/%.h, $(BUILD_DIR)/moc_%.cpp, $(filter-out $(SRC_DIR)/ui_%.h, $(HEADERS)))

CPP_OBJECTS = $(patsubst $(SRC_DIR)/%.cpp, $(BUILD_DIR)/%.o, $(CPP_SOURCES))
MOC_OBJECTS = $(patsubst $(BUILD_DIR)/moc_%.cpp, $(BUILD_DIR)/moc_%.o, $(MOC_SOURCES))

ALL_OBJECTS = $(CPP_OBJECTS) $(MOC_OBJECTS)
EXECUTABLE = $(BUILD_DIR)/$(TARGET)

DOC_SOURCE = $(DOCS_DIR)/index.typ
DOC_OUTPUT = $(BUILD_DIR)/index.pdf

.PHONY: all run docs clean

all: $(EXECUTABLE) $(DOC_OUTPUT)

run: $(EXECUTABLE)
	@$(EXECUTABLE)

docs: $(DOC_OUTPUT)

$(EXECUTABLE): $(ALL_OBJECTS)
	@echo "🔗 Создание ссылок"
	@$(CXX) $(ALL_OBJECTS) $(QT_LIBS) -o $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp $(UI_HEADERS)
	@mkdir -p $(BUILD_DIR)
	@echo "🤖 Компиляция $<..."
	@$(CXX) $(CXXFLAGS) $(QT_INCLUDE) -I$(BUILD_DIR) -c $< -o $@

$(BUILD_DIR)/moc_%.o: $(BUILD_DIR)/moc_%.cpp
	@echo "🤖 Компиляция $<..."
	@$(CXX) $(CXXFLAGS) $(QT_INCLUDE) -c $< -o $@

$(BUILD_DIR)/moc_%.cpp: $(SRC_DIR)/%.h
	@mkdir -p $(BUILD_DIR)
	@echo "🔄 Генерация MOC для $<..."
	@$(MOC) $(QT_INCLUDE) $< -o $@

$(BUILD_DIR)/ui_%.h: $(SRC_DIR)/%.ui
	@mkdir -p $(BUILD_DIR)
	@echo "🎨 Генерация UI для $<..."
	@$(UIC) $< -o $@

$(DOC_OUTPUT): $(DOC_SOURCE)
	@mkdir -p $(BUILD_DIR)
	@echo "🗒️ Сборка документации"
	@typst compile --root .. $< $@

clean:
	@echo "🔥 Очистка проекта..."
	@rm -rf $(BUILD_DIR)
