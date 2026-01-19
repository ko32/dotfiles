#Requires AutoHotkey v2.0

; ==================================
; Space レイヤー
; AutoHotkey v2
; ==================================

; ---------- Shift ----------
*Shift::{
    ; 長押し判定
        Send("{Shift down}")
        KeyWait("Shift")
        Send("{Shift up}")
}
Space::Send("{Space}")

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

