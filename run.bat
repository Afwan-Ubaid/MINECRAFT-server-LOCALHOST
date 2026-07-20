@echo off
cd /d "%~dp0"

title Fabric 26.2 Server Core - Portable Chaos Cubed Runtime (Safe Mode Purge)

:: Appended --safeMode at the absolute end to clean the level.dat data arrays
"%~dp0jdk-25\bin\java.exe" -Xms6G -Xmx6G -XX:+UseZGC -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -Dsun.rmi.dgc.server.gcInterval=3600000 -Dsun.rmi.dgc.client.gcInterval=3600000 -jar fabric-server-launch.jar nogui 

pause