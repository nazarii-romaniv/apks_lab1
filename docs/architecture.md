# Архітектура AI-агента build-engineer

## 1. Яку проблему вирішує агент
Навіть мінімальний Rust проєкт для курсової чи лабораторної потребує кількох повторюваних кроків:
`Cargo.toml` з потрібною назвою бінарника, розділення на бібліотеку та виконуваний файл,
інтеграційний тест, перевірки форматування і lint-ів, скрипти складання для різних ОС,
matrix у GitHub Actions, `.gitignore`. Агент робить ці кроки відтворюваними: один запуск
оркестратора `init` у чистій гілці `develop` дає той самий результат, що й у гілці
`feature/hello-world`, а кожен крок перевіряє себе сам.

## 2. Компоненти

```mermaid
flowchart TD
    U[Користувач] -->|Run Prompt: init| O[init — оркестратор]
    O --> C1[git-init]
    O --> C2[create-project]
    O --> C3[create-build]
    O --> C4[create-actions]
    O --> C5[check]
    C2 -.читає.-> S1[skill: project-scaffold]
    C3 -.читає.-> S2[skill: build-and-test]
    C4 -.читає.-> S3[skill: github-actions]
    M[manifest: build-engineer.agent.md] -.правила для всіх.-> O
    C5 -->|OK / FAIL| U
```

| Компонент | Файл | Роль |
|---|---|---|
| Manifest | `.github/agents/build-engineer.agent.md` | роль, параметри, межі, заборони, критерії завершення |
| Skill project-scaffold | `.github/skills/project-scaffold/SKILL.md` | `Cargo.toml`, `src/lib.rs`, `src/main.rs`, `.gitignore`, README |
| Skill build-and-test | `.github/skills/build-and-test/SKILL.md` | тест `BasicAddition`, fmt/clippy, `ci.sh` / `ci.bat` |
| Skill github-actions | `.github/skills/github-actions/SKILL.md` | `ci.yml` з matrix 3 ОС |
| Command git-init | `.github/prompts/git-init.prompt.md` | перевірка репозиторію, `.gitignore`, стан Git |
| Command create-project | `.github/prompts/create-project.prompt.md` | виклик project-scaffold |
| Command create-build | `.github/prompts/create-build.prompt.md` | виклик build-and-test + локальна збірка |
| Command create-actions | `.github/prompts/create-actions.prompt.md` | виклик github-actions |
| Command check | `.github/prompts/check.prompt.md` | read-only перевірка всього |
| Orchestrator init | `.github/prompts/init.prompt.md` | послідовний запуск 1→5, зупинка при помилці |

## 3. Відповідність рекомендованій структурі методички
Структура повністю відповідає рекомендованій. Специфіка GitHub Copilot у VS Code:
- **Agent** — файл `*.agent.md` у `.github/agents/`, вибирається у списку агентів Copilot Chat.
- **Commands** — prompt files `*.prompt.md` у `.github/prompts/`, запускаються як `/назва`.
  Поле `agent: build-engineer` у frontmatter прив'язує команду до агента.
- **Skills** — `.github/skills/<name>/SKILL.md`. На плані Copilot Free автоматичне
  підхоплення skills може бути недоступне, тому кожна команда **явно** вказує агенту
  прочитати потрібний SKILL.md — агент працює на будь-якому плані.
- **Оркестратор** — prompt files не викликають один одного напряму, тому `init` дає агенту
  інструкцію прочитати й виконати кожен prompt-файл по черзі в межах одного запиту.
  Назва `/init` у чаті зайнята вбудованою командою VS Code, тому оркестратор запускається
  кнопкою Run Prompt з файлу або через `#file:` у запиті.

## 4. Дані між етапами
| Від → до | Що передається | Як перевіряється |
|---|---|---|
| git-init → create-project | наявний Git-репозиторій, `.gitignore` | `git rev-parse`, `/target/` у `.gitignore` |
| create-project → create-build | `Cargo.toml`, `src/lib.rs`, `src/main.rs` | `Test-Path`, `cargo metadata` |
| create-build → create-actions | робочі `ci.sh`, `ci.bat` | `ci.bat` exit 0 |
| create-actions → check | `.github/workflows/ci.yml` | YAML, matrix, відсутність `cargo` у yml |
| check → користувач | таблиця OK/FAIL | — |

## 5. Обробка помилок оркестратором
1. Кожен крок завершується рядком `[command] OK` або `[command] FAIL: ...`.
2. При FAIL агент може виправити проблему лише у своїй області відповідальності і максимум
   за 2 спроби; інакше — зупинка без запуску наступних кроків.
3. Відсутні інструменти (Rust, лінкер MSVC, clippy/rustfmt) агент не встановлює — зупиняється
   і каже, що встановити.
4. `check` ніколи не змінює файли, тому його результат — незалежний доказ.
5. Кожна помилка й рішення записуються в `docs/ai-log.md`.

## 6. Безпека
Агенту заборонено: видаляти файли (включно з `cargo clean`), push, commit, force-push, rebase,
reset, зміну захисту гілок, роботу із секретами, встановлення програм, додавання зовнішніх
залежностей. Коміти й push робить людина після перегляду змін.

## 7. Обмеження агента
- Агент налаштований лише на варіант Rust / Cargo; інша мова потребує зміни manifest і skills.
- Результат залежить від моделі: різні моделі генерують трохи різний код, але перевірки
  `check` гарантують виконання вимог.
- Тест `BasicAddition` названо за вимогою завдання, що суперечить стилю Rust, тому потрібен
  атрибут `#[allow(non_snake_case)]`.
- Перевірку GitHub Actions (зелені job) агент не виконує — це робить людина після push.
