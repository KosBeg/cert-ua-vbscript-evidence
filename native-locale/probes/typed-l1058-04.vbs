Option Explicit
Dim m_prev
m_prev = SetLocale(1058)
WScript.Echo "LC" & vbTab & GetLocale & vbTab & m_prev
If GetLocale <> 1058 Then WScript.Quit 12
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
    r1 = CStr(CInt(a = b))
    If Err.Number <> 0 Then
        r1 = "!"
        Err.Clear
    End If
    r2 = CStr(CInt(VarType(a) = VarType(b)))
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
m_b = 38.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0271" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha4c1")-42078
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0272" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha4c1")-42078
m_ea = Err.Number
Err.Clear
m_b = CLng(99)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0273" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5003")-20371
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0274" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5003")-20371
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0275" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd5f3")-54689
m_ea = Err.Number
Err.Clear
m_b = 82
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0276" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd5f3")-54689
m_ea = Err.Number
Err.Clear
m_b = CLng(82)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0277" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -796+CLng("&H363")
m_ea = Err.Number
Err.Clear
m_b = 71
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0278" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -796+CLng("&H363")
m_ea = Err.Number
Err.Clear
m_b = CLng(71)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0279" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17392")-95073
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0280" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17392")-95073
m_ea = Err.Number
Err.Clear
m_b = CLng(49)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0281" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2457301/CLng("&Hc3e5")
m_ea = Err.Number
Err.Clear
m_b = 49.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0282" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9613+CLng("&H25ee")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0283" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9613+CLng("&H25ee")
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0284" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10992+CLng("&H2b3d")
m_ea = Err.Number
Err.Clear
m_b = 77
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0285" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10992+CLng("&H2b3d")
m_ea = Err.Number
Err.Clear
m_b = CLng(77)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0286" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2032524/CLng("&H4e9c")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0287" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12e9e")-77373
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0288" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12e9e")-77373
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0289" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -61833+CLng("&Hf1ee")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0290" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -61833+CLng("&Hf1ee")
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0291" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11331")-70333
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0292" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11331")-70333
m_ea = Err.Number
Err.Clear
m_b = CLng(116)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0293" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e1a")-85481
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0294" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e1a")-85481
m_ea = Err.Number
Err.Clear
m_b = CLng(49)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0295" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9707+CLng("&H265b")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0296" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9707+CLng("&H265b")
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0297" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 710528/CLng("&H3560")
m_ea = Err.Number
Err.Clear
m_b = 52.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0298" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2027")-8194
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0299" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2027")-8194
m_ea = Err.Number
Err.Clear
m_b = CLng(37)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0300" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52758+CLng("&Hce8a")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0301" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52758+CLng("&Hce8a")
m_ea = Err.Number
Err.Clear
m_b = CLng(116)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0302" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -44446+CLng("&Hae0e")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0303" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -44446+CLng("&Hae0e")
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0304" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc0c2")-49240
m_ea = Err.Number
Err.Clear
m_b = 106
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0305" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc0c2")-49240
m_ea = Err.Number
Err.Clear
m_b = CLng(106)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0306" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3743388/CLng("&H8765")
m_ea = Err.Number
Err.Clear
m_b = 108.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0307" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -60467+CLng("&Hec98")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0308" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -60467+CLng("&Hec98")
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0309" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb45f")-46165
m_ea = Err.Number
Err.Clear
m_b = 10
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0310" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb45f")-46165
m_ea = Err.Number
Err.Clear
m_b = CLng(10)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0311" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1634a")-90871
m_ea = Err.Number
Err.Clear
m_b = 83
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0312" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1634a")-90871
m_ea = Err.Number
Err.Clear
m_b = CLng(83)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0313" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83664+CLng("&H146fe")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0314" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83664+CLng("&H146fe")
m_ea = Err.Number
Err.Clear
m_b = CLng(46)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0315" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15961")-88318
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0316" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15961")-88318
m_ea = Err.Number
Err.Clear
m_b = CLng(99)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0317" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2542998/CLng("&H10569")
m_ea = Err.Number
Err.Clear
m_b = 38.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0318" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -35810+CLng("&H8c04")
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0319" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -35810+CLng("&H8c04")
m_ea = Err.Number
Err.Clear
m_b = CLng(34)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0320" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H106e3")-67267
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0321" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H106e3")-67267
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0322" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29220+CLng("&H7289")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0323" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29220+CLng("&H7289")
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0324" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H42c0")-17005
m_ea = Err.Number
Err.Clear
m_b = 83
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0325" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H42c0")-17005
m_ea = Err.Number
Err.Clear
m_b = CLng(83)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0326" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18329")-99014
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0327" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18329")-99014
m_ea = Err.Number
Err.Clear
m_b = CLng(99)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0328" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bd2")-72606
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0329" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bd2")-72606
m_ea = Err.Number
Err.Clear
m_b = CLng(52)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0330" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4851069/CLng("&H10395")
m_ea = Err.Number
Err.Clear
m_b = 73.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0331" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50249+CLng("&Hc4b8")
m_ea = Err.Number
Err.Clear
m_b = 111
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0332" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50249+CLng("&Hc4b8")
m_ea = Err.Number
Err.Clear
m_b = CLng(111)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0333" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3113748/CLng("&H7adc")
m_ea = Err.Number
Err.Clear
m_b = 99.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0334" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3326048/CLng("&H12748")
m_ea = Err.Number
Err.Clear
m_b = 44.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0335" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -41736+CLng("&Ha337")
m_ea = Err.Number
Err.Clear
m_b = 47
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0336" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -41736+CLng("&Ha337")
m_ea = Err.Number
Err.Clear
m_b = CLng(47)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0337" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8354+CLng("&H20c4")
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0338" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8354+CLng("&H20c4")
m_ea = Err.Number
Err.Clear
m_b = CLng(34)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0339" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71702+CLng("&H1188a")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0340" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71702+CLng("&H1188a")
m_ea = Err.Number
Err.Clear
m_b = CLng(116)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0341" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1119664/CLng("&H2a0e")
m_ea = Err.Number
Err.Clear
m_b = 104.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0342" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -79717+CLng("&H137d8")
m_ea = Err.Number
Err.Clear
m_b = 115
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0343" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -79717+CLng("&H137d8")
m_ea = Err.Number
Err.Clear
m_b = CLng(115)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0344" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8180")-33051
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0345" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8180")-33051
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0346" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 34
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0347" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 34
m_ea = Err.Number
Err.Clear
m_b = CInt(34)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0348" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 792899/CLng("&H2551")
m_ea = Err.Number
Err.Clear
m_b = 83.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0349" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H58e9")-22644
m_ea = Err.Number
Err.Clear
m_b = 117
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0350" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H58e9")-22644
m_ea = Err.Number
Err.Clear
m_b = CLng(117)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0351" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52161+CLng("&Hcbf2")
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0352" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52161+CLng("&Hcbf2")
m_ea = Err.Number
Err.Clear
m_b = CLng(49)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0353" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2558931/CLng("&H9531")
m_ea = Err.Number
Err.Clear
m_b = 67.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0354" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4176144/CLng("&H91a7")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0355" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -24246+CLng("&H5f23")
m_ea = Err.Number
Err.Clear
m_b = 109
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0356" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -24246+CLng("&H5f23")
m_ea = Err.Number
Err.Clear
m_b = CLng(109)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0357" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
