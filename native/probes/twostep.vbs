Option Explicit
Dim waited
waited = 0
WScript.Echo "1" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = waited + 0.5
WScript.Echo "2" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 0
WScript.Echo "3" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 0.5
WScript.Echo "4" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 0
WScript.Echo "5" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 0.5
WScript.Echo "6" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 0.0
WScript.Echo "7" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 5.0
WScript.Echo "8" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 0.0
WScript.Echo "9" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 5.0
WScript.Echo "10" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 0.0
WScript.Echo "11" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
waited = 0.5
WScript.Echo "12" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)
