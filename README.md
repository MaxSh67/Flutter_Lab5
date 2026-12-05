# Угадай флаг

**Тема:** Приложение для изучения флагов стран. Показывает изображение флага и позволяет листать их нажатием кнопки «Следующий».
**Автор:** Шаранов Максим Иванович, группа ИСП-242  
**Дата сдачи:** 05.12.2026

---

## Стек и версии

- **Flutter:** 3.47.9
- **Dart:** 3.13.7
- **Платформа:** Web (Chrome)
- **IDE:** VS Code

---

## Скриншот приложения

![Скриншот приложения](img/step6_sharanov.png)

---

## Структура проекта

lib/
├── main.dart                # Точка входа, запуск приложения
├── flags_app.dart           # Корневой виджет MaterialApp (StatelessWidget)
├── flags_screen.dart        # Экран с флагами (StatefulWidget, setState, Random)
├── gradient_container.dart  # Градиентный фон (StatelessWidget, LinearGradient)
├── flag_image.dart          # Виджет изображения флага (StatelessWidget, параметр flag)
└── flags_data.dart          # Класс Flag и список флагов

## Как запустить

```bash
git clone https://github.com/MaxSh67/Flutter_Lab5.git
cd Flutter_Lab5
flutter pub get
flutter run -d chrome
```

## Что изучили

1. Random из dart:math - добавил элемент случайности: каждый раз выбирается новый флаг, не совпадающий с предыдущим.

2. Разбивка кода на файлы - вынес каждый виджет в отдельный `.dart`-файл, как учился в лабораторной 4-5.

3. Работа с assets - подключил 3 изображения флагов через `pubspec.yaml` и научился выводить их через `Image.asset`.

4. Градиентный фон - использовал `LinearGradient` в `BoxDecoration` для оформления экрана.