#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
#singleInstance force
SetTitleMatchMode, 2

;=======================================================================================
; Temporary clipboard 
; Temporary clipboard 
; ======================================================================================
global tempClip

F12::
msgbox, I work
return

LShift & XButton1::
Numpad5::
Clipboard := ""
SendInput ^c ;copy selected text
ClipWait, 0.5
tempClip := Clipboard
return
	
LShift & XButton2::
Numpad6::
clip := Clipboard
Clipboard := ""
Clipboard := tempClip
ClipWait, 0.5
SendInput ^v
sleep, 1000
Clipboard := clip ; return to original Clipboard
; using this mechanism instead of simply input clip to avoid problem with some languages
return

