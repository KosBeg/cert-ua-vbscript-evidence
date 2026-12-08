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
m_a = CLng("&He6ad")
m_ea = Err.Number
Err.Clear
m_b = 59053
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0031" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5728141/CLng("&He6ad")
m_ea = Err.Number
Err.Clear
m_b = 5728141/59053
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0031" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5728141/CLng("&He6ad")
m_ea = Err.Number
Err.Clear
m_b = 5728141/CLng(59053)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0031" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hf580")
m_ea = Err.Number
Err.Clear
m_b = 62848
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0032" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6221952/CLng("&Hf580")
m_ea = Err.Number
Err.Clear
m_b = 6221952/62848
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0032" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6221952/CLng("&Hf580")
m_ea = Err.Number
Err.Clear
m_b = 6221952/CLng(62848)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0032" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4a96")
m_ea = Err.Number
Err.Clear
m_b = 19094
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0033" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4a96")-18973
m_ea = Err.Number
Err.Clear
m_b = 19094-18973
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0033" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4a96")-18973
m_ea = Err.Number
Err.Clear
m_b = CLng(19094)-18973
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0033" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H117f3")
m_ea = Err.Number
Err.Clear
m_b = 71667
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0034" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7525035/CLng("&H117f3")
m_ea = Err.Number
Err.Clear
m_b = 7525035/71667
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0034" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7525035/CLng("&H117f3")
m_ea = Err.Number
Err.Clear
m_b = 7525035/CLng(71667)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0034" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb10d")
m_ea = Err.Number
Err.Clear
m_b = 45325
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0035" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45293+CLng("&Hb10d")
m_ea = Err.Number
Err.Clear
m_b = -45293+45325
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0035" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45293+CLng("&Hb10d")
m_ea = Err.Number
Err.Clear
m_b = -45293+CLng(45325)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0035" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H85d9")
m_ea = Err.Number
Err.Clear
m_b = 34265
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0036" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34204+CLng("&H85d9")
m_ea = Err.Number
Err.Clear
m_b = -34204+34265
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0036" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34204+CLng("&H85d9")
m_ea = Err.Number
Err.Clear
m_b = -34204+CLng(34265)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0036" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd884")
m_ea = Err.Number
Err.Clear
m_b = 55428
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0037" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd884")-55376
m_ea = Err.Number
Err.Clear
m_b = 55428-55376
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0037" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd884")-55376
m_ea = Err.Number
Err.Clear
m_b = CLng(55428)-55376
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0037" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5283")
m_ea = Err.Number
Err.Clear
m_b = 21123
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0038" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 781551/CLng("&H5283")
m_ea = Err.Number
Err.Clear
m_b = 781551/21123
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0038" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 781551/CLng("&H5283")
m_ea = Err.Number
Err.Clear
m_b = 781551/CLng(21123)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0038" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15e28")
m_ea = Err.Number
Err.Clear
m_b = 89640
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0039" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15e28")-89531
m_ea = Err.Number
Err.Clear
m_b = 89640-89531
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0039" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15e28")-89531
m_ea = Err.Number
Err.Clear
m_b = CLng(89640)-89531
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0039" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H70f")
m_ea = Err.Number
Err.Clear
m_b = 1807
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0040" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 177086/CLng("&H70f")
m_ea = Err.Number
Err.Clear
m_b = 177086/1807
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0040" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 177086/CLng("&H70f")
m_ea = Err.Number
Err.Clear
m_b = 177086/CLng(1807)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0040" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H147c4")
m_ea = Err.Number
Err.Clear
m_b = 83908
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0041" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83857+CLng("&H147c4")
m_ea = Err.Number
Err.Clear
m_b = -83857+83908
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0041" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83857+CLng("&H147c4")
m_ea = Err.Number
Err.Clear
m_b = -83857+CLng(83908)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0041" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4bb7")
m_ea = Err.Number
Err.Clear
m_b = 19383
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0042" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -19271+CLng("&H4bb7")
m_ea = Err.Number
Err.Clear
m_b = -19271+19383
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0042" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -19271+CLng("&H4bb7")
m_ea = Err.Number
Err.Clear
m_b = -19271+CLng(19383)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0042" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hf6c8")
m_ea = Err.Number
Err.Clear
m_b = 63176
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0043" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6317600/CLng("&Hf6c8")
m_ea = Err.Number
Err.Clear
m_b = 6317600/63176
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0043" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6317600/CLng("&Hf6c8")
m_ea = Err.Number
Err.Clear
m_b = 6317600/CLng(63176)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0043" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H94ca")
m_ea = Err.Number
Err.Clear
m_b = 38090
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0044" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H94ca")-38058
m_ea = Err.Number
Err.Clear
m_b = 38090-38058
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0044" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H94ca")-38058
m_ea = Err.Number
Err.Clear
m_b = CLng(38090)-38058
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0044" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bf5")
m_ea = Err.Number
Err.Clear
m_b = 72693
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0045" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2326176/CLng("&H11bf5")
m_ea = Err.Number
Err.Clear
m_b = 2326176/72693
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0045" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2326176/CLng("&H11bf5")
m_ea = Err.Number
Err.Clear
m_b = 2326176/CLng(72693)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0045" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5cf5")
m_ea = Err.Number
Err.Clear
m_b = 23797
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0046" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5cf5")-23745
m_ea = Err.Number
Err.Clear
m_b = 23797-23745
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0046" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5cf5")-23745
m_ea = Err.Number
Err.Clear
m_b = CLng(23797)-23745
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0046" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16f16")
m_ea = Err.Number
Err.Clear
m_b = 93974
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0047" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 9961244/CLng("&H16f16")
m_ea = Err.Number
Err.Clear
m_b = 9961244/93974
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0047" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 9961244/CLng("&H16f16")
m_ea = Err.Number
Err.Clear
m_b = 9961244/CLng(93974)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0047" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H871c")
m_ea = Err.Number
Err.Clear
m_b = 34588
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0048" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H871c")
m_ea = Err.Number
Err.Clear
m_b = -34496+34588
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0048" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H871c")
m_ea = Err.Number
Err.Clear
m_b = -34496+CLng(34588)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0048" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1113a")
m_ea = Err.Number
Err.Clear
m_b = 69946
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0049" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2378164/CLng("&H1113a")
m_ea = Err.Number
Err.Clear
m_b = 2378164/69946
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0049" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2378164/CLng("&H1113a")
m_ea = Err.Number
Err.Clear
m_b = 2378164/CLng(69946)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0049" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1f93")
m_ea = Err.Number
Err.Clear
m_b = 8083
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0050" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1f93")-7984
m_ea = Err.Number
Err.Clear
m_b = 8083-7984
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0050" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1f93")-7984
m_ea = Err.Number
Err.Clear
m_b = CLng(8083)-7984
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0050" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13068")
m_ea = Err.Number
Err.Clear
m_b = 77928
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0051" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13068")-77891
m_ea = Err.Number
Err.Clear
m_b = 77928-77891
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0051" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13068")-77891
m_ea = Err.Number
Err.Clear
m_b = CLng(77928)-77891
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0051" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1545a")
m_ea = Err.Number
Err.Clear
m_b = 87130
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0052" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -87093+CLng("&H1545a")
m_ea = Err.Number
Err.Clear
m_b = -87093+87130
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0052" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -87093+CLng("&H1545a")
m_ea = Err.Number
Err.Clear
m_b = -87093+CLng(87130)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0052" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd266")
m_ea = Err.Number
Err.Clear
m_b = 53862
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0053" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd266")-53830
m_ea = Err.Number
Err.Clear
m_b = 53862-53830
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0053" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd266")-53830
m_ea = Err.Number
Err.Clear
m_b = CLng(53862)-53830
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0053" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15ee4")
m_ea = Err.Number
Err.Clear
m_b = 89828
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0054" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15ee4")-89736
m_ea = Err.Number
Err.Clear
m_b = 89828-89736
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0054" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15ee4")-89736
m_ea = Err.Number
Err.Clear
m_b = CLng(89828)-89736
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0054" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H540")
m_ea = Err.Number
Err.Clear
m_b = 1344
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0055" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -1232+CLng("&H540")
m_ea = Err.Number
Err.Clear
m_b = -1232+1344
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0055" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -1232+CLng("&H540")
m_ea = Err.Number
Err.Clear
m_b = -1232+CLng(1344)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0055" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5175")
m_ea = Err.Number
Err.Clear
m_b = 20853
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0056" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5175")-20748
m_ea = Err.Number
Err.Clear
m_b = 20853-20748
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0056" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5175")-20748
m_ea = Err.Number
Err.Clear
m_b = CLng(20853)-20748
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0056" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H98f5")
m_ea = Err.Number
Err.Clear
m_b = 39157
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0057" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -39041+CLng("&H98f5")
m_ea = Err.Number
Err.Clear
m_b = -39041+39157
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0057" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -39041+CLng("&H98f5")
m_ea = Err.Number
Err.Clear
m_b = -39041+CLng(39157)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0057" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H134f4")
m_ea = Err.Number
Err.Clear
m_b = 79092
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0058" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H134f4")-79060
m_ea = Err.Number
Err.Clear
m_b = 79092-79060
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0058" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H134f4")-79060
m_ea = Err.Number
Err.Clear
m_b = CLng(79092)-79060
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0058" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He356")
m_ea = Err.Number
Err.Clear
m_b = 58198
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0059" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He356")-58166
m_ea = Err.Number
Err.Clear
m_b = 58198-58166
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0059" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He356")-58166
m_ea = Err.Number
Err.Clear
m_b = CLng(58198)-58166
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0059" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8354")
m_ea = Err.Number
Err.Clear
m_b = 33620
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0060" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3261140/CLng("&H8354")
m_ea = Err.Number
Err.Clear
m_b = 3261140/33620
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0060" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3261140/CLng("&H8354")
m_ea = Err.Number
Err.Clear
m_b = 3261140/CLng(33620)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0060" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
