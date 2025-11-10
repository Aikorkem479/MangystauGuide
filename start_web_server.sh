#!/bin/bash

echo "========================================"
echo "  Запуск веб-сервера для приложения"
echo "========================================"
echo ""

cd build/web

# Проверка Python
if command -v python3 &> /dev/null; then
    echo "Python найден! Запуск сервера на порту 8000..."
    echo ""
    echo "Откройте в браузере: http://localhost:8000"
    echo ""
    echo "Для остановки нажмите Ctrl+C"
    echo ""
    python3 -m http.server 8000
    exit 0
fi

# Проверка Node.js
if command -v node &> /dev/null; then
    echo "Node.js найден! Запуск сервера на порту 8000..."
    echo ""
    echo "Откройте в браузере: http://localhost:8000"
    echo ""
    echo "Для остановки нажмите Ctrl+C"
    echo ""
    npx http-server -p 8000
    exit 0
fi

echo ""
echo "========================================"
echo "  Python и Node.js не найдены!"
echo "========================================"
echo ""
echo "Попробуйте один из вариантов:"
echo ""
echo "1. Установите Python: sudo apt install python3"
echo "   Затем запустите: python3 -m http.server 8000"
echo ""
echo "2. Установите Node.js: https://nodejs.org/"
echo "   Затем запустите: npx http-server -p 8000"
echo ""
echo "3. Или просто откройте index.html в браузере"
echo "   (некоторые функции могут не работать)"
echo ""

