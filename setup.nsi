Unicode true
!include "MUI2.nsh"
!include "x64.nsh"
Name "Talha Streaming Hub"
OutFile "Talha_Streaming_Hub_PC_1.2.10_Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\Talha Streaming Hub"
RequestExecutionLevel user
SetCompressor /SOLID lzma
SetCompressorDictSize 32
VIProductVersion "1.2.10.0"
VIAddVersionKey "ProductName" "Talha Streaming Hub"
VIAddVersionKey "FileDescription" "Talha Streaming Hub • Windows x64 Setup"
VIAddVersionKey "FileVersion" "1.2.10"
VIAddVersionKey "LegalCopyright" "Talha Streaming Hub"
!define MUI_ICON "app\icon.ico"
!define MUI_UNICON "app\icon.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP "build\banner.bmp"
!define MUI_WELCOMEPAGE_TEXT "Install Talha Streaming Hub 1.2.10 for Windows x64.$\r$\n$\r$\nSetup adds shortcuts to your desktop and Start menu. Internet access is required to load titles and open the player.$\r$\n$\r$\nClose any running copy before continuing."
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\TalhaHub.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
!define ARP "Software\Microsoft\Windows\CurrentVersion\Uninstall\TalhaStreamingHub"
Function .onInit
 ${IfNot} ${RunningX64}
 MessageBox MB_OK "This installer requires 64-bit Windows."
 Abort
 ${EndIf}
FunctionEnd
Section
 SetOutPath "$INSTDIR"
 File /r "build\win\*"
 !include "build\upgrade.nsh"
 WriteUninstaller "$INSTDIR\Uninstall.exe"
 CreateShortcut "$DESKTOP\Talha Streaming Hub.lnk" "$INSTDIR\TalhaHub.exe" "" "$INSTDIR\resources\app\icon.ico"
 CreateShortcut "$SMPROGRAMS\Talha Streaming Hub.lnk" "$INSTDIR\TalhaHub.exe" "" "$INSTDIR\resources\app\icon.ico"
 WriteRegStr HKCU "${ARP}" "DisplayName" "Talha Streaming Hub"
 WriteRegStr HKCU "${ARP}" "DisplayVersion" "1.2.10"
 WriteRegStr HKCU "${ARP}" "DisplayIcon" "$INSTDIR\resources\app\icon.ico"
 WriteRegStr HKCU "${ARP}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd
Section "Uninstall"
 Delete "$DESKTOP\Talha Streaming Hub.lnk"
 Delete "$SMPROGRAMS\Talha Streaming Hub.lnk"
 DeleteRegKey HKCU "${ARP}"
 !include "build\remove.nsh"
 Delete "$INSTDIR\Uninstall.exe"
 RMDir "$INSTDIR"
SectionEnd
