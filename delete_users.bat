@echo off
title Script d'Offboarding RH (Clean-up)
color 0E
setlocal enabledelayedexpansion

cd /d "%~dp0"

REM --- 1. VERIFICATION ADMIN ---
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0C
    echo [ERREUR] Ce script doit etre lance en tant qu'Administrateur !
    pause
    exit
)

echo ==================================================
echo       SUPPRESSION AUTOMATIQUE DES UTILISATEURS
echo ==================================================
echo.

set "fichier_csv=employes.csv"

if not exist "%fichier_csv%" (
    color 0C
    echo [ERREUR] Le fichier "%fichier_csv%" est introuvable.
    pause
    exit
)

REM --- 2. LECTURE ET BOUCLE DE SUPPRESSION ---
for /f "skip=1 tokens=1,2,3 delims=;" %%A in (%fichier_csv%) do (
    
    set "prenom=%%A"
    set "nom=%%B"
    set "service=%%C"
    
    set "username=!prenom!.!nom!"

    echo Nettoyage de l'employe : !username! - Service : !service!
    
    REM --- 3. SUPPRESSION DU COMPTE LOCAL ---
    net user "!username!" /DELETE >nul 2>&1
    
    if !errorlevel! equ 0 (
        echo   [-] Compte !username! supprime avec succes.
    ) else (
        echo   [!] Le compte !username! est deja introuvable.
    )

    REM --- 4. SUPPRESSION DU GROUPE ---
    REM Suppression silencieuse du groupe au passage
    net localgroup "!service!" /DELETE >nul 2>&1
    echo.
)

echo ==================================================
echo              NETTOYAGE TERMINE
echo ==================================================
pause