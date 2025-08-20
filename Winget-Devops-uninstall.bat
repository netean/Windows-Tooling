::## run in administrator terminal

@echo off
setlocal

for /f "eol=# tokens=1 delims=;" %%a in (apps-devops.txt) do (
    winget uninstall -e --id %%a
)

endlocal
