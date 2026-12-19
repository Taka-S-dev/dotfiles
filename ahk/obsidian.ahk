#Requires AutoHotkey v2.0
#SingleInstance Force

; Which vault to open, from local.ini next to this file (see local.example.ini).
; Left empty, Obsidian picks the vault. A_LineFile, not A_ScriptDir, so it still finds the file
; when another script includes this one.
SplitPath A_LineFile, , &OBSIDIAN_AHK_DIR
VAULT := IniRead(OBSIDIAN_AHK_DIR "\local.ini", "obsidian", "vault", "")

; Windows may refuse to let Obsidian bring itself to the front and only flash its taskbar
; button, so bring it forward here first. Returns false when Obsidian is not running.
ActivateObsidian() {
    if !WinExist("ahk_exe Obsidian.exe")
        return false
    WinActivate
    return WinWaitActive("ahk_exe Obsidian.exe", , 2) != 0
}

; Percent-encode a value for a URL (as UTF-8), so names with spaces, & or # arrive intact.
ObsidianUrlEncode(text) {
    buf := Buffer(StrPut(text, "UTF-8"))
    StrPut(text, buf, "UTF-8")
    encoded := ""
    Loop buf.Size - 1 {  ; the last byte is the terminator
        byte := NumGet(buf, A_Index - 1, "UChar")
        char := Chr(byte)
        encoded .= char ~= "^[A-Za-z0-9_.~-]$" ? char : Format("%{:02X}", byte)
    }
    return encoded
}

; Ctrl+Alt+O: open the link finder in Obsidian.
; Inside Obsidian its own hotkey (the same keys) handles it, so this script stays out of the way.
#HotIf !WinActive("ahk_exe Obsidian.exe")
^!o:: {
    ActivateObsidian()
    ; If Obsidian is not running, the URL starts it.
    Run "obsidian://path-links-find" (VAULT != "" ? "?vault=" ObsidianUrlEncode(VAULT) : "")
}
#HotIf

; Ctrl+Alt+N: open Obsidian's note search (Ctrl+O) from any app.
^!n:: {
    if ActivateObsidian()
        Send "^o"
}
