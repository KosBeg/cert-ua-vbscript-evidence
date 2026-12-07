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
m_a = 1419148/CLng("&H91e2")
m_ea = Err.Number
Err.Clear
m_b = 38
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0451" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1419148/CLng("&H91e2")
m_ea = Err.Number
Err.Clear
m_b = 38.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0452" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha4c1")-42078
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0453" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha4c1")-42078
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0454" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha4c1")-42078
m_ea = Err.Number
Err.Clear
m_b = 99.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0455" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5003")-20371
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0456" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5003")-20371
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0457" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5003")-20371
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0458" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd5f3")-54689
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0459" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd5f3")-54689
m_ea = Err.Number
Err.Clear
m_b = 82
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0460" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd5f3")-54689
m_ea = Err.Number
Err.Clear
m_b = 82.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0461" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -796+CLng("&H363")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0462" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -796+CLng("&H363")
m_ea = Err.Number
Err.Clear
m_b = 71
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0463" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -796+CLng("&H363")
m_ea = Err.Number
Err.Clear
m_b = 71.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0464" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17392")-95073
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0465" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17392")-95073
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0466" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17392")-95073
m_ea = Err.Number
Err.Clear
m_b = 49.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0467" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2457301/CLng("&Hc3e5")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0468" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2457301/CLng("&Hc3e5")
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0469" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2457301/CLng("&Hc3e5")
m_ea = Err.Number
Err.Clear
m_b = 49.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0470" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9613+CLng("&H25ee")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0471" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9613+CLng("&H25ee")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0472" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9613+CLng("&H25ee")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0473" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10992+CLng("&H2b3d")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0474" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10992+CLng("&H2b3d")
m_ea = Err.Number
Err.Clear
m_b = 77
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0475" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10992+CLng("&H2b3d")
m_ea = Err.Number
Err.Clear
m_b = 77.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0476" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2032524/CLng("&H4e9c")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0477" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2032524/CLng("&H4e9c")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0478" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2032524/CLng("&H4e9c")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0479" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12e9e")-77373
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0480" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12e9e")-77373
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0481" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12e9e")-77373
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0482" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -61833+CLng("&Hf1ee")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0483" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -61833+CLng("&Hf1ee")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0484" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -61833+CLng("&Hf1ee")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0485" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11331")-70333
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0486" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11331")-70333
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0487" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11331")-70333
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0488" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e1a")-85481
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0489" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e1a")-85481
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0490" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e1a")-85481
m_ea = Err.Number
Err.Clear
m_b = 49.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0491" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9707+CLng("&H265b")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0492" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9707+CLng("&H265b")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0493" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9707+CLng("&H265b")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0494" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 710528/CLng("&H3560")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0495" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 710528/CLng("&H3560")
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0496" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 710528/CLng("&H3560")
m_ea = Err.Number
Err.Clear
m_b = 52.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0497" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2027")-8194
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0498" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2027")-8194
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0499" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2027")-8194
m_ea = Err.Number
Err.Clear
m_b = 37.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0500" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52758+CLng("&Hce8a")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0501" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52758+CLng("&Hce8a")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0502" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52758+CLng("&Hce8a")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0503" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -44446+CLng("&Hae0e")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0504" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -44446+CLng("&Hae0e")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0505" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -44446+CLng("&Hae0e")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0506" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc0c2")-49240
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0507" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc0c2")-49240
m_ea = Err.Number
Err.Clear
m_b = 106
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0508" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc0c2")-49240
m_ea = Err.Number
Err.Clear
m_b = 106.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0509" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3743388/CLng("&H8765")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0510" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3743388/CLng("&H8765")
m_ea = Err.Number
Err.Clear
m_b = 108
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0511" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3743388/CLng("&H8765")
m_ea = Err.Number
Err.Clear
m_b = 108.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0512" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -60467+CLng("&Hec98")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0513" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -60467+CLng("&Hec98")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0514" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -60467+CLng("&Hec98")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0515" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb45f")-46165
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0516" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb45f")-46165
m_ea = Err.Number
Err.Clear
m_b = 10
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0517" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb45f")-46165
m_ea = Err.Number
Err.Clear
m_b = 10.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0518" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1634a")-90871
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0519" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1634a")-90871
m_ea = Err.Number
Err.Clear
m_b = 83
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0520" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1634a")-90871
m_ea = Err.Number
Err.Clear
m_b = 83.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0521" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83664+CLng("&H146fe")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0522" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83664+CLng("&H146fe")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0523" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83664+CLng("&H146fe")
m_ea = Err.Number
Err.Clear
m_b = 46.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0524" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15961")-88318
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0525" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15961")-88318
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0526" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15961")-88318
m_ea = Err.Number
Err.Clear
m_b = 99.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0527" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2542998/CLng("&H10569")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0528" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2542998/CLng("&H10569")
m_ea = Err.Number
Err.Clear
m_b = 38
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0529" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2542998/CLng("&H10569")
m_ea = Err.Number
Err.Clear
m_b = 38.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0530" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -35810+CLng("&H8c04")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0531" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -35810+CLng("&H8c04")
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0532" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -35810+CLng("&H8c04")
m_ea = Err.Number
Err.Clear
m_b = 34.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0533" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H106e3")-67267
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0534" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H106e3")-67267
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0535" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H106e3")-67267
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0536" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29220+CLng("&H7289")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0537" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29220+CLng("&H7289")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0538" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29220+CLng("&H7289")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0539" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H42c0")-17005
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0540" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
