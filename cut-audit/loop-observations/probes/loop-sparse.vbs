Option Explicit
Dim i, auditVisit
auditVisit = 0
Call SetLocale(1033)
WScript.Echo "ENV" & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion & vbTab & GetLocale()
For i = 1 To 5
    auditVisit = auditVisit + 1
    Select Case auditVisit
        Case 2, 4, 5
            WScript.Echo auditVisit & vbTab & i & vbTab & VarType(i)
    End Select
Next
