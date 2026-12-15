@echo off
chcp 65001 >nul

cd /d "%~dp0"

set /p n=Введите имя:
set /p e=Введите почту:
set /p m=Введите название коммита:

git config --local user.name "%n%"
git config --local user.email "%e%"

git add .
git commit -m "%m%"
git push -u origin HEAD

pause