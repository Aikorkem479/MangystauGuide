@echo off
echo ========================================
echo   Запуск веб-сервера для приложения
echo ========================================
echo.

cd build\web

echo Проверка наличия Python...
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo Python найден! Запуск сервера на порту 8000...
    echo.
    echo Откройте в браузере: http://localhost:8000
    echo.
    echo Для остановки нажмите Ctrl+C
    echo.
    python -m http.server 8000
    goto :end
)

echo Python не найден. Проверка Node.js...
where node >nul 2>&1
if %errorlevel% == 0 (
    echo Node.js найден! Запуск сервера на порту 8000...
    echo.
    echo Откройте в браузере: http://localhost:8000
    echo.
    echo Для остановки нажмите Ctrl+C
    echo.
    npx http-server -p 8000
    goto :end
)

echo.
echo ========================================
echo   Python и Node.js не найдены!
echo ========================================
echo.
echo Попробуйте один из вариантов:
echo.
echo 1. Установите Python: https://www.python.org/downloads/
echo    Затем запустите: python -m http.server 8000
echo.
echo 2. Установите Node.js: https://nodejs.org/
echo    Затем запустите: npx http-server -p 8000
echo.
echo 3. Или просто откройте index.html в браузере
echo    (некоторые функции могут не работать)
echo.
pause

:end

