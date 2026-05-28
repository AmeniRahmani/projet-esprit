@echo off
REM ============================================================
REM  Credentials are stored in auth-credentials.env (auto-created on first run)
REM  To reset credentials: delete auth-credentials.env and re-run this script
REM ============================================================

set CONFIG_FILE=%~dp0auth-credentials.env

REM --- Load saved credentials if the config file exists ---
if exist "%CONFIG_FILE%" (
    for /f "usebackq tokens=1,* delims==" %%A in ("%CONFIG_FILE%") do (
        set %%A=%%B
    )
    goto :start
)

REM --- First run: prompt user for credentials ---
echo.
echo  ============================================================
echo   Esprit Connect — First-time setup
echo  ============================================================
echo.
set /p SMTP_USERNAME= Gmail address (sender):
set /p SMTP_PASSWORD= Gmail App Password (16 chars, no spaces):
echo.

REM --- Save credentials for future runs ---
(
    echo SMTP_USERNAME=%SMTP_USERNAME%
    echo SMTP_PASSWORD=%SMTP_PASSWORD%
    echo LINKEDIN_CLIENT_ID=775ycyjpqs3dgv
    echo LINKEDIN_CLIENT_SECRET=WPL_AP1.98k4wkyQZQakZnK1.101qhQ==
) > "%CONFIG_FILE%"
echo  Credentials saved to auth-credentials.env
echo  (delete that file to re-enter credentials)
echo.

:start
REM --- Fixed settings ---
set MAIL_ENABLED=true
set FRONTEND_URL=http://localhost:4200
set JAVA_HOME=C:\Program Files\JetBrains\IntelliJ IDEA 2026.1\jbr
set MAVEN_HOME=C:\Program Files\JetBrains\IntelliJ IDEA 2026.1\plugins\maven\lib\maven3
set PATH=%JAVA_HOME%\bin;%MAVEN_HOME%\bin;%PATH%

cd /d "%~dp0auth\backend"
echo [AUTH BACKEND] Spring Boot on port 8081...
mvn.cmd spring-boot:run
pause
