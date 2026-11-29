---
name: github-actions
description: Створює .github/workflows/ci.yml з matrix ubuntu-latest / windows-latest / macos-latest, що встановлює Rust stable, лише викликає ci.sh або ci.bat і зберігає виконуваний файл як artifact. Використовувати при налаштуванні або ремонті CI.
---

# Skill: github-actions

## Коли застосовувати
- Існують робочі `ci.sh` і `ci.bat` (локальна перевірка build-and-test пройшла).
- Команда `/create-actions` або оркестратор `init`.

## Вхідні дані
| Параметр | Значення |
|---|---|
| Скрипти складання | `ci.sh`, `ci.bat` |
| Гілки | push: `master`, `develop`, `feature/**`; pull_request: `master`, `develop` |
| ОС | `ubuntu-latest`, `windows-latest`, `macos-latest` |
| Toolchain | Rust stable з компонентами `clippy`, `rustfmt` |
| Artifact | `target/release/hello` або `target/release/hello.exe` |

## Результат: `.github/workflows/ci.yml`
Вимоги:
- `name: CI`.
- `on:` `push` (гілки вище), `pull_request` (`master`, `develop`), `workflow_dispatch`.
- `permissions: contents: read`.
- `env: CARGO_TERM_COLOR: always`.
- **Одна** job `build-and-test`, `strategy.fail-fast: false`,
  `matrix.os: [ubuntu-latest, windows-latest, macos-latest]`, `runs-on: ${{ matrix.os }}`.
- `name` job містить ОС: `Build & test (${{ matrix.os }})`.
- Кроки:
  1. `actions/checkout@v4`
  2. `dtolnay/rust-toolchain@stable` з `components: clippy, rustfmt` — лише встановлення
     toolchain, не складання.
  3. Linux/macOS (`if: runner.os != 'Windows'`): `chmod +x ci.sh && ./ci.sh` (`shell: bash`)
  4. Windows (`if: runner.os == 'Windows'`): `.\ci.bat` (`shell: cmd`)
  5. `actions/upload-artifact@v4`, `name: hello-${{ matrix.os }}`,
     `path:` `target/release/hello` та `target/release/hello.exe`, `if-no-files-found: error`.
- **Заборонено** писати в `ci.yml` команди `cargo build`, `cargo test`, `rustc` — складання і
  тести лише через скрипти.
- Жодних `secrets.*`, токенів, `env` з паролями.

## Перевірки
1. Файл існує, є валідним YAML (перевір відступи: тільки пробіли, без табів).
2. Містить усі три рядки: `ubuntu-latest`, `windows-latest`, `macos-latest` — рівно в одному
   `matrix`.
3. Містить `ci.sh` і `ci.bat`, не містить `cargo `
   (PowerShell: `Select-String -Path .github/workflows/ci.yml -Pattern 'cargo '` → порожньо).
4. Не містить `secrets.`.
5. Після push користувачем: у вкладці Actions три job зелені, у кожній є artifact.

## Приклад
**Вхід:** робочі `ci.sh`, `ci.bat`.
**Очікуваний результат:** при push у `feature/hello-world` запускаються 3 job, кожна
завантажує artifact `hello-<os>`.

## Типовий сценарій помилки
**Симптом:** job на ubuntu/macos падає з `Permission denied: ./ci.sh`.
**Причина:** файл закомічено без біта виконання.
**Дія:** у workflow вже є `chmod +x`; додатково порадити користувачу
`git add --chmod=+x ci.sh` і закомітити.

**Симптом:** `upload-artifact` — `No files were found` на одній з ОС.
**Причина:** неправильний шлях (на Windows файл має розширення `.exe`).
**Дія:** перевірити, що в `path:` вказані обидва шляхи, записати в `docs/ai-log.md`.

**Симптом:** clippy падає лише в CI, а локально проходить.
**Причина:** у CI новіша версія stable з новими lint-ами.
**Дія:** виправити код за повідомленням clippy, локально виконати `rustup update stable`.
