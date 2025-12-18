@echo off
REM Installs git hooks from .githooks into .git\hooks
if not exist ".git\hooks" (
  mkdir ".git\hooks"
)
copy /Y ".githooks\prevent-readme-change.bat" ".git\hooks\pre-commit" >nul
copy /Y ".githooks\prevent-readme-change.sh" ".git\hooks\pre-commit.sh" >nul
echo Installed pre-commit hooks to .git\hooks\pre-commit
echo Note: On Unix systems, make sure to set execute permission on the shell hook: chmod +x .git/hooks/pre-commit.sh
exit /B 0
