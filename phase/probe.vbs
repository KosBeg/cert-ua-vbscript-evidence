' phase probe (phase-probe/1): neutral recorder around three original statements
' probe_id=ae18a8bedc753b39
Dim maxWait, waited
Sub Snap(tag)
    WScript.Echo "OBS" & vbTab & tag & vbTab & "maxWait" & vbTab & CStr(VarType(maxWait)) & vbTab & TypeName(maxWait) & vbTab & CStr(maxWait)
    WScript.Echo "OBS" & vbTab & tag & vbTab & "waited" & vbTab & CStr(VarType(waited)) & vbTab & TypeName(waited) & vbTab & CStr(waited)
End Sub
WScript.Echo "PROBE" & vbTab & "ae18a8bedc753b39"
WScript.Echo "ENV" & vbTab & "engine" & vbTab & ScriptEngine & " " & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion
WScript.Echo "ENV" & vbTab & "host" & vbTab & WScript.Name & " " & WScript.Version
maxWait = 30
waited = 0
Snap "C0"
Snap "S1.in"
waited = waited + 0.5
Snap "S1.out"
Snap "S2.in"
waited = waited + 0.5
Snap "S2.out"
WScript.Echo "DONE"
