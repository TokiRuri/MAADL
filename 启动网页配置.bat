@echo off
chcp 65001 >nul
title MAADL 网页配置
cd /d "%~dp0"

rem 自动探测可用的 Python：优先 py -3（Windows 启动器），
rem 再用 python 但必须校验输出——Microsoft Store 的「应用执行别名」
rem 会让 python 命中占位程序（提示 Python was not found，退出码却是 0）。
set "PY="
py -3 -c "print('MAADL_PY_OK')" 2>nul | findstr /c:"MAADL_PY_OK" >nul && set "PY=py -3"
if not defined PY (
    python -c "print('MAADL_PY_OK')" 2>nul | findstr /c:"MAADL_PY_OK" >nul && set "PY=python"
)

if not defined PY (
    echo.
    echo 未找到可用的 Python。
    echo   1^) 安装 Python 3.9+ 并勾选 "Add Python to PATH"：https://www.python.org/downloads/
    echo   2^) 已安装但仍提示 "Python was not found" 时：Windows 设置 - 应用 -
    echo      高级应用设置 - 应用执行别名，关闭 python.exe / python3.exe
    echo   3^) 首次使用还需安装 Agent 依赖：pip install maafw
    echo.
    pause
    exit /b 1
)

if not exist "webui\server.py" (
    echo.
    echo 未找到 webui\server.py，请确认解压目录完整。
    pause
    exit /b 1
)

echo 使用解释器：%PY%
start "" http://127.0.0.1:8512
%PY% webui\server.py
pause