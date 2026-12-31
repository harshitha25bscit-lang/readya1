@echo off
title READYA Preview - http://localhost:8080
cd /d "%~dp0Common-Template"
echo Starting READYA preview server on http://localhost:8080 ...
start "" "http://localhost:8080"
npx vite preview --port 8080 --host
pause
