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
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = 30
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0001" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = CInt(30)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0002" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = 0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0003" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = CInt(0)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0004" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 0.5
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0005" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = 30
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0006" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = CInt(30)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0007" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = 0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0008" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = CInt(0)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0009" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 0.5
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0010" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1073741824
m_ea = Err.Number
Err.Clear
m_b = 1073741824
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0011" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1073741824
m_ea = Err.Number
Err.Clear
m_b = CLng(1073741824)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0012" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = 30
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0013" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 30
m_ea = Err.Number
Err.Clear
m_b = CInt(30)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0014" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = 0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0015" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = CInt(0)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0016" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = waited + 0.5
m_ea = Err.Number
Err.Clear
m_b = 0.5
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0017" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1073741824
m_ea = Err.Number
Err.Clear
m_b = 1073741824
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0018" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1073741824
m_ea = Err.Number
Err.Clear
m_b = CLng(1073741824)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0019" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = 0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0020" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 0
m_ea = Err.Number
Err.Clear
m_b = CInt(0)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0021" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1695992/CLng("&H4198")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0022" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H938d")-37739
m_ea = Err.Number
Err.Clear
m_b = 34
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0023" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H938d")-37739
m_ea = Err.Number
Err.Clear
m_b = CLng(34)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0024" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2284384/CLng("&H116db")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0025" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H78fb")-30934
m_ea = Err.Number
Err.Clear
m_b = 37
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0026" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H78fb")-30934
m_ea = Err.Number
Err.Clear
m_b = CLng(37)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0027" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H8734")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0028" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34496+CLng("&H8734")
m_ea = Err.Number
Err.Clear
m_b = CLng(116)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0029" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_b = 1
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0030" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_b = CInt(1)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0031" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1181945/CLng("&H2f99")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0032" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -76798+CLng("&H12c70")
m_ea = Err.Number
Err.Clear
m_b = 114
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0033" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -76798+CLng("&H12c70")
m_ea = Err.Number
Err.Clear
m_b = CLng(114)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0034" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Haa4f")-43547
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0035" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Haa4f")-43547
m_ea = Err.Number
Err.Clear
m_b = CLng(52)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0036" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1409958/CLng("&H37a2")
m_ea = Err.Number
Err.Clear
m_b = 99.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0037" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -47420+CLng("&Hb96a")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0038" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -47420+CLng("&Hb96a")
m_ea = Err.Number
Err.Clear
m_b = CLng(46)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0039" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 427360/CLng("&H342b")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0040" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4980576/CLng("&Ha7b8")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0041" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16581")-91420
m_ea = Err.Number
Err.Clear
m_b = 101
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0042" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H16581")-91420
m_ea = Err.Number
Err.Clear
m_b = CLng(101)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0043" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1332096/CLng("&Ha29c")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0044" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H122f3")-74442
m_ea = Err.Number
Err.Clear
m_b = 41
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0045" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H122f3")-74442
m_ea = Err.Number
Err.Clear
m_b = CLng(41)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0046" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -84598+CLng("&H14aea")
m_ea = Err.Number
Err.Clear
m_b = 116
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0047" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -84598+CLng("&H14aea")
m_ea = Err.Number
Err.Clear
m_b = CLng(116)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0048" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -55402+CLng("&Hd8b7")
m_ea = Err.Number
Err.Clear
m_b = 77
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0049" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -55402+CLng("&Hd8b7")
m_ea = Err.Number
Err.Clear
m_b = CLng(77)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0050" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14813+CLng("&H39fd")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0051" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14813+CLng("&H39fd")
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0052" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6648325/CLng("&H10121")
m_ea = Err.Number
Err.Clear
m_b = 101.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0053" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50442+CLng("&Hc57a")
m_ea = Err.Number
Err.Clear
m_b = 112
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0054" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50442+CLng("&Hc57a")
m_ea = Err.Number
Err.Clear
m_b = CLng(112)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0055" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H53e8")-21430
m_ea = Err.Number
Err.Clear
m_b = 50
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0056" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H53e8")-21430
m_ea = Err.Number
Err.Clear
m_b = CLng(50)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0057" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H99c0")-39252
m_ea = Err.Number
Err.Clear
m_b = 108
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0058" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H99c0")-39252
m_ea = Err.Number
Err.Clear
m_b = CLng(108)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0059" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5719230/CLng("&Hccf6")
m_ea = Err.Number
Err.Clear
m_b = 109.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0060" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14518+CLng("&H391a")
m_ea = Err.Number
Err.Clear
m_b = 100
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0061" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -14518+CLng("&H391a")
m_ea = Err.Number
Err.Clear
m_b = CLng(100)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0062" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81502+CLng("&H13ec9")
m_ea = Err.Number
Err.Clear
m_b = 107
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0063" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -81502+CLng("&H13ec9")
m_ea = Err.Number
Err.Clear
m_b = CLng(107)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0064" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -82421+CLng("&H14223")
m_ea = Err.Number
Err.Clear
m_b = 46
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0065" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -82421+CLng("&H14223")
m_ea = Err.Number
Err.Clear
m_b = CLng(46)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0066" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc184")-49440
m_ea = Err.Number
Err.Clear
m_b = 100
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0067" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc184")-49440
m_ea = Err.Number
Err.Clear
m_b = CLng(100)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0068" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 914528/CLng("&H6fa3")
m_ea = Err.Number
Err.Clear
m_b = 32.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0069" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1218232/CLng("&H2906")
m_ea = Err.Number
Err.Clear
m_b = 116.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0070" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69602+CLng("&H11043")
m_ea = Err.Number
Err.Clear
m_b = 97
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0071" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -69602+CLng("&H11043")
m_ea = Err.Number
Err.Clear
m_b = CLng(97)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0072" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 5728141/CLng("&He6ad")
m_ea = Err.Number
Err.Clear
m_b = 97.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0073" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 6221952/CLng("&Hf580")
m_ea = Err.Number
Err.Clear
m_b = 99.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0074" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4a96")-18973
m_ea = Err.Number
Err.Clear
m_b = 121
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0075" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H4a96")-18973
m_ea = Err.Number
Err.Clear
m_b = CLng(121)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0076" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 7525035/CLng("&H117f3")
m_ea = Err.Number
Err.Clear
m_b = 105.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0077" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45293+CLng("&Hb10d")
m_ea = Err.Number
Err.Clear
m_b = 32
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0078" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -45293+CLng("&Hb10d")
m_ea = Err.Number
Err.Clear
m_b = CLng(32)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0079" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34204+CLng("&H85d9")
m_ea = Err.Number
Err.Clear
m_b = 61
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0080" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -34204+CLng("&H85d9")
m_ea = Err.Number
Err.Clear
m_b = CLng(61)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0081" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd884")-55376
m_ea = Err.Number
Err.Clear
m_b = 52
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0082" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hd884")-55376
m_ea = Err.Number
Err.Clear
m_b = CLng(52)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0083" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 781551/CLng("&H5283")
m_ea = Err.Number
Err.Clear
m_b = 37.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0084" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_b = 1
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0085" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1
m_ea = Err.Number
Err.Clear
m_b = CInt(1)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0086" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15e28")-89531
m_ea = Err.Number
Err.Clear
m_b = 109
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0087" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15e28")-89531
m_ea = Err.Number
Err.Clear
m_b = CLng(109)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0088" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 177086/CLng("&H70f")
m_ea = Err.Number
Err.Clear
m_b = 98.0
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0089" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83857+CLng("&H147c4")
m_ea = Err.Number
Err.Clear
m_b = 51
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "m0090" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
