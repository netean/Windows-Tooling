::## Run as admin

@echo off
setlocal

for /f "eol=# tokens=1 delims=;" %%a in (apps.txt) do (
    winget uninstall -e --id %%a
)

endlocal
