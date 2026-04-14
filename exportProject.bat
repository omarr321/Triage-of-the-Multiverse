@echo off
setlocal enabledelayedexpansion

del %~dp0Exported\TTM_Cards.pdf
del /S /F /Q %~dp0Exported\Images\*

.\CardMaker_1.4.0.0\CardMaker.exe -projectPath .\CardPrinting.cmp -exportFormat pdf -exportPath .\Exported\TTM_Cards.pdf
.\CardMaker_1.4.0.0\CardMaker.exe -projectPath .\CardPrinting.cmp -layoutNames "Card_Front" -exportFormat png -exportPath .\Exported\Images

set "targetDir=%~dp0Exported\Images"
set "index=1"
set "csvfile=%~dp0CardRef.csv"
if not exist "%csvfile%" (
	echo Error: %csvfile% not found!
	pause
	exit
)

pushd "%targetDir%"

for /f "usebackq skip=1 tokens=1-3 delims=," %%A in ("%csvfile%") do (
	echo here2
	set "oldName=Card_Front_!index!.png"
	set "newName=TTM_%%C_%%B.png"
	if exist "!oldName!" (
		echo Renaming "!oldName!" to "!newName!"
		ren "!oldName!" "!newName!"
	) else (
		echo Warning: File "!oldName!" not found.
	)
	
	set /a index+=1
)

popd

pause