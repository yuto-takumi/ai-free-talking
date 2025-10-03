@echo off
echo AI Agent - PyAudio Fix for Windows
echo ==================================
echo.

echo This script will fix the PyAudio installation issue on Windows.
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo Python is not installed or not in PATH.
    echo Please install Python 3.7+ from https://python.org
    pause
    exit /b 1
)

echo Installing core dependencies...
pip install pyttsx3==2.90 SpeechRecognition>=3.14.0

echo.
echo Attempting PyAudio installation methods...
echo.

echo Method 1: Direct pip install...
pip install pyaudio
if not errorlevel 1 (
    echo ✓ PyAudio installed successfully via pip!
    goto test_installation
)

echo Method 2: Binary wheel install...
pip install --only-binary=all pyaudio
if not errorlevel 1 (
    echo ✓ PyAudio installed successfully via binary wheel!
    goto test_installation
)

echo Method 3: Trying pipwin...
pip install pipwin
pipwin install pyaudio
if not errorlevel 1 (
    echo ✓ PyAudio installed successfully via pipwin!
    goto test_installation
)

echo Method 4: Compiling from source...
pip install --upgrade wheel setuptools
pip install pyaudio --no-binary=pyaudio
if not errorlevel 1 (
    echo ✓ PyAudio compiled and installed successfully!
    goto test_installation
)

echo Method 5: Installing alternatives...
pip install sounddevice soundfile
echo ✓ Installed alternative audio libraries

echo.
echo Testing installation...
python -c "import pyttsx3; print('✓ pyttsx3 OK')" 2>nul
python -c "import speech_recognition; print('✓ speech_recognition OK')" 2>nul
python -c "import pyaudio; print('✓ PyAudio OK')" 2>nul
if errorlevel 1 (
    python -c "import sounddevice; print('✓ sounddevice (alternative) OK')" 2>nul
    if not errorlevel 1 (
        echo.
        echo PyAudio installation failed, but alternative audio libraries are available.
        echo The application may work with limited functionality.
    )
)

echo.
pause
