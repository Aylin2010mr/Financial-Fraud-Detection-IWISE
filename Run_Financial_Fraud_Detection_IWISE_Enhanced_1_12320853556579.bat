@echo off
chcp 65001 >nul
title Financial Fraud Detection - IWISE Enhanced
cd /d "%~dp0"
echo Checking Python...
py --version
if errorlevel 1 (
  echo Python 3 is required. Install Python and enable the Python Launcher.
  pause
  exit /b 1
)
echo Installing required libraries...
py -m pip install --upgrade numpy pandas scikit-learn
if errorlevel 1 (
  echo Library installation failed. Check internet access and try again.
  pause
  exit /b 1
)
echo Starting Financial Fraud Detection...
py "%~dp0Financial_Fraud_Detection_IWISE_Enhanced.py"
if errorlevel 1 (
  echo The application stopped because of the error shown above.
  pause
)
