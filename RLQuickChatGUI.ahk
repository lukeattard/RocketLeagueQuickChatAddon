#Requires AutoHotkey >=2.0
#SingleInstance
Persistent
KeyHistory(100)

; Listen for tray icon messages
OnMessage(0x404, TRAY_ICON_EVENT)

TRAY_ICON_EVENT(wParam, lParam, msg, hwnd) {
    if (lParam = 0x202) { ; 0x202 is WM_LBUTTONCLK Single Click
		    if IsSet(RLGui) {
          ShowGui("RLGui")
				}
    }
;    Left as a note/reminder this is how to double Click event
;		if (lParam = 0x203) { ; 0x203 is WM_LBUTTONDBLCLK Double Click
;        MsgBox("You double-clicked the tray icon!")
;    }
}

global ChatFlag := 1
global varEnter := '{Enter}'
global typeArray := ["t","y","u"]
global sleepTimer := 40
global WhatThe := ""

^!c:: global ChatFlag := !ChatFlag

RLFontSize := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "RLFontSize", '12' )
global RLWidth := RLFontSize * 30

Tray := A_TrayMenu ; For convenience.
Tray.Delete() ; Removes all Options and we start again

Tray.Add("Show\Edit Chat Hotkeys", ShowGui ) ;
Tray.Add("Help", CreateHelpWindow) ;
Tray.Add("About", CreateAboutWindow) ;
Tray.Add()
Tray.Add("Exit", (*) => ExitApp()) ;


TraySetIcon("./32x32.png", 1, true)

chat9 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat9", 'Savage{!}{!}'  )
chat8 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat8", 'He`'s on Fire{!}{!}' )
chat7 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat7", 'He is heating up{!}{!}' )
chat6 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat6", 'Whooops' )
chat5 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat5", 'Calculated {!}{!}' )
chat4 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat4", 'Great Team Goal' )
chat3 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat3", 'That was not Rocket League {!}{!}' )
chat2 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat2", 'Chilln like a villian :)' )
chat1 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat1", 'Great Save{!}{!}' )
chat0 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chat0",  'That was left handed' )
chatAdd := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatAdd", 'Time to Lock in{!}{!}' )
chatDiv := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatDiv", 'Red Bull gives you wings{!}{!}' )
chatMult := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatMult", 'What a tool {!}{!}' )
chatSub := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatSub", 'You have been Snipered {!}{!}' )
chatDot := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatDot", 'This is Rocket League {!}{!}' )

chatType9 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType9", 1 )
chatType8 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType8", 1 )
chatType7 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType7",  1 )
chatType6 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType6", 1 )
chatType5 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType5", 1 )
chatType4 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType4", 1 )
chatType3 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType3", 1 )
chatType2 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType2", 1 )
chatType1 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType1", 1 )
chatType0 := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatType0",  1)
chatTypeAdd := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatTypeAdd", 2 )
chatTypeDiv := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatTypeDiv", 1 )
chatTypeMult := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatTypeMult", 1 )
chatTypeSub := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatTypeSub", 1 )
chatTypeDot := RegRead("HKCU\SOFTWARE\RapidData\RocketLeague", "chatTypeDot", 1 )

RLMenu := Menu()

RLMenu.Add("Decrese Font", decreaseFont)
RLMenu.Add("Increase Font", increaseFont)
RLMenu.Add("&About", CreateAboutWindow)
RLMenu.Add("&Help", CreateHelpWindow)
RLMenu.Add("Exit", RLExit)


RLMenuBar := MenuBar()
RlMenuBar.Add("&File", RLMenu)


SetupGui()

SetupGui() {
  global
	
	DropSize := RLFontSize * 7
	TextBoxSize := RLFontSize * 17
	
	NewGui := Gui(, "Rocket League Extra Quick Chat", )
	NewGui.MarginY := RLFontSize * 2
	NewGui.MarginX := RLFontSize
	NewGui.SetFont("s" . RLFontSize)


	NewGui.Add("Text", "w" . RLFontSize * 2. " Section ym", "HotKey")
	NewGui.Add("Text", ,"9:")
	NewGui.Add("Text", ,"8:")
	NewGui.Add("Text", ,"7:")
	NewGui.Add("Text", ,"6:")
	NewGui.Add("Text", ,"5:")
	NewGui.Add("Text", ,"4:")
	NewGui.Add("Text", ,"3:")
	NewGui.Add("Text", ,"2:")
	NewGui.Add("Text", ,"1:")
	NewGui.Add("Text", ,"0:")
	NewGui.Add("Text", ,"+:")
	NewGui.Add("Text", ,"-:")
	NewGui.Add("Text", ,"*:")
	NewGui.Add("Text", ,"/:")
	NewGui.Add("Text", ,".:")

	NewGui.Add("Text", " ym Section", "Channel")
	NewGui.Add("DropDownList", "vchatType9 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType8 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType7 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType6 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType5 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType4 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType3 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType2 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType1 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatType0 Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatTypeAdd Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatTypeSub Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatTypeMult Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatTypeDiv Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)
	NewGui.Add("DropDownList", "vchatTypeDot Choose1 w" . DropSize, ["Chat", "Team", "Party"]).OnEvent("Change", UpdateRegValue)

  NewGui.Add("Text", " ym Section", "Quick Chat")
	NewGui.Add("Edit", "vchat9 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat8 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat7 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat6 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat5 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat4 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat3 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat2 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat1 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchat0 w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchatAdd w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchatSub w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchatMult w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchatDiv w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)
	NewGui.Add("Edit", "vchatDot w" . TextBoxSize).OnEvent("LoseFocus", UpdateRegValue)

	NewGui["chat9"].Value := chat9
	NewGui["chat8"].Value := chat8
	NewGui["chat7"].Value := chat7
	NewGui["chat6"].Value := chat6
	NewGui["chat5"].Value := chat5
	NewGui["chat4"].Value := chat4
	NewGui["chat3"].Value := chat3
	NewGui["chat2"].Value := chat2
	NewGui["chat1"].Value := chat1
	NewGui["chat0"].Value := chat0
	NewGui["chatAdd"].Value := chatAdd
	NewGui["chatSub"].Value := chatSub
	NewGui["chatMult"].Value := chatMult
	NewGui["chatDiv"].Value := chatDiv
	NewGui["chatDot"].Value := chatDot

	NewGui["chatType9"].Value := chatType9
	NewGui["chatType8"].Value := chatType8
	NewGui["chatType7"].Value := chatType7
	NewGui["chatType6"].Value := chatType6
	NewGui["chatType5"].Value := chatType5
	NewGui["chatType4"].Value := chatType4
	NewGui["chatType3"].Value := chatType3
	NewGui["chatType2"].Value := chatType2
	NewGui["chatType1"].Value := chatType1
	NewGui["chatType0"].Value := chatType0
	NewGui["chatTypeAdd"].Value := chatTypeAdd
	NewGui["chatTypeSub"].Value := chatTypeSub
	NewGui["chatTypeMult"].Value := chatTypeMult
	NewGui["chatTypeDiv"].Value := chatTypeDiv
	NewGui["chatTypeDot"].Value := chatTypeDot

	NewGui.MenuBar := RLMenuBar

	NewGui.OnEvent("Close", HideGui)
	if IsSet(RLGui) {
		HideGui(RLGui)
		RLGui.Destroy()
	}
		
	RLGui := NewGui
	

}


increaseFont(*) {
	global
  if (RLFontSize < 18) {
	   RLFontSize := RLFontSize + 2
		 RLWidth := RLFontSize * 30
		 UpdateGuiRegValue("RLFontSize", RLFontSize)
		 SetupGui()
		 ShowGui("RLGui")
		}
}

decreaseFont(*) {
	global
  if (RLFontSize > 6) {
	   RLFontSize := RLFontSize - 2
		 RLWidth := RLFontSize * 30
		 UpdateGuiRegValue("RLFontSize", RLFontSize)
		 SetupGui()
		 ShowGui("RLGui")
		}
}

HideGui(thisGui) {
	global
    thisGui.Hide() ; Explicitly hide the window
    return true    ; Returning true prevents the default 'Destroy' action if applicable
}

ShowGui(thisGui, *) {
		global
		WhatThe := thisGui
	  if ( Type(thisGui) = "string") {
		    SetupGui()
				RLGui.Show()
		}
}

RLExit(*) {
	ExitApp
	}

CreateHelpWindow(*) {
    if !FileExist("help.txt") {
        MsgBox("Help file 'help.txt' is missing.")
        return
    }

    ; Read the file content
    HelpText := FileRead("help.txt")

    ; Create a secondary 'Help' window
    HelpGui := Gui("+Owner" RLGui.Hwnd, "Help Documentation") ; +Owner makes it stay on top of main gui
    HelpGui.SetFont("s10", "Consolas")
    
    ; Add a Read-Only Edit box for the text
    ; -E0x200 removes the sunken border for a cleaner 'static' look
    HelpGui.Add("Edit", "ReadOnly r20 w500 -E0x200", HelpText)
    
    HelpGui.Add("Button", "Default w80", "Close").OnEvent("Click", (btn, *) => btn.Gui.Destroy())
    HelpGui.Show()
}

CreateAboutWindow(*) {

    ; Create a secondary 'Help' window
    AboutGui := Gui("+Owner" RLGui.Hwnd, "About") ; +Owner makes it stay on top of main gui
    AboutGui.SetFont("s10", "Consolas")
    AboutText :=  "
	(	

Copyright 2026 Rapid IT Group 2025 PTY Ltd 

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

Email: rlchataddon@rapiddata.com.au
github: https://github.com/lukeattard/rlchataddon

)"

    AboutGui.Add("Edit", "ReadOnly r30 w500 -E0x200", AboutText)
    
    AboutGui.Add("Button", "Default w80", "Close").OnEvent("Click", (btn, *) => btn.Gui.Destroy())
    AboutGui.Show()
}


UpdateRegValue(GuiCtrlObj, Info) {
		global

		RegWrite Trim(GuiCtrlObj.Value), "REG_SZ", "HKCU\SOFTWARE\RapidData\RocketLeague", GuiCtrlObj.Name
		%GuiCtrlObj.Name% := Trim(GuiCtrlObj.Value)
	
	}
	
	UpdateGuiRegValue(RegName, RegValue) {
		RegWrite RegValue, "REG_SZ", "HKCU\SOFTWARE\RapidData\RocketLeague", RegName
	}


#HotIf  WinActive("ahk_class LaunchUnrealUWindowsClient") and ChatFlag
	
	Numpad9::
	{
		Send typeArray[chatType9] 
		Sleep sleepTimer ; 
		tmpVar := chat9 . varEnter
		Send tmpVar ;
		return
 }
	Numpad8::
	{

		Send typeArray[chatType8] 
		Sleep sleepTimer ;
		tmpVar := chat8 . varEnter
		Send tmpVar ;
		return
}
	Numpad7::
	{
			 
	Send typeArray[chatType7] 
	Sleep sleepTimer ;
	tmpVar := chat7 . varEnter
	Send tmpVar ;'
	return
}
	Numpad6::
{
		
	Send typeArray[chatType6] 
	Sleep sleepTimer ;
	tmpVar := chat6 . varEnter
	Send tmpVar ;
	return
}

	Numpad5::
{
	
	 
	Send typeArray[chatType5] 
	Sleep sleepTimer ;
	tmpVar := chat5 . varEnter
	Send tmpVar ;
	return
}

	Numpad4::
{
	
	Send typeArray[chatType4] 
	Sleep sleepTimer ;
	tmpVar := chat4 . varEnter
	Send tmpVar ;
	return
}


	Numpad3::
{
	Send typeArray[chatType3] 
	Sleep sleepTimer ;
	tmpVar := chat3 . varEnter
	Send tmpVar ;
	return
}

	Numpad2::
{

	Send typeArray[chatType2] 
	Sleep sleepTimer ;
	tmpVar := chat2 . varEnter
	Send tmpVar ;
	return
}

	Numpad1::
{

  Send typeArray[chatType1] 
	Sleep sleepTimer ;
	tmpVar := chat1 . varEnter
	Send tmpVar ;
	return
}

	Numpad0::
{

  Send typeArray[chatType0] 
	Sleep sleepTimer ;
	tmpVar := chat0 . varEnter
		Send tmpVar ;
	return
}
	NumpadAdd::
{

 Send typeArray[chatTypeAdd] 
	Sleep sleepTimer ;
	tmpVar := chatAdd . varEnter
		Send tmpVar ;
	return
}
	NumpadDot::
{

  Send typeArray[chatTypeDot] 
	Sleep sleepTimer ;
	tmpVar := chatDot . varEnter
		Send tmpVar ;
	return
}
	NumpadMult::
{

  Send typeArray[chatTypeMult] 
	Sleep sleepTimer ;
	tmpVar := chatMult . varEnter
		Send tmpVar ;
	return
}
	NumpadSub::
{

  Send typeArray[chatTypeSub] 
	Sleep sleepTimer ;
	tmpVar := chatSub . varEnter
		Send tmpVar ;
	return
}

	NumpadDiv::
{

  Send typeArray[chatTypeDiv] 
	Sleep sleepTimer ;
	tmpVar := chatDiv . varEnter
		Send tmpVar ;
	return
}



#HotIf