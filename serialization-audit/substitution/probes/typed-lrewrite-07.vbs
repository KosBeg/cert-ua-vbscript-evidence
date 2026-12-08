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
m_a = CLng("&H137d8")
m_ea = Err.Number
Err.Clear
m_b = 79832
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0181" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -79717+CLng("&H137d8")
m_ea = Err.Number
Err.Clear
m_b = -79717+79832
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0181" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -79717+CLng("&H137d8")
m_ea = Err.Number
Err.Clear
m_b = -79717+CLng(79832)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0181" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8180")
m_ea = Err.Number
Err.Clear
m_b = 33152
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0182" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8180")-33051
m_ea = Err.Number
Err.Clear
m_b = 33152-33051
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0182" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8180")-33051
m_ea = Err.Number
Err.Clear
m_b = CLng(33152)-33051
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0182" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2551")
m_ea = Err.Number
Err.Clear
m_b = 9553
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0183" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 792899/CLng("&H2551")
m_ea = Err.Number
Err.Clear
m_b = 792899/9553
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0183" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 792899/CLng("&H2551")
m_ea = Err.Number
Err.Clear
m_b = 792899/CLng(9553)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0183" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H58e9")
m_ea = Err.Number
Err.Clear
m_b = 22761
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0184" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H58e9")-22644
m_ea = Err.Number
Err.Clear
m_b = 22761-22644
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0184" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H58e9")-22644
m_ea = Err.Number
Err.Clear
m_b = CLng(22761)-22644
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0184" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hcbf2")
m_ea = Err.Number
Err.Clear
m_b = 52210
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0185" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52161+CLng("&Hcbf2")
m_ea = Err.Number
Err.Clear
m_b = -52161+52210
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0185" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52161+CLng("&Hcbf2")
m_ea = Err.Number
Err.Clear
m_b = -52161+CLng(52210)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0185" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9531")
m_ea = Err.Number
Err.Clear
m_b = 38193
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0186" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2558931/CLng("&H9531")
m_ea = Err.Number
Err.Clear
m_b = 2558931/38193
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0186" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2558931/CLng("&H9531")
m_ea = Err.Number
Err.Clear
m_b = 2558931/CLng(38193)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0186" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H91a7")
m_ea = Err.Number
Err.Clear
m_b = 37287
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0187" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4176144/CLng("&H91a7")
m_ea = Err.Number
Err.Clear
m_b = 4176144/37287
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0187" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4176144/CLng("&H91a7")
m_ea = Err.Number
Err.Clear
m_b = 4176144/CLng(37287)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0187" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5f23")
m_ea = Err.Number
Err.Clear
m_b = 24355
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0188" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -24246+CLng("&H5f23")
m_ea = Err.Number
Err.Clear
m_b = -24246+24355
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0188" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -24246+CLng("&H5f23")
m_ea = Err.Number
Err.Clear
m_b = -24246+CLng(24355)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0188" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
