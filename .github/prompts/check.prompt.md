---
description: Перевіряє структуру агента та проєкту, якість коду, складання, тести і YAML workflow. НЕ змінює файли проєкту.
agent: build-engineer
---

# Command: check

Дотримуйся `.github/agents/build-engineer.agent.md`.

**ВАЖЛИВО: ця команда лише читає та запускає перевірки. Заборонено створювати, змінювати чи
виправляти будь-які файли, зокрема запускати `cargo fmt` без `--check` (єдиний виняток —
дописати результат у `docs/ai-log.md`).** Якщо щось не так — повідом, але не виправляй.

## Передумови
- Корінь репозиторію.

## Перевірки (виконай усі, навіть якщо якась впала)
| # | Що перевіряється | Як |
|---|---|---|
| A1 | manifest існує і містить розділи «Роль», «Заборонені дії», «Критерії успішного завершення» | прочитати `.github/agents/build-engineer.agent.md` |
| A2 | 3 skills існують, кожен має розділи «Вхідні дані», «Результат», «Перевірки» | прочитати `.github/skills/*/SKILL.md` |
| A3 | 6 prompt-файлів існують: git-init, create-project, create-build, create-actions, check, init | `Get-ChildItem .github/prompts` |
| A4 | `init.prompt.md` виконує кроки в порядку git-init → create-project → create-build → create-actions → check | прочитати файл |
| P1 | існують `Cargo.toml`, `src/lib.rs`, `src/main.rs`, `tests/basic_addition.rs`, `ci.sh`, `ci.bat` | `Test-Path` |
| P2 | `.gitignore` містить `/target/` рівно один раз; `Cargo.toml` без зовнішніх залежностей | `Select-String` |
| Q1 | форматування | `cargo fmt --all -- --check` → exit 0 |
| Q2 | lint | `cargo clippy --all-targets -- -D warnings` → exit 0 |
| B1 | складання і тести проходять | `cmd.exe /d /c ci.bat` → exit 0 |
| B2 | `hello.exe` виводить `Hello, World!` | вивід B1 |
| B3 | тест `BasicAddition` пройшов | `test BasicAddition ... ok` у виводі |
| W1 | `ci.yml` існує, matrix має `ubuntu-latest`, `windows-latest`, `macos-latest` | прочитати файл |
| W2 | `ci.yml` викликає `ci.sh`/`ci.bat`, не містить `cargo `/`secrets.` | `Select-String` |
| G1 | `git status --porcelain` не містить `target/`; `git ls-files` не містить `target/`, `.exe`, `.env`, `.pem`, `.key` | git |

## Результат
Виведи таблицю `# | перевірка | OK/FAIL | доказ`, потім підсумок:
- `[check] OK: усі N перевірок пройдено` — або
- `[check] FAIL: провалено <список #>` + для кожної — причина і яка команда це виправить
  (наприклад, «запустіть /create-build»).

Допиши підсумок у `docs/ai-log.md`.
