# apks_lab1 — AI-агент для автоматизації розробки та CI/CD

| | |
|---|---|
| **Студент** | Романів Назарій Романович |
| **Група** | КІ-407 |
| **Лабораторна робота** | № 1 |
| **Варіант** | 16 → 4: Rust / Cargo / cargo test |
| **AI-інструмент** | GitHub Copilot (VS Code, Agent mode) |

## Опис
Репозиторій містить AI-агента `build-engineer` для GitHub Copilot. Агент має 3 skills,
5 commands і оркестратор `init`. Він генерує, складає, тестує та налаштовує CI для
кросплатформного Rust Hello World.

- Гілка `develop` — лише агент та інструкції.
- Гілка `feature/hello-world` — результат запуску агента: код, тести, CI.

## Швидкий запуск агента
1. Відкрийте репозиторій у VS Code, увійдіть у GitHub Copilot.
2. Відкрийте Copilot Chat → режим **Agent** → агент **build-engineer**.
3. Відкрийте `.github/prompts/init.prompt.md` і натисніть ▷ **Run Prompt** (або напишіть у чат
   `Виконай інструкції з файлу #file:.github/prompts/init.prompt.md`). Не вводьте `/init` —
   це вбудована команда VS Code.
4. Погоджуйтеся на запуск команд у терміналі, коли агент попросить.
5. Перевірка без змін: `/check`.

Детально: [docs/usage.md](docs/usage.md). Архітектура: [docs/architecture.md](docs/architecture.md).
Журнал AI: [docs/ai-log.md](docs/ai-log.md).

## Структура агента
```
.github/
├── agents/build-engineer.agent.md     # manifest
├── prompts/                           # commands
│   ├── git-init.prompt.md
│   ├── create-project.prompt.md
│   ├── create-build.prompt.md
│   ├── create-actions.prompt.md
│   ├── check.prompt.md
│   └── init.prompt.md                 # оркестратор
└── skills/
    ├── project-scaffold/SKILL.md
    ├── build-and-test/SKILL.md
    └── github-actions/SKILL.md
```

<!-- project:start -->
## Rust Hello World

Мінімальний кросплатформний проєкт Rust/Cargo з бібліотекою `add` та виконавчим файлом `hello`.

Структура:
- `src/lib.rs` — функція `add`
- `src/main.rs` — точка входу `hello`
- `tests/basic_addition.rs` — тест `BasicAddition`
- `ci.sh`, `ci.bat` — локальні перевірки збірки

Команди:
- `cargo run --release`
- `.\ci.bat`
- `./ci.sh`

Детальна інструкція: [docs/usage.md](docs/usage.md).
<!-- project:end -->
