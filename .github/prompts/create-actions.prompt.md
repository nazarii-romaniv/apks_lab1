---
description: Створює GitHub Actions workflow для Windows, Linux і macOS через skill github-actions.
agent: build-engineer
---

# Command: create-actions

Дотримуйся `.github/agents/build-engineer.agent.md`.
**Прочитай і виконай** `.github/skills/github-actions/SKILL.md`.

## Передумови
- Існують `ci.sh` і `ci.bat`. Якщо ні — STOP: «Спочатку виконайте /create-build».

## Дії
1. Створи або онови `.github/workflows/ci.yml` за вимогами skill. Якщо файл існує — не
   додавай другу job або другий matrix, а виправ існуючий.
2. Виконай перевірки 1–4 зі skill.
3. Підкажи користувачу наступний крок: закомітити, `git push`, відкрити вкладку Actions
   (перевірка 5 виконується користувачем).
4. Допиши запис у `docs/ai-log.md`.

## Очікувані файли
`.github/workflows/ci.yml`.

## Перевірки
Пункти 1–4 розділу «Перевірки» skill github-actions.

## Повідомлення про помилку
`[create-actions] FAIL: <перевірка> — <деталі>`
Успіх: `[create-actions] OK: matrix ubuntu/windows/macos, складання через ci-скрипти`.
