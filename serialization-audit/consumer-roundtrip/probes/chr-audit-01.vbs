Option Explicit
Dim a, b, e1, e2, same
Call SetLocale(1033)
WScript.Echo "ENV" & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion & vbTab & GetLocale()
On Error Resume Next
Err.Clear
a = Chr(CLng("&H42c0")-17005)
e1 = Err.Number
Err.Clear
b = Chr(CLng(17088)-17005)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "00c1a11ab8837e29c451" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-10992+CLng("&H2b3d"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(77))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "00f886768990c5e18c7c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H58e9")-22644)
e1 = Err.Number
Err.Clear
b = Chr(117)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "011c91764d2774cd4d70" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hd266")-53830)
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "02a8707e712b1e2c80c0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9707+CLng("&H265b"))
e1 = Err.Number
Err.Clear
b = Chr(-9707+CLng(9819))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "02c0cfba0cd9930ccfa3" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-45147+CLng("&Hb0c0"))
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "0383a59709786962997a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29220+CLng("&H7289"))
e1 = Err.Number
Err.Clear
b = Chr(-29220+CLng(29321))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "04de0d6eef364c36c2eb" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-50839+CLng("&Hc6c8"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(49))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "06fea3a7be8c5c4d04b8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29389+CLng("&H72fb"))
e1 = Err.Number
Err.Clear
b = Chr(-29389+CLng(29435))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "08133fff7472e6e75951" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-4461+CLng("&H11cf"))
e1 = Err.Number
Err.Clear
b = Chr(-4461+CLng(4559))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "09d3d22fd472bb245ff0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-7378+CLng("&H1d19"))
e1 = Err.Number
Err.Clear
b = Chr(71)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "09ed9ace148ce12f1719" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1f93")-7984)
e1 = Err.Number
Err.Clear
b = Chr(8083-7984)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "0a848ab8851fadf83004" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(51+CLng("&H2e"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "0c7b02635485dd68f048" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9707+CLng("&H265b"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "0d3a7c6cc943c60da7d2" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5175")-20748)
e1 = Err.Number
Err.Clear
b = Chr(105)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "0f7d3091c29bc79b3482" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-69445+CLng("&H10fa6"))
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "109dcb9e0e74673fa7a0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(781551/CLng("&H5283"))
e1 = Err.Number
Err.Clear
b = Chr(781551/CLng(21123))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "11e363440fadd712e756" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-13751+CLng("&H360e"))
e1 = Err.Number
Err.Clear
b = Chr(-13751+13838)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "13215b6f6784d380b526" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-41736+CLng("&Ha337"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(47))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "14e4c61b81eb761f03a1" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-14518+CLng("&H391a"))
e1 = Err.Number
Err.Clear
b = Chr(-14518+14618)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "15172b16b4ee4f310bdf" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H8c5a")-35890)
e1 = Err.Number
Err.Clear
b = Chr(40)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "162fdb56978069324c7e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(707958/CLng("&H18ea"))
e1 = Err.Number
Err.Clear
b = Chr(707958/CLng(6378))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "168d5acf7e38fcd87953" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(427360/CLng("&H342b"))
e1 = Err.Number
Err.Clear
b = Chr(427360/13355)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "16e8674193027fa81869" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-94074+CLng("&H16fde"))
e1 = Err.Number
Err.Clear
b = Chr(100)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "16ec4963d73c7c867032" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29220+CLng("&H7289"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "174146b171ff09d1f0c1" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-7378+CLng("&H1d19"))
e1 = Err.Number
Err.Clear
b = Chr(-7378+7449)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "198b994c26e1f03cc6b5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H8180")-33051)
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1a8b3d343e980cb7e13a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H18329")-99014)
e1 = Err.Number
Err.Clear
b = Chr(99)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1a8e9bc290eb2f7280c2" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-44446+CLng("&Hae0e"))
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1b99f5a836751b585c85" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-52161+CLng("&Hcbf2"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(49))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1c0e4edf7c0535243460" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H33f7")-13232)
e1 = Err.Number
Err.Clear
b = Chr(71)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1c18c3b4505520ec5120" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5cf5")-23745)
e1 = Err.Number
Err.Clear
b = Chr(52)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1cb200c5df30b05a01f6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1181945/CLng("&H2f99"))
e1 = Err.Number
Err.Clear
b = Chr(1181945/CLng(12185))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1cd166097f4df7688edb" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H78fb")-30934)
e1 = Err.Number
Err.Clear
b = Chr(CLng(30971)-30934)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1cee6c291b70e3267a65" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H668")-1590)
e1 = Err.Number
Err.Clear
b = Chr(50)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1d0d0c8b25938f718a97" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-71196+CLng("&H1163c"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1d2e638af99cd6016027" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-13751+CLng("&H360e"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(87))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1e0649c66db9cacc5cdd" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1078365/CLng("&H71d9"))
e1 = Err.Number
Err.Clear
b = Chr(1078365/CLng(29145))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1e0c69895ebc3c3071c1" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H3249")-12761)
e1 = Err.Number
Err.Clear
b = Chr(CLng(12873)-12761)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1e93dcf7d85fb043e7d6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29745+CLng("&H74aa"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(121))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1ed8fc214d721b7d5eac" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-94074+CLng("&H16fde"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(100))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1f7516015542523f164e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H78fb")-30934)
e1 = Err.Number
Err.Clear
b = Chr(30971-30934)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "1fadb37c1d16802e2085" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29220+CLng("&H7289"))
e1 = Err.Number
Err.Clear
b = Chr(-29220+29321)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "203b1cc3ed47c03bcc35" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-34204+CLng("&H85d9"))
e1 = Err.Number
Err.Clear
b = Chr(61)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2077b18cdaf07eee8766" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-79717+CLng("&H137d8"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(115))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "21263d8b7152eb0ea1e0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-50249+CLng("&Hc4b8"))
e1 = Err.Number
Err.Clear
b = Chr(111)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "214f83d27dd63d91b9be" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-87093+CLng("&H1545a"))
e1 = Err.Number
Err.Clear
b = Chr(37)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "218151ec6910704449f5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-10992+CLng("&H2b3d"))
e1 = Err.Number
Err.Clear
b = Chr(77)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2256ccbfd3a6ea1c909f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6463")-25598)
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "245653eb2d00e54d9321" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-14518+CLng("&H391a"))
e1 = Err.Number
Err.Clear
b = Chr(-14518+CLng(14618))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2462fcfd6b11be4f85b4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H11331")-70333)
e1 = Err.Number
Err.Clear
b = Chr(116)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "24e738c2a36018ca43ed" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2c73")-11268)
e1 = Err.Number
Err.Clear
b = Chr(CLng(11379)-11268)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "24fd2879e46fe329343b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1695992/CLng("&H4198"))
e1 = Err.Number
Err.Clear
b = Chr(1695992/16792)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "25d62a46259919df0420" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H3d2d")-15624)
e1 = Err.Number
Err.Clear
b = Chr(CLng(15661)-15624)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "279195267335169e9fb6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H9586")-38205)
e1 = Err.Number
Err.Clear
b = Chr(73)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "292728a2e0a532fa69e9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9613+CLng("&H25ee"))
e1 = Err.Number
Err.Clear
b = Chr(-9613+9710)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2ab3df55b1f4a622570a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H3249")-12761)
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2c413ff819c90940dd7b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6824")-26614)
e1 = Err.Number
Err.Clear
b = Chr(CLng(26660)-26614)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2c87f34c16481f3831db" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-45147+CLng("&Hb0c0"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2ca4810f861eb31c19ed" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6824")-26614)
e1 = Err.Number
Err.Clear
b = Chr(46)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2d692dceb0f706b2959a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-1278+CLng("&H576"))
e1 = Err.Number
Err.Clear
b = Chr(-1278+1398)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2e35ea65eabe80b7b639" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1218232/CLng("&H2906"))
e1 = Err.Number
Err.Clear
b = Chr(1218232/10502)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2e6a03eeed442ab61708" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-8354+CLng("&H20c4"))
e1 = Err.Number
Err.Clear
b = Chr(-8354+CLng(8388))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2e7b41c58256ef45a4d1" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H12d57")-77029)
e1 = Err.Number
Err.Clear
b = Chr(114)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2e98e98963956bbfa90d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H13159")-78090)
e1 = Err.Number
Err.Clear
b = Chr(CLng(79))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2f2fddb0e4857ac59a23" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hb45f")-46165)
e1 = Err.Number
Err.Clear
b = Chr(10)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "2fecbb52a40e0252b150" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-76798+CLng("&H12c70"))
e1 = Err.Number
Err.Clear
b = Chr(114)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "310aa01f2cddf07fede2" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-50839+CLng("&Hc6c8"))
e1 = Err.Number
Err.Clear
b = Chr(49)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "31a009746b43daf73407" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-46414+CLng("&Hb5b6"))
e1 = Err.Number
Err.Clear
b = Chr(104)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "32ae489abd601c9b74ca" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29220+CLng("&H7289"))
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "32c39de8810821d427f4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H134f4")-79060)
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "331a47dc8445d6500185" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H53e8")-21430)
e1 = Err.Number
Err.Clear
b = Chr(50)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3396ca3ed578d8331c08" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-8620+CLng("&H2218"))
e1 = Err.Number
Err.Clear
b = Chr(108)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "33db7a3db3e4c712484e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H33f7")-13232)
e1 = Err.Number
Err.Clear
b = Chr(CLng(71))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "344d1725ca94c93ed802" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5003")-20371)
e1 = Err.Number
Err.Clear
b = Chr(20483-20371)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "34728878909ee1b7281e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H9586")-38205)
e1 = Err.Number
Err.Clear
b = Chr(CLng(73))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "34cd67c5b565cfc97af5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H42c0")-17005)
e1 = Err.Number
Err.Clear
b = Chr(83)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "34d7c1d31e0ebb47a8c2" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-44446+CLng("&Hae0e"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "35232cfd291dbfc727fe" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-4461+CLng("&H11cf"))
e1 = Err.Number
Err.Clear
b = Chr(-4461+4559)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "354eeffe8279edd73498" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-81502+CLng("&H13ec9"))
e1 = Err.Number
Err.Clear
b = Chr(107)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "358ffab16cebefaaee88" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H4a96")-18973)
e1 = Err.Number
Err.Clear
b = Chr(121)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "35cc054bdc36938ed560" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H9a19")-39411)
e1 = Err.Number
Err.Clear
b = Chr(CLng(38))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "38d6910d36442bab61b4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-84598+CLng("&H14aea"))
e1 = Err.Number
Err.Clear
b = Chr(116)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "390a6bd49df64caee3d8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-60467+CLng("&Hec98"))
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "39b72d53b648b500ad48" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hc0c2")-49240)
e1 = Err.Number
Err.Clear
b = Chr(106)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3a3a6d904fe7c3d07d7f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-71702+CLng("&H1188a"))
e1 = Err.Number
Err.Clear
b = Chr(116)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3ac7994ce2e27a39c396" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1409958/CLng("&H37a2"))
e1 = Err.Number
Err.Clear
b = Chr(1409958/14242)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3b973f56e93c0291cd32" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H11953")-71927)
e1 = Err.Number
Err.Clear
b = Chr(CLng(92))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3dcb1ecd9cf251df68aa" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29389+CLng("&H72fb"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(46))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3e221ecd1e391cc9ca96" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-8354+CLng("&H20c4"))
e1 = Err.Number
Err.Clear
b = Chr(34)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3e654f6bfa55ccc6a939" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-50442+CLng("&Hc57a"))
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3e85e2928f9c42465c09" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-796+CLng("&H363"))
e1 = Err.Number
Err.Clear
b = Chr(-796+CLng(867))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3ee2d953aaeb9e8a6ee3" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-50249+CLng("&Hc4b8"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(111))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3f82bb2844d1b860731b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(2032524/CLng("&H4e9c"))
e1 = Err.Number
Err.Clear
b = Chr(2032524/CLng(20124))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3fa593be6ca84cd30a5e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H60b5")-24725)
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "3fcfc5de6e54f169c780" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-68079+CLng("&H10a1d"))
e1 = Err.Number
Err.Clear
b = Chr(46)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "40717714e196a9906835" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-8620+CLng("&H2218"))
e1 = Err.Number
Err.Clear
b = Chr(-8620+8728)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4085af312df858904642" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H4a96")-18973)
e1 = Err.Number
Err.Clear
b = Chr(19094-18973)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "42349ace8fb887d3636c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-97398+CLng("&H17caa"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(52))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4327acc5dcdad5778444" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1845a")-99314)
e1 = Err.Number
Err.Clear
b = Chr(CLng(104))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "43a09c0335be23039e94" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H134f4")-79060)
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "43e075d4d2a7f87cf274" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2c73")-11268)
e1 = Err.Number
Err.Clear
b = Chr(11379-11268)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "448167950bccf3799f11" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H4a96")-18973)
e1 = Err.Number
Err.Clear
b = Chr(CLng(19094)-18973)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "44909b28dc856650874d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6463")-25598)
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "44cf5c416a43b28f04fd" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2b2")-640)
e1 = Err.Number
Err.Clear
b = Chr(CLng(690)-640)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "45021c3ba113d7f55793" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hde47")-56866)
e1 = Err.Number
Err.Clear
b = Chr(37)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "456ff582ac9d105d59d6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6824")-26614)
e1 = Err.Number
Err.Clear
b = Chr(26660-26614)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "457fdf4d5704fdf3c623" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(315146/CLng("&H1ac3"))
e1 = Err.Number
Err.Clear
b = Chr(315146/6851)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "45b318adee8c6483116b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H17392")-95073)
e1 = Err.Number
Err.Clear
b = Chr(CLng(49))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "474f27ef5abeb998218c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9707+CLng("&H265b"))
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4808fee5a4e6c4a90d5e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H3249")-12761)
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "48e9df1394a3f747ec82" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1799e")-96549)
e1 = Err.Number
Err.Clear
b = Chr(121)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "49351fc10acdcd2e8b1c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-37383+CLng("&H9279"))
e1 = Err.Number
Err.Clear
b = Chr(114)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "49de636147be3458e349" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H99c0")-39252)
e1 = Err.Number
Err.Clear
b = Chr(CLng(108))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4bb7a127c0f9b440db28" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-10992+CLng("&H2b3d"))
e1 = Err.Number
Err.Clear
b = Chr(-10992+11069)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4c39f9482dbf482dfa46" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H8864")-34829)
e1 = Err.Number
Err.Clear
b = Chr(CLng(87))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4c55cd8d01b2dbe07245" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-14813+CLng("&H39fd"))
e1 = Err.Number
Err.Clear
b = Chr(-14813+CLng(14845))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4c5a03d073adb7d803ee" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H60b5")-24725)
e1 = Err.Number
Err.Clear
b = Chr(CLng(24757)-24725)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4d1fe65bab75c6285620" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H3d2d")-15624)
e1 = Err.Number
Err.Clear
b = Chr(37)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "4d66f66ad517d2f48925" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-94957+CLng("&H17357"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(106))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "50026460107858115b4e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1119664/CLng("&H2a0e"))
e1 = Err.Number
Err.Clear
b = Chr(1119664/10766)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "50e240cf99352ccdf807" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-18056+CLng("&H46ea"))
e1 = Err.Number
Err.Clear
b = Chr(-18056+18154)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5168519d64dbf83a6fa4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1695992/CLng("&H4198"))
e1 = Err.Number
Err.Clear
b = Chr(1695992/CLng(16792))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "518923be4fdf8d29fe17" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-1278+CLng("&H576"))
e1 = Err.Number
Err.Clear
b = Chr(120)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "526d11c7d68156a85a57" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-14813+CLng("&H39fd"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "52e218298b696b35bbe4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-4461+CLng("&H11cf"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(98))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "535a06fd165b95037dde" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H94ca")-38058)
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5509336908987cd7ec9d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hc81c")-51120)
e1 = Err.Number
Err.Clear
b = Chr(108)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "55c6b00eb38e57cdbbd0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-796+CLng("&H363"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(71))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "56c1be8c2cc93bf5e972" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H8180")-33051)
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "570d5eb1fbf6d2f1ccd4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-34496+CLng("&H8734"))
e1 = Err.Number
Err.Clear
b = Chr(116)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "57a2583cbabd3c1be3c2" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5003")-20371)
e1 = Err.Number
Err.Clear
b = Chr(CLng(20483)-20371)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "57d18e1fc50cd95f7633" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1078365/CLng("&H71d9"))
e1 = Err.Number
Err.Clear
b = Chr(1078365/29145)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "587e0f92eb5a02965418" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-13751+CLng("&H360e"))
e1 = Err.Number
Err.Clear
b = Chr(-13751+CLng(13838))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "588cdc16a766244cbbbb" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-91279+CLng("&H164af"))
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "588f86259c39d6ae0a54" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-34496+CLng("&H871c"))
e1 = Err.Number
Err.Clear
b = Chr(92)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5904783d3d405c0870f5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-68079+CLng("&H10a1d"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(46))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5a6ff73bc5f971162d35" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6839")-26580)
e1 = Err.Number
Err.Clear
b = Chr(CLng(26681)-26580)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5ab1d86f3148a2c44fc5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-18056+CLng("&H46ea"))
e1 = Err.Number
Err.Clear
b = Chr(-18056+CLng(18154))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5aca653b628866727e6f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-34496+CLng("&H871c"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(92))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5b21be08f392c33c90f8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1845a")-99314)
e1 = Err.Number
Err.Clear
b = Chr(104)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5cef2b848d10b630e0c9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H15ee4")-89736)
e1 = Err.Number
Err.Clear
b = Chr(92)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5e62f10d854c766017df" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5175")-20748)
e1 = Err.Number
Err.Clear
b = Chr(CLng(20853)-20748)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5e6fe9a7759427f04589" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H13068")-77891)
e1 = Err.Number
Err.Clear
b = Chr(37)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "5f75237f2006746b4b4c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-82421+CLng("&H14223"))
e1 = Err.Number
Err.Clear
b = Chr(46)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6056492dd1f89eb0af06" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-4461+CLng("&H11cf"))
e1 = Err.Number
Err.Clear
b = Chr(98)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "60e5d07502d3e6364017" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1409958/CLng("&H37a2"))
e1 = Err.Number
Err.Clear
b = Chr(1409958/CLng(14242))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "611def33c99762fd9242" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6463")-25598)
e1 = Err.Number
Err.Clear
b = Chr(25699-25598)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6154ee976aed3e1cc35c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-18056+CLng("&H46ea"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(98))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "61d626f228a857685f4f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Ha4c1")-42078)
e1 = Err.Number
Err.Clear
b = Chr(99)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "61fbb2570d589cd1bc23" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hde47")-56866)
e1 = Err.Number
Err.Clear
b = Chr(CLng(37))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6238d37b01cf4e73de20" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(792899/CLng("&H2551"))
e1 = Err.Number
Err.Clear
b = Chr(792899/CLng(9553))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "62759f67acbec1b23d5a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2c73")-11268)
e1 = Err.Number
Err.Clear
b = Chr(CLng(111))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "63815fc483022881ab21" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5cf5")-23745)
e1 = Err.Number
Err.Clear
b = Chr(23797-23745)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "63be8485c28bda5ecebd" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9035+CLng("&H239e"))
e1 = Err.Number
Err.Clear
b = Chr(-9035+9118)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "63d884a936cd56df269f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-24246+CLng("&H5f23"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(109))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "64bc308e60cad3807531" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9035+CLng("&H239e"))
e1 = Err.Number
Err.Clear
b = Chr(83)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6514b77cc8a2ed72f27c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-91279+CLng("&H164af"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "66a20dda7135df432cb7" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(334544/CLng("&Hb44"))
e1 = Err.Number
Err.Clear
b = Chr(334544/2884)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "66b28e3a7a4e2eeb27de" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H12e9e")-77373)
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "67463022ecfbd7626e71" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-41736+CLng("&Ha337"))
e1 = Err.Number
Err.Clear
b = Chr(47)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "68e6f5c86e6066bbfba6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-1232+CLng("&H540"))
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6933185c2a258ba9c5b0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-46840+CLng("&Hb759"))
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "69387d01e7ff1204ff80" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H58e9")-22644)
e1 = Err.Number
Err.Clear
b = Chr(22761-22644)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6a23b36ffb3942157287" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H15961")-88318)
e1 = Err.Number
Err.Clear
b = Chr(99)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6a7494327abb12d975f8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-74663+CLng("&H12417"))
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6b079f94bf3956085bef" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(914528/CLng("&H6fa3"))
e1 = Err.Number
Err.Clear
b = Chr(914528/28579)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6ba22f9b6b65f7ca2374" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(914528/CLng("&H6fa3"))
e1 = Err.Number
Err.Clear
b = Chr(914528/CLng(28579))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6c127de54c0b59ea8819" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5175")-20748)
e1 = Err.Number
Err.Clear
b = Chr(CLng(105))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6c1bca8e484ab95fcba8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9707+CLng("&H265b"))
e1 = Err.Number
Err.Clear
b = Chr(-9707+9819)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6c834f498be37c1d10a3" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-81512+CLng("&H13ecd"))
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6db06efcedcd7124959a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H36d")-765)
e1 = Err.Number
Err.Clear
b = Chr(877-765)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6e2397d412afef5d0369" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H13068")-77891)
e1 = Err.Number
Err.Clear
b = Chr(CLng(37))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6ee070eb2b1916d4b3b1" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hd884")-55376)
e1 = Err.Number
Err.Clear
b = Chr(CLng(52))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "6f31fc1b92df0220dd5d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H127a2")-75570)
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "70e0128796420cc50074" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-10076+CLng("&H27bd"))
e1 = Err.Number
Err.Clear
b = Chr(-10076+10173)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "714b97418395bf13a43b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-19271+CLng("&H4bb7"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "714fe7cd18371ee823d8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H127a2")-75570)
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "73b1913068add4603863" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-14813+CLng("&H39fd"))
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "74dbccc2b68d89f987b5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&He499")-58401)
e1 = Err.Number
Err.Clear
b = Chr(120)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "753bf4b22c833b615888" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-19271+CLng("&H4bb7"))
e1 = Err.Number
Err.Clear
b = Chr(-19271+19383)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "75caa0149d5857883cf8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2b2")-640)
e1 = Err.Number
Err.Clear
b = Chr(CLng(50))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "75f18bc95a337df618be" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H36d")-765)
e1 = Err.Number
Err.Clear
b = Chr(CLng(877)-765)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "769a955f737395f1e418" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H12e9e")-77373)
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "77a0006e571f421a2d97" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(2032524/CLng("&H4e9c"))
e1 = Err.Number
Err.Clear
b = Chr(2032524/20124)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "781c04e8dd2c2003dab4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H148ad")-84033)
e1 = Err.Number
Err.Clear
b = Chr(108)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "786c149837eebae1a26a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H8864")-34829)
e1 = Err.Number
Err.Clear
b = Chr(87)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "78aa41dd6f15d08198c6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-35810+CLng("&H8c04"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(34))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "78e836bef2e8ee31e7df" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(707958/CLng("&H18ea"))
e1 = Err.Number
Err.Clear
b = Chr(707958/6378)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7bacc714d54c1ee4c2ce" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Ha4c1")-42078)
e1 = Err.Number
Err.Clear
b = Chr(CLng(99))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7bc1dca79a60e6e9f6f9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(46860/CLng("&H1aa"))
e1 = Err.Number
Err.Clear
b = Chr(46860/426)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7bd7f834aa342f553083" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6463")-25598)
e1 = Err.Number
Err.Clear
b = Chr(CLng(25699)-25598)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7c5873f08b2117dceff5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H938d")-37739)
e1 = Err.Number
Err.Clear
b = Chr(34)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7cbec408dd427dc4dba1" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hd5f3")-54689)
e1 = Err.Number
Err.Clear
b = Chr(82)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7cd164bc30a1f8b16a25" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H17799")-96056)
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7cd69a980d13c4021ab6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H4a96")-18973)
e1 = Err.Number
Err.Clear
b = Chr(CLng(121))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7cf7274db3a8363d29c9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-69602+CLng("&H11043"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7e15139732669f055a86" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-84598+CLng("&H14aea"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(116))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "7e2a5076ec2be691fe7b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-61833+CLng("&Hf1ee"))
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "80af2a0bdceb86b54756" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1799e")-96549)
e1 = Err.Number
Err.Clear
b = Chr(CLng(121))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "80bf24da0e71cf05e3ba" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-87093+CLng("&H1545a"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(37))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "80dfd67a8dc9b581d255" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-55402+CLng("&Hd8b7"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(77))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "811307839d4e7b4a2649" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H93b0")-37731)
e1 = Err.Number
Err.Clear
b = Chr(77)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "815d6c357e96ed3cda56" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29745+CLng("&H74aa"))
e1 = Err.Number
Err.Clear
b = Chr(121)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8194b669faf5f5b2ba32" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H99c0")-39252)
e1 = Err.Number
Err.Clear
b = Chr(108)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "81e024aa265f936b288e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H11331")-70333)
e1 = Err.Number
Err.Clear
b = Chr(CLng(116))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "823f48a91e29c433c8a9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H122f3")-74442)
e1 = Err.Number
Err.Clear
b = Chr(CLng(41))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "825f0d2b01c6126883d2" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-75335+CLng("&H126b6"))
e1 = Err.Number
Err.Clear
b = Chr(111)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "82812d52e6501a0a0e07" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-61833+CLng("&Hf1ee"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "829a22cf06759a362cc6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-76798+CLng("&H12c70"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(114))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "831dad47971e110a81b8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hd884")-55376)
e1 = Err.Number
Err.Clear
b = Chr(52)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "83898956b31e8d27149b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-52758+CLng("&Hce8a"))
e1 = Err.Number
Err.Clear
b = Chr(116)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "849e6258e2e539092ee6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1634a")-90871)
e1 = Err.Number
Err.Clear
b = Chr(CLng(83))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "852b98c565b644874498" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-83857+CLng("&H147c4"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(51))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "85a8e19804488c3cade8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-83664+CLng("&H146fe"))
e1 = Err.Number
Err.Clear
b = Chr(46)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "862b5e803e92cf4c00eb" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H58e9")-22644)
e1 = Err.Number
Err.Clear
b = Chr(CLng(22761)-22644)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "86a269ca1f539c383d98" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2b2")-640)
e1 = Err.Number
Err.Clear
b = Chr(50)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "87d293a9874a8ba170da" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5cf5")-23745)
e1 = Err.Number
Err.Clear
b = Chr(CLng(52))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "87fe73f62c8996398cf3" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6839")-26580)
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "88ee15419b8de7c011f8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-45293+CLng("&Hb10d"))
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "894e85201eda84d79d79" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H11953")-71927)
e1 = Err.Number
Err.Clear
b = Chr(92)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8bbbefe479e8e30eb10b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-8354+CLng("&H20c4"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(34))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8d375985bfbbf3bb5fe0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6839")-26580)
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8da1db4562aac002f1e1" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(51+CLng("&H2e"))
e1 = Err.Number
Err.Clear
b = Chr(51+CLng(46))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8dbdfc12d72df8dfbf8e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1119664/CLng("&H2a0e"))
e1 = Err.Number
Err.Clear
b = Chr(1119664/CLng(10766))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8e3e58944a39865659fb" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H15ee4")-89736)
e1 = Err.Number
Err.Clear
b = Chr(CLng(92))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8e9719a7cdbf4abc9bdb" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hd5f3")-54689)
e1 = Err.Number
Err.Clear
b = Chr(CLng(82))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8eccec2421a7b4d62c00" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-1232+CLng("&H540"))
e1 = Err.Number
Err.Clear
b = Chr(-1232+1344)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8ee22cc648116d7aed53" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H7543")-29919)
e1 = Err.Number
Err.Clear
b = Chr(30019-29919)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8ee467b73d7f0b564dd8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-75335+CLng("&H126b6"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(111))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "8faa5988ce0dbc600119" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Haa4f")-43547)
e1 = Err.Number
Err.Clear
b = Chr(52)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "910767dfa1cfd00baa1d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H14e1a")-85481)
e1 = Err.Number
Err.Clear
b = Chr(49)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "929e1621900639c0a290" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H53e8")-21430)
e1 = Err.Number
Err.Clear
b = Chr(21480-21430)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "92b5c458a2a0c41760c8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H9a19")-39411)
e1 = Err.Number
Err.Clear
b = Chr(38)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "9614015c7222a3f13b55" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H14e1a")-85481)
e1 = Err.Number
Err.Clear
b = Chr(CLng(49))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "96843342d09f1577d235" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H33f7")-13232)
e1 = Err.Number
Err.Clear
b = Chr(CLng(13303)-13232)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "979db3f5be11c9f3a039" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-94957+CLng("&H17357"))
e1 = Err.Number
Err.Clear
b = Chr(106)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "986e9b202f3c76da0559" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9035+CLng("&H239e"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(83))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "98dd37bb8b7f185b8fa7" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-14518+CLng("&H391a"))
e1 = Err.Number
Err.Clear
b = Chr(100)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "992ad6a6a98de2e88795" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H668")-1590)
e1 = Err.Number
Err.Clear
b = Chr(1640-1590)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "9a9a4c0aa68a7bc30451" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H42c0")-17005)
e1 = Err.Number
Err.Clear
b = Chr(17088-17005)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "9b090748ecad110e17a8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6839")-26580)
e1 = Err.Number
Err.Clear
b = Chr(26681-26580)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "9cbf6f6bd0a108286e8e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2027")-8194)
e1 = Err.Number
Err.Clear
b = Chr(CLng(37))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "9dac532fb96d949fa5e3" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hc184")-49440)
e1 = Err.Number
Err.Clear
b = Chr(CLng(100))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "9e944d49f3a3d2924b06" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(177086/CLng("&H70f"))
e1 = Err.Number
Err.Clear
b = Chr(177086/1807)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "9f883b80868348d79a5a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-52161+CLng("&Hcbf2"))
e1 = Err.Number
Err.Clear
b = Chr(49)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a015e1ebcead86af1c13" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-39041+CLng("&H98f5"))
e1 = Err.Number
Err.Clear
b = Chr(116)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a08ac5068dd9bb272179" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-1278+CLng("&H576"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(120))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a13261d295cd6ce4363f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-7378+CLng("&H1d19"))
e1 = Err.Number
Err.Clear
b = Chr(-7378+CLng(7449))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a16e92ff267a892bcaff" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29745+CLng("&H74aa"))
e1 = Err.Number
Err.Clear
b = Chr(-29745+CLng(29866))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a2dc39f76b41ff55ec58" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H15e28")-89531)
e1 = Err.Number
Err.Clear
b = Chr(109)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a595d50971b89f5e43db" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2027")-8194)
e1 = Err.Number
Err.Clear
b = Chr(37)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a5cfa671ac6387bf7f73" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-83857+CLng("&H147c4"))
e1 = Err.Number
Err.Clear
b = Chr(51)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a6795cd97c2f06930e68" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1f93")-7984)
e1 = Err.Number
Err.Clear
b = Chr(99)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a6a38f269f1b07a9249d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H18329")-99014)
e1 = Err.Number
Err.Clear
b = Chr(CLng(99))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a6d8e91189423882a8c2" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-35810+CLng("&H8c04"))
e1 = Err.Number
Err.Clear
b = Chr(34)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a7969463f67e70264cde" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-34496+CLng("&H8734"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(116))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a872553439063c0d8683" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H36d")-765)
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "a91a796be25eacc0d2f9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29389+CLng("&H72fb"))
e1 = Err.Number
Err.Clear
b = Chr(46)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "aa176a49f5e0b9398b89" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(334544/CLng("&Hb44"))
e1 = Err.Number
Err.Clear
b = Chr(334544/CLng(2884))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "aa826bcafe3e9e22a99f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H78fb")-30934)
e1 = Err.Number
Err.Clear
b = Chr(37)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ac4bdd74b01be313c3cf" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H106e3")-67267)
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "aca58e6a5d4a3ed4e2cb" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-1232+CLng("&H540"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "acdf259a8d66688f2fc8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5cf5")-23745)
e1 = Err.Number
Err.Clear
b = Chr(CLng(23797)-23745)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ad41114fc2397f82b2c8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H3d2d")-15624)
e1 = Err.Number
Err.Clear
b = Chr(CLng(37))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "adced24118bf9125804a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-69602+CLng("&H11043"))
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ae44a7c1ccf41619d17d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-52758+CLng("&Hce8a"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(116))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ae9c5a14f337425151f0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-94361+CLng("&H170b9"))
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "af097823f22fe5bbe1d7" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(177086/CLng("&H70f"))
e1 = Err.Number
Err.Clear
b = Chr(177086/CLng(1807))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "afb07da000fec5f47d6e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-47420+CLng("&Hb96a"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(46))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b00ed5093e2227adff94" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5175")-20748)
e1 = Err.Number
Err.Clear
b = Chr(20853-20748)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b03f3241422ee0eb9243" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-60467+CLng("&Hec98"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b0408c0c4717901ba9e9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(51+CLng("&H2e"))
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b1a5cf7afeca44ba57f0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5003")-20371)
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b2fe644665510cbbdf33" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-97398+CLng("&H17caa"))
e1 = Err.Number
Err.Clear
b = Chr(52)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b35a91f3cf7646b24add" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H122f3")-74442)
e1 = Err.Number
Err.Clear
b = Chr(41)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b411bccfbd36fee8bed4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(2833712/CLng("&H62d5"))
e1 = Err.Number
Err.Clear
b = Chr(2833712/25301)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b472a599a7cc411307bb" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(3113748/CLng("&H7adc"))
e1 = Err.Number
Err.Clear
b = Chr(3113748/CLng(31452))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b47c269651c29877a2fe" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-81512+CLng("&H13ecd"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b484d5bb3db72673e100" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-8620+CLng("&H2218"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(108))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b4c27cca61a43dea0aac" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1634a")-90871)
e1 = Err.Number
Err.Clear
b = Chr(83)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b5082f43eb1107489234" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-82421+CLng("&H14223"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(46))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b510389879afeb6fbd63" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9613+CLng("&H25ee"))
e1 = Err.Number
Err.Clear
b = Chr(-9613+CLng(9710))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b5b4ede57c1bf96e131a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-19271+CLng("&H4bb7"))
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b63e566b30cb7e724505" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(427360/CLng("&H342b"))
e1 = Err.Number
Err.Clear
b = Chr(427360/CLng(13355))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b6e375cfe8a0f99c242a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H106e3")-67267)
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b7226d5b8c45c9b33615" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(3113748/CLng("&H7adc"))
e1 = Err.Number
Err.Clear
b = Chr(3113748/31452)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b75247779de911256b19" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-34216+CLng("&H85db"))
e1 = Err.Number
Err.Clear
b = Chr(51)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b7aa3b0f581561e72957" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(781551/CLng("&H5283"))
e1 = Err.Number
Err.Clear
b = Chr(781551/21123)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b7d799faeb669ceddf82" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(315146/CLng("&H1ac3"))
e1 = Err.Number
Err.Clear
b = Chr(315146/CLng(6851))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "b9cd2a444e547b0e92ef" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-10076+CLng("&H27bd"))
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "bb140485c1706aa266fd" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-796+CLng("&H363"))
e1 = Err.Number
Err.Clear
b = Chr(-796+867)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "bb1a0e223baf77772bab" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-1278+CLng("&H576"))
e1 = Err.Number
Err.Clear
b = Chr(-1278+CLng(1398))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "bb4436ead3c4bc55a0d3" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2027")-8194)
e1 = Err.Number
Err.Clear
b = Chr(CLng(8231)-8194)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "bc6be818adda00811b63" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H938d")-37739)
e1 = Err.Number
Err.Clear
b = Chr(CLng(34))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "bd40b8faa4d1ee38cb7e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-39041+CLng("&H98f5"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(116))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "bdac40fd1792b769690f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H42c0")-17005)
e1 = Err.Number
Err.Clear
b = Chr(CLng(83))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "bdbb41a6ccc534023aa5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H17392")-95073)
e1 = Err.Number
Err.Clear
b = Chr(49)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "be26654fd137cf94de9f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H8c5a")-35890)
e1 = Err.Number
Err.Clear
b = Chr(CLng(40))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "bfa99a6960a50485c90f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hb45f")-46165)
e1 = Err.Number
Err.Clear
b = Chr(CLng(10))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "c119ce3591d4ad37977f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-1232+CLng("&H540"))
e1 = Err.Number
Err.Clear
b = Chr(-1232+CLng(1344))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "c2d318252792723bf523" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H6824")-26614)
e1 = Err.Number
Err.Clear
b = Chr(CLng(46))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "c30ffc5675a9ce1b35c9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-24246+CLng("&H5f23"))
e1 = Err.Number
Err.Clear
b = Chr(-24246+CLng(24355))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "c372ac8f0e41f9a5a97d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H7543")-29919)
e1 = Err.Number
Err.Clear
b = Chr(100)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "c470f5726b8ba76fcdef" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-18056+CLng("&H46ea"))
e1 = Err.Number
Err.Clear
b = Chr(98)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "c8983fcb35378548eb67" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-24246+CLng("&H5f23"))
e1 = Err.Number
Err.Clear
b = Chr(109)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "c9449d4a1ed516fce3d6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-71196+CLng("&H1163c"))
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cb10a62b66a6502ffe1f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hc184")-49440)
e1 = Err.Number
Err.Clear
b = Chr(100)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cb498755de70da3f9033" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-14813+CLng("&H39fd"))
e1 = Err.Number
Err.Clear
b = Chr(-14813+14845)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cb8a932a0e4adacd6d32" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H53e8")-21430)
e1 = Err.Number
Err.Clear
b = Chr(CLng(50))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cc196e3225773d7f6b4f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Haa4f")-43547)
e1 = Err.Number
Err.Clear
b = Chr(CLng(52))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cc6c0ebe68f69a2b8338" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-19271+CLng("&H4bb7"))
e1 = Err.Number
Err.Clear
b = Chr(-19271+CLng(19383))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cc988c6def2e4991ccaf" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H13d85")-81188)
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ccd3bc95acbe1699f5c0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H668")-1590)
e1 = Err.Number
Err.Clear
b = Chr(CLng(1640)-1590)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ccf26e599d3093c9e7dd" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-34204+CLng("&H85d9"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(61))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cd0135a0b5f830462f26" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-94361+CLng("&H170b9"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cd152106c1a4c08e4c54" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(792899/CLng("&H2551"))
e1 = Err.Number
Err.Clear
b = Chr(792899/9553)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cd93c4e18b3ca7bc1004" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1181945/CLng("&H2f99"))
e1 = Err.Number
Err.Clear
b = Chr(1181945/12185)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cdc8b9ddde3cf0ef5641" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-47420+CLng("&Hb96a"))
e1 = Err.Number
Err.Clear
b = Chr(46)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cf524cf9640f32a45a6d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H60b5")-24725)
e1 = Err.Number
Err.Clear
b = Chr(24757-24725)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cfe78b1c4884b15353e5" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hc0c2")-49240)
e1 = Err.Number
Err.Clear
b = Chr(CLng(106))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "cffe7b3615bf43828628" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H5003")-20371)
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d09dd99b259876fd0f6c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H16581")-91420)
e1 = Err.Number
Err.Clear
b = Chr(CLng(101))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d19555dbc0c0ef68f602" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-46840+CLng("&Hb759"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d2bf7ff1d15bfc66795b" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H3d2d")-15624)
e1 = Err.Number
Err.Clear
b = Chr(15661-15624)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d2fa3bb87698c6d24003" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-24246+CLng("&H5f23"))
e1 = Err.Number
Err.Clear
b = Chr(-24246+24355)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d4896208b68db97c7b9a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H13d85")-81188)
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d4d1c9e5be322fcca945" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H15961")-88318)
e1 = Err.Number
Err.Clear
b = Chr(CLng(99))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d51fcb2696b50f88cd9f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-7378+CLng("&H1d19"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(71))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d57f1c290754e785f6f8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H17799")-96056)
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d5de4cff524d7b192116" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(46860/CLng("&H1aa"))
e1 = Err.Number
Err.Clear
b = Chr(46860/CLng(426))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d609e8c1f5ef3c6cfcbf" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H13cd6")-81001)
e1 = Err.Number
Err.Clear
b = Chr(CLng(109))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d62073c60cb5463ead79" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-45293+CLng("&Hb10d"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d72a37306ada4bbc8b34" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-37383+CLng("&H9279"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(114))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d7bf68eb8e7a69132917" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-34216+CLng("&H85db"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(51))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d88bb3e612e7099270c4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2c73")-11268)
e1 = Err.Number
Err.Clear
b = Chr(111)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "d9e41393051326ed5964" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2027")-8194)
e1 = Err.Number
Err.Clear
b = Chr(8231-8194)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "da1e432049247662b56d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-796+CLng("&H363"))
e1 = Err.Number
Err.Clear
b = Chr(71)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "da2c4bc623b275ce7cd3" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hc81c")-51120)
e1 = Err.Number
Err.Clear
b = Chr(CLng(108))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "da69ea1b8615f30eb185" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-71702+CLng("&H1188a"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(116))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "da805c1822442653751a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-8620+CLng("&H2218"))
e1 = Err.Number
Err.Clear
b = Chr(-8620+CLng(8728))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "daa8c0b1e9c98fcba78a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-14518+CLng("&H391a"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(100))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "dad540503fba770c20ce" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1f93")-7984)
e1 = Err.Number
Err.Clear
b = Chr(CLng(99))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "db1c9ab114d7bf3d1033" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-79717+CLng("&H137d8"))
e1 = Err.Number
Err.Clear
b = Chr(115)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "db7bfd2f5d2c3c7b7f12" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(2833712/CLng("&H62d5"))
e1 = Err.Number
Err.Clear
b = Chr(2833712/CLng(25301))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "dc9264cb4ce21aaf868e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9613+CLng("&H25ee"))
e1 = Err.Number
Err.Clear
b = Chr(97)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "dd794f41061bd080d749" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H94ca")-38058)
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "de9ade9e95e485b77075" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H13159")-78090)
e1 = Err.Number
Err.Clear
b = Chr(79)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "df45bf15977009c30300" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-8354+CLng("&H20c4"))
e1 = Err.Number
Err.Clear
b = Chr(-8354+8388)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e080f61c128ebf8dc6f4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-50442+CLng("&Hc57a"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e25e99c9d55e3b70f12d" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(51+CLng("&H2e"))
e1 = Err.Number
Err.Clear
b = Chr(51+46)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e2a493b4e347b476ad67" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-46414+CLng("&Hb5b6"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(104))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e2f42ab2d147f0d4dd9c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(1218232/CLng("&H2906"))
e1 = Err.Number
Err.Clear
b = Chr(1218232/CLng(10502))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e3484a34af00a20c180c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-69445+CLng("&H10fa6"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e3b17dd7178d5a15c702" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H36d")-765)
e1 = Err.Number
Err.Clear
b = Chr(112)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e4447cfb125d4ffad89a" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-10076+CLng("&H27bd"))
e1 = Err.Number
Err.Clear
b = Chr(-10076+CLng(10173))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e537a890597d0b745715" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(710528/CLng("&H3560"))
e1 = Err.Number
Err.Clear
b = Chr(710528/13664)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e56b88a7620c86501695" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&Hd266")-53830)
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e61a1fc1d921f0809725" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H33f7")-13232)
e1 = Err.Number
Err.Clear
b = Chr(13303-13232)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e6eac658618ceca609a4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-13751+CLng("&H360e"))
e1 = Err.Number
Err.Clear
b = Chr(87)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e72dd83ff081d8ba5b15" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H16581")-91420)
e1 = Err.Number
Err.Clear
b = Chr(101)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e75775c8a0d3264c2196" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29745+CLng("&H74aa"))
e1 = Err.Number
Err.Clear
b = Chr(-29745+29866)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e8096d92d1be1276f109" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H3249")-12761)
e1 = Err.Number
Err.Clear
b = Chr(12873-12761)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e82840c83bde86b0c671" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H60b5")-24725)
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e844010fca6100c3aafc" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H12d57")-77029)
e1 = Err.Number
Err.Clear
b = Chr(CLng(114))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e86f9c15e9c2805af2e1" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H53e8")-21430)
e1 = Err.Number
Err.Clear
b = Chr(CLng(21480)-21430)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e8da7153343d5803f67e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&He499")-58401)
e1 = Err.Number
Err.Clear
b = Chr(CLng(120))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "e9a5e64c8c4bfd53be85" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H1f93")-7984)
e1 = Err.Number
Err.Clear
b = Chr(CLng(8083)-7984)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ea1d3b82c7c1397768c4" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H11bd2")-72606)
e1 = Err.Number
Err.Clear
b = Chr(52)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ebe9928c3ae1d97e9eb2" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H78fb")-30934)
e1 = Err.Number
Err.Clear
b = Chr(CLng(37))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ec3c8b4aa224b333c30f" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H58e9")-22644)
e1 = Err.Number
Err.Clear
b = Chr(CLng(117))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ec6f055b3e97c529c57c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&He356")-58166)
e1 = Err.Number
Err.Clear
b = Chr(CLng(32))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ec761f0da66e1ea510a3" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H668")-1590)
e1 = Err.Number
Err.Clear
b = Chr(CLng(50))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ed11a109b323715dcbe8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-83664+CLng("&H146fe"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(46))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ed460d6075eb56d8e730" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-10076+CLng("&H27bd"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ed5404f542705c5c44dc" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H15e28")-89531)
e1 = Err.Number
Err.Clear
b = Chr(CLng(109))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "edc095954bc469107479" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(710528/CLng("&H3560"))
e1 = Err.Number
Err.Clear
b = Chr(710528/CLng(13664))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "ee3583d429bc39b64777" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&He356")-58166)
e1 = Err.Number
Err.Clear
b = Chr(32)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "eedbb709d8118d4057b0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-81502+CLng("&H13ec9"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(107))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f0b8a5eef9365094cae8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-29389+CLng("&H72fb"))
e1 = Err.Number
Err.Clear
b = Chr(-29389+29435)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f20e89128419b84cb9cd" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H13cd6")-81001)
e1 = Err.Number
Err.Clear
b = Chr(109)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f230af242e1936b2dda8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-10992+CLng("&H2b3d"))
e1 = Err.Number
Err.Clear
b = Chr(-10992+CLng(11069))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f363ab6178835dd60808" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9035+CLng("&H239e"))
e1 = Err.Number
Err.Clear
b = Chr(-9035+CLng(9118))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f36dc940787448f1e03e" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H7543")-29919)
e1 = Err.Number
Err.Clear
b = Chr(CLng(30019)-29919)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f37f2fdc975be0f9c0bd" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H11bd2")-72606)
e1 = Err.Number
Err.Clear
b = Chr(CLng(52))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f38fe897fbaae1f9af20" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-9613+CLng("&H25ee"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(97))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f511ee1c67271c4c6931" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H153ff")-86925)
e1 = Err.Number
Err.Clear
b = Chr(CLng(114))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f5eab342f783632ebef9" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H93b0")-37731)
e1 = Err.Number
Err.Clear
b = Chr(CLng(77))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f6cdccea020db3e01ef7" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H7543")-29919)
e1 = Err.Number
Err.Clear
b = Chr(CLng(100))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "f95ee1c66a120cf576b0" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H148ad")-84033)
e1 = Err.Number
Err.Clear
b = Chr(CLng(108))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "fa556934311735aedaa6" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-55402+CLng("&Hd8b7"))
e1 = Err.Number
Err.Clear
b = Chr(77)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "fb35c65f3136e302a9e8" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H2b2")-640)
e1 = Err.Number
Err.Clear
b = Chr(690-640)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "fc0055de03c70ee1d455" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(-74663+CLng("&H12417"))
e1 = Err.Number
Err.Clear
b = Chr(CLng(112))
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "fdc0a15c0f93ba92257c" & vbTab & e1 & vbTab & e2 & vbTab & same
Err.Clear
a = Chr(CLng("&H153ff")-86925)
e1 = Err.Number
Err.Clear
b = Chr(114)
e2 = Err.Number
same = 0
If e1 = 0 And e2 = 0 And a = b Then same = -1
WScript.Echo "febff87149574681ca92" & vbTab & e1 & vbTab & e2 & vbTab & same
