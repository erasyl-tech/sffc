@echo off
cd /d "%~dp0"
if not exist .env (echo .env file not found & goto err)
py -m pip install -r requirements.txt pyinstaller || goto err
if not exist cloudflared.exe curl -L -o cloudflared.exe https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe || goto err
py -m PyInstaller --onefile --noconsole --name Server --collect-all winpty --add-data "terminal.html;." --add-data ".env;." --add-binary "cloudflared.exe;." main.py || goto err
echo DONE: dist\Server.exe
pause
exit /b
:err
echo ERROR
pause
