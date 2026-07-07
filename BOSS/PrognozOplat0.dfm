object fmPrognozOplat: TfmPrognozOplat
  Left = 264
  Top = 144
  Width = 586
  Height = 505
  ActiveControl = DateEdit1
  Caption = #1055#1088#1086#1075#1085#1086#1079' '#1086#1087#1083#1072#1090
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
    Top = 437
    Width = 578
    Height = 41
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      578
      41)
    object bbExit: TBitBtn
      Left = 468
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333377F3333333333000033334224333333333333
        337337F3333333330000333422224333333333333733337F3333333300003342
        222224333333333373333337F3333333000034222A22224333333337F337F333
        7F33333300003222A3A2224333333337F3737F337F33333300003A2A333A2224
        33333337F73337F337F33333000033A33333A222433333337333337F337F3333
        0000333333333A222433333333333337F337F33300003333333333A222433333
        333333337F337F33000033333333333A222433333333333337F337F300003333
        33333333A222433333333333337F337F00003333333333333A22433333333333
        3337F37F000033333333333333A223333333333333337F730000333333333333
        333A333333333333333337330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object bbAct: TBitBtn
      Left = 116
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
      TabOrder = 1
      OnClick = bbActClick
    end
    object bbCountOplat: TBitBtn
      Left = 212
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #1056#1072#1089#1095#1077#1090' '#1086#1087#1083#1072#1090
      TabOrder = 2
      OnClick = bbCountOplatClick
    end
    object bbPrint: TBitBtn
      Left = 308
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 3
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
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 33
    Width = 578
    Height = 404
    Align = alClient
    DataSource = dsPrognozOplat
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    Options = [dgEditing, dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    SumList.Active = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footer.Value = #1048#1090#1086#1075#1086':'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
        Width = 191
      end
      item
        EditButtons = <>
        FieldName = 'TovarKredit'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1058#1086#1074#1072#1088#1085#1099#1081' '#1082#1088#1077#1076#1080#1090
        Width = 67
      end
      item
        EditButtons = <>
        FieldName = 'DayDelay'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1076#1085#1077#1081
        Width = 58
      end
      item
        EditButtons = <>
        FieldName = 'SummaDolg'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1044#1086#1083#1075
        Width = 82
      end
      item
        EditButtons = <>
        FieldName = 'KOplat'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050' '#1086#1087#1083#1072#1090#1077
      end
      item
        EditButtons = <>
        FieldName = 'KOplatReal'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1054#1087#1083#1072#1090#1072
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 578
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    DesignSize = (
      578
      33)
    object Label1: TLabel
      Left = 8
      Top = 8
      Width = 82
      Height = 13
      Caption = #1056#1072#1089#1095#1077#1090' '#1086#1087#1083#1072#1090' '#1085#1072
    end
    object DateEdit1: TDateEdit
      Left = 96
      Top = 3
      Width = 121
      Height = 21
      NumGlyphs = 2
      TabOrder = 0
      OnExit = DateEdit1Exit
    end
    object ProgressBar1: TProgressBar
      Left = 232
      Top = 3
      Width = 341
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 1
      Visible = False
    end
    object cbFilter: TCheckBox
      Left = 224
      Top = 5
      Width = 161
      Height = 17
      Caption = #1058#1086#1083#1100#1082#1086' '#1080#1079#1073#1088#1072#1085#1085#1099#1077
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = cbFilterClick
    end
  end
  object dsPrognozOplat: TDataSource
    DataSet = mdPrognozOplat
    Left = 72
    Top = 200
  end
  object quSummaDo: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SUM(SummaIn) Summa'
      'from NaklP'
      'where DateNakl>:DateToPlat and'
      '      OKPO=:OKPO'
      ' '
      ' '
      ' '
      ' ')
    Left = 224
    Top = 128
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DateToPlat'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftUnknown
        Name = 'OKPO'
        ParamType = ptUnknown
      end>
    object quSummaDoSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklP.SummaDolg'
      Precision = 32
      Size = 2
    end
  end
  object spPrognozOplat: TStoredProc
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'dbo.PrognozOplat'
    Left = 368
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end>
    object spPrognozOplatSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spPrognozOplatNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object spPrognozOplatTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      Precision = 18
      Size = 2
    end
    object spPrognozOplatDayDelay: TSmallintField
      FieldName = 'DayDelay'
    end
    object spPrognozOplatKOplat: TBCDField
      FieldName = 'KOplat'
      DisplayFormat = '#,##0.00'
      Precision = 10
      Size = 2
    end
    object spPrognozOplatKOplatReal: TBCDField
      FieldName = 'KOplatReal'
      DisplayFormat = '#,##0.00'
      Precision = 10
      Size = 2
    end
    object spPrognozOplatOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
  end
  object mdPrognozOplat: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdPrognozOplatFilterRecord
    Left = 72
    Top = 144
    object mdPrognozOplatNamePost: TStringField
      FieldName = 'NamePost'
      Size = 50
    end
    object mdPrognozOplatTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      Size = 2
    end
    object mdPrognozOplatDayDelay: TSmallintField
      FieldName = 'DayDelay'
    end
    object mdPrognozOplatKOplat: TBCDField
      FieldName = 'KOplat'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPrognozOplatKOplatReal: TBCDField
      FieldName = 'KOplatReal'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPrognozOplatOKPO: TStringField
      FieldName = 'OKPO'
      Size = 10
    end
    object mdPrognozOplatSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
  end
end
