@echo off
REM ============================================================
REM  Hermes Skills - One-Command Installer (Windows CMD)
REM  154 skills (package for sharing, no personal projects)
REM  Usage:  double-click install.bat  or run in CMD
REM ============================================================
setlocal EnableDelayedExpansion

echo ==============================================
echo   Hermes Skills Installer - 154 skills
echo ==============================================

REM 1. Tentukan lokasi folder skills Hermes
if defined HERMES_HOME (
    set "SKILLS_DIR=%HERMES_HOME%\skills"
) else (
    set "SKILLS_DIR=%USERPROFILE%\AppData\Local\hermes\skills"
)
echo [i] Target: %SKILLS_DIR%
if not exist "%SKILLS_DIR%" mkdir "%SKILLS_DIR%"

REM 2. Sumber paket = folder script ini
set "SRC=%~dp0"
if not exist "%SRC%automation" (
    echo [X] Struktur paket tidak dikenali. Pastikan folder 'automation' ada.
    pause
    exit /b 1
)

set /a COUNT=0

REM 3a. Skill di root paket (godmode, yuanbao, dsb)
for /d %%R in ("%SRC%*") do (
    if exist "%%R\SKILL.md" (
        xcopy /e /i /y /q "%%R" "%SKILLS_DIR%\%%~nxR\" >nul 2>&1
        set /a COUNT+=1
    )
)

REM 3b. Skill dalam kategori (1 level)
for /d %%C in ("%SRC%*") do (
    if exist "%%C\*\SKILL.md" (
        for /d %%S in ("%%C\*") do (
            if exist "%%S\SKILL.md" (
                xcopy /e /i /y /q "%%S" "%SKILLS_DIR%\%%~nxC\%%~nxS\" >nul 2>&1
                set /a COUNT+=1
            )
        )
    )
)

REM 3c. Skill nested (mlops\evaluation\nama, dst)
for /d %%G in ("%SRC%*") do (
    for /d %%P in ("%%G\*") do (
        if exist "%%P\SKILL.md" (
            if not "%%~nxG"=="%%~nxP" (
                xcopy /e /i /y /q "%%P" "%SKILLS_DIR%\%%~nxG\%%~nxP\" >nul 2>&1
                set /a COUNT+=1
            )
        )
    )
)

echo [OK] %COUNT% skill berhasil diinstall ke %SKILLS_DIR%

REM 4. Verifikasi
set /a FOUND=0
for /r "%SKILLS_DIR%" %%F in (SKILL.md) do set /a FOUND+=1
echo [i] SKILL.md terdeteksi: %FOUND%

if %FOUND% GEQ 100 (
    echo.
    echo ==============================================
    echo   SUKSES! Restart Hermes / mulai sesi baru
    echo   Skill otomatis terdeteksi.
    echo   Cek:  hermes skills list
    echo ==============================================
) else (
    echo [WARN] Jumlah skill kurang dari 100 - periksa struktur paket.
)

pause
endlocal
