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
m_a = CLng("&H74aa")
m_ea = Err.Number
Err.Clear
m_b = 29866
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0061" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29745+CLng("&H74aa")
m_ea = Err.Number
Err.Clear
m_b = -29745+29866
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0061" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29745+CLng("&H74aa")
m_ea = Err.Number
Err.Clear
m_b = -29745+CLng(29866)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0061" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8307")
m_ea = Err.Number
Err.Clear
m_b = 33543
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0062" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3622644/CLng("&H8307")
m_ea = Err.Number
Err.Clear
m_b = 3622644/33543
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0062" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3622644/CLng("&H8307")
m_ea = Err.Number
Err.Clear
m_b = 3622644/CLng(33543)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0062" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2218")
m_ea = Err.Number
Err.Clear
m_b = 8728
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0063" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8620+CLng("&H2218")
m_ea = Err.Number
Err.Clear
m_b = -8620+8728
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0063" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8620+CLng("&H2218")
m_ea = Err.Number
Err.Clear
m_b = -8620+CLng(8728)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0063" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hde47")
m_ea = Err.Number
Err.Clear
m_b = 56903
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0064" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hde47")-56866
m_ea = Err.Number
Err.Clear
m_b = 56903-56866
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0064" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hde47")-56866
m_ea = Err.Number
Err.Clear
m_b = CLng(56903)-56866
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0064" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1ac3")
m_ea = Err.Number
Err.Clear
m_b = 6851
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0065" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 315146/CLng("&H1ac3")
m_ea = Err.Number
Err.Clear
m_b = 315146/6851
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0065" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 315146/CLng("&H1ac3")
m_ea = Err.Number
Err.Clear
m_b = 315146/CLng(6851)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0065" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12417")
m_ea = Err.Number
Err.Clear
m_b = 74775
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0066" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -74663+CLng("&H12417")
m_ea = Err.Number
Err.Clear
m_b = -74663+74775
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0066" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -74663+CLng("&H12417")
m_ea = Err.Number
Err.Clear
m_b = -74663+CLng(74775)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0066" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H60b5")
m_ea = Err.Number
Err.Clear
m_b = 24757
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0067" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H60b5")-24725
m_ea = Err.Number
Err.Clear
m_b = 24757-24725
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0067" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H60b5")-24725
m_ea = Err.Number
Err.Clear
m_b = CLng(24757)-24725
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0067" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13ecd")
m_ea = Err.Number
Err.Clear
m_b = 81613
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0068" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81512+CLng("&H13ecd")
m_ea = Err.Number
Err.Clear
m_b = -81512+81613
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0068" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81512+CLng("&H13ecd")
m_ea = Err.Number
Err.Clear
m_b = -81512+CLng(81613)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0068" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13159")
m_ea = Err.Number
Err.Clear
m_b = 78169
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0069" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13159")-78090
m_ea = Err.Number
Err.Clear
m_b = 78169-78090
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0069" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13159")-78090
m_ea = Err.Number
Err.Clear
m_b = CLng(78169)-78090
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0069" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H46ea")
m_ea = Err.Number
Err.Clear
m_b = 18154
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0070" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -18056+CLng("&H46ea")
m_ea = Err.Number
Err.Clear
m_b = -18056+18154
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0070" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -18056+CLng("&H46ea")
m_ea = Err.Number
Err.Clear
m_b = -18056+CLng(18154)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0070" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H71d9")
m_ea = Err.Number
Err.Clear
m_b = 29145
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0071" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1078365/CLng("&H71d9")
m_ea = Err.Number
Err.Clear
m_b = 1078365/29145
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0071" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1078365/CLng("&H71d9")
m_ea = Err.Number
Err.Clear
m_b = 1078365/CLng(29145)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0071" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H72fb")
m_ea = Err.Number
Err.Clear
m_b = 29435
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0072" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29389+CLng("&H72fb")
m_ea = Err.Number
Err.Clear
m_b = -29389+29435
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0072" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29389+CLng("&H72fb")
m_ea = Err.Number
Err.Clear
m_b = -29389+CLng(29435)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0072" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1845a")
m_ea = Err.Number
Err.Clear
m_b = 99418
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0073" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1845a")-99314
m_ea = Err.Number
Err.Clear
m_b = 99418-99314
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0073" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1845a")-99314
m_ea = Err.Number
Err.Clear
m_b = CLng(99418)-99314
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0073" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hca6e")
m_ea = Err.Number
Err.Clear
m_b = 51822
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0074" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5234022/CLng("&Hca6e")
m_ea = Err.Number
Err.Clear
m_b = 5234022/51822
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0074" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5234022/CLng("&Hca6e")
m_ea = Err.Number
Err.Clear
m_b = 5234022/CLng(51822)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0074" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H148ad")
m_ea = Err.Number
Err.Clear
m_b = 84141
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0075" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H148ad")-84033
m_ea = Err.Number
Err.Clear
m_b = 84141-84033
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0075" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H148ad")-84033
m_ea = Err.Number
Err.Clear
m_b = CLng(84141)-84033
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0075" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H62d5")
m_ea = Err.Number
Err.Clear
m_b = 25301
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0076" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2833712/CLng("&H62d5")
m_ea = Err.Number
Err.Clear
m_b = 2833712/25301
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0076" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2833712/CLng("&H62d5")
m_ea = Err.Number
Err.Clear
m_b = 2833712/CLng(25301)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0076" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11cf")
m_ea = Err.Number
Err.Clear
m_b = 4559
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0077" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -4461+CLng("&H11cf")
m_ea = Err.Number
Err.Clear
m_b = -4461+4559
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0077" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -4461+CLng("&H11cf")
m_ea = Err.Number
Err.Clear
m_b = -4461+CLng(4559)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0077" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2e")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0078" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 51+CLng("&H2e")
m_ea = Err.Number
Err.Clear
m_b = 51+46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0078" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 51+CLng("&H2e")
m_ea = Err.Number
Err.Clear
m_b = 51+CLng(46)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0078" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3d2d")
m_ea = Err.Number
Err.Clear
m_b = 15661
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0079" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3d2d")-15624
m_ea = Err.Number
Err.Clear
m_b = 15661-15624
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0079" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3d2d")-15624
m_ea = Err.Number
Err.Clear
m_b = CLng(15661)-15624
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0079" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb759")
m_ea = Err.Number
Err.Clear
m_b = 46937
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0080" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46840+CLng("&Hb759")
m_ea = Err.Number
Err.Clear
m_b = -46840+46937
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0080" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46840+CLng("&Hb759")
m_ea = Err.Number
Err.Clear
m_b = -46840+CLng(46937)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0080" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H239e")
m_ea = Err.Number
Err.Clear
m_b = 9118
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0081" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9035+CLng("&H239e")
m_ea = Err.Number
Err.Clear
m_b = -9035+9118
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0081" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9035+CLng("&H239e")
m_ea = Err.Number
Err.Clear
m_b = -9035+CLng(9118)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0081" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H33f7")
m_ea = Err.Number
Err.Clear
m_b = 13303
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0082" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H33f7")-13232
m_ea = Err.Number
Err.Clear
m_b = 13303-13232
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0082" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H33f7")-13232
m_ea = Err.Number
Err.Clear
m_b = CLng(13303)-13232
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0082" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H9279")
m_ea = Err.Number
Err.Clear
m_b = 37497
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0083" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -37383+CLng("&H9279")
m_ea = Err.Number
Err.Clear
m_b = -37383+37497
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0083" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -37383+CLng("&H9279")
m_ea = Err.Number
Err.Clear
m_b = -37383+CLng(37497)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0083" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6463")
m_ea = Err.Number
Err.Clear
m_b = 25699
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0084" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6463")-25598
m_ea = Err.Number
Err.Clear
m_b = 25699-25598
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0084" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6463")-25598
m_ea = Err.Number
Err.Clear
m_b = CLng(25699)-25598
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0084" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1d19")
m_ea = Err.Number
Err.Clear
m_b = 7449
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0085" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -7378+CLng("&H1d19")
m_ea = Err.Number
Err.Clear
m_b = -7378+7449
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0085" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -7378+CLng("&H1d19")
m_ea = Err.Number
Err.Clear
m_b = -7378+CLng(7449)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0085" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16fde")
m_ea = Err.Number
Err.Clear
m_b = 94174
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0086" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94074+CLng("&H16fde")
m_ea = Err.Number
Err.Clear
m_b = -94074+94174
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0086" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94074+CLng("&H16fde")
m_ea = Err.Number
Err.Clear
m_b = -94074+CLng(94174)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0086" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14071")
m_ea = Err.Number
Err.Clear
m_b = 82033
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0087" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3773518/CLng("&H14071")
m_ea = Err.Number
Err.Clear
m_b = 3773518/82033
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0087" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3773518/CLng("&H14071")
m_ea = Err.Number
Err.Clear
m_b = 3773518/CLng(82033)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0087" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc6c8")
m_ea = Err.Number
Err.Clear
m_b = 50888
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0088" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50839+CLng("&Hc6c8")
m_ea = Err.Number
Err.Clear
m_b = -50839+50888
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0088" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50839+CLng("&Hc6c8")
m_ea = Err.Number
Err.Clear
m_b = -50839+CLng(50888)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0088" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd1ef")
m_ea = Err.Number
Err.Clear
m_b = 53743
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0089" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6019216/CLng("&Hd1ef")
m_ea = Err.Number
Err.Clear
m_b = 6019216/53743
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0089" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6019216/CLng("&Hd1ef")
m_ea = Err.Number
Err.Clear
m_b = 6019216/CLng(53743)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0089" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c5a")
m_ea = Err.Number
Err.Clear
m_b = 35930
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0090" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c5a")-35890
m_ea = Err.Number
Err.Clear
m_b = 35930-35890
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0090" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c5a")-35890
m_ea = Err.Number
Err.Clear
m_b = CLng(35930)-35890
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0090" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
