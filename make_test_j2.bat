@echo off

echo Assembling...

copy "Hoshi no Kirby Super Deluxe (Japan) (Rev 2).sfc" out_j2.sfc
asar --symbols=wla --define _VER=!__VER_J2 main_j2.asm out_j2.sfc

:checkmatch
fc "Hoshi no Kirby Super Deluxe (Japan) (Rev 2).sfc" out_j2.sfc > nul
if errorlevel 1 goto matchmiss

:matchsuccess
echo Compiled ROM matches!
goto done

:matchmiss
echo Compiled ROM does NOT match!

:done
pause