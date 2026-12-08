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
m_a = 1695992
m_ea = Err.Number
Err.Clear
m_b = CLng("&H4198")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0001" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2284384
m_ea = Err.Number
Err.Clear
m_b = CLng("&H116db")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0002" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1181945
m_ea = Err.Number
Err.Clear
m_b = CLng("&H2f99")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0003" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1409958
m_ea = Err.Number
Err.Clear
m_b = CLng("&H37a2")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0004" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 427360
m_ea = Err.Number
Err.Clear
m_b = CLng("&H342b")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0005" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4980576
m_ea = Err.Number
Err.Clear
m_b = CLng("&Ha7b8")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0006" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1332096
m_ea = Err.Number
Err.Clear
m_b = CLng("&Ha29c")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0007" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6648325
m_ea = Err.Number
Err.Clear
m_b = CLng("&H10121")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0008" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5719230
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hccf6")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0009" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 914528
m_ea = Err.Number
Err.Clear
m_b = CLng("&H6fa3")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0010" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1218232
m_ea = Err.Number
Err.Clear
m_b = CLng("&H2906")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0011" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5728141
m_ea = Err.Number
Err.Clear
m_b = CLng("&He6ad")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0012" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6221952
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hf580")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0013" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7525035
m_ea = Err.Number
Err.Clear
m_b = CLng("&H117f3")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0014" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 781551
m_ea = Err.Number
Err.Clear
m_b = CLng("&H5283")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0015" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 177086
m_ea = Err.Number
Err.Clear
m_b = CLng("&H70f")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0016" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6317600
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hf6c8")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0017" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2326176
m_ea = Err.Number
Err.Clear
m_b = CLng("&H11bf5")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0018" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 9961244
m_ea = Err.Number
Err.Clear
m_b = CLng("&H16f16")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0019" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2378164
m_ea = Err.Number
Err.Clear
m_b = CLng("&H1113a")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0020" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3261140
m_ea = Err.Number
Err.Clear
m_b = CLng("&H8354")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0021" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3622644
m_ea = Err.Number
Err.Clear
m_b = CLng("&H8307")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0022" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 315146
m_ea = Err.Number
Err.Clear
m_b = CLng("&H1ac3")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0023" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1078365
m_ea = Err.Number
Err.Clear
m_b = CLng("&H71d9")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0024" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5234022
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hca6e")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0025" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2833712
m_ea = Err.Number
Err.Clear
m_b = CLng("&H62d5")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0026" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3773518
m_ea = Err.Number
Err.Clear
m_b = CLng("&H14071")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0027" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6019216
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hd1ef")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0028" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 334544
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hb44")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0029" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7657884
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hffac")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0030" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7192248
m_ea = Err.Number
Err.Clear
m_b = CLng("&H14e76")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0031" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 8847552
m_ea = Err.Number
Err.Clear
m_b = CLng("&H13494")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0032" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 707958
m_ea = Err.Number
Err.Clear
m_b = CLng("&H18ea")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0033" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 46860
m_ea = Err.Number
Err.Clear
m_b = CLng("&H1aa")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0034" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4544396
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hf32c")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0035" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2184736
m_ea = Err.Number
Err.Clear
m_b = CLng("&H10ab1")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0036" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4053886
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hbeca")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0037" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3659519
m_ea = Err.Number
Err.Clear
m_b = CLng("&H935f")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0038" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3297464
m_ea = Err.Number
Err.Clear
m_b = CLng("&H8c02")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0039" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2020212
m_ea = Err.Number
Err.Clear
m_b = CLng("&H9abc")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0040" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5940480
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hcf30")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0041" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1419148
m_ea = Err.Number
Err.Clear
m_b = CLng("&H91e2")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0042" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2457301
m_ea = Err.Number
Err.Clear
m_b = CLng("&Hc3e5")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0043" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2032524
m_ea = Err.Number
Err.Clear
m_b = CLng("&H4e9c")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0044" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 710528
m_ea = Err.Number
Err.Clear
m_b = CLng("&H3560")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0045" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3743388
m_ea = Err.Number
Err.Clear
m_b = CLng("&H8765")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0046" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2542998
m_ea = Err.Number
Err.Clear
m_b = CLng("&H10569")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0047" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4851069
m_ea = Err.Number
Err.Clear
m_b = CLng("&H10395")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0048" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3113748
m_ea = Err.Number
Err.Clear
m_b = CLng("&H7adc")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0049" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3326048
m_ea = Err.Number
Err.Clear
m_b = CLng("&H12748")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0050" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1119664
m_ea = Err.Number
Err.Clear
m_b = CLng("&H2a0e")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0051" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 792899
m_ea = Err.Number
Err.Clear
m_b = CLng("&H2551")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0052" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2558931
m_ea = Err.Number
Err.Clear
m_b = CLng("&H9531")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0053" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4176144
m_ea = Err.Number
Err.Clear
m_b = CLng("&H91a7")
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "d0054" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
