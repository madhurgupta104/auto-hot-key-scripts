; AutoHotkey v2 script: Hold Alt and press I to jump to Outlook Inbox
#Requires AutoHotkey v2.0

; Define hotkey: Alt must be held when pressing I
~Alt & i:: {
    if WinExist("ahk_exe outlook.exe") {
        WinActivate("ahk_exe outlook.exe")
        Send("^+i") ; Ctrl+Shift+I to jump to Inbox
    }
}
