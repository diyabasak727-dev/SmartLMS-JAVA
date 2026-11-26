@echo off
cd /d "%~dp0"
if not exist out mkdir out
if not exist out\com\smartlms\ui\SwingUI.class (
    javac -d out -sourcepath src src\com\smartlms\Main.java
    if errorlevel 1 (
        echo Compilation failed! Make sure Java JDK 17+ is installed.
        pause
        exit /b 1
    )
)
start "" javaw -cp out com.smartlms.Main
