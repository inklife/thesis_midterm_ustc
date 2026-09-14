@echo off
setlocal
cd /d "%~dp0"
xelatex -interaction=nonstopmode -halt-on-error main.tex
if errorlevel 1 exit /b 1
biber main
if errorlevel 1 exit /b 1
xelatex -interaction=nonstopmode -halt-on-error main.tex
if errorlevel 1 exit /b 1
xelatex -interaction=nonstopmode -halt-on-error main.tex
if errorlevel 1 exit /b 1
echo Build completed: main.pdf
