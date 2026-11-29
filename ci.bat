@echo off
cargo --version
if errorlevel 1 exit /b 1
cargo fmt --all -- --check
if errorlevel 1 exit /b 1
cargo clippy --all-targets -- -D warnings
if errorlevel 1 exit /b 1
cargo build --release
if errorlevel 1 exit /b 1
cargo test --release
if errorlevel 1 exit /b 1
target\release\hello.exe
if errorlevel 1 exit /b 1
echo [ci] OK
