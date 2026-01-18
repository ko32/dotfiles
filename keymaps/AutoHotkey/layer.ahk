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

*d::{
    global CapsLayer, SpaceLayer
    
    ; レイヤーがアクティブな場合は通常のDとして機能
    if CapsLayer || SpaceLayer {
        Send("d")
        return
    }
    
    ; 長押し判定
    if KeyWait("d", "T0.2") {
        ; 単押し → 通常のd
        Send("d")
    } else {
        ; 長押し → Alt
        Send("{Alt down}")
        KeyWait("d")
        Send("{Alt up}")
    }
}

*f::{
    global CapsLayer, SpaceLayer
    
    ; レイヤーがアクティブな場合は通常のFとして機能
    if CapsLayer || SpaceLayer {
        Send("f")
        return
    }
    
    ; 長押し判定
    if KeyWait("f", "T0.2") {
        ; 単押し → 通常のf
        Send("f")
    } else {
        ; 長押し → Win
        Send("{LWin down}")
        KeyWait("f")
        Send("{LWin up}")
    }
}

*g::{
    global CapsLayer, SpaceLayer
    
    ; レイヤーがアクティブな場合は通常のGとして機能
    if CapsLayer || SpaceLayer {
        Send("g")
        return
    }
    
    ; 長押し判定
    if KeyWait("g", "T0.2") {
        ; 単押し → 通常のg
        Send("g")
    } else {
        ; 長押し → Ctrl
        Send("{LCtrl down}")
        KeyWait("g")
        Send("{LCtrl up}")
    }
}

*h::{
    global CapsLayer, SpaceLayer
    
    ; Capsレイヤーがアクティブな場合はCapsレイヤーの動作を優先
    if CapsLayer {
        Send("{Left}")
        return
    }
    
    ; Spaceレイヤーがアクティブな場合はSpaceレイヤーの動作を優先
    if SpaceLayer {
        Send("(")
        return
    }
    
    ; 長押し判定
    if KeyWait("h", "T0.2") {
        ; 単押し → 通常のh
        Send("h")
    } else {
        ; 長押し → Ctrl
        Send("{LCtrl down}")
        KeyWait("h")
        Send("{LCtrl up}")
    }
}

*j::{
    global CapsLayer, SpaceLayer
    
    ; Capsレイヤーがアクティブな場合はCapsレイヤーの動作を優先
    if CapsLayer {
        Send("{Down}")
        return
    }
    
    ; Spaceレイヤーがアクティブな場合はSpaceレイヤーの動作を優先
    if SpaceLayer {
        Send(")")
        return
    }
    
    ; 長押し判定
    if KeyWait("j", "T0.2") {
        ; 単押し → 通常のj
        Send("j")
    } else {
        ; 長押し → Win
        Send("{LWin down}")
        KeyWait("j")
        Send("{LWin up}")
    }
}

*k::{
    global CapsLayer, SpaceLayer
    
    ; Capsレイヤーがアクティブな場合はCapsレイヤーの動作を優先
    if CapsLayer {
        Send("{Up}")
        return
    }
    
    ; Spaceレイヤーがアクティブな場合はSpaceレイヤーの動作を優先
    if SpaceLayer {
        Send("[")
        return
    }
    
    ; 長押し判定
    if KeyWait("k", "T0.2") {
        ; 単押し → 通常のk
        Send("k")
    } else {
        ; 長押し → Alt
        Send("{Alt down}")
        KeyWait("k")
        Send("{Alt up}")
    }
}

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
