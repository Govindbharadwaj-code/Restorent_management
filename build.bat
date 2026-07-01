@echo off

REM ====== CLEAN ======
echo Cleaning old class files...
rmdir /s /q bin
mkdir bin

REM ====== COMPILE ======
echo Compiling Java files...
javac -cp ".;lib/*" -d bin ^
    src/RestaurantProject/model/*.java ^
    src/RestaurantProject/util/RestaurantConstants.java ^
    src/RestaurantProject/repository/*.java ^
    src/RestaurantProject/service/*.java ^
    src/RestaurantProject/Main.java

IF %ERRORLEVEL% NEQ 0 (
    echo Compilation failed!
    exit /b %ERRORLEVEL%
)

REM ====== RUN ======
echo Running Main class...
java -cp "bin;lib\*;resources" RestaurantProject.Main


@REM REM ====== CREATE JAR ======
@REM echo Creating JAR file...
@REM jar cf restaurant-lib.jar -C bin .

@REM IF %ERRORLEVEL% EQU 0 (
@REM     echo JAR created successfully: restaurant-lib.jar
@REM ) else (
@REM     echo Failed to create JAR.
@REM )
