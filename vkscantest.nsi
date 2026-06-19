RequestExecutionLevel User
SilentInstall Silent
Section
!macro test in
System::Call USER32::VkKeyScanW(i${in})i.r0
IntFmt $0 "%#x" $0
StrCpy $1 "$1${in}=$0$\r$\n"
!macroend
!insertmacro test 0x7D
!insertmacro test 0x001e
!insertmacro test 0x001f
!insertmacro test 0x0413
!insertmacro test 0x20BD
System::Call USER32::GetKeyboardLayout(i0)i.r0
IntFmt $0 "%#x" $0
MessageBox MB_OK HKL=$0$\r$\n$1
Quit
SectionEnd