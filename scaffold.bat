@echo off
set PATH=C:\Program Files\nodejs;%PATH%
node --version
cd "C:\Users\erics\OneDrive\Desktop"
npx create-next-app@latest haro-client-portal --typescript --tailwind --eslint --app --no-src-dir --import-alias "@/*" --yes
echo DONE
