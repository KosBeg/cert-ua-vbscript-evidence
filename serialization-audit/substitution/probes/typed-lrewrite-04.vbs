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
m_a = CLng("&Hb44")
m_ea = Err.Number
Err.Clear
m_b = 2884
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0091" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 334544/CLng("&Hb44")
m_ea = Err.Number
Err.Clear
m_b = 334544/2884
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0091" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 334544/CLng("&Hb44")
m_ea = Err.Number
Err.Clear
m_b = 334544/CLng(2884)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0091" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3249")
m_ea = Err.Number
Err.Clear
m_b = 12873
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0092" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3249")-12761
m_ea = Err.Number
Err.Clear
m_b = 12873-12761
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0092" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3249")-12761
m_ea = Err.Number
Err.Clear
m_b = CLng(12873)-12761
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0092" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H93b0")
m_ea = Err.Number
Err.Clear
m_b = 37808
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0093" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H93b0")-37731
m_ea = Err.Number
Err.Clear
m_b = 37808-37731
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0093" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H93b0")-37731
m_ea = Err.Number
Err.Clear
m_b = CLng(37808)-37731
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0093" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hffac")
m_ea = Err.Number
Err.Clear
m_b = 65452
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0094" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7657884/CLng("&Hffac")
m_ea = Err.Number
Err.Clear
m_b = 7657884/65452
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0094" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7657884/CLng("&Hffac")
m_ea = Err.Number
Err.Clear
m_b = 7657884/CLng(65452)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0094" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1799e")
m_ea = Err.Number
Err.Clear
m_b = 96670
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0095" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1799e")-96549
m_ea = Err.Number
Err.Clear
m_b = 96670-96549
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0095" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1799e")-96549
m_ea = Err.Number
Err.Clear
m_b = CLng(96670)-96549
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0095" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H153ff")
m_ea = Err.Number
Err.Clear
m_b = 87039
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0096" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H153ff")-86925
m_ea = Err.Number
Err.Clear
m_b = 87039-86925
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0096" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H153ff")-86925
m_ea = Err.Number
Err.Clear
m_b = CLng(87039)-86925
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0096" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H360e")
m_ea = Err.Number
Err.Clear
m_b = 13838
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0097" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -13751+CLng("&H360e")
m_ea = Err.Number
Err.Clear
m_b = -13751+13838
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0097" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -13751+CLng("&H360e")
m_ea = Err.Number
Err.Clear
m_b = -13751+CLng(13838)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0097" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17357")
m_ea = Err.Number
Err.Clear
m_b = 95063
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0098" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94957+CLng("&H17357")
m_ea = Err.Number
Err.Clear
m_b = -94957+95063
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0098" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94957+CLng("&H17357")
m_ea = Err.Number
Err.Clear
m_b = -94957+CLng(95063)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0098" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e76")
m_ea = Err.Number
Err.Clear
m_b = 85622
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0099" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7192248/CLng("&H14e76")
m_ea = Err.Number
Err.Clear
m_b = 7192248/85622
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0099" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7192248/CLng("&H14e76")
m_ea = Err.Number
Err.Clear
m_b = 7192248/CLng(85622)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0099" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H164af")
m_ea = Err.Number
Err.Clear
m_b = 91311
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0100" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -91279+CLng("&H164af")
m_ea = Err.Number
Err.Clear
m_b = -91279+91311
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0100" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -91279+CLng("&H164af")
m_ea = Err.Number
Err.Clear
m_b = -91279+CLng(91311)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0100" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2c73")
m_ea = Err.Number
Err.Clear
m_b = 11379
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0101" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2c73")-11268
m_ea = Err.Number
Err.Clear
m_b = 11379-11268
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0101" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2c73")-11268
m_ea = Err.Number
Err.Clear
m_b = CLng(11379)-11268
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0101" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13d85")
m_ea = Err.Number
Err.Clear
m_b = 81285
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0102" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13d85")-81188
m_ea = Err.Number
Err.Clear
m_b = 81285-81188
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0102" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13d85")-81188
m_ea = Err.Number
Err.Clear
m_b = CLng(81285)-81188
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0102" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8864")
m_ea = Err.Number
Err.Clear
m_b = 34916
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0103" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8864")-34829
m_ea = Err.Number
Err.Clear
m_b = 34916-34829
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0103" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8864")-34829
m_ea = Err.Number
Err.Clear
m_b = CLng(34916)-34829
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0103" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17799")
m_ea = Err.Number
Err.Clear
m_b = 96153
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0104" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17799")-96056
m_ea = Err.Number
Err.Clear
m_b = 96153-96056
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0104" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17799")-96056
m_ea = Err.Number
Err.Clear
m_b = CLng(96153)-96056
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0104" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H27bd")
m_ea = Err.Number
Err.Clear
m_b = 10173
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0105" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10076+CLng("&H27bd")
m_ea = Err.Number
Err.Clear
m_b = -10076+10173
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0105" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10076+CLng("&H27bd")
m_ea = Err.Number
Err.Clear
m_b = -10076+CLng(10173)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0105" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb5b6")
m_ea = Err.Number
Err.Clear
m_b = 46518
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0106" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46414+CLng("&Hb5b6")
m_ea = Err.Number
Err.Clear
m_b = -46414+46518
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0106" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46414+CLng("&Hb5b6")
m_ea = Err.Number
Err.Clear
m_b = -46414+CLng(46518)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0106" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H127a2")
m_ea = Err.Number
Err.Clear
m_b = 75682
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0107" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H127a2")-75570
m_ea = Err.Number
Err.Clear
m_b = 75682-75570
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0107" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H127a2")-75570
m_ea = Err.Number
Err.Clear
m_b = CLng(75682)-75570
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0107" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc81c")
m_ea = Err.Number
Err.Clear
m_b = 51228
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0108" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc81c")-51120
m_ea = Err.Number
Err.Clear
m_b = 51228-51120
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0108" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc81c")-51120
m_ea = Err.Number
Err.Clear
m_b = CLng(51228)-51120
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0108" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12d57")
m_ea = Err.Number
Err.Clear
m_b = 77143
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0109" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12d57")-77029
m_ea = Err.Number
Err.Clear
m_b = 77143-77029
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0109" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12d57")-77029
m_ea = Err.Number
Err.Clear
m_b = CLng(77143)-77029
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0109" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9586")
m_ea = Err.Number
Err.Clear
m_b = 38278
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0110" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9586")-38205
m_ea = Err.Number
Err.Clear
m_b = 38278-38205
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0110" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9586")-38205
m_ea = Err.Number
Err.Clear
m_b = CLng(38278)-38205
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0110" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13494")
m_ea = Err.Number
Err.Clear
m_b = 78996
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0111" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 8847552/CLng("&H13494")
m_ea = Err.Number
Err.Clear
m_b = 8847552/78996
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0111" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 8847552/CLng("&H13494")
m_ea = Err.Number
Err.Clear
m_b = 8847552/CLng(78996)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0111" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13cd6")
m_ea = Err.Number
Err.Clear
m_b = 81110
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0112" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13cd6")-81001
m_ea = Err.Number
Err.Clear
m_b = 81110-81001
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0112" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13cd6")-81001
m_ea = Err.Number
Err.Clear
m_b = CLng(81110)-81001
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0112" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11953")
m_ea = Err.Number
Err.Clear
m_b = 72019
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0113" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11953")-71927
m_ea = Err.Number
Err.Clear
m_b = 72019-71927
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0113" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11953")-71927
m_ea = Err.Number
Err.Clear
m_b = CLng(72019)-71927
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0113" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17caa")
m_ea = Err.Number
Err.Clear
m_b = 97450
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0114" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -97398+CLng("&H17caa")
m_ea = Err.Number
Err.Clear
m_b = -97398+97450
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0114" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -97398+CLng("&H17caa")
m_ea = Err.Number
Err.Clear
m_b = -97398+CLng(97450)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0114" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18ea")
m_ea = Err.Number
Err.Clear
m_b = 6378
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0115" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 707958/CLng("&H18ea")
m_ea = Err.Number
Err.Clear
m_b = 707958/6378
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0115" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 707958/CLng("&H18ea")
m_ea = Err.Number
Err.Clear
m_b = 707958/CLng(6378)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0115" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1aa")
m_ea = Err.Number
Err.Clear
m_b = 426
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0116" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 46860/CLng("&H1aa")
m_ea = Err.Number
Err.Clear
m_b = 46860/426
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0116" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 46860/CLng("&H1aa")
m_ea = Err.Number
Err.Clear
m_b = 46860/CLng(426)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0116" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H85db")
m_ea = Err.Number
Err.Clear
m_b = 34267
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0117" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34216+CLng("&H85db")
m_ea = Err.Number
Err.Clear
m_b = -34216+34267
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0117" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34216+CLng("&H85db")
m_ea = Err.Number
Err.Clear
m_b = -34216+CLng(34267)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0117" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hf32c")
m_ea = Err.Number
Err.Clear
m_b = 62252
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0118" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4544396/CLng("&Hf32c")
m_ea = Err.Number
Err.Clear
m_b = 4544396/62252
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0118" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4544396/CLng("&Hf32c")
m_ea = Err.Number
Err.Clear
m_b = 4544396/CLng(62252)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0118" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H10ab1")
m_ea = Err.Number
Err.Clear
m_b = 68273
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0119" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2184736/CLng("&H10ab1")
m_ea = Err.Number
Err.Clear
m_b = 2184736/68273
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0119" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2184736/CLng("&H10ab1")
m_ea = Err.Number
Err.Clear
m_b = 2184736/CLng(68273)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0119" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6839")
m_ea = Err.Number
Err.Clear
m_b = 26681
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0120" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6839")-26580
m_ea = Err.Number
Err.Clear
m_b = 26681-26580
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0120" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6839")-26580
m_ea = Err.Number
Err.Clear
m_b = CLng(26681)-26580
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0120" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
