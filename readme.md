This is a table tennis overlay. I use DaVinci Resolve Studio 20 with lua to automate incrementing the score and serve indicator.

Required installs are:

- DaVinci Resolve Studio 20
- AutoHotkey

On linux .setting files are kept at:

    /home/$USER/.local/share/DaVinciResolve/Fusion/Templates/Edit/Titles

# AutoHotkey

On arch linux, the pkg is aur/ahk_x11

1. Place score2.setting in the right directory*
1. use ahk/get-coords.ahk to know where to click the USER tab (fusion > user)
1. use ahk/score.ahk to increment the score in davinci

```sh
# run the ahk script
ahk_x11 ahk/score.ahk
```

The default hotkeys I chose are:

- top player: ctrl+alt+h
- bottom player: ctrl+alt+j

There are 3 png image files. Each a bit wider by 50 pixels. TT-score-overlay-423.png is 423 pixels wide, and so on.

* You can also copy/paste lua scripts directly into the fusion grid.
