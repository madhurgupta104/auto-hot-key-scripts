
#Requires AutoHotkey v2.0

global isOHeld := false
global rollbackTriggered := false
global oPressedTime := 0
global sendCapitalOTimer := unset
tappingTerm := 200  ; milliseconds

$o::
{
    global isOHeld, rollbackTriggered, oPressedTime, sendCapitalOTimer
    if isOHeld
        return
    isOHeld := true
    rollbackTriggered := false
    oPressedTime := A_TickCount
    Send "o"
	oLastPressed := A_TickCount
    ; Start timer to convert to capital O if no letter typed
    sendCapitalOTimer := () => tryConvertToCapitalO()
    SetTimer(sendCapitalOTimer, -tappingTerm)
    return
}

$o up::
{
    global isOHeld
    isOHeld := false
    return
}

tryConvertToCapitalO() {
    global isOHeld, rollbackTriggered
    if isOHeld and !rollbackTriggered {
        Send "{Backspace}"
        Send "+o"
        rollbackTriggered := true
    }
}

rollbackLetter(letter, *) {
    global isOHeld, rollbackTriggered, oPressedTime, sendCapitalOTimer
    if isOHeld and !rollbackTriggered {
        elapsed := A_TickCount - oPressedTime
        if (elapsed < 200) {
            SetTimer(sendCapitalOTimer, 0)  ; Cancel timer
            Send "{Backspace}"
			Send "{Backspace}"
            Send "+" letter
            rollbackTriggered := true
        }
    }
}

for letter in ["q", "w", "f", "p", "b", "r", "s", "t", "g", "z", "x", "c", "d", "v"] {
    Hotkey("~" letter, rollbackLetter.Bind(letter))
}