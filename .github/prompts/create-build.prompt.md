---
description: Створює юніт-тест BasicAddition та скрипти ci.sh / ci.bat через skill build-and-test і запускає локальну збірку.
agent: build-engineer
---

# Command: create-build

Дотримуйся `.github/agents/build-engineer.agent.md`.
**Прочитай і виконай** `.github/skills/build-and-test/SKILL.md`.

## Передумови
- Існують `Cargo.toml`, `src/lib.rs`, `src/main.rs`. Якщо ні — STOP:
  «Спочатку виконайте /create-project».
- `cargo --version`, `cargo clippy --version`, `cargo fmt --version` працюють. Якщо ні — STOP
  з інструкцією встановлення (див. docs/usage.md).

## Дії
1. Створи або онови `tests/basic_addition.rs`, `ci.bat`, `ci.sh` за вимогами skill.
   Існуючі файли, що відповідають вимогам, не перезаписуй.
2. Виконай `cargo fmt --all`, щоб код відповідав стилю.
3. Запусти `cmd.exe /d /c ci.bat` у терміналі та дочекайся завершення.
4. Перевір вивід за розділом «Перевірки» skill.
5. Якщо помилка — дій за розділом «Типовий сценарій помилки» та правилами manifest
   (максимум 2 спроби виправлення).
6. Допиши запис у `docs/ai-log.md` (включно з помилками, якщо були).

## Очікувані файли
`tests/basic_addition.rs`, `ci.bat`, `ci.sh`, `Cargo.lock`; локально (не в Git) —
`target/release/hello.exe`.

## Перевірки
- `ci.bat` → exit code 0
- вивід містить `Hello, World!`, `test BasicAddition ... ok`, `[ci] OK`
- `git status --porcelain` не містить `target/`

## Повідомлення про помилку
`[create-build] FAIL: <крок: fmt|clippy|build|test|run> — <ключовий рядок помилки>`
Успіх: `[create-build] OK: hello.exe зібрано, BasicAddition passed`.
