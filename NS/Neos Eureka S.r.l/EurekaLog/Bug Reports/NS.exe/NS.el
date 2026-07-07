EurekaLog 7.4.0.0  

Исключение:
-------------------------------------------------------------------------------------------------------------------
  2.2 Адрес           : 005A6145
  2.5 Тип             : EDBEngineError
  2.6 Сообщение       : An error occurred while attempting to initialize the Borland Database Engine (error $250E).
  2.7 ID              : 76070000
  2.11 Отчёт отправлен: 0

Пользователь:
------------------------------------
  3.2 Имя   : BuSH
  3.3 E-mail: your-email@example.com

Шаги по воспроизведению:
-----------------
  8.1 Сообщение: 


Информация стека вызова:
--------------------------------------------------------------------------------------------------------------------------
|Методы  |Уровень деталей|Стек    |Адрес   |Модуль      |Смещение|Модуль  |Класс            |Функция/метод      |Строка  |
--------------------------------------------------------------------------------------------------------------------------
|*Поток исключения: ID=8768; Родитель=0; Приоритет=0                                                                     |
|Класс=; Имя=MAIN                                                                                                        |
|Взаимоблокировка=0; Цепочка ожидания=                                                                                   |
|Комментарий=                                                                                                            |
|------------------------------------------------------------------------------------------------------------------------|
|7FFFFFFE|03             |00000000|005A6145|NS.exe      |001A6145|DBTables|                 |DbiError           |        |
|00000020|03             |0019FB2C|005A6151|NS.exe      |001A6151|DBTables|                 |Check              |        |
|00000020|03             |0019FB30|005A78CC|NS.exe      |001A78CC|DBTables|TSession         |InitializeBDE      |        |
|00000020|03             |0019FDAC|005A8893|NS.exe      |001A8893|DBTables|TSession         |StartSession       |        |
|00000020|03             |0019FDE0|005A82FD|NS.exe      |001A82FD|DBTables|TSession         |SetActive          |        |
|00000020|03             |0019FDEC|005A93B4|NS.exe      |001A93B4|DBTables|TDatabase        |CheckSessionName   |        |
|00000020|03             |0019FE04|005A9D4E|NS.exe      |001A9D4E|DBTables|TDatabase        |DoConnect          |        |
|00000020|03             |0019FE80|00589E39|NS.exe      |00189E39|DB      |TCustomConnection|SetConnected       |        |
|00000020|03             |0019FE8C|00589DF4|NS.exe      |00189DF4|DB      |TCustomConnection|Open               |        |
|00000020|04             |0019FE90|00C5B6F2|NS.exe      |0085B6F2|Password|                 |GetPassword        |126[19] |
|00000020|04             |0019FEF0|00D75629|NS.exe      |00975629|NS      |                 |Initialization     |565[19] |
|00000020|03             |0019FF74|754EFCC7|kernel32.dll|0001FCC7|KERNEL32|                 |BaseThreadInitThunk|        |
--------------------------------------------------------------------------------------------------------------------------

Информация о модулях:
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
|Описатель|Имя                   |Описание                                        |Версия         |Размер  |Изменён            |Путь                                                                                                           |
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
|00400000 |NS.exe                |                                                |3.1.0.25       |18427904|2026-06-13 04:35:29|D:\SOURCE\MySourse\NS\NS\                                                                                      |
|01D10000 |NSDLL.dll             |                                                |               |87040   |2017-10-10 09:36:13|D:\SOURCE\MySourse\NS\NS\                                                                                      |
|4C9E0000 |IDR20009.DLL          |                                                |5.2.0.2        |116736  |2001-05-11 17:00:00|C:\Program Files (x86)\Borland\Common Files\BDE\                                                               |
|52580000 |olepro32.dll          |OLEPRO32.DLL                                    |6.2.19041.7181 |116224  |2026-04-21 21:58:27|C:\Windows\SYSTEM32\                                                                                           |
|525A0000 |msftedit.dll          |Rich Text Edit Control, v8.5                    |6.2.19041.7291 |2749952 |2026-05-19 08:48:31|C:\Windows\SYSTEM32\                                                                                           |
|52850000 |hhctrl.ocx            |Microsoft® HTML Help Control                    |6.2.19041.3636 |575488  |2023-11-11 08:12:35|C:\Windows\SYSTEM32\                                                                                           |
|528F0000 |symsrv.dll            |Symbol Server                                   |6.12.2.633     |131856  |2013-11-27 21:14:38|D:\EurekaLog 7\Bin\                                                                                            |
|52940000 |dbghelp.dll           |Windows Image Helper                            |6.12.2.633     |1213200 |2013-11-27 21:14:38|D:\EurekaLog 7\Bin\                                                                                            |
|58C50000 |CoreMessaging.dll     |Microsoft CoreMessaging Dll                     |6.2.19041.7181 |632288  |2026-04-21 21:58:26|C:\Windows\System32\                                                                                           |
|58CF0000 |CoreUIComponents.dll  |Microsoft Core UI Components Dll                |6.2.19041.3636 |2623336 |2023-11-11 08:11:50|C:\Windows\System32\                                                                                           |
|58F70000 |textinputframework.dll|"TextInputFramework.DYNLINK"                    |6.2.19041.5794 |755208  |2025-05-19 22:30:00|C:\Windows\SYSTEM32\                                                                                           |
|6AB30000 |powrprof.dll          |Power Profile Helper DLL                        |6.2.19041.3636 |269168  |2023-11-11 08:12:02|C:\Windows\SYSTEM32\                                                                                           |
|6E9E0000 |TextShaping.dll       |                                                |               |613632  |2025-05-19 22:29:58|C:\Windows\SYSTEM32\                                                                                           |
|6EA80000 |umpdc.dll             |                                                |               |48552   |2023-11-11 08:11:56|C:\Windows\SYSTEM32\                                                                                           |
|70800000 |comctl32.dll          |Common Controls Library                         |5.82.19041.6280|569216  |2025-08-29 21:35:24|C:\Windows\WinSxS\x86_microsoft.windows.common-controls_6595b64144ccf1df_5.82.19041.6280_none_c0dab36c38bfeda0\|
|70DE0000 |usp10.dll             |Uniscribe Unicode script processor              |6.2.19041.3636 |77824   |2023-11-11 08:12:02|C:\Windows\SYSTEM32\                                                                                           |
|71100000 |WinTypes.dll          |Windows Base Types DLL                          |6.2.19041.7181 |905512  |2026-04-21 21:58:26|C:\Windows\SYSTEM32\                                                                                           |
|712C0000 |uxtheme.dll           |Microsoft UxTheme Library                       |6.2.19041.7291 |453632  |2026-05-19 08:48:28|C:\Windows\system32\                                                                                           |
|715D0000 |version.dll           |Version Checking and File Installation Libraries|6.2.19041.3636 |28424   |2023-11-11 08:12:10|C:\Windows\SYSTEM32\                                                                                           |
|71AF0000 |winspool.drv          |Windows Spooler Driver                          |6.2.19041.7181 |489472  |2026-04-21 21:58:14|C:\Windows\SYSTEM32\                                                                                           |
|71BC0000 |profapi.dll           |User Profile Basic API                          |6.2.19041.6033 |103856  |2025-07-13 21:02:17|C:\Windows\SYSTEM32\                                                                                           |
|71C20000 |ntmarta.dll           |Windows NT MARTA provider                       |6.2.19041.3636 |154080  |2023-11-11 08:12:02|C:\Windows\SYSTEM32\                                                                                           |
|71C50000 |mpr.dll               |Multiple Provider Router DLL                    |6.2.19041.3636 |94568   |2023-11-11 08:12:02|C:\Windows\SYSTEM32\                                                                                           |
|71C70000 |msimg32.dll           |GDIEXT Client DLL                               |6.2.19041.7058 |7168    |2026-03-16 07:35:34|C:\Windows\SYSTEM32\                                                                                           |
|71DB0000 |kernel.appcore.dll    |AppModel API Host                               |6.2.19041.3758 |53760   |2024-01-13 01:15:23|C:\Windows\SYSTEM32\                                                                                           |
|71E00000 |wsock32.dll           |Windows Socket 32-Bit DLL                       |6.2.19041.1    |16384   |2019-12-07 12:09:15|C:\Windows\SYSTEM32\                                                                                           |
|71E10000 |wldp.dll              |Windows Lockdown Policy                         |6.2.19041.7291 |145280  |2026-05-19 08:48:33|C:\Windows\SYSTEM32\                                                                                           |
|71E40000 |windows.storage.dll   |Microsoft WinRT Storage API                     |6.2.19041.7291 |6431624 |2026-05-19 08:48:32|C:\Windows\SYSTEM32\                                                                                           |
|72D40000 |comctl32.dll          |User Experience Controls Library                |6.10.19041.6926|2155392 |2026-03-04 10:35:35|C:\Windows\WinSxS\x86_microsoft.windows.common-controls_6595b64144ccf1df_6.0.19041.6926_none_a862dc10867520ec\ |
|74FF0000 |sechost.dll           |Host for SCM/SDDL/LSA Lookup APIs               |6.2.19041.7181 |485128  |2026-04-21 21:58:14|C:\Windows\System32\                                                                                           |
|75140000 |ole32.dll             |Microsoft OLE for Windows                       |6.2.19041.7181 |931840  |2026-04-21 21:58:26|C:\Windows\System32\                                                                                           |
|752C0000 |win32u.dll            |Win32u                                          |6.2.19041.7291 |94128   |2026-05-19 08:48:32|C:\Windows\System32\                                                                                           |
|752E0000 |rpcrt4.dll            |Remote Procedure Call Runtime                   |6.2.19041.7181 |779504  |2026-04-21 21:58:14|C:\Windows\System32\                                                                                           |
|75400000 |bcrypt.dll            |Windows Cryptographic Primitives Library        |6.2.19041.7181 |97744   |2026-04-21 21:58:26|C:\Windows\System32\                                                                                           |
|75420000 |comdlg32.dll          |Common Dialogs DLL                              |6.2.19041.5848 |687104  |2025-05-19 22:30:12|C:\Windows\System32\                                                                                           |
|754D0000 |kernel32.dll          |Windows NT BASE API Client DLL                  |6.2.19041.7291 |650264  |2026-05-19 08:48:28|C:\Windows\System32\                                                                                           |
|755C0000 |gdi32.dll             |GDI Client DLL                                  |6.2.19041.7058 |138448  |2026-03-16 07:35:33|C:\Windows\System32\                                                                                           |
|755F0000 |imagehlp.dll          |Windows NT Image Helper                         |6.2.19041.3636 |96568   |2023-11-11 08:11:05|C:\Windows\System32\                                                                                           |
|75620000 |msctf.dll             |MSCTF Server DLL                                |6.2.19041.5794 |862632  |2025-05-19 22:29:49|C:\Windows\System32\                                                                                           |
|75700000 |imm32.dll             |Multi-User Windows IMM32 API Client DLL         |6.2.19041.6157 |143640  |2025-08-18 00:11:46|C:\Windows\System32\                                                                                           |
|757B0000 |user32.dll            |Multi-User Windows USER API Client DLL          |6.2.19041.7291 |1688544 |2026-05-19 08:48:32|C:\Windows\System32\                                                                                           |
|759B0000 |shlwapi.dll           |Shell Light-weight Utility Library              |6.2.19041.6926 |293968  |2026-03-04 10:35:40|C:\Windows\System32\                                                                                           |
|75E80000 |KERNELBASE.dll        |Windows NT BASE API Client DLL                  |6.2.19041.7291 |2335232 |2026-05-19 08:48:21|C:\Windows\System32\                                                                                           |
|760C0000 |bcryptPrimitives.dll  |Windows Cryptographic Primitives Library        |6.2.19041.7181 |384424  |2026-04-21 21:58:05|C:\Windows\System32\                                                                                           |
|76120000 |ws2_32.dll            |Windows Socket 2.0 32-Bit DLL                   |6.2.19041.7181 |399928  |2026-04-21 21:58:14|C:\Windows\System32\                                                                                           |
|76190000 |msvcrt.dll            |Windows NT CRT DLL                              |7.0.19041.7181 |776416  |2026-04-21 21:58:13|C:\Windows\System32\                                                                                           |
|76250000 |combase.dll           |Microsoft COM for Windows                       |6.2.19041.7181 |2633192 |2026-04-21 21:58:26|C:\Windows\System32\                                                                                           |
|764D0000 |advapi32.dll          |Advanced Windows 32 Base API                    |6.2.19041.6328 |504184  |2025-09-15 22:01:36|C:\Windows\System32\                                                                                           |
|76550000 |psapi.dll             |Process Status Helper                           |6.2.19041.3636 |18104   |2023-11-11 08:12:00|C:\Windows\System32\                                                                                           |
|766D0000 |SHCore.dll            |SHCORE                                          |6.2.19041.7181 |547120  |2026-04-21 21:58:25|C:\Windows\System32\                                                                                           |
|76760000 |msvcp_win.dll         |Microsoft® C Runtime Library                    |6.2.19041.7181 |497016  |2026-04-21 21:58:26|C:\Windows\System32\                                                                                           |
|767E0000 |ucrtbase.dll          |Microsoft® C Runtime Library                    |6.2.19041.7181 |1182416 |2026-04-21 21:58:26|C:\Windows\System32\                                                                                           |
|76900000 |gdi32full.dll         |GDI Client DLL                                  |6.2.19041.7291 |944808  |2026-05-19 08:48:34|C:\Windows\System32\                                                                                           |
|769F0000 |oleaut32.dll          |OLEAUT32.DLL                                    |6.2.19041.7181 |630272  |2026-04-21 21:58:26|C:\Windows\System32\                                                                                           |
|76B90000 |shell32.dll           |Windows Shell Common Dll                        |6.2.19041.7291 |6174376 |2026-05-19 08:48:36|C:\Windows\System32\                                                                                           |
|77180000 |ntdll.dll             |NT Layer DLL                                    |6.2.19041.7291 |1707240 |2026-05-19 08:48:28|C:\Windows\SYSTEM32\                                                                                           |
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Информация о процессах:
-----------------------


Информация дизассемблера:
----------------------------------------------------------------------------------------------------------------
; Base Address: $5A6000, Allocation Base: $400000, Region Size: 8192000
; Allocation Protect: PAGE_EXECUTE_WRITECOPY, Protect: PAGE_EXECUTE_READ
; State: MEM_COMMIT, Type: MEM_IMAGE
; 
;
; DBTables.StringListToParams (Line=0 - Offset=364)
; -------------------------------------------------
005A6130  223B        AND  BH, [EBX]
005A6132  0000        ADD  [EAX], AL
005A6134  53          PUSH EBX
005A6135  8BD8        MOV  EBX, EAX
005A6137  8BCB        MOV  ECX, EBX
005A6139  B201        MOV  DL, 1
005A613B  A1AC265A00  MOV  EAX, [$005A26AC] ; Data as ANSI: '.EDBEngineErrorђT'Z'; Data as UNICODE: '?????????Z'
005A6140  E807010000  CALL +$0107           ; ($005A624C) DBTables.EDBEngineError.Create
;
; DBTables.DbiError (Line=0 - Offset=17)
; --------------------------------------
005A6145  E836EDE5FF  CALL -$1A12CA         ; ($00404E80) System._RaiseExcept  ; <-- EXCEPTION
005A614A  5B          POP  EBX

Регистры:
-----------------------------
EAX: 0019FA98   EDI: 00D754E0
EBX: 0000250E   ESI: 050EDC60
ECX: 00000007   EBP: 0019FAF4
EDX: 00000000   ESP: 0019FA98
EIP: 75FBBB82   FLG: 00000212
EXP: 005A6145   STK: 0019FA98

Стек:                Дамп памяти:
------------------   ---------------------------------------------------------------------------
056524F0: FFFFFFFE   005A6145: E8 36 ED E5 FF 5B C3 66 85 C0 74 05 E8 DE FF FF  .6...[.f..t.....
056524EC: 80BE38AF   005A6155: FF C3 90 55 8B EC 53 56 84 D2 74 08 83 C4 F0 E8  ...U..SV..t.....
056524E8: 771FB710   005A6165: EB E7 E5 FF 8B DA 8B F0 8B D6 8B 41 0C E8 5D A9  ...........A..].
056524E4: 0019FB34   005A6175: E9 FF 66 8B 45 10 66 89 46 04 8B 45 0C 89 46 08  ..f.E.f.F..E..F.
056524E0: 0019FB28   005A6185: 8D 46 0C 8B 55 08 E8 7C F5 E5 FF 8B C6 84 DB 74  .F..U..|.......t
056524DC: 0019FDA8   005A6195: 0F E8 11 E8 E5 FF 64 8F 05 00 00 00 00 83 C4 0C  ......d.........
056524D8: 00D754E0   005A61A5: 8B C6 5E 5B 5D C2 0C 00 8D 40 00 55 8B EC 53 8B  ..^[]....@.U..S.
056524D4: 050EDC60   005A61B5: D8 85 DB 74 1D 8B 45 08 8B 40 FC 8B D3 8B 08 FF  ...t..E..@......
056524D0: 0000250E   005A61C5: 51 54 40 75 0D 8B 45 08 8B 40 FC 8B D3 8B 08 FF  QT@u..E..@......
056524CC: 0511B958   005A61D5: 51 38 5B 5D C3 8B C0 55 8B EC 81 C4 7C FF FF FF  Q8[]...U....|...
056524C8: 005A614A   005A61E5: 53 33 C9 89 8D 7C FF FF FF 8B DA 33 D2 55 68 3D  S3...|.....3.Uh=
056524C4: 00000007   005A61F5: 62 5A 00 64 FF 32 64 89 22 8D 55 80 52 50 E8 9E  bZ.d.2d.".U.RP..
056524C0: 75FBBB82   005A6205: AA FF FF 8B C3 8D 55 80 B9 80 00 00 00 E8 6D F5  ......U.......m.
056524BC: 00000000   005A6215: E5 FF 8D 95 7C FF FF FF 8B 03 E8 A4 2D E8 FF 33  ....|.......-..3
056524B8: 00000001   005A6225: C0 5A 59 59 64 89 10 68 44 62 5A 00 8D 85 7C FF  .ZYYd..hDbZ...|.
056524B4: 0EEDFADE   005A6235: FF FF E8 C8 F2 E5 FF C3 E9 42 EB E5 FF EB ED 5B  .........B.....[



