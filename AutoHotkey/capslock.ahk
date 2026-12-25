#Requires AutoHotkey v2.0
#SingleInstance Force

InstallKeybdHook()
InstallMouseHook()
SetCapsLockState("AlwaysOff")

capsDownTick := 0

*CapsLock:: {
    global capsDownTick
    if (capsDownTick = 0) {
        capsDownTick := A_TickCount
        Send("{Blind}{LCtrl DownR}")
    }
}

*CapsLock up:: {
    global capsDownTick
    heldMs := capsDownTick ? (A_TickCount - capsDownTick) : 9999
    capsDownTick := 0
    Send("{Blind}{LCtrl up}")
    ; 只有单独轻按且松手时间 < 200ms 时才输出 Esc
    if (A_PriorKey = "CapsLock" && heldMs < 200) {
        Send("{Esc}")
    }
}