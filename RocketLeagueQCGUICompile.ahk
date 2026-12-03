
InstallDir := RegRead("HKLM\SOFTWARE\AutoHotkey", "InstallDir", "")
AhkPath := InstallDir ? InstallDir "\v2\AutoHotkey64.exe" : ""
Ahk2exe := InstallDir ? InstallDir "\Compiler\Ahk2Exe.exe" : ""


RunWait Ahk2exe  . ' /in ".\RLQuickChatGUI.ahk"'
  . ' /icon ".\rl.ico"'
  . ' /base "' . AhkPath . '"'
  . ' /compress 0'

