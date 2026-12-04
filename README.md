# FinLedger

Учебная бухгалтерская система на 1С:Предприятие 8.3. Документация проекта
находится в архиве `FinLedger_Codex_Documentation.zip`.

Для работы и проверки проекта нужна установленная платформа 1С:Предприятие 8.3.
BSL-код находится в `src/Configuration/CommonModules`. PostgreSQL запускается
через Docker Compose.

## Быстрые проверки

```bash
./scripts/check-project.sh
```

Отдельный статический анализ BSL:

```bash
java -jar ~/.local/share/finledger/tools/bsl-language-server.jar analyze \
  --srcDir ./src/Configuration \
  --workspaceDir . \
  --reporter console
```

Проверка Docker Compose не удаляет volume:

```bash
docker compose config --quiet
docker compose ps
```

Для запуска PostgreSQL скопируйте `.env.example` в `.env` и задайте пароль.
Файл `.env` не должен попадать в Git.

