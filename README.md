# Loomlet Launcher

**Loomlet Launcher** — лаунчер Minecraft с Fabric для Windows 10 и Windows 11. Он подготавливает Java и игровые файлы, запускает клиент и показывает журнал Gradle/Minecraft.

## Возможности

- Проверяет наличие Microsoft OpenJDK 25 и предлагает установить его через WinGet.
- Загружает игровой проект Gradle из этого репозитория в `C:\loomlet\files-gradle`.
- Запускает Minecraft Fabric через Gradle.
- Проверяет ник игрока перед запуском.
- Показывает вывод Gradle и предоставляет быстрый доступ к папке модов и игровому журналу.
- Позволяет остановить запущенный игровой процесс.

## Требования

- Windows 10 или Windows 11.
- Python 3.10 или новее.
- Интернет для установки Java и загрузки игровых зависимостей.
- WinGet для автоматической установки Microsoft OpenJDK 25.

## Установка и запуск

Открой PowerShell в корневой папке репозитория и выполни:

```powershell
py -3 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
python launcher\main.py
```

При первом запуске нажми **УСТАНОВИТЬ**. Затем на экране проверки установи Java, если она отсутствует, и скачай игровые файлы Gradle. Когда компоненты будут готовы, введи игровой ник и нажми **ИГРАТЬ**.

> Лаунчер хранит игровой проект в `C:\loomlet\files-gradle`. Для установки в этот каталог текущей учётной записи Windows нужны права на запись в `C:\loomlet`.

## Моды и журналы

- Моды Fabric: `C:\loomlet\files-gradle\run\mods`.
- Игровой журнал: `C:\loomlet\files-gradle\run\logs\latest.log`.

Каталог `run` создаётся самой игровой средой. Игровые журналы, настройки и кэш игроков не хранятся в Git.

## Структура репозитория

- `launcher/main.py` — приложение лаунчера.
- `files-gradle/` — проект Fabric/Gradle, который лаунчер загружает в `C:\loomlet\files-gradle`.
- `requirements.txt` — Python-зависимости.
- `.github/workflows/build.yml` — автоматическая сборка проекта Fabric в GitHub Actions.

## Лицензия

Проект распространяется по лицензии MIT. Полный текст находится в файле [LICENSE](LICENSE).
