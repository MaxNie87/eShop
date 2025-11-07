@echo off
setlocal enabledelayedexpansion

:: eshop window keywords
set keywords=RabbitMQ Identity.API Catalog.API Basket.API Ordering.API WebApp

:: counting
echo prepare to close eShop related CMD windows.
echo please wait for 5 seconds...
for /l %%i in (5,-1,1) do (
    echo %%i...
    timeout /t 1 /nobreak >nul
)

:: close eShop related CMD windows
echo closing eShop CMD window...
for %%k in (%keywords%) do (
    for /f "tokens=2 delims=," %%p in ('tasklist /v /fo csv ^| findstr /i "%%k"') do (
        set pid=%%~p
        set pid=!pid:"=!
        echo close %%k CMD PID: !pid!
        taskkill /PID !pid! /F >nul 2>&1
    )
)

:: close myself
echo close myself...
taskkill /PID %PROCESSID% /F >nul 2>&1
