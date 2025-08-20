::## run in administrator terminal

@echo off
setlocal

for /f "eol=# tokens=1,* delims=;" %%a in (apps-devops.txt) do (
    if /i not "%%b"=="INSTALL_SKIP" (
        winget install -e --id %%a %%b
    )
)

endlocal

;;## Upgrade all packages
winget upgrade --all
