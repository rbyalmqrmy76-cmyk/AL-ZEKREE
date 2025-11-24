@echo off
title Disable Windows Updates - Al Zekri Net
echo.
echo   إيقاف معظم خدمات وتحديثات ويندوز لتقليل استهلاك الإنترنت
echo  يُنصح بإعادة تفعيل التحديثات يدوياً من وقت لآخر لأسباب أمنية
echo.
echo  جاري التنفيذ...
echo.

REM إيقاف خدمة Windows Update
sc stop wuauserv
sc config wuauserv start= disabled

REM إيقاف خدمة BITS (خدمة النقل في الخلفية)
sc stop bits
sc config bits start= disabled

REM إيقاف خدمة Delivery Optimization
sc stop DoSvc
sc config DoSvc start= disabled

REM بعض مهام مجدول المهام الخاصة بالتحديثات (قد لا تكون كلها موجودة)
schtasks /Change /TN "Microsoft\Windows\WindowsUpdate\Scheduled Start" /DISABLE >nul 2>&1
schtasks /Change /TN "Microsoft\Windows\WindowsUpdate\AUFirmwareInstall" /DISABLE >nul 2>&1

echo.
echo  تم تنفيذ الأوامر الأساسية لإيقاف التحديثات التلقائية.
echo  يمكنك إعادة تشغيل الجهاز لتثبيت الإعدادات بشكل كامل.
echo.
pause
