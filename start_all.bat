@echo off
setlocal

:: start RabbitMQ server
start "RabbitMQ" cmd /k "title RabbitMQ && cd /d C:\Program Files\RabbitMQ Server\rabbitmq_server-4.0.4\sbin && rabbitmq-server.bat"

timeout /t 5

:: start Identity.API
start "Identity.API" cmd /k "title Identity.API && cd /d %~dp0src\Identity.API && dotnet run"

timeout /t 5

:: start Catalog.API
start "Catalog.API" cmd /k "title Catalog.API && cd /d %~dp0src\Catalog.API && dotnet run"

timeout /t 5

:: start Basket.API
start "Basket.API" cmd /k "title Basket.API && cd /d %~dp0src\Basket.API && dotnet run"

timeout /t 5

:: start Ordering.API
start "Ordering.API" cmd /k "title Ordering.API && cd /d %~dp0src\Ordering.API && dotnet run"

timeout /t 5

:: start WebApp
start "WebApp" cmd /k "title WebApp && cd /d %~dp0src\WebApp && dotnet run"