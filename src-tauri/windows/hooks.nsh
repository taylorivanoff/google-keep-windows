; Startup + google-keep-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Keep" '"$INSTDIR\Google Keep.exe"'
  WriteRegStr HKCU "Software\Classes\google-keep-windows" "" "URL:Google Keep"
  WriteRegStr HKCU "Software\Classes\google-keep-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\google-keep-windows\shell\open\command" "" '"$INSTDIR\Google Keep.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Keep"
  DeleteRegKey HKCU "Software\Classes\google-keep-windows"
!macroend
