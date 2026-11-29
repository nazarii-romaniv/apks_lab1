---
description: Оркестратор — послідовно виконує git-init, create-project, create-build, create-actions і check; зупиняється при першій помилці.
agent: build-engineer
---

# Command: init (оркестратор)

> Запуск: кнопка **Run Prompt** у заголовку редактора цього файлу або запит у чаті
> `Виконай інструкції з файлу #file:.github/prompts/init.prompt.md`.
> **Не** вводьте `/init` — це вбудована команда VS Code, яка генерує copilot-instructions.md.

Дотримуйся `.github/agents/build-engineer.agent.md`.

Ти виконуєш повний сценарій. Інші команди не викликаються автоматично, тому для кожного кроку
**прочитай відповідний prompt-файл і виконай усі його дії та перевірки** так, ніби користувач
запустив цю команду.

## Передумови (перевір перед кроком 1)
- `git --version`, `cargo --version`, `cargo clippy --version`, `cargo fmt --version` працюють.
  Якщо ні — STOP з переліком того, що встановити.
- Існує `.github/agents/build-engineer.agent.md` і всі 3 skills.

## Порядок
| Крок | Prompt-файл | Вхід від попереднього кроку |
|---|---|---|
| 1 | `.github/prompts/git-init.prompt.md` | — |
| 2 | `.github/prompts/create-project.prompt.md` | `.gitignore` існує |
| 3 | `.github/prompts/create-build.prompt.md` | `Cargo.toml`, `src/*` існують |
| 4 | `.github/prompts/create-actions.prompt.md` | `ci.sh`, `ci.bat` працюють |
| 5 | `.github/prompts/check.prompt.md` | усі файли створені |

## Правила
1. Після кожного кроку виведи його рядок статусу (`[<command>] OK` / `FAIL`).
2. Якщо крок завершився `FAIL` і manifest не дозволяє виправити автоматично — **зупинись**,
   не виконуй наступні кроки. Виведи, на якому кроці зупинка, і що зробити.
3. Кроки ідемпотентні: при повторному запуску існуючі коректні файли пропускаються,
   нічого не дублюється і не видаляється.
4. Не роби `git commit` і `git push` — лише підкажи команди в кінці.
5. Не вважай роботу завершеною, якщо крок 5 (`check`) не повернув `OK`.

## Фінальний звіт
```
| Крок | Команда         | Статус | Доказ                          |
|------|-----------------|--------|--------------------------------|
| 1    | git-init        | OK     | гілка feature/hello-world      |
| 2    | create-project  | OK     | створено 4, пропущено 0        |
| 3    | create-build    | OK     | BasicAddition passed           |
| 4    | create-actions  | OK     | matrix 3 ОС                    |
| 5    | check           | OK     | 14/14                          |
```
Далі — запропоновані коміти (окремо: проєкт, тести/скрипти, CI, журнал) і `git push`.
Допиши звіт у `docs/ai-log.md`.
