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
m_a = CLng("&H99c0")-39252
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0091" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H99c0")-39252
m_ea = Err.Number
Err.Clear
m_b = 108
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0092" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H99c0")-39252
m_ea = Err.Number
Err.Clear
m_b = 108.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0093" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5719230/CLng("&Hccf6")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0094" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5719230/CLng("&Hccf6")
m_ea = Err.Number
Err.Clear
m_b = 109.00000000000001
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0095" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14518+CLng("&H391a")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0096" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14518+CLng("&H391a")
m_ea = Err.Number
Err.Clear
m_b = 100
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0097" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14518+CLng("&H391a")
m_ea = Err.Number
Err.Clear
m_b = 100.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0098" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81502+CLng("&H13ec9")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0099" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81502+CLng("&H13ec9")
m_ea = Err.Number
Err.Clear
m_b = 107
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0100" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81502+CLng("&H13ec9")
m_ea = Err.Number
Err.Clear
m_b = 107.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0101" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -82421+CLng("&H14223")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0102" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -82421+CLng("&H14223")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0103" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -82421+CLng("&H14223")
m_ea = Err.Number
Err.Clear
m_b = 46.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0104" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc184")-49440
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0105" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc184")-49440
m_ea = Err.Number
Err.Clear
m_b = 100
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0106" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc184")-49440
m_ea = Err.Number
Err.Clear
m_b = 100.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0107" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 914528/CLng("&H6fa3")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0108" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 914528/CLng("&H6fa3")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0109" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 914528/CLng("&H6fa3")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0110" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1218232/CLng("&H2906")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0111" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1218232/CLng("&H2906")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0112" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1218232/CLng("&H2906")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0113" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69602+CLng("&H11043")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0114" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69602+CLng("&H11043")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0115" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69602+CLng("&H11043")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0116" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5728141/CLng("&He6ad")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0117" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5728141/CLng("&He6ad")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0118" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5728141/CLng("&He6ad")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0119" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6221952/CLng("&Hf580")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0120" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6221952/CLng("&Hf580")
m_ea = Err.Number
Err.Clear
m_b = 98.99999999999999
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0121" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4a96")-18973
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0122" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4a96")-18973
m_ea = Err.Number
Err.Clear
m_b = 121
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0123" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4a96")-18973
m_ea = Err.Number
Err.Clear
m_b = 121.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0124" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7525035/CLng("&H117f3")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0125" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7525035/CLng("&H117f3")
m_ea = Err.Number
Err.Clear
m_b = 105
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0126" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7525035/CLng("&H117f3")
m_ea = Err.Number
Err.Clear
m_b = 105.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0127" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45293+CLng("&Hb10d")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0128" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45293+CLng("&Hb10d")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0129" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45293+CLng("&Hb10d")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0130" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34204+CLng("&H85d9")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0131" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34204+CLng("&H85d9")
m_ea = Err.Number
Err.Clear
m_b = 61
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0132" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34204+CLng("&H85d9")
m_ea = Err.Number
Err.Clear
m_b = 61.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0133" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd884")-55376
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0134" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd884")-55376
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0135" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd884")-55376
m_ea = Err.Number
Err.Clear
m_b = 52.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0136" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 781551/CLng("&H5283")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0137" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 781551/CLng("&H5283")
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0138" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 781551/CLng("&H5283")
m_ea = Err.Number
Err.Clear
m_b = 37.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0139" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0140" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_b = 1.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0141" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15e28")-89531
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0142" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15e28")-89531
m_ea = Err.Number
Err.Clear
m_b = 109
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0143" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15e28")-89531
m_ea = Err.Number
Err.Clear
m_b = 109.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0144" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 177086/CLng("&H70f")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0145" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 177086/CLng("&H70f")
m_ea = Err.Number
Err.Clear
m_b = 98
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0146" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 177086/CLng("&H70f")
m_ea = Err.Number
Err.Clear
m_b = 98.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0147" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83857+CLng("&H147c4")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0148" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83857+CLng("&H147c4")
m_ea = Err.Number
Err.Clear
m_b = 51
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0149" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83857+CLng("&H147c4")
m_ea = Err.Number
Err.Clear
m_b = 51.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0150" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -19271+CLng("&H4bb7")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0151" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -19271+CLng("&H4bb7")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0152" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -19271+CLng("&H4bb7")
m_ea = Err.Number
Err.Clear
m_b = 112.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0153" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6317600/CLng("&Hf6c8")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0154" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6317600/CLng("&Hf6c8")
m_ea = Err.Number
Err.Clear
m_b = 100.00000000000001
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0155" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H94ca")-38058
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0156" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H94ca")-38058
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0157" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H94ca")-38058
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0158" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2326176/CLng("&H11bf5")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0159" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2326176/CLng("&H11bf5")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0160" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2326176/CLng("&H11bf5")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0161" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 34
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0162" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 34
m_ea = Err.Number
Err.Clear
m_b = 34.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0163" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5cf5")-23745
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0164" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5cf5")-23745
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0165" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H5cf5")-23745
m_ea = Err.Number
Err.Clear
m_b = 52.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0166" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 9961244/CLng("&H16f16")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0167" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 9961244/CLng("&H16f16")
m_ea = Err.Number
Err.Clear
m_b = 106
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0168" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 9961244/CLng("&H16f16")
m_ea = Err.Number
Err.Clear
m_b = 106.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0169" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H871c")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0170" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H871c")
m_ea = Err.Number
Err.Clear
m_b = 92
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0171" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H871c")
m_ea = Err.Number
Err.Clear
m_b = 92.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0172" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2378164/CLng("&H1113a")
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0173" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2378164/CLng("&H1113a")
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0174" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2378164/CLng("&H1113a")
m_ea = Err.Number
Err.Clear
m_b = 34.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0175" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1f93")-7984
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0176" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1f93")-7984
m_ea = Err.Number
Err.Clear
m_b = 99
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0177" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1f93")-7984
m_ea = Err.Number
Err.Clear
m_b = 99.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0178" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13068")-77891
m_ea = Err.Number
Err.Clear
m_eb = 0
WScript.Echo "R" & vbTab & "q0179" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H13068")-77891
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "q0180" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
