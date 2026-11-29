# Інструкція з використання

## 1. Що встановити (Windows)
```powershell
winget install --id Git.Git -e
winget install --id Rustlang.Rustup -e
winget install --id Microsoft.VisualStudioCode -e
winget install --id Microsoft.VisualStudio.2022.BuildTools -e --override "--passive --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
```
Visual Studio Build Tools потрібні Rust для лінкування на Windows (toolchain `msvc`).
Після встановлення **перезапустіть PowerShell і VS Code** і перевірте:
```powershell
rustup default stable
cargo --version
cargo clippy --version
cargo fmt --version
```
Якщо clippy або fmt не знайдені: `rustup component add clippy rustfmt`.

У VS Code встановіть розширення **GitHub Copilot** і **GitHub Copilot Chat** та увійдіть
своїм GitHub-акаунтом.

## 2. Запуск агента
1. Склонуйте репозиторій: `git clone https://github.com/nazarii-romaniv/apks_lab1.git`, потім `cd apks_lab1`.
2. `git switch develop`, потім `git switch -c feature/hello-world`
3. `code .`
4. Copilot Chat (`Ctrl+Alt+I`) → режим **Agent** → у списку агентів виберіть **build-engineer**.
5. Щоб економити ліміт Copilot Free, виберіть модель з множником **0x**, якщо вона є.
6. Відкрийте `.github/prompts/init.prompt.md` і натисніть ▷ **Run Prompt** у заголовку редактора
   (або напишіть у чат `Виконай інструкції з файлу #file:.github/prompts/init.prompt.md`).
   **Не** вводьте `/init` — це вбудована команда VS Code, яка генерує copilot-instructions.md.
   Дозволяйте запуск команд у терміналі, коли агент питає (**Allow**).
7. Перегляньте створені файли (вкладка Source Control) і фінальну таблицю звіту.

Окремі команди: `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`.

## 3. Локальна перевірка без агента
```powershell
.\ci.bat
```
Те саме вручну:
```powershell
cargo fmt --all -- --check
cargo clippy --all-targets -- -D warnings
cargo build --release
cargo test --release
.\target\release\hello.exe
```
Очікувано: `test BasicAddition ... ok`, `test result: ok`, `Hello, World!`, `[ci] OK`.

Linux/macOS: `./ci.sh` (виконуваний файл — `./target/release/hello`).

## 4. Демонстрація зламаної перевірки
1. У `tests/basic_addition.rs` змініть очікуване значення: `assert_eq!(add(2, 3), 6);`
2. Запустіть `/check` → пункт B1/B3 `FAIL`, вивід `test BasicAddition ... FAILED`.
3. Поверніть значення (`git restore tests/basic_addition.rs`).

## 5. GitHub Actions
Workflow запускається при push у `master`, `develop`, `feature/**` і при pull request у
`master`/`develop`. Результати — вкладка **Actions**. Виконувані файли кожної ОС — у розділі
**Artifacts** (`hello-ubuntu-latest`, `hello-windows-latest`, `hello-macos-latest`).
