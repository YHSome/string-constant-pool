@echo off
rem Portable launcher: ASCII-only, so the cmd code page never matters.
setlocal
python "%~dp0bridge.py" %*
