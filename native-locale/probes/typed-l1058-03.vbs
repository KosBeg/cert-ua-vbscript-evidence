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
m_a = CLng("&H8c5a")-35890
m_ea = Err.Number
Err.Clear
m_b = CLng(40)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0181" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 334544/CLng("&Hb44")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0182" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3249")-12761
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0183" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3249")-12761
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0184" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H93b0")-37731
m_ea = Err.Number
Err.Clear
m_b = 77
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0185" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H93b0")-37731
m_ea = Err.Number
Err.Clear
m_b = CLng(77)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0186" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7657884/CLng("&Hffac")
m_ea = Err.Number
Err.Clear
m_b = 117.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0187" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1799e")-96549
m_ea = Err.Number
Err.Clear
m_b = 121
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0188" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1799e")-96549
m_ea = Err.Number
Err.Clear
m_b = CLng(121)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0189" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H153ff")-86925
m_ea = Err.Number
Err.Clear
m_b = 114
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0190" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H153ff")-86925
m_ea = Err.Number
Err.Clear
m_b = CLng(114)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0191" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -13751+CLng("&H360e")
m_ea = Err.Number
Err.Clear
m_b = 87
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0192" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -13751+CLng("&H360e")
m_ea = Err.Number
Err.Clear
m_b = CLng(87)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0193" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94957+CLng("&H17357")
m_ea = Err.Number
Err.Clear
m_b = 106
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0194" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94957+CLng("&H17357")
m_ea = Err.Number
Err.Clear
m_b = CLng(106)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0195" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7192248/CLng("&H14e76")
m_ea = Err.Number
Err.Clear
m_b = 84.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0196" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -91279+CLng("&H164af")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0197" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -91279+CLng("&H164af")
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0198" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2c73")-11268
m_ea = Err.Number
Err.Clear
m_b = 111
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0199" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2c73")-11268
m_ea = Err.Number
Err.Clear
m_b = CLng(111)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0200" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13d85")-81188
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0201" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13d85")-81188
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0202" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8864")-34829
m_ea = Err.Number
Err.Clear
m_b = 87
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0203" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8864")-34829
m_ea = Err.Number
Err.Clear
m_b = CLng(87)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0204" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17799")-96056
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0205" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17799")-96056
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0206" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10076+CLng("&H27bd")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0207" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10076+CLng("&H27bd")
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0208" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46414+CLng("&Hb5b6")
m_ea = Err.Number
Err.Clear
m_b = 104
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0209" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46414+CLng("&Hb5b6")
m_ea = Err.Number
Err.Clear
m_b = CLng(104)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0210" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H127a2")-75570
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0211" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H127a2")-75570
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0212" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc81c")-51120
m_ea = Err.Number
Err.Clear
m_b = 108
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0213" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc81c")-51120
m_ea = Err.Number
Err.Clear
m_b = CLng(108)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0214" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12d57")-77029
m_ea = Err.Number
Err.Clear
m_b = 114
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0215" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12d57")-77029
m_ea = Err.Number
Err.Clear
m_b = CLng(114)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0216" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9586")-38205
m_ea = Err.Number
Err.Clear
m_b = 73
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0217" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9586")-38205
m_ea = Err.Number
Err.Clear
m_b = CLng(73)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0218" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 8847552/CLng("&H13494")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0219" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13cd6")-81001
m_ea = Err.Number
Err.Clear
m_b = 109
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0220" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13cd6")-81001
m_ea = Err.Number
Err.Clear
m_b = CLng(109)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0221" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11953")-71927
m_ea = Err.Number
Err.Clear
m_b = 92
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0222" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11953")-71927
m_ea = Err.Number
Err.Clear
m_b = CLng(92)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0223" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -97398+CLng("&H17caa")
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0224" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -97398+CLng("&H17caa")
m_ea = Err.Number
Err.Clear
m_b = CLng(52)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0225" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 707958/CLng("&H18ea")
m_ea = Err.Number
Err.Clear
m_b = 111.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0226" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 46860/CLng("&H1aa")
m_ea = Err.Number
Err.Clear
m_b = 110.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0227" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34216+CLng("&H85db")
m_ea = Err.Number
Err.Clear
m_b = 51
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0228" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34216+CLng("&H85db")
m_ea = Err.Number
Err.Clear
m_b = CLng(51)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0229" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4544396/CLng("&Hf32c")
m_ea = Err.Number
Err.Clear
m_b = 73.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0230" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5
m_ea = Err.Number
Err.Clear
m_b = 5
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0231" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5
m_ea = Err.Number
Err.Clear
m_b = CInt(5)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0232" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2184736/CLng("&H10ab1")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0233" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6839")-26580
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0234" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6839")-26580
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0235" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4053886/CLng("&Hbeca")
m_ea = Err.Number
Err.Clear
m_b = 83.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0236" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3659519/CLng("&H935f")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0237" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H7543")-29919
m_ea = Err.Number
Err.Clear
m_b = 100
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0238" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H7543")-29919
m_ea = Err.Number
Err.Clear
m_b = CLng(100)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0239" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9a19")-39411
m_ea = Err.Number
Err.Clear
m_b = 38
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0240" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9a19")-39411
m_ea = Err.Number
Err.Clear
m_b = CLng(38)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0241" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -68079+CLng("&H10a1d")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0242" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -68079+CLng("&H10a1d")
m_ea = Err.Number
Err.Clear
m_b = CLng(46)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0243" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71196+CLng("&H1163c")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0244" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71196+CLng("&H1163c")
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0245" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3297464/CLng("&H8c02")
m_ea = Err.Number
Err.Clear
m_b = 92.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0246" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2020212/CLng("&H9abc")
m_ea = Err.Number
Err.Clear
m_b = 51.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0247" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H668")-1590
m_ea = Err.Number
Err.Clear
m_b = 50
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0248" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H668")-1590
m_ea = Err.Number
Err.Clear
m_b = CLng(50)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0249" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45147+CLng("&Hb0c0")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0250" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45147+CLng("&Hb0c0")
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0251" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5940480/CLng("&Hcf30")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0252" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6824")-26614
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0253" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6824")-26614
m_ea = Err.Number
Err.Clear
m_b = CLng(46)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0254" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_b = 1
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0255" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_b = CInt(1)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0256" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -1278+CLng("&H576")
m_ea = Err.Number
Err.Clear
m_b = 120
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0257" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -1278+CLng("&H576")
m_ea = Err.Number
Err.Clear
m_b = CLng(120)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0258" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2b2")-640
m_ea = Err.Number
Err.Clear
m_b = 50
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0259" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2b2")-640
m_ea = Err.Number
Err.Clear
m_b = CLng(50)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0260" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H36d")-765
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0261" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H36d")-765
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0262" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -75335+CLng("&H126b6")
m_ea = Err.Number
Err.Clear
m_b = 111
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0263" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -75335+CLng("&H126b6")
m_ea = Err.Number
Err.Clear
m_b = CLng(111)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0264" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69445+CLng("&H10fa6")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0265" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69445+CLng("&H10fa6")
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0266" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94361+CLng("&H170b9")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0267" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94361+CLng("&H170b9")
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0268" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He499")-58401
m_ea = Err.Number
Err.Clear
m_b = 120
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0269" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He499")-58401
m_ea = Err.Number
Err.Clear
m_b = CLng(120)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0270" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
