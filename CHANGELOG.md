# Changelog

Все значимые изменения проекта документируются в этом файле.

Формат основан на [Keep a Changelog](https://keepachangelog.com/ru/1.1.0/),
версии следуют [Semantic Versioning](https://semver.org/lang/ru/).

## [Unreleased]

## [1.0.0] - 2025-01-01

### Added
- Установщик Inno Setup (`LoomletLauncher-Setup.exe`) с установкой в `C:\loomlet`.
- Ярлыки в меню Пуск и на рабочем столе.
- Предложение перезагрузки на странице «Готово».
- Установка Microsoft OpenJDK 25 через официальный MSI Microsoft.
- Резервный источник JDK — Adoptium Temurin 25 MSI.
- Чтение `JAVA_HOME` из реестра после MSI и подстановка в процесс Gradle.
- Починка битого `JAVA_HOME` при старте лаунчера.
- Передача `JAVA_HOME` и `PATH` в процесс Gradle.

### Changed
- Убран WinGet — установка Java теперь через MSI.
- Обновлён README под новую установку.

### Fixed
- Ошибка `JAVA_HOME is set to an invalid directory` при запуске Gradle.
- Конфликт со старым `JAVA_HOME` после переустановки Java.
