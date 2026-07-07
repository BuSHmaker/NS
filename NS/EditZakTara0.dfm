object fmEditZakTara: TfmEditZakTara
  Left = 337
  Top = 99
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1047#1072#1082#1091#1087#1082#1072' '#1090#1072#1088#1099
  ClientHeight = 273
  ClientWidth = 553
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 553
    Height = 65
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 5
    TabOrder = 0
    OnEnter = Panel1Enter
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 11
      Height = 13
      Caption = #8470
    end
    object Label2: TLabel
      Left = 80
      Top = 8
      Width = 26
      Height = 13
      Caption = #1044#1072#1090#1072
    end
    object Label3: TLabel
      Left = 152
      Top = 8
      Width = 58
      Height = 13
      Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
    end
    object Label4: TLabel
      Left = 432
      Top = 8
      Width = 34
      Height = 13
      Caption = #1057#1091#1084#1084#1072
    end
    object Label5: TLabel
      Left = 336
      Top = 8
      Width = 72
      Height = 13
      Caption = #1058#1072#1088#1085#1099#1081' '#1089#1082#1083#1072#1076
    end
    object deDate: TDBEdit
      Left = 80
      Top = 24
      Width = 65
      Height = 21
      DataField = 'DateNakl'
      DataSource = fmNaklZakTara.dsNaklZakTara
      TabOrder = 1
    end
    object deNamePost: TDBEdit
      Left = 152
      Top = 24
      Width = 177
      Height = 21
      DataField = 'Name'
      DataSource = fmNaklZakTara.dsNaklZakTara
      ReadOnly = True
      TabOrder = 2
    end
    object deSumma: TDBEdit
      Left = 432
      Top = 24
      Width = 57
      Height = 21
      TabStop = False
      DataField = 'Summa'
      DataSource = fmNaklZakTara.dsNaklZakTara
      ReadOnly = True
      TabOrder = 4
    end
    object deNom: TDBEdit
      Left = 16
      Top = 24
      Width = 57
      Height = 21
      DataField = 'Nom'
      DataSource = fmNaklZakTara.dsNaklZakTara
      TabOrder = 0
    end
    object cbOtdelNo: TRxDBComboBox
      Left = 336
      Top = 24
      Width = 84
      Height = 21
      Style = csDropDownList
      DataField = 'OtdelNo'
      DataSource = fmNaklZakTara.dsNaklZakTara
      EnableValues = True
      ItemHeight = 13
      Items.Strings = (
        #8470'1'
        #8470'2')
      TabOrder = 3
      Values.Strings = (
        '1'
        '2')
      OnEnter = cbOtdelNoEnter
    end
    object cbLocked: TDBCheckBox
      Left = 496
      Top = 24
      Width = 46
      Height = 17
      Caption = #1041#1083#1086#1082
      DataField = 'Locked'
      DataSource = fmNaklZakTara.dsNaklZakTara
      TabOrder = 5
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 65
    Width = 553
    Height = 167
    Align = alClient
    DataSource = dsZakTara
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'PrihNo'
        Title.Caption = #8470
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTara'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 275
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        Title.Caption = #1062#1077#1085#1072
        Width = 85
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 232
    Width = 553
    Height = 41
    Align = alBottom
    TabOrder = 2
    object bbOk: TBitBtn
      Left = 216
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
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
    object bbCancel: TBitBtn
      Left = 304
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbPrint: TBitBtn
      Left = 104
      Top = 8
      Width = 75
      Height = 25
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 2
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
  object quZakTara: TQuery
    CachedUpdates = True
    BeforePost = quZakTaraBeforePost
    AfterPost = quZakTaraAfterPost
    BeforeDelete = quZakTaraBeforeDelete
    AfterDelete = quZakTaraAfterPost
    OnNewRecord = quZakTaraNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ZakTara.NaklNo,ZakTara.PrihNo,ZakTara.TaraNo,ZakTara.Kol,'
      '       ZakTara.Price,Tara.NameTara'
      'from ZakTara join Tara on (Tara.TaraNo=ZakTara.TaraNo)'
      'where (NaklNo=:NaklNo)'
      ' ')
    UpdateObject = UpdateSQL1
    Left = 128
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quZakTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quZakTaraPrihNo: TSmallintField
      FieldName = 'PrihNo'
    end
    object quZakTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quZakTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.ZakTara.Kol'
      Precision = 18
      Size = 3
    end
    object quZakTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.ZakTara.Price'
      Precision = 18
      Size = 6
    end
    object quZakTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object dsZakTara: TDataSource
    DataSet = quZakTara
    Left = 128
    Top = 136
  end
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'update ZakTara'
      'set'
      '  NaklNo = :NaklNo,'
      '  PrihNo = :PrihNo,'
      '  TaraNo = :TaraNo,'
      '  Kol = :Kol,'
      '  Price = :Price'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    InsertSQL.Strings = (
      'insert into ZakTara'
      '  (NaklNo, PrihNo, TaraNo, Kol, Price)'
      'values'
      '  (:NaklNo, :PrihNo, :TaraNo, :Kol, :Price)')
    DeleteSQL.Strings = (
      'delete from ZakTara'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    Left = 128
    Top = 184
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38728.651428287030000000
    ReportOptions.LastChange = 38728.660759340280000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 224
    Top = 104
    Datasets = <
      item
        DataSet = frxDBZakTara2
        DataSetName = 'frxDBZakTara2'
      end
      item
        DataSet = frxDBNaklZakTara2
        DataSetName = 'frxDBNaklZakTara2'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 158.740260000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 7.559059999999999000
          Width = 506.457020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1056#1029#1056#176#1057#1039' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1057#1039' '#1074#8222#8211' [frxDBNaklZakTara2."No' +
              'm"]  '#1056#1109#1057#8218' [frxDBNaklZakTara2."DateNakl"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 60.472479999999990000
          Width = 510.236550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1057#8218' '#1056#1108#1056#1109#1056#1110#1056#1109'   [frxDBNaklZakTara2."NameLong"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Top = 86.929190000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1115#1057#1027#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181':   '#1056#8212#1056#176#1056#1108#1057#1107#1056#1111#1056#1108#1056#176' '#1057#8218#1056#176#1057#1026#1057#8249' '#1056#1109#1057#8218' '#1056#1029#1056#176#1057#1027#1056#181#1056#187#1056#181#1056 +
              #1029#1056#1105#1057#1039)
        end
        object Memo4: TfrxMemoView
          Left = 18.897650000000000000
          Top = 120.944960000000000000
          Width = 37.795300000000000000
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
        object Memo5: TfrxMemoView
          Left = 56.692950000000010000
          Top = 120.944960000000000000
          Width = 241.889920000000000000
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
        object Memo6: TfrxMemoView
          Left = 298.582870000000000000
          Top = 120.944960000000000000
          Width = 79.370130000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 377.953000000000000000
          Top = 120.944960000000000000
          Width = 79.370130000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 457.323130000000000000
          Top = 120.944960000000000000
          Width = 79.370130000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#183#1056#176#1056#1108#1057#1107#1056#1111#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 238.110390000000000000
        Width = 718.009912533333500000
        DataSet = frxDBZakTara2
        DataSetName = 'frxDBZakTara2'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 18.897650000000000000
          Width = 37.795300000000000000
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
        object Memo10: TfrxMemoView
          Left = 56.692950000000010000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBZakTara2."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 298.582870000000000000
          Width = 79.370130000000000000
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
            '[frxDBZakTara2."Kol"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 377.953000000000000000
          Width = 79.370130000000000000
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
            '[frxDBZakTara2."Price"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 457.323130000000000000
          Width = 79.370130000000000000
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
            '[<frxDBZakTara2."Kol">*<frxDBZakTara2."Price">]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 94.488250000000000000
        Top = 317.480520000000000000
        Width = 718.009912533333500000
        object Memo14: TfrxMemoView
          Left = 336.378170000000000000
          Top = 3.779530000000022000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107':')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 457.323130000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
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
            '[frxDBNaklZakTara2."Summa"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 272.126160000000000000
          Top = 26.456709999999990000
          Width = 336.378170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SummaStr]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 185.196970000000000000
          Top = 49.133890000000010000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1116#1056#8221#1056#1038' '#1056#1029#1056#181' '#1056#1111#1057#1026#1056#181#1056#1169#1057#1107#1057#1027#1056#1112#1056#1109#1057#8218#1057#1026#1056#181#1056#1029)
        end
        object Memo18: TfrxMemoView
          Left = 56.692950000000010000
          Top = 71.811070000000030000
          Width = 510.236550000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBNaklZakTara2."NameLong"]__________________')
        end
      end
    end
  end
  object frxDBZakTara2: TfrxDBDataset
    UserName = 'frxDBZakTara2'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = quZakTara
    Left = 224
    Top = 160
  end
  object frxDBNaklZakTara2: TfrxDBDataset
    UserName = 'frxDBNaklZakTara2'
    CloseDataSource = False
    DataSet = fmNaklZakTara.quNaklZakTara
    Left = 296
    Top = 160
  end
end
