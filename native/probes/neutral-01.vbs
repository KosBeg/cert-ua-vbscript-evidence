Option Explicit
Dim waited, m_a, m_b, m_ea, m_eb
waited = 0

Function Fld(v)
    Dim c, d
    On Error Resume Next
    c = CStr(v)
    If Err.Number <> 0 Then
        c = "!"
        Err.Clear
    End If
    d = CStr(CDbl(v))
    If Err.Number <> 0 Then
        d = "!"
        Err.Clear
    End If
    Fld = c & vbTab & d & vbTab & VarType(v) & vbTab & TypeName(v)
End Function

Function Cmp(a, b)
    Dim r1, r2
    On Error Resume Next
    r1 = CStr((a = b))
    If Err.Number <> 0 Then
        r1 = "!"
        Err.Clear
    End If
    r2 = CStr((VarType(a) = VarType(b)))
    Cmp = r1 & vbTab & r2
End Function

WScript.Echo "E" & vbTab & ScriptEngine & " " & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion & vbTab & WScript.FullName & " " & WScript.Version
On Error Resume Next

Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0001" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = 30.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0002" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0003" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = 0.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0004" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0005" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 0.5
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0006" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 5.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0007" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0008" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = 30.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0009" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0010" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = 0.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0011" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0012" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 0.5
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0013" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 5.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0014" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1073741824
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0015" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1073741824
m_ea = Err.Number
Err.Clear
m_b = 1073741824.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0016" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0017" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = 30.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0018" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0019" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = 0.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0020" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0021" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 0.5
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0022" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 5.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0023" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1073741824
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0024" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1073741824
m_ea = Err.Number
Err.Clear
m_b = 1073741824.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0025" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0026" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = 0.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0027" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1695992/CLng("&H4198")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0028" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1695992/CLng("&H4198")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0029" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1695992/CLng("&H4198")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0030" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H938d")-37739
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0031" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H938d")-37739
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0032" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H938d")-37739
m_ea = Err.Number
Err.Clear
m_b = 34.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0033" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2284384/CLng("&H116db")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0034" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2284384/CLng("&H116db")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0035" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2284384/CLng("&H116db")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0036" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H78fb")-30934
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0037" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H78fb")-30934
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0038" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H78fb")-30934
m_ea = Err.Number
Err.Clear
m_b = 37.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0039" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H8734")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0040" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H8734")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0041" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H8734")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0042" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0043" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_b = 1.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0044" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1181945/CLng("&H2f99")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0045" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1181945/CLng("&H2f99")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0046" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1181945/CLng("&H2f99")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0047" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -76798+CLng("&H12c70")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0048" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -76798+CLng("&H12c70")
m_ea = Err.Number
Err.Clear
m_b = 114
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0049" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -76798+CLng("&H12c70")
m_ea = Err.Number
Err.Clear
m_b = 114.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0050" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Haa4f")-43547
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0051" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Haa4f")-43547
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0052" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Haa4f")-43547
m_ea = Err.Number
Err.Clear
m_b = 52.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0053" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1409958/CLng("&H37a2")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0054" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1409958/CLng("&H37a2")
m_ea = Err.Number
Err.Clear
m_b = 99.00000000000001
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0055" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -47420+CLng("&Hb96a")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0056" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -47420+CLng("&Hb96a")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0057" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -47420+CLng("&Hb96a")
m_ea = Err.Number
Err.Clear
m_b = 46.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0058" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 427360/CLng("&H342b")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0059" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 427360/CLng("&H342b")
m_ea = Err.Number
Err.Clear
m_b = 31.999999999999996
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0060" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4980576/CLng("&Ha7b8")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0061" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4980576/CLng("&Ha7b8")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0062" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4980576/CLng("&Ha7b8")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0063" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16581")-91420
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0064" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16581")-91420
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0065" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16581")-91420
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0066" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1332096/CLng("&Ha29c")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0067" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1332096/CLng("&Ha29c")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0068" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1332096/CLng("&Ha29c")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0069" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H122f3")-74442
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0070" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H122f3")-74442
m_ea = Err.Number
Err.Clear
m_b = 41
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0071" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H122f3")-74442
m_ea = Err.Number
Err.Clear
m_b = 41.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0072" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -84598+CLng("&H14aea")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0073" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -84598+CLng("&H14aea")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0074" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -84598+CLng("&H14aea")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0075" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -55402+CLng("&Hd8b7")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0076" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -55402+CLng("&Hd8b7")
m_ea = Err.Number
Err.Clear
m_b = 77
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0077" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -55402+CLng("&Hd8b7")
m_ea = Err.Number
Err.Clear
m_b = 77.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0078" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14813+CLng("&H39fd")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0079" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14813+CLng("&H39fd")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0080" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14813+CLng("&H39fd")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0081" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6648325/CLng("&H10121")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0082" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6648325/CLng("&H10121")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0083" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6648325/CLng("&H10121")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0084" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50442+CLng("&Hc57a")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0085" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50442+CLng("&Hc57a")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0086" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50442+CLng("&Hc57a")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0087" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H53e8")-21430
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0088" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H53e8")-21430
m_ea = Err.Number
Err.Clear
m_b = 50
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0089" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H53e8")-21430
m_ea = Err.Number
Err.Clear
m_b = 50.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0090" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
