@echo off
set /p repo_url=Introduce la URL del repositorio GitHub: 

REM Inicializa el repositorio si no existe
if not exist .git (
    git init
)

git add .
git commit -m "primer commit"
git branch -M main

git remote remove origin 2>nul

git remote add origin %repo_url%
git push -u origin main

pause
