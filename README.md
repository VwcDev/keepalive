# keepalive

Restart any program when it crashes or exits: bots, game servers, node apps. Logs every restart.

Runs a program and starts it again whenever it exits or crashes. Good for Discord bots, game servers, node apps, anything that should just stay up. Every start and exit code is written to `keepalive.log`.

## Usage

```
keepalive "C:\bots\mybot\start.bat"
keepalive node index.js
keepalive "C:\servers\mc\run.bat" nogui
set KA_DELAY=10 & keepalive node index.js     # wait 10 s between restarts
```

## Notes

- Ctrl+C twice to stop.
- If the program crashes instantly, raise `KA_DELAY` so it does not spin.

## Install

Download `keepalive.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
