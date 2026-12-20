@echo off

echo Assembling...

copy "Kirby Super Star (USA).sfc" out_u.sfc
asar --symbols=wla --define _VER=!__VER_U main_u.asm out_u.sfc

:checkmatch
fc "Kirby Super Star (USA).sfc" out_u.sfc > nul
if errorlevel 1 goto matchmiss

:matchsuccess
echo Compiled ROM matches!
goto done

:matchmiss
echo Compiled ROM does NOT match!

:done
pause