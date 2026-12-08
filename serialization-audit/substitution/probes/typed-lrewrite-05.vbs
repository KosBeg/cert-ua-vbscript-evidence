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
m_a = CLng("&Hbeca")
m_ea = Err.Number
Err.Clear
m_b = 48842
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0121" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4053886/CLng("&Hbeca")
m_ea = Err.Number
Err.Clear
m_b = 4053886/48842
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0121" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4053886/CLng("&Hbeca")
m_ea = Err.Number
Err.Clear
m_b = 4053886/CLng(48842)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0121" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H935f")
m_ea = Err.Number
Err.Clear
m_b = 37727
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0122" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3659519/CLng("&H935f")
m_ea = Err.Number
Err.Clear
m_b = 3659519/37727
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0122" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3659519/CLng("&H935f")
m_ea = Err.Number
Err.Clear
m_b = 3659519/CLng(37727)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0122" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H7543")
m_ea = Err.Number
Err.Clear
m_b = 30019
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0123" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H7543")-29919
m_ea = Err.Number
Err.Clear
m_b = 30019-29919
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0123" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H7543")-29919
m_ea = Err.Number
Err.Clear
m_b = CLng(30019)-29919
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0123" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9a19")
m_ea = Err.Number
Err.Clear
m_b = 39449
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0124" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9a19")-39411
m_ea = Err.Number
Err.Clear
m_b = 39449-39411
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0124" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9a19")-39411
m_ea = Err.Number
Err.Clear
m_b = CLng(39449)-39411
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0124" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H10a1d")
m_ea = Err.Number
Err.Clear
m_b = 68125
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0125" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -68079+CLng("&H10a1d")
m_ea = Err.Number
Err.Clear
m_b = -68079+68125
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0125" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -68079+CLng("&H10a1d")
m_ea = Err.Number
Err.Clear
m_b = -68079+CLng(68125)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0125" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1163c")
m_ea = Err.Number
Err.Clear
m_b = 71228
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0126" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71196+CLng("&H1163c")
m_ea = Err.Number
Err.Clear
m_b = -71196+71228
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0126" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71196+CLng("&H1163c")
m_ea = Err.Number
Err.Clear
m_b = -71196+CLng(71228)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0126" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c02")
m_ea = Err.Number
Err.Clear
m_b = 35842
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0127" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3297464/CLng("&H8c02")
m_ea = Err.Number
Err.Clear
m_b = 3297464/35842
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0127" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3297464/CLng("&H8c02")
m_ea = Err.Number
Err.Clear
m_b = 3297464/CLng(35842)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0127" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9abc")
m_ea = Err.Number
Err.Clear
m_b = 39612
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0128" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2020212/CLng("&H9abc")
m_ea = Err.Number
Err.Clear
m_b = 2020212/39612
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0128" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2020212/CLng("&H9abc")
m_ea = Err.Number
Err.Clear
m_b = 2020212/CLng(39612)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0128" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H668")
m_ea = Err.Number
Err.Clear
m_b = 1640
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0129" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H668")-1590
m_ea = Err.Number
Err.Clear
m_b = 1640-1590
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0129" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H668")-1590
m_ea = Err.Number
Err.Clear
m_b = CLng(1640)-1590
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0129" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb0c0")
m_ea = Err.Number
Err.Clear
m_b = 45248
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0130" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45147+CLng("&Hb0c0")
m_ea = Err.Number
Err.Clear
m_b = -45147+45248
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0130" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45147+CLng("&Hb0c0")
m_ea = Err.Number
Err.Clear
m_b = -45147+CLng(45248)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0130" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hcf30")
m_ea = Err.Number
Err.Clear
m_b = 53040
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0131" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5940480/CLng("&Hcf30")
m_ea = Err.Number
Err.Clear
m_b = 5940480/53040
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0131" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5940480/CLng("&Hcf30")
m_ea = Err.Number
Err.Clear
m_b = 5940480/CLng(53040)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0131" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6824")
m_ea = Err.Number
Err.Clear
m_b = 26660
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0132" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6824")-26614
m_ea = Err.Number
Err.Clear
m_b = 26660-26614
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0132" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6824")-26614
m_ea = Err.Number
Err.Clear
m_b = CLng(26660)-26614
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0132" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H576")
m_ea = Err.Number
Err.Clear
m_b = 1398
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0133" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -1278+CLng("&H576")
m_ea = Err.Number
Err.Clear
m_b = -1278+1398
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0133" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -1278+CLng("&H576")
m_ea = Err.Number
Err.Clear
m_b = -1278+CLng(1398)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0133" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2b2")
m_ea = Err.Number
Err.Clear
m_b = 690
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0134" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2b2")-640
m_ea = Err.Number
Err.Clear
m_b = 690-640
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0134" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2b2")-640
m_ea = Err.Number
Err.Clear
m_b = CLng(690)-640
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0134" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H36d")
m_ea = Err.Number
Err.Clear
m_b = 877
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0135" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H36d")-765
m_ea = Err.Number
Err.Clear
m_b = 877-765
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0135" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H36d")-765
m_ea = Err.Number
Err.Clear
m_b = CLng(877)-765
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0135" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H126b6")
m_ea = Err.Number
Err.Clear
m_b = 75446
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0136" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -75335+CLng("&H126b6")
m_ea = Err.Number
Err.Clear
m_b = -75335+75446
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0136" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -75335+CLng("&H126b6")
m_ea = Err.Number
Err.Clear
m_b = -75335+CLng(75446)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0136" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H10fa6")
m_ea = Err.Number
Err.Clear
m_b = 69542
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0137" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69445+CLng("&H10fa6")
m_ea = Err.Number
Err.Clear
m_b = -69445+69542
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0137" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69445+CLng("&H10fa6")
m_ea = Err.Number
Err.Clear
m_b = -69445+CLng(69542)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0137" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H170b9")
m_ea = Err.Number
Err.Clear
m_b = 94393
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0138" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94361+CLng("&H170b9")
m_ea = Err.Number
Err.Clear
m_b = -94361+94393
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0138" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94361+CLng("&H170b9")
m_ea = Err.Number
Err.Clear
m_b = -94361+CLng(94393)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0138" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He499")
m_ea = Err.Number
Err.Clear
m_b = 58521
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0139" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He499")-58401
m_ea = Err.Number
Err.Clear
m_b = 58521-58401
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0139" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He499")-58401
m_ea = Err.Number
Err.Clear
m_b = CLng(58521)-58401
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0139" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H91e2")
m_ea = Err.Number
Err.Clear
m_b = 37346
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0140" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1419148/CLng("&H91e2")
m_ea = Err.Number
Err.Clear
m_b = 1419148/37346
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0140" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1419148/CLng("&H91e2")
m_ea = Err.Number
Err.Clear
m_b = 1419148/CLng(37346)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0140" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha4c1")
m_ea = Err.Number
Err.Clear
m_b = 42177
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0141" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha4c1")-42078
m_ea = Err.Number
Err.Clear
m_b = 42177-42078
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0141" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha4c1")-42078
m_ea = Err.Number
Err.Clear
m_b = CLng(42177)-42078
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0141" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5003")
m_ea = Err.Number
Err.Clear
m_b = 20483
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0142" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5003")-20371
m_ea = Err.Number
Err.Clear
m_b = 20483-20371
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0142" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5003")-20371
m_ea = Err.Number
Err.Clear
m_b = CLng(20483)-20371
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0142" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd5f3")
m_ea = Err.Number
Err.Clear
m_b = 54771
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0143" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd5f3")-54689
m_ea = Err.Number
Err.Clear
m_b = 54771-54689
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0143" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd5f3")-54689
m_ea = Err.Number
Err.Clear
m_b = CLng(54771)-54689
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0143" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H363")
m_ea = Err.Number
Err.Clear
m_b = 867
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0144" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -796+CLng("&H363")
m_ea = Err.Number
Err.Clear
m_b = -796+867
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0144" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -796+CLng("&H363")
m_ea = Err.Number
Err.Clear
m_b = -796+CLng(867)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0144" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17392")
m_ea = Err.Number
Err.Clear
m_b = 95122
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0145" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17392")-95073
m_ea = Err.Number
Err.Clear
m_b = 95122-95073
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0145" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H17392")-95073
m_ea = Err.Number
Err.Clear
m_b = CLng(95122)-95073
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0145" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc3e5")
m_ea = Err.Number
Err.Clear
m_b = 50149
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0146" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2457301/CLng("&Hc3e5")
m_ea = Err.Number
Err.Clear
m_b = 2457301/50149
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0146" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2457301/CLng("&Hc3e5")
m_ea = Err.Number
Err.Clear
m_b = 2457301/CLng(50149)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0146" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H25ee")
m_ea = Err.Number
Err.Clear
m_b = 9710
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0147" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9613+CLng("&H25ee")
m_ea = Err.Number
Err.Clear
m_b = -9613+9710
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0147" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9613+CLng("&H25ee")
m_ea = Err.Number
Err.Clear
m_b = -9613+CLng(9710)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0147" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2b3d")
m_ea = Err.Number
Err.Clear
m_b = 11069
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0148" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10992+CLng("&H2b3d")
m_ea = Err.Number
Err.Clear
m_b = -10992+11069
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0148" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -10992+CLng("&H2b3d")
m_ea = Err.Number
Err.Clear
m_b = -10992+CLng(11069)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0148" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4e9c")
m_ea = Err.Number
Err.Clear
m_b = 20124
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0149" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2032524/CLng("&H4e9c")
m_ea = Err.Number
Err.Clear
m_b = 2032524/20124
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0149" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2032524/CLng("&H4e9c")
m_ea = Err.Number
Err.Clear
m_b = 2032524/CLng(20124)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0149" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12e9e")
m_ea = Err.Number
Err.Clear
m_b = 77470
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0150" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12e9e")-77373
m_ea = Err.Number
Err.Clear
m_b = 77470-77373
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0150" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12e9e")-77373
m_ea = Err.Number
Err.Clear
m_b = CLng(77470)-77373
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0150" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
