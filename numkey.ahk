#Requires AutoHotkey v2.0

tappingTerm := 200  ; ms (adjust to taste)

; Per-key state
global keyStates := Map(
    "1", { held: false, timer: unset, rolled: false, repl: "." },
    "4", { held: false, timer: unset, rolled: false, repl: "-" },
    "7", { held: false, timer: unset, rolled: false, repl: "+" }
)

; --- Helpers ---
pressKey(key) {
    global keyStates, tappingTerm
    st := keyStates[key]
    if st.held
        return  ; ignore autorepeat while held
    st.held := true
    st.rolled := false

    ; Send the digit immediately
    Send key

    ; Start timer that may replace it if still held
    st.timer := () => tryConvert(key)
    SetTimer(st.timer, -tappingTerm)
}

releaseKey(key) {
    global keyStates
    keyStates[key].held := false
}

tryConvert(key) {
    global keyStates
    st := keyStates[key]
    if st.held && !st.rolled {
        Send "{Backspace}"
        ; For '+' we must avoid treating it as Shift; use {+}
        if (st.repl = "+")
            Send "{+}"
        else
            Send st.repl
        st.rolled := true
    }
}

; --- Hotkeys ---
$1:: pressKey("1")
$1 up:: releaseKey("1")

$4:: pressKey("4")
$4 up:: releaseKey("4")

$7:: pressKey("7")
$7 up:: releaseKey("7")
