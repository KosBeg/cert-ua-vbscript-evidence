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
m_a = CLng("&H4198")
m_ea = Err.Number
Err.Clear
m_b = 16792
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0001" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1695992/CLng("&H4198")
m_ea = Err.Number
Err.Clear
m_b = 1695992/16792
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0001" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1695992/CLng("&H4198")
m_ea = Err.Number
Err.Clear
m_b = 1695992/CLng(16792)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0001" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H938d")
m_ea = Err.Number
Err.Clear
m_b = 37773
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0002" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H938d")-37739
m_ea = Err.Number
Err.Clear
m_b = 37773-37739
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0002" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H938d")-37739
m_ea = Err.Number
Err.Clear
m_b = CLng(37773)-37739
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0002" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H116db")
m_ea = Err.Number
Err.Clear
m_b = 71387
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0003" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2284384/CLng("&H116db")
m_ea = Err.Number
Err.Clear
m_b = 2284384/71387
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0003" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2284384/CLng("&H116db")
m_ea = Err.Number
Err.Clear
m_b = 2284384/CLng(71387)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0003" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H78fb")
m_ea = Err.Number
Err.Clear
m_b = 30971
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0004" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H78fb")-30934
m_ea = Err.Number
Err.Clear
m_b = 30971-30934
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0004" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H78fb")-30934
m_ea = Err.Number
Err.Clear
m_b = CLng(30971)-30934
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0004" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8734")
m_ea = Err.Number
Err.Clear
m_b = 34612
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0005" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H8734")
m_ea = Err.Number
Err.Clear
m_b = -34496+34612
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0005" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H8734")
m_ea = Err.Number
Err.Clear
m_b = -34496+CLng(34612)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0005" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2f99")
m_ea = Err.Number
Err.Clear
m_b = 12185
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0006" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1181945/CLng("&H2f99")
m_ea = Err.Number
Err.Clear
m_b = 1181945/12185
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0006" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1181945/CLng("&H2f99")
m_ea = Err.Number
Err.Clear
m_b = 1181945/CLng(12185)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0006" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12c70")
m_ea = Err.Number
Err.Clear
m_b = 76912
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0007" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -76798+CLng("&H12c70")
m_ea = Err.Number
Err.Clear
m_b = -76798+76912
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0007" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -76798+CLng("&H12c70")
m_ea = Err.Number
Err.Clear
m_b = -76798+CLng(76912)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0007" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Haa4f")
m_ea = Err.Number
Err.Clear
m_b = 43599
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0008" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Haa4f")-43547
m_ea = Err.Number
Err.Clear
m_b = 43599-43547
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0008" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Haa4f")-43547
m_ea = Err.Number
Err.Clear
m_b = CLng(43599)-43547
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0008" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H37a2")
m_ea = Err.Number
Err.Clear
m_b = 14242
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0009" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1409958/CLng("&H37a2")
m_ea = Err.Number
Err.Clear
m_b = 1409958/14242
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0009" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1409958/CLng("&H37a2")
m_ea = Err.Number
Err.Clear
m_b = 1409958/CLng(14242)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0009" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb96a")
m_ea = Err.Number
Err.Clear
m_b = 47466
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0010" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -47420+CLng("&Hb96a")
m_ea = Err.Number
Err.Clear
m_b = -47420+47466
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0010" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -47420+CLng("&Hb96a")
m_ea = Err.Number
Err.Clear
m_b = -47420+CLng(47466)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0010" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H342b")
m_ea = Err.Number
Err.Clear
m_b = 13355
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0011" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 427360/CLng("&H342b")
m_ea = Err.Number
Err.Clear
m_b = 427360/13355
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0011" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 427360/CLng("&H342b")
m_ea = Err.Number
Err.Clear
m_b = 427360/CLng(13355)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0011" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha7b8")
m_ea = Err.Number
Err.Clear
m_b = 42936
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0012" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4980576/CLng("&Ha7b8")
m_ea = Err.Number
Err.Clear
m_b = 4980576/42936
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0012" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4980576/CLng("&Ha7b8")
m_ea = Err.Number
Err.Clear
m_b = 4980576/CLng(42936)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0012" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16581")
m_ea = Err.Number
Err.Clear
m_b = 91521
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0013" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16581")-91420
m_ea = Err.Number
Err.Clear
m_b = 91521-91420
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0013" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16581")-91420
m_ea = Err.Number
Err.Clear
m_b = CLng(91521)-91420
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0013" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha29c")
m_ea = Err.Number
Err.Clear
m_b = 41628
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0014" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1332096/CLng("&Ha29c")
m_ea = Err.Number
Err.Clear
m_b = 1332096/41628
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0014" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1332096/CLng("&Ha29c")
m_ea = Err.Number
Err.Clear
m_b = 1332096/CLng(41628)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0014" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H122f3")
m_ea = Err.Number
Err.Clear
m_b = 74483
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0015" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H122f3")-74442
m_ea = Err.Number
Err.Clear
m_b = 74483-74442
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0015" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H122f3")-74442
m_ea = Err.Number
Err.Clear
m_b = CLng(74483)-74442
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0015" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14aea")
m_ea = Err.Number
Err.Clear
m_b = 84714
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0016" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -84598+CLng("&H14aea")
m_ea = Err.Number
Err.Clear
m_b = -84598+84714
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0016" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -84598+CLng("&H14aea")
m_ea = Err.Number
Err.Clear
m_b = -84598+CLng(84714)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0016" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd8b7")
m_ea = Err.Number
Err.Clear
m_b = 55479
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0017" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -55402+CLng("&Hd8b7")
m_ea = Err.Number
Err.Clear
m_b = -55402+55479
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0017" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -55402+CLng("&Hd8b7")
m_ea = Err.Number
Err.Clear
m_b = -55402+CLng(55479)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0017" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H39fd")
m_ea = Err.Number
Err.Clear
m_b = 14845
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0018" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14813+CLng("&H39fd")
m_ea = Err.Number
Err.Clear
m_b = -14813+14845
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0018" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14813+CLng("&H39fd")
m_ea = Err.Number
Err.Clear
m_b = -14813+CLng(14845)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0018" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H10121")
m_ea = Err.Number
Err.Clear
m_b = 65825
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0019" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6648325/CLng("&H10121")
m_ea = Err.Number
Err.Clear
m_b = 6648325/65825
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0019" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6648325/CLng("&H10121")
m_ea = Err.Number
Err.Clear
m_b = 6648325/CLng(65825)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0019" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc57a")
m_ea = Err.Number
Err.Clear
m_b = 50554
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0020" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50442+CLng("&Hc57a")
m_ea = Err.Number
Err.Clear
m_b = -50442+50554
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0020" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50442+CLng("&Hc57a")
m_ea = Err.Number
Err.Clear
m_b = -50442+CLng(50554)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0020" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H53e8")
m_ea = Err.Number
Err.Clear
m_b = 21480
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0021" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H53e8")-21430
m_ea = Err.Number
Err.Clear
m_b = 21480-21430
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0021" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H53e8")-21430
m_ea = Err.Number
Err.Clear
m_b = CLng(21480)-21430
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0021" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H99c0")
m_ea = Err.Number
Err.Clear
m_b = 39360
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0022" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H99c0")-39252
m_ea = Err.Number
Err.Clear
m_b = 39360-39252
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0022" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H99c0")-39252
m_ea = Err.Number
Err.Clear
m_b = CLng(39360)-39252
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0022" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hccf6")
m_ea = Err.Number
Err.Clear
m_b = 52470
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0023" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5719230/CLng("&Hccf6")
m_ea = Err.Number
Err.Clear
m_b = 5719230/52470
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0023" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5719230/CLng("&Hccf6")
m_ea = Err.Number
Err.Clear
m_b = 5719230/CLng(52470)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0023" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H391a")
m_ea = Err.Number
Err.Clear
m_b = 14618
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0024" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14518+CLng("&H391a")
m_ea = Err.Number
Err.Clear
m_b = -14518+14618
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0024" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14518+CLng("&H391a")
m_ea = Err.Number
Err.Clear
m_b = -14518+CLng(14618)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0024" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13ec9")
m_ea = Err.Number
Err.Clear
m_b = 81609
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0025" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81502+CLng("&H13ec9")
m_ea = Err.Number
Err.Clear
m_b = -81502+81609
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0025" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81502+CLng("&H13ec9")
m_ea = Err.Number
Err.Clear
m_b = -81502+CLng(81609)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0025" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14223")
m_ea = Err.Number
Err.Clear
m_b = 82467
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0026" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -82421+CLng("&H14223")
m_ea = Err.Number
Err.Clear
m_b = -82421+82467
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0026" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -82421+CLng("&H14223")
m_ea = Err.Number
Err.Clear
m_b = -82421+CLng(82467)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0026" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc184")
m_ea = Err.Number
Err.Clear
m_b = 49540
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0027" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc184")-49440
m_ea = Err.Number
Err.Clear
m_b = 49540-49440
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0027" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc184")-49440
m_ea = Err.Number
Err.Clear
m_b = CLng(49540)-49440
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0027" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6fa3")
m_ea = Err.Number
Err.Clear
m_b = 28579
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0028" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 914528/CLng("&H6fa3")
m_ea = Err.Number
Err.Clear
m_b = 914528/28579
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0028" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 914528/CLng("&H6fa3")
m_ea = Err.Number
Err.Clear
m_b = 914528/CLng(28579)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0028" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2906")
m_ea = Err.Number
Err.Clear
m_b = 10502
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0029" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1218232/CLng("&H2906")
m_ea = Err.Number
Err.Clear
m_b = 1218232/10502
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0029" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1218232/CLng("&H2906")
m_ea = Err.Number
Err.Clear
m_b = 1218232/CLng(10502)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0029" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11043")
m_ea = Err.Number
Err.Clear
m_b = 69699
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0030" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69602+CLng("&H11043")
m_ea = Err.Number
Err.Clear
m_b = -69602+69699
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0030" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69602+CLng("&H11043")
m_ea = Err.Number
Err.Clear
m_b = -69602+CLng(69699)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0030" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
