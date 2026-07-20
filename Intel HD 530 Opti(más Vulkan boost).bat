@echo off
title Exprimir Intel HD 530 + Vulkan Boost
color 0D
cls

echo ===================================================
echo     Exhaustando Intel HD 530 - Modo Vulkan Boost
echo ===================================================
echo.

:: 1. Optimizaciones específicas para la API Vulkan
echo [+] Optimizando entorno de renderizado Vulkan...
:: Desactivar capas de depurado/validación que quitan FPS
setx VK_LOADER_DISABLE_INST_EXT_FILTER 1 >nul
:: Forzar comportamiento de baja latencia en Vulkan
reg add "HKCU\Software\Intel\Display\RealTimeFeatures" /v "VulkanLowLatency" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Khronos\Vulkan\ExplicitLayers" /f >nul 2>&1

:: 2. Maximizar el rendimiento tridimensional en el driver de Intel
echo [+] Forzando el driver de Intel a modo rendimiento maximo...
reg add "HKLM\Software\Intel\Display\RealTimeFeatures" /v "IncreaseVideoMemorySize" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Intel\Display\RealTimeFeatures" /v "GraphicsPerformanceMode" /t REG_DWORD /d 2 /f >nul 2>&1

:: 3. Prioridad de hardware absoluta para DirectX/Vulkan y renderizado
echo [+] Elevando prioridad de programacion de la GPU...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers\Scheduler" /v "VsyncOverride" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 2 /f >nul 2>&1

:: 4. Evitar cuelgues por sobrecarga (TDR)
echo [+] Ajustando tiempos de respuesta de la GPU bajo estres...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "TdrDelay" /t REG_DWORD /d 10 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "TdrLevel" /t REG_DWORD /d 3 /f >nul 2>&1

:: 5. Eliminar superposiciones de Windows (Game DVR)
echo [+] Desactivando Game DVR y procesos en segundo plano...
reg add "HKCU\System\GameConfigStore" /v "GameDVR_Enabled" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v "AllowGameDVR" /t REG_DWORD /d 0 /f >nul 2>&1

echo.
echo ===================================================
echo   Ajustes de GPU y Vulkan aplicados.
echo   Reinicia la PC para asegurar que carguen bien.
echo ===================================================
echo.
pause
exit