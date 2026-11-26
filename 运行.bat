@echo off
chcp 65001 >nul
cd /d "%~dp0"
python "桥\桥.py" 运行 "M001\主程序.bridge" %*
if errorlevel 1 pause
