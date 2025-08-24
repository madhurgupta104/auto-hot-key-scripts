#Requires AutoHotkey v2.0

global isAHeld := false
global aPressedTime := 0
global rollbackTriggered := false
global sendCapitalATimer := unset
tappingTerm := 200  ; milliseconds

$a::
{
    global isAHeld, rollbackTriggered, aPressedTime, sendCapitalATimer
    if isAHeld
        return
    isAHeld := true
    rollbackTriggered := false
    aPressedTime := A_TickCount
    Send "a"
    ; Start timer to send A if no other key pressed
    sendCapitalATimer := () => tryConvertToCapitalA()
    SetTimer(sendCapitalATimer, -tappingTerm)
    return
}

$a up::
{
    global isAHeld
    isAHeld := false
    return
}

tryConvertToCapitalA() {
    global isAHeld, rollbackTriggered
    if isAHeld and !rollbackTriggered {
        Send "{Backspace}"
        Send "+a"
        rollbackTriggered := true
    }
}

rollbackLetter(letter, *) {
    global isAHeld, rollbackTriggered, aPressedTime, sendCapitalATimer
    if isAHeld and !rollbackTriggered {
        elapsed := A_TickCount - aPressedTime
        if (elapsed < 200) {
            SetTimer(sendCapitalATimer, 0)  ; Cancel timer
            Send "{Backspace}"
			Send "{Backspace}"
            Send "+" letter
            rollbackTriggered := true
        }
    }
}

for letter in ["e","h","i","j","k","l","m","n","u","y"] {
    Hotkey("~" letter, rollbackLetter.Bind(letter))
}