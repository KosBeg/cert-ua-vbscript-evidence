Option Explicit
Dim maxWait, waited
Call SetLocale(1033)
WScript.Echo "ENV" & vbTab & WScript.Version & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion
maxWait = 30
waited = 0
WScript.Echo "C0" & vbTab & "waited" & vbTab & CStr(waited) & vbTab & CStr(VarType(waited))
WScript.Echo "S1.pre" & vbTab & "waited" & vbTab & CStr(waited) & vbTab & CStr(VarType(waited))
waited = waited + 0.5
WScript.Echo "S1.post" & vbTab & "waited" & vbTab & CStr(waited) & vbTab & CStr(VarType(waited))
WScript.Echo "S2.pre" & vbTab & "waited" & vbTab & CStr(waited) & vbTab & CStr(VarType(waited))
waited = waited + 0.5
WScript.Echo "S2.post" & vbTab & "waited" & vbTab & CStr(waited) & vbTab & CStr(VarType(waited))
