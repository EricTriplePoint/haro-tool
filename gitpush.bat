@echo off
set PATH=C:\Program Files\nodejs;C:\Program Files\Git\cmd;%PATH%
cd "C:\Users\erics\OneDrive\Desktop\haro-client-portal"
git remote add origin https://github.com/EricTriplePoint/haro-client-portal.git
git branch -M main
git push -u origin main
echo DONE
