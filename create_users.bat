@echo off
title Script Onboarding RH
color 0B
setlocal enabledelayedexpansion

cd /d "%~dp0"

:: --- 1. VERIFICATION ADMIN ---
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0C
    echo [ERREUR] Ce script doit etre lance en tant qu'Administrateur !
    pause
    exit
)

echo ==================================================
echo       CREATION AUTOMATIQUE DES UTILISATEURS
echo ==================================================
echo.

set "fichier_csv=employes.csv"

if not exist "%fichier_csv%" (
    color 0C
    echo [ERREUR] Le fichier "%fichier_csv%" est introuvable.
    pause
    exit
)

:: --- 2. LECTURE ET BOUCLE ---
for /f "skip=1 tokens=1,2,3 delims=;" %%A in (%fichier_csv%) do (
    
    set "prenom=%%A"
    set "nom=%%B"
    set "service=%%C"
    
    set "username=!prenom!.!nom!"
    set "password=admin"

    :: CORRECTION : On utilise un tiret au lieu des parenthèses pour éviter tout crash
    echo Traitement de l'employe : !prenom! !nom! - Service : !service!
    
    :: --- 3. CREATION DU COMPTE ---
    net user "!username!" "!password!" /ADD >nul 2>&1
    
    if !errorlevel! equ 0 (
        echo   [+] Compte !username! cree avec succes.
    ) else (
        echo   [-] Le compte !username! existe deja ou erreur.
    )

    :: --- 4. AJOUT AU GROUPE ---
    net localgroup "!service!" /ADD >nul 2>&1
    net localgroup "!service!" "!username!" /ADD >nul 2>&1
    echo   [+] Ajoute au groupe : !service!
    echo.
)

echo ==================================================
echo              ONBOARDING TERMINE
echo ==================================================
pause