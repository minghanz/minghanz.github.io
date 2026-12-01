@echo off
rem Preview the website locally at http://localhost:4000
rem Usage: double-click this file, or run  .\serve  in a terminal opened in this folder.
rem Stop the preview with Ctrl+C. See LOCAL-SETUP.md for the one-time setup.

rem Work from the folder this file lives in, wherever it was started from.
cd /d "%~dp0"

rem Find Ruby even in a terminal opened before Ruby was added to PATH.
where ruby >nul 2>nul || set "PATH=%PATH%;C:\Ruby33-x64\bin"
where ruby >nul 2>nul || (
    echo Ruby was not found. Follow the one-time setup in LOCAL-SETUP.md.
    pause
    exit /b 1
)

rem Install the site's Ruby packages the first time, or after Gemfile changes.
call bundle check >nul 2>nul || call bundle install || (pause & exit /b 1)

rem _config.dev.yml switches links to localhost and turns off analytics.
call bundle exec jekyll serve --config _config.yml,_config.dev.yml --livereload --open-url
