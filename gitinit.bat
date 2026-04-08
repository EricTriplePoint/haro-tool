@echo off
set PATH=C:\Program Files\nodejs;C:\Program Files\Git\cmd;%PATH%
cd "C:\Users\erics\OneDrive\Desktop\haro-client-portal"
git config user.email "eric@triplepointpr.com"
git config user.name "Eric Switzer"
git add .
git commit -m "Initial commit: HARObot Client Portal"
echo DONE
