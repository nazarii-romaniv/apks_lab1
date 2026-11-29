---
description: Перевіряє Git-репозиторій, створює або оновлює .gitignore, показує стан Git.
agent: build-engineer
---

# Command: git-init

Дотримуйся `.github/agents/build-engineer.agent.md`.

## Передумови
- Встановлений Git (`git --version`).
- Поточний каталог — корінь репозиторію `apks_lab1`.

## Дії
1. Виконай `git rev-parse --is-inside-work-tree`. Якщо не `true` — STOP:
   «Це не Git-репозиторій. Див. docs/usage.md». `git init` не запускати.
2. Виконай `git branch --show-current` і повідом поточну гілку. Якщо гілка `master` або
   `develop` — попередь, що результат агента слід створювати в `feature/...`, але не
   перемикай гілку сам.
3. Створи або онови `.gitignore` за набором із `.github/skills/project-scaffold/SKILL.md`
   (розділ «.gitignore»): додай лише відсутні рядки, без дублікатів.
4. Виконай `git status --short` і покажи результат.
5. Допиши запис у `docs/ai-log.md`.

## Очікувані файли
- `.gitignore` з рядком `/target/` (рівно один раз).

## Перевірки
- `git rev-parse --is-inside-work-tree` → `true`
- `(Select-String -Path .gitignore -Pattern '^/target/$').Count` → `1`

## Повідомлення про помилку
`[git-init] FAIL: <що саме> — <як виправити>`
Успіх: `[git-init] OK: гілка <name>, .gitignore актуальний`.

Повторний запуск не створює дублікатів і не змінює інші файли.
