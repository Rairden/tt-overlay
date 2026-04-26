; Set Coordinate Mode to Screen (CRITICAL for accurate clicking)
CoordMode, Mouse, Screen

; Set delays
SetKeyDelay, 50
SetMouseDelay, 50

; --- HOTKEY 1: Top Player (Ctrl + Alt + H) ---
^!h::
	; 1. Wait for you to let go of the keys so nothing gets stuck!
	KeyWait, Ctrl
	KeyWait, Alt
	KeyWait, h
	
	; Safety net: force release all modifiers
	Send, {Ctrl up}{Shift up}{Alt up}

	; 2. Edit Page Actions
	Send, ^+a       ; Shift+Ctrl+A (Deselect All)
	Sleep, 100
	Send, ^b        ; Ctrl+B (Blade)
	Sleep, 100
	Send, +5        ; Shift+5 (Jump to Fusion)
	Sleep, 2000     ; Wait for Fusion
	
	; 3. Move mouse to User button, let Resolve highlight it, then click
	MouseMove, 2348, 180
	Sleep, 100
	Click
	Sleep, 200      ; Give the tab a moment to open
	
	; 4. Move to Top Player Number box, highlight it, click
	MouseMove, 2489, 574
	Sleep, 100
	Click
	Sleep, 100
	
	; 5. Increment Score
	Send, {Up}
	Sleep, 100
	
	; 6. Return to Edit Page
	MouseMove 2471, 900
	Click
	Sleep, 100
	Send, +4
return

; --- HOTKEY 2: Bottom Player (Ctrl + Alt + J) ---
^!j::
	; 1. Wait for you to let go of the keys
	KeyWait, Ctrl
	KeyWait, Alt
	KeyWait, j
	
	; Safety net: force release all modifiers
	Send, {Ctrl up}{Shift up}{Alt up}

	; 2. Edit Page Actions
	Send, ^+a       ; Shift+Ctrl+A (Deselect All)
	Sleep, 100
	Send, ^b        ; Ctrl+B (Blade)
	Sleep, 100
	Send, +5        ; Shift+5 (Jump to Fusion)
	Sleep, 2000     ; Wait for Fusion
	
	; 3. Move mouse to User button, let Resolve highlight it, then click
	MouseMove, 2348, 180
	Sleep, 100
	Click
	Sleep, 200      ; Give the tab a moment to open
	
	; 4. Move to Bottom Player Number box, highlight it, click
	MouseMove, 2489, 599 ; <-- Make sure this is your Bottom Player Y coord!
	Sleep, 100
	Click
	Sleep, 100
	
	; 5. Increment Score
	Send, {Up}
	Sleep, 100
	
	; 6. Return to Edit Page
	MouseMove 2471, 900
	Click
	Sleep, 100
	Send, +4
return
