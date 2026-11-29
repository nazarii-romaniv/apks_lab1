---
name: build-and-test
description: Створює юніт-тест BasicAddition, налаштовує перевірки якості (cargo fmt, cargo clippy) і скрипти ci.sh / ci.bat, що збирають проєкт у release і запускають тести. Використовувати при налаштуванні або ремонті складання і тестування.
---

# Skill: build-and-test

## Коли застосовувати
- Після `project-scaffold`, коли існують `Cargo.toml` і `src/`, але немає тестів або `ci.*`.
- Команда `/create-build` або оркестратор `init`.

## Вхідні дані
| Параметр | Значення |
|---|---|
| Пакет | `apks_lab1` з `Cargo.toml` |
| Функція під тестом | `apks_lab1::add` |
| Профіль складання | `release` |
| Виконуваний файл | `target/release/hello` (`hello.exe` на Windows) |

## Результат (файли)
### `tests/basic_addition.rs`
Інтеграційний тест, що використовує публічний API бібліотеки:
```rust
use apks_lab1::add;

#[test]
#[allow(non_snake_case)]
fn BasicAddition() {
    assert_eq!(add(2, 3), 5);
    assert_eq!(add(-1, 1), 0);
}
```
- Назва тесту `BasicAddition` обов'язкова (вимога завдання), тому потрібен
  `#[allow(non_snake_case)]` — інакше clippy/rustc видасть попередження.
- Можна додати інші тести, але `BasicAddition` обов'язковий.
- Видаляти `tests/.gitkeep` НЕ потрібно (видалення заборонене manifest).

### `ci.bat` (Windows)
Послідовно, з `if errorlevel 1 exit /b 1` після кожного кроку:
```
cargo --version
cargo fmt --all -- --check
cargo clippy --all-targets -- -D warnings
cargo build --release
cargo test --release
target\release\hello.exe
```
Починається з `@echo off`, виводить `[ci] OK` наприкінці.

### `ci.sh` (Linux/macOS)
`#!/usr/bin/env bash`, `set -euo pipefail`, ті самі кроки, виконуваний файл —
`./target/release/hello`. Наприкінці `echo "[ci] OK"`.
Файл повинен мати LF і біт виконання: `git add --chmod=+x ci.sh`
(запропонувати користувачу виконати, бо агент не комітить).

## Перевірки (Windows, PowerShell)
1. `cargo --version` і `rustc --version` працюють. Якщо ні — STOP, повідомити
   «встановіть Rust: winget install Rustlang.Rustup».
2. Якщо `cargo fmt --all -- --check` падає — запусти `cargo fmt --all` (дозволено manifest)
   і повтори.
3. `cmd.exe /d /c ci.bat` → код виходу 0. (У PowerShell запускати саме так або `.\ci.bat`,
   не `& .ci.bat`.)
4. У виводі є `Hello, World!` і `[ci] OK`.
5. У виводі `cargo test` є `test BasicAddition ... ok` і `test result: ok`.
6. `git status --porcelain` не містить `target/`.

## Приклад
**Вхід:** проєкт після `project-scaffold`.
**Очікуваний результат:** `.\ci.bat` створює `target\release\hello.exe`, вивід cargo test:
`running 1 test` → `test BasicAddition ... ok` → `test result: ok. 1 passed; 0 failed`.

## Типовий сценарій помилки
**Симптом (Windows):** `error: linker 'link.exe' not found`.
**Причина:** не встановлені Visual Studio Build Tools з workload «Desktop development with C++»
(Rust toolchain `x86_64-pc-windows-msvc` використовує лінкер MSVC).
**Дія:** STOP, повідомити користувачу, що встановити. Нічого не змінювати.

**Симптом:** `warning: function 'BasicAddition' should have a snake case name` і падіння clippy
з `-D warnings`.
**Причина:** відсутній атрибут `#[allow(non_snake_case)]`.
**Дія:** додати атрибут над тестом, повторити перевірку 3, записати в `docs/ai-log.md`.

**Симптом:** `error: no such command: clippy` або `fmt`.
**Причина:** не встановлені компоненти rustup.
**Дія:** STOP, порадити `rustup component add clippy rustfmt`.
