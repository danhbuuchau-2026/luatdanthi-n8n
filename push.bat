@echo off
echo ========================================
echo   Luật Danh Thị — Push lên GitHub
echo ========================================
cd /d "C:\Users\admin\Claude\Projects\Luật Danh Thị AI\n8n-luatdanthi"
echo.
echo [1/5] Git init...
git init
git branch -M main
echo.
echo [2/5] Add files...
git add .
echo.
echo [3/5] Commit...
git commit -m "Luat Danh Thi n8n workflows - MASTER-v3 + IMAGE-FACTORY"
echo.
echo [4/5] Set remote...
git remote remove origin 2>nul
git remote add origin https://github.com/danhbuuchau-2026/luatdanthi-n8n.git
echo.
echo [5/5] Push...
git push -u origin main
echo.
echo ========================================
echo   XONG! Kiem tra tai:
echo   https://github.com/danhbuuchau-2026/luatdanthi-n8n
echo ========================================
pause
