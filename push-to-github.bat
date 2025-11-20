@echo off
echo ================================================================================
echo GitHub Upload Script for AI Ethics Assignment
echo ================================================================================
echo.
echo This script will help you push your repository to GitHub.
echo.
echo PREREQUISITES:
echo 1. You must have created a PUBLIC repository on GitHub
echo 2. You need your GitHub username
echo 3. You need the repository name (e.g., ai-ethics-assignment)
echo.
echo ================================================================================
echo.

set /p username="Enter your GitHub username: "
set /p reponame="Enter your repository name (e.g., ai-ethics-assignment): "

echo.
echo Setting up remote repository...
git remote remove origin 2>nul
git remote add origin https://github.com/%username%/%reponame%.git

echo.
echo Pushing to GitHub...
git branch -M main
git push -u origin main

echo.
if %errorlevel% equ 0 (
    echo ================================================================================
    echo SUCCESS! Your repository has been uploaded to GitHub!
    echo.
    echo Repository URL: https://github.com/%username%/%reponame%
    echo.
    echo Next steps:
    echo 1. Visit the URL above to verify your files
    echo 2. Share the link with your instructor and group members
    echo 3. Add topics to your repository for better discoverability
    echo ================================================================================
) else (
    echo ================================================================================
    echo Upload failed. Common issues:
    echo.
    echo 1. Repository doesn't exist on GitHub
    echo    - Go to https://github.com/new and create it
    echo    - Make sure it's PUBLIC
    echo    - DO NOT initialize with README
    echo.
    echo 2. Authentication failed
    echo    - Use a Personal Access Token, not your password
    echo    - Create one at: https://github.com/settings/tokens
    echo    - Grant 'repo' permissions
    echo.
    echo 3. Wrong username or repository name
    echo    - Double-check spelling
    echo    - Repository should exist at: https://github.com/%username%/%reponame%
    echo.
    echo See GITHUB_UPLOAD_INSTRUCTIONS.md for detailed help
    echo ================================================================================
)

pause
