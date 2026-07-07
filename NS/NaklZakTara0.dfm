object fmNaklZakTara: TfmNaklZakTara
  Left = 549
  Top = 363
  Width = 475
  Height = 375
  ActiveControl = RxDBGrid1
  Caption = #1047#1072#1082#1091#1087#1082#1072' '#1090#1072#1088#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 467
    Height = 300
    Align = alClient
    DataSource = dsNaklZakTara
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = #1050#1086#1076
        Width = 48
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #8470
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 183
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 65
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 300
    Width = 467
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbCancel: TBitBtn
      Left = 264
      Top = 8
      Width = 75
      Height = 25
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object bbPrint: TBitBtn
      Left = 160
      Top = 8
      Width = 75
      Height = 25
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 1
      OnClick = bbPrintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0777777777777770888888888888888F077777777777
        7770888888888888888F0000000000000000FFFFFFFFFFFFFFFF0F7F7F7F7F7F
        7F70888888888888888F07F7F7F7F7F7F9F0888888888888888F0F7F7F7F7F7F
        7F708888888888888F8F0000000000000000888888888888888F3330FFFFFFFF
        03333338F3FFFF3F8F333330F0000F0F03333338F88883838F333330FFFFFFFF
        03333338F3FF3FFF8F333330F00F000003333338F883888883333330FFFF0FF0
        33333338F3FF8F3833333330F07F0F0333333338F8838F8333333330FFFF0033
        33333338FFFF8833333333300000033333333338888883333333}
      NumGlyphs = 2
    end
  end
  object quNaklZakTara: TRxQuery
    CachedUpdates = True
    AfterPost = quNaklZakTaraAfterPost
    BeforeDelete = quNaklZakTaraBeforeDelete
    AfterDelete = quNaklZakTaraAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklZakTara.NaklNo,NaklZakTara.PostNo,NaklZakTara.Nom,'
      '       NaklZakTara.DateNakl,NaklZakTara.Summa,Post.Name,'
      '       NaklZakTara.OtdelNo,Post.NameLong,NaklZakTara.Locked,'
      '       NaklZakTara.UserNoLocked'
      'from NaklZakTara  join Post on (Post.PostNo=NaklZakTara.PostNo)'
      'where %_where'
      'order by %_order'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateNaklZakTara
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'NaklNo'
      end>
    Left = 280
    Top = 40
    object quNaklZakTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklZakTaraPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quNaklZakTaraName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quNaklZakTaraNameLong: TStringField
      FieldName = 'NameLong'
      Size = 40
    end
    object quNaklZakTaraNom: TStringField
      FieldName = 'Nom'
      Size = 10
    end
    object quNaklZakTaraDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklZakTara.DateNakl'
      EditMask = '!99/99/0099;1;_'
    end
    object quNaklZakTaraSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklZakTara.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklZakTaraOtdelNo: TSmallintField
      FieldName = 'OtdelNo'
      Origin = 'BASE.NaklZakTara.OtdelNo'
    end
    object quNaklZakTaraLocked: TBooleanField
      FieldName = 'Locked'
      Origin = 'BASE.NaklZakTara.Locked'
      OnChange = quNaklZakTaraLockedChange
    end
    object quNaklZakTaraUserNoLocked: TSmallintField
      FieldName = 'UserNoLocked'
      Origin = 'BASE.NaklZakTara.UserNoLocked'
    end
  end
  object dsNaklZakTara: TDataSource
    DataSet = quNaklZakTara
    Left = 280
    Top = 88
  end
  object UpdateNaklZakTara: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklZakTara'
      'set'
      '  NaklNo = :NaklNo,'
      '  PostNo = :PostNo,'
      '  Nom = :Nom,'
      '  DateNakl = :DateNakl,'
      '  Summa = :Summa,'
      '  OtdelNo = :OtdelNo,'
      '  Locked = :Locked,'
      '  UserNoLocked = :UserNoLocked'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklZakTara'
      
        '  (NaklNo, PostNo, Nom, DateNakl, Summa, OtdelNo, Locked, UserNo' +
        'Locked)'
      'values'
      
        '  (:NaklNo, :PostNo, :Nom, :DateNakl, :Summa, :OtdelNo, :Locked,' +
        ' :UserNoLocked)')
    DeleteSQL.Strings = (
      'delete from NaklZakTara'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 280
    Top = 152
  end
  object quZakTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sum(ZakTara.Kol) Kol,ZakTara.Price,Tara.NameTara'
      'from ZakTara,NaklZakTara,Tara'
      'where (NaklZakTara.NaklNo=ZakTara.NaklNo) and'
      '      (Tara.TaraNo=ZakTara.TaraNo) %_where'
      'group by NameTara,ZakTara.Price'
      'order by NameTara,ZakTara.Price'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = ' '
      end>
    Left = 80
    Top = 120
    object quZakTaraNameTara: TStringField
      FieldName = 'NameTara'
      Size = 30
    end
    object quZakTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.ZakTara.Kol'
      Precision = 32
      Size = 3
    end
    object quZakTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.ZakTara.Price'
      Precision = 18
      Size = 6
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38728.639789826390000000
    ReportOptions.LastChange = 38728.648416678240000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 80
    Top = 232
    Datasets = <
      item
        DataSet = frxDBZakTara
        DataSetName = 'frxDBZakTara'
      end
      item
        DataSet = frxDBNaklZakTara
        DataSetName = 'frxDBNaklZakTara'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      object ReportTitle1: TfrxReportTitle
        Height = 170.078850000000000000
        Top = 18.897650000000000000
        Width = 793.701300000000000000
        object Memo1: TfrxMemoView
          Left = 15.118120000000000000
          Top = 18.897650000000000000
          Width = 495.118430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1056#1029#1056#176#1057#1039' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1057#1039' '#1074#8222#8211' [Nom] '#1056#1109#1057#8218' [DateNakl]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 15.118120000000000000
          Top = 45.354360000000000000
          Width = 733.228820000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1057#8218' '#1056#1108#1056#1109#1056#1110#1056#1109': [frxDBNaklZakTara."NameLong"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 15.118120000000000000
          Top = 75.590600000000000000
          Width = 737.008350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1112#1057#1107': [NameFirm]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 15.118120000000000000
          Top = 102.047310000000000000
          Width = 737.008350000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1115#1057#1027#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181': [Spravka]')
        end
        object Memo5: TfrxMemoView
          Left = 15.118120000000000000
          Top = 132.283550000000000000
          Width = 52.913420000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 68.031540000000010000
          Top = 132.283550000000000000
          Width = 309.921460000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 377.953000000000000000
          Top = 132.283550000000000000
          Width = 90.708720000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 468.661720000000000000
          Top = 132.283550000000000000
          Width = 90.708720000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' '#1057#1027' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 559.370440000000000000
          Top = 132.283550000000000000
          Width = 90.708720000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 249.448980000000000000
        Width = 793.701300000000000000
        DataSet = frxDBZakTara
        DataSetName = 'frxDBZakTara'
        RowCount = 0
        object Memo10: TfrxMemoView
          Left = 15.118120000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 68.031540000000010000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBZakTara."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 377.953000000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBZakTara."Price"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 468.661720000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBZakTara."Price"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 559.370440000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<frxDBZakTara."Kol">*<frxDBZakTara."Price">]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 650.079160000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[mmm]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 94.488250000000000000
        Top = 328.819110000000000000
        Width = 793.701300000000000000
        object Memo16: TfrxMemoView
          Left = 302.362400000000000000
          Top = 3.779530000000022000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 143.622140000000000000
          Top = 30.236240000000010000
          Width = 510.236550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SummaSTR]')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 536.693260000000000000
          Top = 3.779530000000022000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBZakTara."Kol">*<frxDBZakTara."Price">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 37.795300000000000000
          Top = 56.692949999999990000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1111#1057#1107#1057#1027#1057#8218#1056#1105#1056#187'___________')
        end
        object Memo19: TfrxMemoView
          Left = 370.393940000000000000
          Top = 56.692949999999990000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187'___________')
        end
      end
    end
  end
  object frxDBZakTara: TfrxDBDataset
    UserName = 'frxDBZakTara'
    CloseDataSource = False
    DataSet = quZakTara
    Left = 144
    Top = 232
  end
  object dsZakTara: TDataSource
    DataSet = quZakTara
    Left = 80
    Top = 168
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 384
    Top = 88
  end
  object frxDBNaklZakTara: TfrxDBDataset
    UserName = 'frxDBNaklZakTara'
    CloseDataSource = False
    DataSet = quNaklZakTara
    Left = 224
    Top = 232
  end
end
