---
description: Створює початковий Rust Hello World проєкт через skill project-scaffold.
agent: build-engineer
---

# Command: create-project

Дотримуйся `.github/agents/build-engineer.agent.md`.
**Прочитай і виконай** `.github/skills/project-scaffold/SKILL.md`.

## Передумови
- `/git-init` виконано (є `.gitignore`).
- `cargo --version` працює. Якщо ні — STOP з інструкцією встановлення (див. docs/usage.md).

## Дії
1. Для кожного файлу з розділу «Результат» skill: якщо файл існує і відповідає вимогам —
   пропусти (повідом `skip`); інакше створи / доповни. Не використовуй `cargo init`.
2. Онови секцію README між маркерами.
3. Виконай перевірки з розділу «Перевірки» skill.
4. Допиши запис у `docs/ai-log.md`.

## Очікувані файли
`Cargo.toml`, `src/lib.rs`, `src/main.rs`, `tests/.gitkeep`, секція в `README.md`.

## Перевірки
Усі пункти розділу «Перевірки» skill project-scaffold.

## Повідомлення про помилку
`[create-project] FAIL: <перевірка> — <деталі>`
Успіх: `[create-project] OK: створено N, пропущено M файлів`.
