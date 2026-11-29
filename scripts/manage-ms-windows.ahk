#Requires AutoHotkey v2.0

fullscreenWindows := Map()

#+Enter::
{
    if WinGetMinMax("A") = 1
        WinRestore("A")
    else
        WinMaximize("A")
}

#+Backspace::
{
    global fullscreenWindows
    hwnd := WinGetID("A")

    if fullscreenWindows.Has(hwnd)
    {
        saved := fullscreenWindows[hwnd]
        WinSetStyle(saved.style, hwnd)
        WinMove(saved.x, saved.y, saved.width, saved.height, hwnd)
        fullscreenWindows.Delete(hwnd)
    }
    else
    {
        WinGetPos(&x, &y, &width, &height, hwnd)
        fullscreenWindows[hwnd] := {
            style: WinGetStyle(hwnd),
            x: x,
            y: y,
            width: width,
            height: height
        }

        monitor := MonitorGetPrimary()
        MonitorGet(monitor, &left, &top, &right, &bottom)
        WinSetStyle("-0xC40000", hwnd)
        WinMove(left, top, right - left, bottom - top, hwnd)
    }
}

#^Enter::
{
    WinClose("A")
}

#!Space::
{
    hwnd := WinGetID("A")
    WinGetPos(&x, &y, &width, &height, hwnd)
    monitor := MonitorGetPrimary()
    MonitorGetWorkArea(monitor, &left, &top, &right, &bottom)
    WinMove(
        left + (right - left - width) // 2,
        top + (bottom - top - height) // 2,
        ,
        ,
        hwnd
    )
}

#!-::
{
    WinMinimize("A")
}

#Enter::
{
    ; Run("rio.exe", EnvGet("USERPROFILE"))
    Run("powershell.exe", EnvGet("USERPROFILE")) ; Alternate, not the default.
}

#b::
{
    Run("https://")
}

#!o::
{
    Send("#^{Right}")
}

#!i::
{
    Send("#^{Left}")
}
