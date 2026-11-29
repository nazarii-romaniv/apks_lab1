---
name: project-scaffold
description: Створює мінімальний Rust Hello World проєкт — Cargo.toml з бінарником hello, src/main.rs, бібліотечну функцію add у src/lib.rs, секцію README та початковий .gitignore. Використовувати при створенні нового проєкту або відновленні відсутніх файлів структури.
---

# Skill: project-scaffold

## Коли застосовувати
- Репозиторій не містить `Cargo.toml` або `src/main.rs`.
- Команда `/create-project` або оркестратор `init`.
- Перевірка `/check` повідомила про відсутні файли структури.

## Вхідні дані
| Параметр | Значення за замовчуванням |
|---|---|
| `language` | `rust` (edition 2021) |
| `package_name` | `apks_lab1` |
| `executable` | `hello` |

## Результат (файли)
```
Cargo.toml       — пакет apks_lab1, бібліотека + бінарник hello
src/
  lib.rs         — pub fn add(a: i32, b: i32) -> i32
  main.rs        — точка входу, виводить "Hello, World!"
tests/           — порожній каталог (заповнює build-and-test); додати tests/.gitkeep
docs/            — вже існує, не чіпати architecture.md і usage.md
.gitignore       — див. нижче
README.md        — лише секція між маркерами
```
**Не використовувати** `cargo init` / `cargo new` — створювати файли напряму.

### Вимоги до `Cargo.toml`
```toml
[package]
name = "apks_lab1"
version = "0.1.0"
edition = "2021"

[lib]
path = "src/lib.rs"

[[bin]]
name = "hello"
path = "src/main.rs"

[dependencies]
```
Секція `[dependencies]` порожня — зовнішні crates заборонені manifest.

### Вимоги до коду
- `src/lib.rs`: документаційний коментар `///` до `add`, функція `pub fn add(a: i32, b: i32) -> i32`.
- `src/main.rs`: `fn main()` виводить рівно `Hello, World!` через `println!`. Може використовувати
  `apks_lab1::add`, але перший рядок виводу — саме `Hello, World!`.
- Код має проходити `cargo fmt --check` і `cargo clippy -- -D warnings` без змін.

### .gitignore (мінімальний набір, без дублів)
```
/target/
**/*.rs.bk
*.pdb
.vs/
.vscode/*
!.vscode/extensions.json
.idea/
.env
*.pem
*.key
```
`Cargo.lock` **не** ігнорувати — для бінарних проєктів його комітять.
Якщо `.gitignore` існує — додай лише відсутні рядки.

### README.md
Знайди маркери `<!-- project:start -->` / `<!-- project:end -->`. Якщо їх немає — додай у
кінець файлу. Між ними: короткий опис проєкту, структура каталогів, команди запуску
(`cargo run --release`, `.\ci.bat`), посилання на `docs/usage.md`. Текст поза маркерами не змінювати.

## Перевірки
1. Файли `Cargo.toml`, `src/lib.rs`, `src/main.rs` існують.
2. `Cargo.toml` містить `name = "hello"` у секції `[[bin]]`.
3. `src/main.rs` містить рядок `Hello, World!`.
4. `.gitignore` містить `/target/` рівно один раз
   (PowerShell: `(Select-String -Path .gitignore -Pattern '^/target/$').Count` → `1`).
5. `cargo metadata --no-deps --format-version 1` завершується з кодом 0 (Cargo.toml валідний).

## Приклад
**Вхід:** репозиторій з `README.md`, `docs/` і `.github/`.
**Очікуваний результат:** створені `Cargo.toml`, `src/lib.rs`, `src/main.rs`, `tests/.gitkeep`,
`.gitignore`, у README з'явилась секція між маркерами; `docs/architecture.md` не змінений.

## Типовий сценарій помилки
**Симптом:** при повторному запуску `.gitignore` містить `/target/` двічі, з'являється рядок
`/target` без слеша в кінці, або README має дві секції проєкту.
**Причина:** файли дописано без перевірки наявності, або використано `cargo init`.
**Дія:** прибрати дублікати рядків редагуванням файлу (не видаленням файлу), повторити
перевірку 4, записати помилку в `docs/ai-log.md`.
