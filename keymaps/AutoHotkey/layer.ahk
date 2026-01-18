; ==================================
; Caps / Space デュアルレイヤー
; AutoHotkey v2
; ==================================

CapsLayer  := false
SpaceLayer := false

; ---------- Shift ----------
*LShift::{
    ; 長押し判定
    if KeyWait("LShift", "T0.2") {
        ; 単押し → IME
        Send("{vkF3sc029}")
    } else {
        ; 長押し → 通常のShiftとして機能
        Send("{LShift down}")
        KeyWait("LShift")
        Send("{LShift up}")
    }
}

*RShift::{
    ; 長押し判定
    if KeyWait("RShift", "T0.2") {
        ; 単押し → IME
        Send("{vkF3sc029}")
    } else {
        ; 長押し → 通常のShiftとして機能
        Send("{RShift down}")
        KeyWait("RShift")
        Send("{RShift up}")
    }
}

; ---------- Caps ----------
CapsLock::{
    global CapsLayer

    ; CapsLock を無効化
    SetCapsLockState("Off")

    ; 長押し判定
    if KeyWait("CapsLock", "T0.2") {
        ; 単押し → ESC
        Send("{Esc}")
    } else {
        ; 長押し → Capsレイヤー
        CapsLayer := true
        KeyWait("CapsLock")
        CapsLayer := false
    }
}

; ---------- Space ----------
*Space::{
    global SpaceLayer

    ; 長押し判定
    if KeyWait("Space", "T0.25") {
        ; 単押し → Space
        Send("{Space}")
    } else {
        ; 長押し → Spaceレイヤー
        SpaceLayer := true
        KeyWait("Space")
        SpaceLayer := false
    }
}

; ==================================
; デフォルトレイヤー
; ==================================
'::Send("{-}")
[::Send("{Backspace}")
]::Send("{Delete}")

; ==================================
; Caps レイヤー
; ==================================
#HotIf CapsLayer

h::Send("{Left}")
j::Send("{Down}")
k::Send("{Up}")
l::Send("{Right}")

n::Send("{Home}")
m::Send("{End}")

#HotIf

; ==================================
; Space レイヤー
; ==================================
#HotIf SpaceLayer

h::Send("(")
j::Send(")")
k::Send("[")
l::Send("]")

u::Send("{")
o::Send("}")

n::Send("_")
m::Send("-")

#HotIf
