@echo off
cd /d "%~dp0"
if not exist gradlew.bat (
  echo LOI: Khong thay gradlew.bat. Hay GIAI NEN file zip truoc roi moi chay.
  goto end
)
where java >nul 2>nul
if errorlevel 1 if not defined JAVA_HOME (
  echo LOI: May chua co Java. Hay cai JDK 17, nho chon "Set JAVA_HOME" va "Add to PATH".
  goto end
)
echo Dang build, lan dau co the lau. Dung tat cua so nay...
if exist build\libs\demonskill-1.0.0.jar del build\libs\demonskill-1.0.0.jar
powershell -NoProfile -Command "cmd /c 'gradlew.bat build --stacktrace 2>&1' | Tee-Object -FilePath build-log.txt"
echo.
if exist build\libs\demonskill-1.0.0.jar (
  echo THANH CONG: %~dp0build\libs\demonskill-1.0.0.jar
) else (
  echo THAT BAI. Gui file build-log.txt trong thu muc nay de sua loi.
)
:end
echo.
pause
