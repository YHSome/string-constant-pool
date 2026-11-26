@echo off
rem Drag a .bridge onto this file to run it (portable, no association needed).
setlocal
python "%~dp0bridge_run.py" %*
