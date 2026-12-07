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
m_a = -9035+CLng("&H239e")
m_ea = Err.Number
Err.Clear
m_b = 83.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0271" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H33f7")-13232
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0272" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H33f7")-13232
m_ea = Err.Number
Err.Clear
m_b = 71
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0273" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H33f7")-13232
m_ea = Err.Number
Err.Clear
m_b = 71.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0274" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0275" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5
m_ea = Err.Number
Err.Clear
m_b = 5.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0276" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -37383+CLng("&H9279")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0277" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -37383+CLng("&H9279")
m_ea = Err.Number
Err.Clear
m_b = 114
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0278" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -37383+CLng("&H9279")
m_ea = Err.Number
Err.Clear
m_b = 114.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0279" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6463")-25598
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0280" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6463")-25598
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0281" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6463")-25598
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0282" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -7378+CLng("&H1d19")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0283" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -7378+CLng("&H1d19")
m_ea = Err.Number
Err.Clear
m_b = 71
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0284" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -7378+CLng("&H1d19")
m_ea = Err.Number
Err.Clear
m_b = 71.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0285" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94074+CLng("&H16fde")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0286" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94074+CLng("&H16fde")
m_ea = Err.Number
Err.Clear
m_b = 100
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0287" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94074+CLng("&H16fde")
m_ea = Err.Number
Err.Clear
m_b = 100.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0288" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3773518/CLng("&H14071")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0289" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3773518/CLng("&H14071")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0290" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3773518/CLng("&H14071")
m_ea = Err.Number
Err.Clear
m_b = 46.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0291" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50839+CLng("&Hc6c8")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0292" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50839+CLng("&Hc6c8")
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0293" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50839+CLng("&Hc6c8")
m_ea = Err.Number
Err.Clear
m_b = 49.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0294" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6019216/CLng("&Hd1ef")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0295" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6019216/CLng("&Hd1ef")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0296" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6019216/CLng("&Hd1ef")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0297" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c5a")-35890
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0298" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c5a")-35890
m_ea = Err.Number
Err.Clear
m_b = 40
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0299" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c5a")-35890
m_ea = Err.Number
Err.Clear
m_b = 40.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0300" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 334544/CLng("&Hb44")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0301" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 334544/CLng("&Hb44")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0302" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 334544/CLng("&Hb44")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0303" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3249")-12761
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0304" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3249")-12761
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0305" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3249")-12761
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0306" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H93b0")-37731
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0307" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H93b0")-37731
m_ea = Err.Number
Err.Clear
m_b = 77
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0308" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H93b0")-37731
m_ea = Err.Number
Err.Clear
m_b = 77.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0309" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7657884/CLng("&Hffac")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0310" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7657884/CLng("&Hffac")
m_ea = Err.Number
Err.Clear
m_b = 117.00000000000001
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0311" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1799e")-96549
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0312" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1799e")-96549
m_ea = Err.Number
Err.Clear
m_b = 121
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0313" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1799e")-96549
m_ea = Err.Number
Err.Clear
m_b = 121.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0314" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H153ff")-86925
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0315" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H153ff")-86925
m_ea = Err.Number
Err.Clear
m_b = 114
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0316" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H153ff")-86925
m_ea = Err.Number
Err.Clear
m_b = 114.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0317" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -13751+CLng("&H360e")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0318" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -13751+CLng("&H360e")
m_ea = Err.Number
Err.Clear
m_b = 87
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0319" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -13751+CLng("&H360e")
m_ea = Err.Number
Err.Clear
m_b = 87.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0320" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94957+CLng("&H17357")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0321" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94957+CLng("&H17357")
m_ea = Err.Number
Err.Clear
m_b = 106
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0322" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94957+CLng("&H17357")
m_ea = Err.Number
Err.Clear
m_b = 106.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0323" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7192248/CLng("&H14e76")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0324" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7192248/CLng("&H14e76")
m_ea = Err.Number
Err.Clear
m_b = 84
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0325" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7192248/CLng("&H14e76")
m_ea = Err.Number
Err.Clear
m_b = 84.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0326" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -91279+CLng("&H164af")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0327" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -91279+CLng("&H164af")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0328" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -91279+CLng("&H164af")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0329" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2c73")-11268
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0330" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2c73")-11268
m_ea = Err.Number
Err.Clear
m_b = 111
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0331" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2c73")-11268
m_ea = Err.Number
Err.Clear
m_b = 111.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0332" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13d85")-81188
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0333" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13d85")-81188
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0334" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13d85")-81188
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0335" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8864")-34829
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0336" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8864")-34829
m_ea = Err.Number
Err.Clear
m_b = 87
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0337" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8864")-34829
m_ea = Err.Number
Err.Clear
m_b = 87.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0338" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17799")-96056
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0339" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17799")-96056
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0340" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17799")-96056
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0341" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10076+CLng("&H27bd")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0342" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10076+CLng("&H27bd")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0343" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10076+CLng("&H27bd")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0344" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46414+CLng("&Hb5b6")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0345" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46414+CLng("&Hb5b6")
m_ea = Err.Number
Err.Clear
m_b = 104
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0346" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46414+CLng("&Hb5b6")
m_ea = Err.Number
Err.Clear
m_b = 104.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0347" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H127a2")-75570
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0348" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H127a2")-75570
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0349" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H127a2")-75570
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0350" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc81c")-51120
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0351" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc81c")-51120
m_ea = Err.Number
Err.Clear
m_b = 108
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0352" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc81c")-51120
m_ea = Err.Number
Err.Clear
m_b = 108.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0353" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12d57")-77029
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0354" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12d57")-77029
m_ea = Err.Number
Err.Clear
m_b = 114
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0355" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12d57")-77029
m_ea = Err.Number
Err.Clear
m_b = 114.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0356" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9586")-38205
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0357" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9586")-38205
m_ea = Err.Number
Err.Clear
m_b = 73
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0358" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9586")-38205
m_ea = Err.Number
Err.Clear
m_b = 73.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0359" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 8847552/CLng("&H13494")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0360" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
