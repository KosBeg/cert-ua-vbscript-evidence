Option Explicit
Dim k, maxWait, waited, enterStep
WScript.Echo "ENV" & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & vbTab & ScriptEngineMinorVersion & vbTab & ScriptEngineBuildVersion & vbTab & WScript.Version
maxWait = 30
waited = 0
For k = 0 To 128
enterStep = (waited < maxWait)
WScript.Echo "0" & vbTab & CStr(k) & vbTab & CStr(waited) & vbTab & CStr(VarType(waited)) & vbTab & CStr(enterStep)
If Not enterStep Then Exit For
waited = waited + 0.5
Next
maxWait = 30
waited = 0
For k = 0 To 128
enterStep = (waited < maxWait)
WScript.Echo "1" & vbTab & CStr(k) & vbTab & CStr(waited) & vbTab & CStr(VarType(waited)) & vbTab & CStr(enterStep)
If Not enterStep Then Exit For
waited = waited + 5.0
Next
