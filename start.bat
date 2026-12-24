@echo off
REM Launch Claude Code with this workspace's prompt injected into the system prompt.
REM
REM Usage:
REM   start.bat                     interactive session, runs AGENT_GUID section 0 on start
REM   start.bat "check the progress" start with an initial question
REM
REM Works from any directory: the script locates its own folder as the workspace root.
REM Keep this file ASCII-only: cmd.exe reads it with the console codepage (GBK on zh-CN).

setlocal
set "ROOT=%~dp0"

if not exist "%ROOT%_bootstrap.md" (
    echo Missing prompt file: %ROOT%_bootstrap.md
    exit /b 1
)
if not exist "%ROOT%AGENT_GUID.md" (
    echo Missing prompt file: %ROOT%AGENT_GUID.md
    exit /b 1
)

where claude >nul 2>nul
if errorlevel 1 (
    echo claude command not found. Install Claude Code first.
    exit /b 1
)

REM cd into the workspace root so Claude Code auto-discovers CLAUDE.md -> @AGENT_GUID.md
cd /d "%ROOT%."

REM --append-system-prompt-file appends the bootstrap to the default system prompt,
REM keeping Claude Code's own tool instructions. Extra args become the initial question.
claude --append-system-prompt-file "%ROOT%_bootstrap.md" %*
