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
m_a = CLng("&H42c0")-17005
m_ea = Err.Number
Err.Clear
m_b = 83
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0541" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H42c0")-17005
m_ea = Err.Number
Err.Clear
m_b = 83.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0542" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18329")-99014
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0543" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18329")-99014
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0544" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18329")-99014
m_ea = Err.Number
Err.Clear
m_b = 99.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0545" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bd2")-72606
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0546" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bd2")-72606
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0547" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bd2")-72606
m_ea = Err.Number
Err.Clear
m_b = 52.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0548" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4851069/CLng("&H10395")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0549" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4851069/CLng("&H10395")
m_ea = Err.Number
Err.Clear
m_b = 73
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0550" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4851069/CLng("&H10395")
m_ea = Err.Number
Err.Clear
m_b = 73.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0551" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50249+CLng("&Hc4b8")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0552" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50249+CLng("&Hc4b8")
m_ea = Err.Number
Err.Clear
m_b = 111
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0553" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50249+CLng("&Hc4b8")
m_ea = Err.Number
Err.Clear
m_b = 111.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0554" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3113748/CLng("&H7adc")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0555" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3113748/CLng("&H7adc")
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0556" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3113748/CLng("&H7adc")
m_ea = Err.Number
Err.Clear
m_b = 99.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0557" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3326048/CLng("&H12748")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0558" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3326048/CLng("&H12748")
m_ea = Err.Number
Err.Clear
m_b = 44
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0559" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3326048/CLng("&H12748")
m_ea = Err.Number
Err.Clear
m_b = 44.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0560" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -41736+CLng("&Ha337")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0561" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -41736+CLng("&Ha337")
m_ea = Err.Number
Err.Clear
m_b = 47
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0562" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -41736+CLng("&Ha337")
m_ea = Err.Number
Err.Clear
m_b = 47.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0563" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8354+CLng("&H20c4")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0564" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8354+CLng("&H20c4")
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0565" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8354+CLng("&H20c4")
m_ea = Err.Number
Err.Clear
m_b = 34.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0566" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71702+CLng("&H1188a")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0567" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71702+CLng("&H1188a")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0568" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71702+CLng("&H1188a")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0569" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1119664/CLng("&H2a0e")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0570" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1119664/CLng("&H2a0e")
m_ea = Err.Number
Err.Clear
m_b = 104
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0571" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1119664/CLng("&H2a0e")
m_ea = Err.Number
Err.Clear
m_b = 104.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0572" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -79717+CLng("&H137d8")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0573" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -79717+CLng("&H137d8")
m_ea = Err.Number
Err.Clear
m_b = 115
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0574" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -79717+CLng("&H137d8")
m_ea = Err.Number
Err.Clear
m_b = 115.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0575" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8180")-33051
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0576" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8180")-33051
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0577" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8180")-33051
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0578" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 34
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0579" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 34
m_ea = Err.Number
Err.Clear
m_b = 34.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0580" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 792899/CLng("&H2551")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0581" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 792899/CLng("&H2551")
m_ea = Err.Number
Err.Clear
m_b = 83
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0582" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 792899/CLng("&H2551")
m_ea = Err.Number
Err.Clear
m_b = 83.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0583" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H58e9")-22644
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0584" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H58e9")-22644
m_ea = Err.Number
Err.Clear
m_b = 117
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0585" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H58e9")-22644
m_ea = Err.Number
Err.Clear
m_b = 117.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0586" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52161+CLng("&Hcbf2")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0587" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52161+CLng("&Hcbf2")
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0588" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52161+CLng("&Hcbf2")
m_ea = Err.Number
Err.Clear
m_b = 49.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0589" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2558931/CLng("&H9531")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0590" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2558931/CLng("&H9531")
m_ea = Err.Number
Err.Clear
m_b = 67
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0591" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2558931/CLng("&H9531")
m_ea = Err.Number
Err.Clear
m_b = 67.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0592" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4176144/CLng("&H91a7")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0593" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4176144/CLng("&H91a7")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0594" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4176144/CLng("&H91a7")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0595" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -24246+CLng("&H5f23")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0596" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -24246+CLng("&H5f23")
m_ea = Err.Number
Err.Clear
m_b = 109
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0597" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -24246+CLng("&H5f23")
m_ea = Err.Number
Err.Clear
m_b = 109.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0598" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
