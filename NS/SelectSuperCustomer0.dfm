object fmSelectSuperCustomer: TfmSelectSuperCustomer
  Left = 227
  Top = 177
  ActiveControl = deDateBeginPrev
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1057#1091#1087#1077#1088' '#1082#1083#1080#1077#1085#1090#1099
  ClientHeight = 201
  ClientWidth = 349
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
  object Label1: TLabel
    Left = 104
    Top = 0
    Width = 105
    Height = 13
    Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076
  end
  object Label2: TLabel
    Left = 120
    Top = 40
    Width = 84
    Height = 13
    Caption = #1058#1077#1082#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076
  end
  object Label3: TLabel
    Left = 40
    Top = 80
    Width = 56
    Height = 13
    Caption = 'Min. '#1089#1091#1084#1084#1072
  end
  object Label4: TLabel
    Left = 176
    Top = 80
    Width = 52
    Height = 13
    Caption = '% '#1082#1088#1077#1076#1080#1090#1072
  end
  object deDateBeginPrev: TDateEdit
    Left = 40
    Top = 16
    Width = 121
    Height = 21
    NumGlyphs = 2
    TabOrder = 0
  end
  object deDateEndPrev: TDateEdit
    Left = 176
    Top = 16
    Width = 121
    Height = 21
    NumGlyphs = 2
    TabOrder = 1
  end
  object deDateBegin: TDateEdit
    Left = 40
    Top = 56
    Width = 121
    Height = 21
    NumGlyphs = 2
    TabOrder = 2
  end
  object deDateEnd: TDateEdit
    Left = 176
    Top = 56
    Width = 121
    Height = 21
    NumGlyphs = 2
    TabOrder = 3
  end
  object ceSummaBreak: TCurrencyEdit
    Left = 40
    Top = 96
    Width = 121
    Height = 21
    AutoSize = False
    DisplayFormat = '0.00'
    TabOrder = 4
    Value = 12000.000000000000000000
  end
  object spePercent: TSpinEdit
    Left = 176
    Top = 96
    Width = 121
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 5
    Value = 30
  end
  object bbCancel: TBitBtn
    Left = 200
    Top = 160
    Width = 75
    Height = 25
    Cancel = True
    Caption = #1042#1099#1093#1086#1076
    ModalResult = 2
    TabOrder = 6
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
  object bbPrint: TBitBtn
    Left = 98
    Top = 160
    Width = 75
    Height = 25
    Caption = #1055#1077#1095#1072#1090#1100
    TabOrder = 7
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
  object cbCompany: TCheckBox
    Left = 80
    Top = 128
    Width = 201
    Height = 17
    Caption = #1055#1086' '#1074#1099#1073#1088#1072#1085#1085#1099#1084' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1103#1084
    TabOrder = 8
    OnClick = cbCompanyClick
  end
  object spSelectSuperCustomer: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectSuperCustomer'
    Left = 312
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBeginPrev'
        ParamType = ptInput
        Value = '01.01.01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEndPrev'
        ParamType = ptInput
        Value = '01.01.01'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.01.01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.01'
      end
      item
        DataType = ftBCD
        Name = '@SummaBreak'
        ParamType = ptInput
        Value = '1000'
      end
      item
        DataType = ftBCD
        Name = '@Percent'
        ParamType = ptInput
        Value = '30'
      end
      item
        DataType = ftString
        Name = '@Companys'
        ParamType = ptInput
      end>
    object spSelectSuperCustomerPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spSelectSuperCustomerName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spSelectSuperCustomerSummaPrev: TBCDField
      FieldName = 'SummaPrev'
      Precision = 10
      Size = 2
    end
    object spSelectSuperCustomerSummaNow: TBCDField
      FieldName = 'SummaNow'
      Precision = 10
      Size = 2
    end
    object spSelectSuperCustomerSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 10
      Size = 2
    end
    object spSelectSuperCustomerSummaKOplat: TBCDField
      FieldName = 'SummaKOplat'
      Precision = 10
      Size = 2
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
    ReportOptions.CreateDate = 38727.515649675900000000
    ReportOptions.LastChange = 38755.494816053240000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 312
    Top = 16
    Datasets = <
      item
        DataSet = frxDBSelectSuperCustomer
        DataSetName = 'frxDBSelectSuperCustomer'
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
      object PageHeader1: TfrxPageHeader
        Height = 45.354360000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Width = 294.803340000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 298.582870000000000000
          Width = 86.929190000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#183#1056#176' '#1056#1111#1057#1026#1056#181#1056#1169'. '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 385.512060000000000000
          Width = 86.929190000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#183#1056#176' '#1057#8218#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 472.441250000000000000
          Width = 86.929190000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 559.370440000000000000
          Width = 83.149660000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 124.724490000000000000
        Width = 718.110700000000000000
        DataSet = frxDBSelectSuperCustomer
        DataSetName = 'frxDBSelectSuperCustomer'
        RowCount = 0
        object Memo6: TfrxMemoView
          Left = 3.779530000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSelectSuperCustomer."Name"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 298.582870000000000000
          Width = 86.929190000000000000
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
            '[frxDBSelectSuperCustomer."SummaPrev"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 385.512060000000000000
          Width = 86.929190000000000000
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
            '[frxDBSelectSuperCustomer."SummaNow"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 472.441250000000000000
          Width = 86.929190000000000000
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
            '[frxDBSelectSuperCustomer."SummaDolg"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 559.370440000000000000
          Width = 83.149660000000000000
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
            '[frxDBSelectSuperCustomer."SummaKOplat"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBSelectSuperCustomer: TfrxDBDataset
    UserName = 'frxDBSelectSuperCustomer'
    CloseDataSource = False
    DataSource = dsSelectSuperCustomer
    Left = 312
    Top = 64
  end
  object dsSelectSuperCustomer: TDataSource
    DataSet = spSelectSuperCustomer
    Left = 16
    Top = 128
  end
end
