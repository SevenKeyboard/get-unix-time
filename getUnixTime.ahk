#Requires AutoHotkey v1.1.17+
;==============================================================
; getUnixTime — Gets the current Unix time using GetSystemTimeAsFileTime
;
; GitHub: https://github.com/SevenKeyboard/get-unix-time
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
getUnixTime()    {
    dllCall("Kernel32.dll\GetSystemTimeAsFileTime", "Int64*",systemTimeAsFileTime := 0)
    return format("{:d}", systemTimeAsFileTime // 10000000 - 11644473600) ;  11644473600 is the number of seconds from January 1, 1601 to January 1, 1970
}