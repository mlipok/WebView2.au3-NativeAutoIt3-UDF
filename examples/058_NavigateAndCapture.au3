#Tidy_ILC_Pos=44
#AutoIt3Wrapper_Au3Check_Parameters=-d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7
#include <FileConstants.au3>
#include <GUIConstantsEx.au3>
#include <WindowsConstants.au3>
#include "..\WebView2.au3"

Opt("MustDeclareVars", 1)

Global Const $g_sHost = "udf-virtual-host.example"
Global Const $g_sPage = "https://" & $g_sHost & "/index.html"
Global Const $g_sSnapshots = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/index.html?prefix=Win/"
Global Const $g_sTitle = "WebView2 - Navigate and capture"
Global $g_bCompleted = False
Global Const $g_sBlocked = $g_sPage & "?cancel=1"

Global $g_bSmoke = False
If $CmdLine[0] Then $g_bSmoke = $CmdLine[1] = "--smoke"
Exit _Example($g_bSmoke)

; #INTERNAL_USE_ONLY# ===========================================================================================================
; Name ..........: _Example
; Description ...: Captures the Chromium Snapshots list after it is ready, or the local page in smoke mode.
; Syntax ........: _Example($bSmoke)
; Parameters ....: $bSmoke - Run noninteractive checks and close the window when True.
; Return values .: 0 on success or 1 on failure.
; Author ........: mLipok
; Modified ......:
; Remarks .......: The screenshot is saved in the temporary directory.
; Related .......: _WebView2_NavigateAndWait, _WebView2_CapturePreview
; Link ..........:
; Example .......: No
; ===============================================================================================================================
Func _Example($bSmoke)
	Local $hGUI = GUICreate($g_sTitle, 1000, 650, -1, -1, $WS_OVERLAPPEDWINDOW)
	If Not $bSmoke Then GUISetState(@SW_MAXIMIZE, $hGUI)
	GUISetState(@SW_SHOWNOACTIVATE, $hGUI)

	Local $sRun = @TempDir & "\WebView2-058-" & @AutoItPID & "-" & Random(100000, 999999, 1)
	Local $sPng = $sRun & ".png"
	Local $iExit = 1
	_WebView2_SetDebugLevel($WEBVIEW2_DEBUG_ERROR)
	Do
		If Not _WebView2_Init(Default, $sRun) Then ExitLoop
		Local $aSize = WinGetClientSize($hGUI)
		Local $iView = _WebView2_Create($hGUI, 0, 0, $aSize[0], $aSize[1])
		If @error Then ExitLoop
		Local $sTarget = $g_sSnapshots
		If $bSmoke Then
			$sTarget = $g_sPage
			If Not _WebView2_SetVirtualHostNameToFolderMapping($iView, $g_sHost, @ScriptDir & "\058_NavigateAndCapture") Then ExitLoop
		EndIf
		If Not _WebView2_SetCallback($iView, $WEBVIEW2_EVENT_NAVIGATION_COMPLETED, _OnCompleted) Then ExitLoop
		If Not _WebView2_NavigateAndWait($iView, $sTarget, 10000) Then ExitLoop
		If Not $g_bCompleted Then ExitLoop
		Local $iReady = 1
		If Not $bSmoke Then
			ConsoleWrite("Navigation complete. Waiting for the Chromium Snapshots list." & @CRLF)
			WinSetTitle($hGUI, "", $g_sTitle & " | Waiting for the snapshot list...")
			$iReady = _WaitForSnapshotList($iView, $hGUI)
			If $iReady = -1 Then
				$iExit = 0
				ExitLoop
			EndIf
		EndIf
		If $iReady Then
			If Not _WebView2_CapturePreview($iView, $sPng) Then ExitLoop
			If Not FileExists($sPng) Or FileGetSize($sPng) < 100 Then ExitLoop
			Local $hPng = FileOpen($sPng, $FO_BINARY)
			If $hPng = -1 Then ExitLoop
			Local $bSignature = FileRead($hPng, 8)
			FileClose($hPng)
			If $bSignature <> Binary("0x89504E470D0A1A0A") Then ExitLoop
			ConsoleWrite("PNG saved to " & $sPng & @CRLF)
			If $bSmoke Then
				If _Smoke($iView) Then $iExit = 0
				FileDelete($sPng)
				ExitLoop
			EndIf
			WinSetTitle($hGUI, "", $g_sTitle & " | Saved: " & $sPng)
			ShellExecute($sPng)
			If @error Then ConsoleWriteError("Could not open the PNG automatically. Open this file manually: " & $sPng & @CRLF)
		Else
			ConsoleWriteError("The snapshot list did not become ready. No PNG was saved." & @CRLF)
			WinSetTitle($hGUI, "", $g_sTitle & " | Snapshot list unavailable")
		EndIf
		While True
			Switch GUIGetMsg()
				Case $GUI_EVENT_CLOSE
					$iExit = 0
					ExitLoop
				Case $GUI_EVENT_RESIZED, $GUI_EVENT_MAXIMIZE, $GUI_EVENT_RESTORE
					$aSize = WinGetClientSize($hGUI)
					If IsArray($aSize) Then _WebView2_SetBounds($iView, 0, 0, $aSize[0], $aSize[1])
			EndSwitch
		WEnd
	Until True
	If $iExit Then ConsoleWriteError("Example failed. " & _WebView2_Error_GetDescription() & @CRLF)
	_WebView2_Cleanup()
	GUIDelete($hGUI)
	Return $iExit
EndFunc   ;==>_Example

; #INTERNAL_USE_ONLY# ===========================================================================================================
; Name ..........: _WaitForSnapshotList
; Description ...: Waits for Chromium Snapshots to finish populating its grid.
; Syntax ........: _WaitForSnapshotList($iView, $hGUI)
; Parameters ....: $iView - WebView instance ID.
;                  $hGUI - Example window handle.
; Return values .: 1 when ready, 0 on timeout or script error, -1 if the window was closed.
; Author ........: mLipok
; Modified ......:
; Remarks .......: The DOM condition only applies to the Chromium Snapshots page used by au3WebDriver DemoSleep.
; Related .......: _WebView2_NavigateAndWait, _WebView2_ExecuteScript
; Link ..........: https://github.com/Danp2/au3WebDriver/blob/master/wd_demo.au3#L3473
; Example .......: No
; ===============================================================================================================================
Func _WaitForSnapshotList($iView, $hGUI)
	Local Const $iTimeoutMs = 180000
	Local Const $sReady = "Boolean(document.querySelector('img.loader-spinner.ng-hide') && document.querySelector('.gridStyle .ngRow'))"
	Local $hTimer = TimerInit()
	While TimerDiff($hTimer) < $iTimeoutMs
		Switch GUIGetMsg()
			Case $GUI_EVENT_CLOSE
				Return -1
			Case $GUI_EVENT_RESIZED, $GUI_EVENT_MAXIMIZE, $GUI_EVENT_RESTORE
				Local $aSize = WinGetClientSize($hGUI)
				If IsArray($aSize) Then _WebView2_SetBounds($iView, 0, 0, $aSize[0], $aSize[1])
		EndSwitch
		Local $sResult = _WebView2_ExecuteScript($iView, $sReady, 1000)
		If @error Then Return 0
		If $sResult == "true" Then Return 1
		Sleep(250)
	WEnd
	Return 0
EndFunc   ;==>_WaitForSnapshotList

; #INTERNAL_USE_ONLY# ===========================================================================================================
; Name ..........: _OnCompleted
; Description ...: Observes success through the regular navigation callback.
; Syntax ........: _OnCompleted($iView, $bSuccess, $iWebError, $iNavigationId)
; Parameters ....: $iView - WebView instance ID.
;                  $bSuccess - Native navigation result.
;                  $iWebError - Native web error status.
;                  $iNavigationId - Native navigation ID.
; Return values .: None.
; Author ........: mLipok
; Modified ......:
; Remarks .......: Records the same event that the blocking helper observes internally.
; Related .......: _WebView2_SetCallback
; Link ..........:
; Example .......: No
; ===============================================================================================================================
Func _OnCompleted($iView, $bSuccess, $iWebError, $iNavigationId)
	#forceref $iView, $iWebError, $iNavigationId
	$g_bCompleted = $bSuccess
EndFunc   ;==>_OnCompleted

; #INTERNAL_USE_ONLY# ===========================================================================================================
; Name ..........: _CancelNavigation
; Description ...: Cancels the designated smoke navigation.
; Syntax ........: _CancelNavigation($iView, $sURI, $bUserInitiated, $bRedirected)
; Parameters ....: $iView - WebView instance ID.
;                  $sURI - Requested URI.
;                  $bUserInitiated - WebView2 user initiation flag.
;                  $bRedirected - WebView2 redirect flag.
; Return values .: True only for the blocked URI.
; Author ........: mLipok
; Modified ......:
; Remarks .......:
; Related .......: _WebView2_SetCallback
; Link ..........:
; Example .......: No
; ===============================================================================================================================
Func _CancelNavigation($iView, $sURI, $bUserInitiated, $bRedirected)
	#forceref $iView, $bUserInitiated, $bRedirected
	Return $sURI == $g_sBlocked
EndFunc   ;==>_CancelNavigation

; #INTERNAL_USE_ONLY# ===========================================================================================================
; Name ..........: _Smoke
; Description ...: Checks input validation, cancellation, timeout, and queued completion.
; Syntax ........: _Smoke($iView)
; Parameters ....: $iView - WebView instance ID.
; Return values .: True if every check passed.
; Author ........: mLipok
; Modified ......:
; Remarks .......: Runs against only the mapped local demonstration page.
; Related .......: _WebView2_NavigateAndWait
; Link ..........:
; Example .......: No
; ===============================================================================================================================
Func _Smoke($iView)
	_WebView2_NavigateAndWait($iView, $g_sPage, 0)
	If @error <> $WEBVIEW2_ERR_INVALID_PARAMETER Then Return False
	_WebView2_NavigateAndWait(-1, $g_sPage)
	If @error <> $WEBVIEW2_ERR_INVALID_INSTANCE Then Return False
	If Not _WebView2_SetCallback($iView, $WEBVIEW2_EVENT_NAVIGATION_STARTING, _CancelNavigation) Then Return False
	_WebView2_NavigateAndWait($iView, $g_sBlocked, 10000)
	If @error <> $WEBVIEW2_ERR_NAVIGATION_FAILED Then Return False
	_WebView2_NavigateAndWait($iView, $g_sPage & "?timeout=1", 1)
	If @error <> $WEBVIEW2_ERR_TIMEOUT Then Return False
	If Not _WebView2_EventQueue_Enable($iView) Then Return False
	$g_bCompleted = False
	Local $sRecovery = $g_sPage & "?recovery=1"
	If Not _WebView2_NavigateAndWait($iView, $sRecovery, 10000) Then Return False
	If $g_bCompleted Or _WebView2_GetSource($iView) <> $sRecovery Then Return False
	_WebView2_EventQueue_Dispatch($iView)
	If Not $g_bCompleted Then Return False
	ConsoleWrite("Navigation smoke passed." & @CRLF)
	Return True
EndFunc   ;==>_Smoke
