!ifndef DOWNY_INSTALLER_NSH
!define DOWNY_INSTALLER_NSH

!include "LogicLib.nsh"
!include "WinMessages.nsh"

!macro customInstall
  Push $0
  Push $1
  Push $2
  Push $3
  Push $4
  Push $5
  Push $6
  Push $R0

  StrCpy $1 "$INSTDIR\resources\bin"
  ${DoWhile} $1 != ""
    StrCpy $6 $1 1 -1
    ${If} $6 != "\"
      ${Break}
    ${EndIf}
    StrCpy $1 $1 -1
  ${Loop}

  ClearErrors
  ReadRegStr $0 HKCU "Environment" "Path"
  ${If} ${Errors}
    StrCpy $0 ""
  ${EndIf}

  ${If} $0 == ""
    WriteRegExpandStr HKCU "Environment" "Path" "$1"
    SendMessage ${HWND_BROADCAST} ${WM_WININICHANGE} 0 "STR:Environment" /TIMEOUT=5000
  ${Else}
    StrCpy $3 $0
    StrCpy $5 "0"

    ${DoWhile} $3 != ""
      StrCpy $4 0
      ${Do}
        StrCpy $6 $3 1 $4
        ${If} $6 == ""
          StrCpy $2 $3
          StrCpy $3 ""
          ${Break}
        ${EndIf}
        ${If} $6 == ";"
          ${If} $4 == 0
            StrCpy $2 ""
          ${Else}
            StrCpy $2 $3 $4
          ${EndIf}
          IntOp $4 $4 + 1
          StrCpy $3 $3 "" $4
          ${Break}
        ${EndIf}
        IntOp $4 $4 + 1
      ${Loop}

      StrCpy $R0 $2
      ${DoWhile} $R0 != ""
        StrCpy $6 $R0 1 -1
        ${If} $6 != "\"
          ${Break}
        ${EndIf}
        StrCpy $R0 $R0 -1
      ${Loop}

      ${If} $R0 == $1
        StrCpy $5 "1"
        ${Break}
      ${EndIf}
    ${Loop}

    ${If} $5 == "0"
      StrCpy $6 $0 1 -1
      ${If} $6 == ";"
        StrCpy $0 "$0$1"
      ${Else}
        StrCpy $0 "$0;$1"
      ${EndIf}
      WriteRegExpandStr HKCU "Environment" "Path" "$0"
      SendMessage ${HWND_BROADCAST} ${WM_WININICHANGE} 0 "STR:Environment" /TIMEOUT=5000
    ${EndIf}
  ${EndIf}

  Pop $R0
  Pop $6
  Pop $5
  Pop $4
  Pop $3
  Pop $2
  Pop $1
  Pop $0
!macroend

!macro customUnInstall
  Push $0
  Push $1
  Push $2
  Push $3
  Push $4
  Push $5
  Push $6
  Push $R0
  Push $R1

  StrCpy $1 "$INSTDIR\resources\bin"
  ${DoWhile} $1 != ""
    StrCpy $6 $1 1 -1
    ${If} $6 != "\"
      ${Break}
    ${EndIf}
    StrCpy $1 $1 -1
  ${Loop}

  ClearErrors
  ReadRegStr $0 HKCU "Environment" "Path"
  ${IfNot} ${Errors}
    StrCpy $3 $0
    StrCpy $5 "0"
    StrCpy $R1 ""

    ${DoWhile} $3 != ""
      StrCpy $4 0
      ${Do}
        StrCpy $6 $3 1 $4
        ${If} $6 == ""
          StrCpy $2 $3
          StrCpy $3 ""
          ${Break}
        ${EndIf}
        ${If} $6 == ";"
          ${If} $4 == 0
            StrCpy $2 ""
          ${Else}
            StrCpy $2 $3 $4
          ${EndIf}
          IntOp $4 $4 + 1
          StrCpy $3 $3 "" $4
          ${Break}
        ${EndIf}
        IntOp $4 $4 + 1
      ${Loop}

      ${If} $2 == ""
        ${Continue}
      ${EndIf}

      StrCpy $R0 $2
      ${DoWhile} $R0 != ""
        StrCpy $6 $R0 1 -1
        ${If} $6 != "\"
          ${Break}
        ${EndIf}
        StrCpy $R0 $R0 -1
      ${Loop}

      ${If} $R0 == $1
        StrCpy $5 "1"
      ${ElseIf} $R1 == ""
        StrCpy $R1 $2
      ${Else}
        StrCpy $R1 "$R1;$2"
      ${EndIf}
    ${Loop}

    ${If} $5 == "1"
      ${If} $R1 == ""
        DeleteRegValue HKCU "Environment" "Path"
      ${Else}
        WriteRegExpandStr HKCU "Environment" "Path" "$R1"
      ${EndIf}
      SendMessage ${HWND_BROADCAST} ${WM_WININICHANGE} 0 "STR:Environment" /TIMEOUT=5000
    ${EndIf}
  ${EndIf}

  Pop $R1
  Pop $R0
  Pop $6
  Pop $5
  Pop $4
  Pop $3
  Pop $2
  Pop $1
  Pop $0
!macroend

!endif
