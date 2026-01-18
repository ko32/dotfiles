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
    if KeyWait("Space", "T0.2") {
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
; ヘルパー関数
; ==================================

; Home Row Mod 用の判定関数
; key: 物理キー名, modDown: 修飾キー押し下げ, modUp: 修飾キー離し, tapKey: 単押し時のキー
HandleHomeRowMod(key, modDown, modUp, tapKey) {
    ih := InputHook("L1 T0.2", "{BackSpace}{Enter}{Tab}{Esc}{LShift}{RShift}{LCtrl}{RCtrl}{LAlt}{RAlt}{LWin}{RWin}{Left}{Right}{Up}{Down}{Home}{End}{PgUp}{PgDn}{Del}{Ins}")
    ih.Start()
    
    if KeyWait(key, "T0.2") {
        ih.Stop()
        ; 0.15秒以内に離された（短押し）
        ; 待機中に他のキーが押されていた場合は、それも続けて送る
        Send(tapKey ih.Input (ih.EndKey ? "{" ih.EndKey "}" : ""))
    } else {
        ; 0.15秒経っても押されたまま（長押し -> 修飾キー）
        Send(modDown)
        if (ih.Input != "" || ih.EndKey != "")
            Send(ih.Input (ih.EndKey ? "{" ih.EndKey "}" : ""))
        KeyWait(key)
        Send(modUp)
    }
}

; ==================================
; デフォルトレイヤー
; ==================================
'::Send("{-}")
+'::Send("{_}")
[::Send("{Backspace}")
]::Send("{Delete}")

*d::{
    global CapsLayer, SpaceLayer
    if CapsLayer {
        Send("d")
        return
    }
    if SpaceLayer {
        Send("3")
        return
    }
    HandleHomeRowMod("d", "{Alt down}", "{Alt up}", "d")
}

*f::{
    global CapsLayer, SpaceLayer
    if CapsLayer {
        Send("f")
        return
    }
    if SpaceLayer {
        Send("4")
        return
    }
    HandleHomeRowMod("f", "{LWin down}", "{LWin up}", "f")
}

*g::{
    global CapsLayer, SpaceLayer
    if CapsLayer {
        Send("g")
        return
    }
    if SpaceLayer {
        Send("5")
        return
    }
    HandleHomeRowMod("g", "{LCtrl down}", "{LCtrl up}", "g")
}

*h::{
    global CapsLayer, SpaceLayer
    if CapsLayer {
        Send("{Left}")
        return
    }
    if SpaceLayer {
        Send("6")
        return
    }
    HandleHomeRowMod("h", "{LCtrl down}", "{LCtrl up}", "h")
}

*j::{
    global CapsLayer, SpaceLayer
    if CapsLayer {
        Send("{Down}")
        return
    }
    if SpaceLayer {
        Send("7")
        return
    }
    HandleHomeRowMod("j", "{LWin down}", "{LWin up}", "j")
}

*k::{
    global CapsLayer, SpaceLayer
    if CapsLayer {
        Send("{Up}")
        return
    }
    if SpaceLayer {
        Send("8")
        return
    }
    HandleHomeRowMod("k", "{Alt down}", "{Alt up}", "k")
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

a::Send("1")
+a::Send("{!}")
s::Send("2")
+s::Send("{@}")
d::Send("3")
+d::Send("{#}")
f::Send("4")
+f::Send("{$}")
g::Send("5")
+g::Send("{%}")
h::Send("6")
+h::Send("{^}")
j::Send("7")
+j::Send("{&}")
k::Send("8")
+k::Send("{*}")
l::Send("9")
+l::Send("{(}")
`;::Send("0")
+`;::Send("{)}")

#HotIf
