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
m_a = -83857+CLng("&H147c4")
m_ea = Err.Number
Err.Clear
m_b = CLng(51)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0091" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -19271+CLng("&H4bb7")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0092" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -19271+CLng("&H4bb7")
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0093" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6317600/CLng("&Hf6c8")
m_ea = Err.Number
Err.Clear
m_b = 100.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0094" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H94ca")-38058
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0095" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H94ca")-38058
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0096" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2326176/CLng("&H11bf5")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0097" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 34
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0098" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 34
m_ea = Err.Number
Err.Clear
m_b = CInt(34)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0099" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5cf5")-23745
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0100" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5cf5")-23745
m_ea = Err.Number
Err.Clear
m_b = CLng(52)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0101" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 9961244/CLng("&H16f16")
m_ea = Err.Number
Err.Clear
m_b = 106.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0102" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H871c")
m_ea = Err.Number
Err.Clear
m_b = 92
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0103" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H871c")
m_ea = Err.Number
Err.Clear
m_b = CLng(92)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0104" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2378164/CLng("&H1113a")
m_ea = Err.Number
Err.Clear
m_b = 34.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0105" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1f93")-7984
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0106" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1f93")-7984
m_ea = Err.Number
Err.Clear
m_b = CLng(99)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0107" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13068")-77891
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0108" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13068")-77891
m_ea = Err.Number
Err.Clear
m_b = CLng(37)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0109" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -87093+CLng("&H1545a")
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0110" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -87093+CLng("&H1545a")
m_ea = Err.Number
Err.Clear
m_b = CLng(37)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0111" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd266")-53830
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0112" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd266")-53830
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0113" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15ee4")-89736
m_ea = Err.Number
Err.Clear
m_b = 92
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0114" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15ee4")-89736
m_ea = Err.Number
Err.Clear
m_b = CLng(92)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0115" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -1232+CLng("&H540")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0116" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -1232+CLng("&H540")
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0117" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5175")-20748
m_ea = Err.Number
Err.Clear
m_b = 105
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0118" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5175")-20748
m_ea = Err.Number
Err.Clear
m_b = CLng(105)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0119" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -39041+CLng("&H98f5")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0120" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -39041+CLng("&H98f5")
m_ea = Err.Number
Err.Clear
m_b = CLng(116)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0121" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H134f4")-79060
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0122" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H134f4")-79060
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0123" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He356")-58166
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0124" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&He356")-58166
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0125" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3261140/CLng("&H8354")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0126" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29745+CLng("&H74aa")
m_ea = Err.Number
Err.Clear
m_b = 121
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0127" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29745+CLng("&H74aa")
m_ea = Err.Number
Err.Clear
m_b = CLng(121)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0128" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3622644/CLng("&H8307")
m_ea = Err.Number
Err.Clear
m_b = 108.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0129" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8620+CLng("&H2218")
m_ea = Err.Number
Err.Clear
m_b = 108
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0130" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8620+CLng("&H2218")
m_ea = Err.Number
Err.Clear
m_b = CLng(108)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0131" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hde47")-56866
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0132" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hde47")-56866
m_ea = Err.Number
Err.Clear
m_b = CLng(37)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0133" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 315146/CLng("&H1ac3")
m_ea = Err.Number
Err.Clear
m_b = 46.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0134" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -74663+CLng("&H12417")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0135" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -74663+CLng("&H12417")
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0136" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H60b5")-24725
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0137" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H60b5")-24725
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0138" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81512+CLng("&H13ecd")
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0139" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81512+CLng("&H13ecd")
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0140" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13159")-78090
m_ea = Err.Number
Err.Clear
m_b = 79
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0141" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13159")-78090
m_ea = Err.Number
Err.Clear
m_b = CLng(79)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0142" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -18056+CLng("&H46ea")
m_ea = Err.Number
Err.Clear
m_b = 98
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0143" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -18056+CLng("&H46ea")
m_ea = Err.Number
Err.Clear
m_b = CLng(98)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0144" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1078365/CLng("&H71d9")
m_ea = Err.Number
Err.Clear
m_b = 37.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0145" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29389+CLng("&H72fb")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0146" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29389+CLng("&H72fb")
m_ea = Err.Number
Err.Clear
m_b = CLng(46)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0147" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1845a")-99314
m_ea = Err.Number
Err.Clear
m_b = 104
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0148" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1845a")-99314
m_ea = Err.Number
Err.Clear
m_b = CLng(104)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0149" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5234022/CLng("&Hca6e")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0150" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H148ad")-84033
m_ea = Err.Number
Err.Clear
m_b = 108
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0151" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H148ad")-84033
m_ea = Err.Number
Err.Clear
m_b = CLng(108)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0152" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2833712/CLng("&H62d5")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0153" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -4461+CLng("&H11cf")
m_ea = Err.Number
Err.Clear
m_b = 98
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0154" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -4461+CLng("&H11cf")
m_ea = Err.Number
Err.Clear
m_b = CLng(98)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0155" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 51+CLng("&H2e")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0156" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 51+CLng("&H2e")
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0157" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3d2d")-15624
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0158" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3d2d")-15624
m_ea = Err.Number
Err.Clear
m_b = CLng(37)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0159" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46840+CLng("&Hb759")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0160" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -46840+CLng("&Hb759")
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0161" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9035+CLng("&H239e")
m_ea = Err.Number
Err.Clear
m_b = 83
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0162" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9035+CLng("&H239e")
m_ea = Err.Number
Err.Clear
m_b = CLng(83)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0163" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H33f7")-13232
m_ea = Err.Number
Err.Clear
m_b = 71
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0164" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H33f7")-13232
m_ea = Err.Number
Err.Clear
m_b = CLng(71)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0165" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5
m_ea = Err.Number
Err.Clear
m_b = 5
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0166" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5
m_ea = Err.Number
Err.Clear
m_b = CInt(5)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0167" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -37383+CLng("&H9279")
m_ea = Err.Number
Err.Clear
m_b = 114
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0168" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -37383+CLng("&H9279")
m_ea = Err.Number
Err.Clear
m_b = CLng(114)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0169" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6463")-25598
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0170" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H6463")-25598
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0171" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -7378+CLng("&H1d19")
m_ea = Err.Number
Err.Clear
m_b = 71
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0172" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -7378+CLng("&H1d19")
m_ea = Err.Number
Err.Clear
m_b = CLng(71)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0173" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94074+CLng("&H16fde")
m_ea = Err.Number
Err.Clear
m_b = 100
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0174" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -94074+CLng("&H16fde")
m_ea = Err.Number
Err.Clear
m_b = CLng(100)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0175" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3773518/CLng("&H14071")
m_ea = Err.Number
Err.Clear
m_b = 46.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0176" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50839+CLng("&Hc6c8")
m_ea = Err.Number
Err.Clear
m_b = 49
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0177" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50839+CLng("&Hc6c8")
m_ea = Err.Number
Err.Clear
m_b = CLng(49)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0178" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6019216/CLng("&Hd1ef")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0179" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c5a")-35890
m_ea = Err.Number
Err.Clear
m_b = 40
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0180" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
