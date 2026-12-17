@echo off
setlocal EnableExtensions EnableDelayedExpansion
set "GRADLE_VERSION=8.9"
if not defined GRADLE_USER_HOME set "GRADLE_USER_HOME=%USERPROFILE%\.gradle"
set "GRADLE_HOME=%GRADLE_USER_HOME%\wrapper\dists\jarvis-gradle-%GRADLE_VERSION%\gradle-%GRADLE_VERSION%"
if not exist "%GRADLE_HOME%\bin\gradle.bat" (
  set "GRADLE_ARCHIVE=%GRADLE_USER_HOME%\wrapper\dists\jarvis-gradle-%GRADLE_VERSION%\gradle-%GRADLE_VERSION%-bin.zip"
  if not exist "%GRADLE_USER_HOME%\wrapper\dists\jarvis-gradle-%GRADLE_VERSION%" mkdir "%GRADLE_USER_HOME%\wrapper\dists\jarvis-gradle-%GRADLE_VERSION%"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest 'https://services.gradle.org/distributions/gradle-!GRADLE_VERSION!-bin.zip' -OutFile '!GRADLE_ARCHIVE!'; Expand-Archive -LiteralPath '!GRADLE_ARCHIVE!' -DestinationPath '%GRADLE_USER_HOME%\wrapper\dists\jarvis-gradle-!GRADLE_VERSION!' -Force"
  if errorlevel 1 exit /b 1
)
call "%GRADLE_HOME%\bin\gradle.bat" %*
exit /b %ERRORLEVEL%
