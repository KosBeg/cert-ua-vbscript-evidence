Option Explicit
Dim i, auditVisit
auditVisit = 0
Call SetLocale(1033)
WScript.Echo "ENV" & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion & vbTab & GetLocale()
For i = 1 To 5
    auditVisit = auditVisit + 1
    WScript.Echo auditVisit & vbTab & i & vbTab & VarType(i)
Next
