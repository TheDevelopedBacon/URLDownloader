@echo off
setlocal

:: Ask the user where to save the file
set /p DESTDIR=Enter the full folder path to save the file: 

:: Create the folder if it doesn't exist
if not exist "%DESTDIR%" (
    mkdir "%DESTDIR%"
)

:: URL of the file to download
set URL=https://example.com/program.exe

:: Output file path
set OUTFILE=%DESTDIR%\program.exe

:: Download using PowerShell
powershell -Command "Invoke-WebRequest -Uri '%URL%' -OutFile '%OUTFILE%'"

if exist "%OUTFILE%" (
    echo Download completed successfully.
) else (
    echo Download failed.
)

pause