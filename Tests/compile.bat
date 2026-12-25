:; "../tools/scripts/make.sh" "$@"; exit;
@ECHO Off
if "%~1" == "" GOTO useDefault

setlocal enabledelayedexpansion
set "ARGS="
:loop
if "%~1" == "" goto run
set "ARGS=!ARGS! "%~1""
shift
goto loop

:run
call "..\tools\scripts\make.bat" %ARGS%
GOTO end

:useDefault
call "..\tools\scripts\make.bat" debug ..\Compiler "SRL_LOG_OUTPUT=EMULATOR"
:end