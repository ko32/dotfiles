#Requires AutoHotkey v2.0

; ==================================
; Caps / Space デュアルレイヤー
; AutoHotkey v2
; ==================================

; ---------- Shift ----------
*Shift::{
    ; 長押し判定
        Send("{Shift down}")
        KeyWait("Shift")
        Send("{Shift up}")
}
; ---------- Caps ----------
*Esc::Send("{Esc}")

; ---------- Space ----------
Space::Send("{Space}")

; ==================================
; ヘルパー関数
; ==================================

; Home Row Mod 用の判定関数
; key: 物理キー名, modDown: 修飾キー押し下げ, modUp: 修飾キー離し, tapKey: 単押し時のキー
;HandleHomeRowMod(key, modDown, modUp, tapKey) {
;    ih := InputHook("L1 T0.2", "{BackSpace}{Enter}{Tab}{Esc}{LShift}{RShift}{LCtrl}{RCtrl}{LAlt}{RAlt}{LWin}{RWin}{Left}{Right}{Up}{Down}{Home}{End}{PgUp}{PgDn}{Del}{Ins}")
;    ih.Start()
;
;    if KeyWait(key, "T0.2") {
;        ih.Stop()
;        ; 0.15秒以内に離された（短押し）
;        ; 待機中に他のキーが押されていた場合は、それも続けて送る
;
;        ; シフトキーが押されている場合は大文字を出力
;        shiftPressed := GetKeyState("Shift", "P")
;        outputKey := shiftPressed ? StrUpper(tapKey) : tapKey
;
;        Send(outputKey ih.Input (ih.EndKey ? "{" ih.EndKey "}" : ""))
;    } else {
;        ; 0.15秒経っても押されたまま（長押し -> 修飾キー）
;        Send(modDown)
;        if (ih.Input != "" || ih.EndKey != "")
;            Send(ih.Input (ih.EndKey ? "{" ih.EndKey "}" : ""))
;        KeyWait(key)
;        Send(modUp)
;    }
;}

; ==================================
; デフォルトレイヤー
; ==================================
;*s::HandleHomeRowMod("s", "{LCtrl down}", "{LCtrl up}", "s")

;*d::HandleHomeRowMod("d", "{LWin down}", "{LWin up}", "d")

;*f::HandleHomeRowMod("f", "{Alt down}", "{Alt up}", "f")

;*j::HandleHomeRowMod("j", "{Alt down}", "{Alt up}", "j")

;*k::HandleHomeRowMod("k", "{LWin down}", "{LWin up}", "k")

;*l::HandleHomeRowMod("l", "{LCtrl down}", "{LCtrl up}", "l")

; ==================================
; Ctrl 同時押しキーマップ
; ==================================
Ctrl & h::Send("{Left}")
Ctrl & j::Send("{Down}")
Ctrl & k::Send("{Up}")
Ctrl & l::Send("{Right}")

Ctrl & n::Send("{Home}")
Ctrl & m::Send("{End}")
; ==================================
; Space 同時押しキーマップ
; ==================================
Space & a::Send("1")
Space & s::Send("2")
Space & d::Send("3")
Space & f::Send("4")
Space & g::Send("5")
Space & h::Send("6")    
Space & j::Send("7")
Space & k::Send("8")
Space & l::Send("9")
Space & `;::Send("0")
Space & Ctrl::Send("{vkF3sc029}")
Space & q::Send("{F1}")
Space & w::Send("{F2}")
Space & e::Send("{F3}")
Space & r::Send("{F4}")
Space & t::Send("{F5}")
Space & z::Send("{F6}")
Space & x::Send("{F7}")
Space & c::Send("{F8}")
Space & v::Send("{F9}")
Space & b::Send("{F10}")
Space & y::Send("'")
Space & u::Send("=")
Space & i::Send("[")
Space & o::Send("]")
Space & p::Send("\")
Space & n::Send("{F11}")
Space & m::Send("{F12}")
Space & Tab::Send("``")

