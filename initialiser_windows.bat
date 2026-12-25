@echo off
cd /d "%~dp0"
where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter est introuvable. Installez Flutter et ajoutez-le au PATH.
  pause
  exit /b 1
)
echo Generation des fichiers Android et Web...
call flutter create --platforms=android,web --project-name teamcollab --org ma.eniad --no-pub .
if errorlevel 1 goto error
call flutter pub get
if errorlevel 1 goto error
echo Projet pret. Dans VS Code, selectionnez un appareil et appuyez sur F5.
echo Pour Chrome : flutter run -d chrome
pause
exit /b 0
:error
echo Une erreur est survenue. Consultez les messages ci-dessus.
pause
exit /b 1
