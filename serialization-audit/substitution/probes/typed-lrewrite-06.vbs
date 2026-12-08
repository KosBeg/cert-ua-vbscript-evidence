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
m_a = CLng("&Hf1ee")
m_ea = Err.Number
Err.Clear
m_b = 61934
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0151" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -61833+CLng("&Hf1ee")
m_ea = Err.Number
Err.Clear
m_b = -61833+61934
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0151" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -61833+CLng("&Hf1ee")
m_ea = Err.Number
Err.Clear
m_b = -61833+CLng(61934)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0151" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11331")
m_ea = Err.Number
Err.Clear
m_b = 70449
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0152" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11331")-70333
m_ea = Err.Number
Err.Clear
m_b = 70449-70333
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0152" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11331")-70333
m_ea = Err.Number
Err.Clear
m_b = CLng(70449)-70333
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0152" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e1a")
m_ea = Err.Number
Err.Clear
m_b = 85530
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0153" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e1a")-85481
m_ea = Err.Number
Err.Clear
m_b = 85530-85481
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0153" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H14e1a")-85481
m_ea = Err.Number
Err.Clear
m_b = CLng(85530)-85481
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0153" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H265b")
m_ea = Err.Number
Err.Clear
m_b = 9819
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0154" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9707+CLng("&H265b")
m_ea = Err.Number
Err.Clear
m_b = -9707+9819
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0154" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -9707+CLng("&H265b")
m_ea = Err.Number
Err.Clear
m_b = -9707+CLng(9819)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0154" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H3560")
m_ea = Err.Number
Err.Clear
m_b = 13664
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0155" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 710528/CLng("&H3560")
m_ea = Err.Number
Err.Clear
m_b = 710528/13664
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0155" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 710528/CLng("&H3560")
m_ea = Err.Number
Err.Clear
m_b = 710528/CLng(13664)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0155" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2027")
m_ea = Err.Number
Err.Clear
m_b = 8231
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0156" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2027")-8194
m_ea = Err.Number
Err.Clear
m_b = 8231-8194
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0156" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2027")-8194
m_ea = Err.Number
Err.Clear
m_b = CLng(8231)-8194
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0156" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hce8a")
m_ea = Err.Number
Err.Clear
m_b = 52874
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0157" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52758+CLng("&Hce8a")
m_ea = Err.Number
Err.Clear
m_b = -52758+52874
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0157" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -52758+CLng("&Hce8a")
m_ea = Err.Number
Err.Clear
m_b = -52758+CLng(52874)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0157" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hae0e")
m_ea = Err.Number
Err.Clear
m_b = 44558
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0158" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -44446+CLng("&Hae0e")
m_ea = Err.Number
Err.Clear
m_b = -44446+44558
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0158" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -44446+CLng("&Hae0e")
m_ea = Err.Number
Err.Clear
m_b = -44446+CLng(44558)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0158" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc0c2")
m_ea = Err.Number
Err.Clear
m_b = 49346
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0159" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc0c2")-49240
m_ea = Err.Number
Err.Clear
m_b = 49346-49240
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0159" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc0c2")-49240
m_ea = Err.Number
Err.Clear
m_b = CLng(49346)-49240
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0159" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8765")
m_ea = Err.Number
Err.Clear
m_b = 34661
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0160" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3743388/CLng("&H8765")
m_ea = Err.Number
Err.Clear
m_b = 3743388/34661
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0160" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3743388/CLng("&H8765")
m_ea = Err.Number
Err.Clear
m_b = 3743388/CLng(34661)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0160" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hec98")
m_ea = Err.Number
Err.Clear
m_b = 60568
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0161" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -60467+CLng("&Hec98")
m_ea = Err.Number
Err.Clear
m_b = -60467+60568
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0161" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -60467+CLng("&Hec98")
m_ea = Err.Number
Err.Clear
m_b = -60467+CLng(60568)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0161" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb45f")
m_ea = Err.Number
Err.Clear
m_b = 46175
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0162" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb45f")-46165
m_ea = Err.Number
Err.Clear
m_b = 46175-46165
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0162" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hb45f")-46165
m_ea = Err.Number
Err.Clear
m_b = CLng(46175)-46165
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0162" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1634a")
m_ea = Err.Number
Err.Clear
m_b = 90954
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0163" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1634a")-90871
m_ea = Err.Number
Err.Clear
m_b = 90954-90871
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0163" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1634a")-90871
m_ea = Err.Number
Err.Clear
m_b = CLng(90954)-90871
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0163" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H146fe")
m_ea = Err.Number
Err.Clear
m_b = 83710
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0164" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83664+CLng("&H146fe")
m_ea = Err.Number
Err.Clear
m_b = -83664+83710
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0164" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -83664+CLng("&H146fe")
m_ea = Err.Number
Err.Clear
m_b = -83664+CLng(83710)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0164" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15961")
m_ea = Err.Number
Err.Clear
m_b = 88417
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0165" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15961")-88318
m_ea = Err.Number
Err.Clear
m_b = 88417-88318
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0165" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H15961")-88318
m_ea = Err.Number
Err.Clear
m_b = CLng(88417)-88318
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0165" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H10569")
m_ea = Err.Number
Err.Clear
m_b = 66921
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0166" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2542998/CLng("&H10569")
m_ea = Err.Number
Err.Clear
m_b = 2542998/66921
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0166" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 2542998/CLng("&H10569")
m_ea = Err.Number
Err.Clear
m_b = 2542998/CLng(66921)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0166" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H8c04")
m_ea = Err.Number
Err.Clear
m_b = 35844
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0167" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -35810+CLng("&H8c04")
m_ea = Err.Number
Err.Clear
m_b = -35810+35844
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0167" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -35810+CLng("&H8c04")
m_ea = Err.Number
Err.Clear
m_b = -35810+CLng(35844)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0167" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H106e3")
m_ea = Err.Number
Err.Clear
m_b = 67299
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0168" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H106e3")-67267
m_ea = Err.Number
Err.Clear
m_b = 67299-67267
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0168" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H106e3")-67267
m_ea = Err.Number
Err.Clear
m_b = CLng(67299)-67267
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0168" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H7289")
m_ea = Err.Number
Err.Clear
m_b = 29321
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0169" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29220+CLng("&H7289")
m_ea = Err.Number
Err.Clear
m_b = -29220+29321
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0169" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -29220+CLng("&H7289")
m_ea = Err.Number
Err.Clear
m_b = -29220+CLng(29321)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0169" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H42c0")
m_ea = Err.Number
Err.Clear
m_b = 17088
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0170" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H42c0")-17005
m_ea = Err.Number
Err.Clear
m_b = 17088-17005
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0170" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H42c0")-17005
m_ea = Err.Number
Err.Clear
m_b = CLng(17088)-17005
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0170" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18329")
m_ea = Err.Number
Err.Clear
m_b = 99113
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0171" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18329")-99014
m_ea = Err.Number
Err.Clear
m_b = 99113-99014
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0171" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H18329")-99014
m_ea = Err.Number
Err.Clear
m_b = CLng(99113)-99014
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0171" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bd2")
m_ea = Err.Number
Err.Clear
m_b = 72658
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0172" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bd2")-72606
m_ea = Err.Number
Err.Clear
m_b = 72658-72606
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0172" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H11bd2")-72606
m_ea = Err.Number
Err.Clear
m_b = CLng(72658)-72606
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0172" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H10395")
m_ea = Err.Number
Err.Clear
m_b = 66453
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0173" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4851069/CLng("&H10395")
m_ea = Err.Number
Err.Clear
m_b = 4851069/66453
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0173" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 4851069/CLng("&H10395")
m_ea = Err.Number
Err.Clear
m_b = 4851069/CLng(66453)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0173" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Hc4b8")
m_ea = Err.Number
Err.Clear
m_b = 50360
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0174" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50249+CLng("&Hc4b8")
m_ea = Err.Number
Err.Clear
m_b = -50249+50360
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0174" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -50249+CLng("&Hc4b8")
m_ea = Err.Number
Err.Clear
m_b = -50249+CLng(50360)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0174" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H7adc")
m_ea = Err.Number
Err.Clear
m_b = 31452
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0175" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3113748/CLng("&H7adc")
m_ea = Err.Number
Err.Clear
m_b = 3113748/31452
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0175" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3113748/CLng("&H7adc")
m_ea = Err.Number
Err.Clear
m_b = 3113748/CLng(31452)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0175" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H12748")
m_ea = Err.Number
Err.Clear
m_b = 75592
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0176" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3326048/CLng("&H12748")
m_ea = Err.Number
Err.Clear
m_b = 3326048/75592
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0176" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 3326048/CLng("&H12748")
m_ea = Err.Number
Err.Clear
m_b = 3326048/CLng(75592)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0176" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&Ha337")
m_ea = Err.Number
Err.Clear
m_b = 41783
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0177" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -41736+CLng("&Ha337")
m_ea = Err.Number
Err.Clear
m_b = -41736+41783
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0177" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -41736+CLng("&Ha337")
m_ea = Err.Number
Err.Clear
m_b = -41736+CLng(41783)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0177" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H20c4")
m_ea = Err.Number
Err.Clear
m_b = 8388
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0178" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8354+CLng("&H20c4")
m_ea = Err.Number
Err.Clear
m_b = -8354+8388
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0178" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -8354+CLng("&H20c4")
m_ea = Err.Number
Err.Clear
m_b = -8354+CLng(8388)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0178" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H1188a")
m_ea = Err.Number
Err.Clear
m_b = 71818
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0179" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71702+CLng("&H1188a")
m_ea = Err.Number
Err.Clear
m_b = -71702+71818
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0179" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = -71702+CLng("&H1188a")
m_ea = Err.Number
Err.Clear
m_b = -71702+CLng(71818)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0179" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = CLng("&H2a0e")
m_ea = Err.Number
Err.Clear
m_b = 10766
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "i0180" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1119664/CLng("&H2a0e")
m_ea = Err.Number
Err.Clear
m_b = 1119664/10766
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "p0180" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
Err.Clear
m_a = Empty
m_b = Empty
m_a = 1119664/CLng("&H2a0e")
m_ea = Err.Number
Err.Clear
m_b = 1119664/CLng(10766)
m_eb = Err.Number
Err.Clear
WScript.Echo "R" & vbTab & "t0180" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)
