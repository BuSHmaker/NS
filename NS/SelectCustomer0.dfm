object fmSelectCustomer: TfmSelectCustomer
  Left = 164
  Top = 300
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1054#1090#1073#1086#1088
  ClientHeight = 383
  ClientWidth = 455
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
    Left = 24
    Top = 8
    Width = 79
    Height = 13
    Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
  end
  object Label2: TLabel
    Left = 176
    Top = 8
    Width = 64
    Height = 13
    Caption = #1050#1086#1083#1086#1085#1082#1080' '#1094#1077#1085
  end
  object bbSelectCompany: TBitBtn
    Left = 24
    Top = 272
    Width = 129
    Height = 25
    Caption = #1042#1099#1073#1086#1088
    TabOrder = 0
    OnClick = bbSelectCompanyClick
  end
  object RxDBGrid1: TRxDBGrid
    Left = 16
    Top = 24
    Width = 145
    Height = 233
    DataSource = dsCompany
    Options = [dgColumnResize, dgConfirmDelete, dgCancelOnExit]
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
        FieldName = 'CompanyName'
        Visible = True
      end>
  end
  object CheckListBox1: TCheckListBox
    Left = 176
    Top = 24
    Width = 161
    Height = 233
    ItemHeight = 13
    TabOrder = 2
  end
  object bbSelect: TBitBtn
    Left = 360
    Top = 24
    Width = 75
    Height = 25
    Caption = #1055#1086#1082#1072#1079#1072#1090#1100
    TabOrder = 3
    OnClick = bbSelectClick
  end
  object bbExit: TBitBtn
    Left = 360
    Top = 64
    Width = 75
    Height = 25
    Cancel = True
    Caption = #1042#1099#1093#1086#1076
    ModalResult = 2
    TabOrder = 4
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
  object cbKassa: TCheckBox
    Left = 8
    Top = 315
    Width = 169
    Height = 17
    Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1087#1086' '#1082#1072#1089#1089#1077' '#1085#1077' '#1088#1072#1074#1085#1072
    TabOrder = 5
    OnClick = cbKassaClick
  end
  object ceDayDelayKASSA: TCurrencyEdit
    Left = 184
    Top = 312
    Width = 41
    Height = 21
    AutoSize = False
    DecimalPlaces = 0
    DisplayFormat = '0'
    TabOrder = 6
    Value = 7.000000000000000000
  end
  object cbBank: TCheckBox
    Left = 8
    Top = 347
    Width = 161
    Height = 17
    Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1087#1086' '#1073#1072#1085#1082#1091' '#1085#1077' '#1088#1072#1074#1085#1072
    TabOrder = 7
    OnClick = cbBankClick
  end
  object ceDayDelayBank: TCurrencyEdit
    Left = 184
    Top = 344
    Width = 41
    Height = 21
    AutoSize = False
    DecimalPlaces = 0
    DisplayFormat = '0'
    TabOrder = 8
    Value = 13.000000000000000000
  end
  object quCompany: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    DataSource = fmSelectCompany.dsCompany
    SQL.Strings = (
      'select CompanyNo,Company.CompanyName'
      'from Company'
      'where CompanyNo in %Companyes'
      'order by CompanyName'
      ' ')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 32
    Top = 32
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
  end
  object dsCompany: TDataSource
    DataSet = quCompany
    Left = 88
    Top = 32
  end
  object quPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.PostNo,Post.Name,Post.NameLong,DayDelayKassa,DayDela' +
        'yBank'
      'from Post'
      'where (PostNo in (select PostNo'
      '                  from PostColnPrice'
      '                  where CompanyNo in %Companyes and'
      '                        ColnPrice in %ColnPrice)) and'
      '      %_where'
      'order by Post.Name '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = 'ColnPrice'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 248
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPostNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quPostDayDelayKassa: TSmallintField
      FieldName = 'DayDelayKassa'
    end
    object quPostDayDelayBank: TSmallintField
      FieldName = 'DayDelayBank'
    end
  end
  object dsPost: TDataSource
    DataSet = quPost
    Left = 248
    Top = 56
  end
  object frxDBPost: TfrxDBDataset
    UserName = 'frxDBPost'
    CloseDataSource = False
    DataSource = dsPost
    BCDToCurrency = False
    Left = 248
    Top = 112
  end
  object frxReport1: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 38727.517971365740000000
    ReportOptions.LastChange = 38734.461786493060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 248
    Top = 280
    Datasets = <
      item
        DataSet = frxDBPost
        DataSetName = 'frxDBPost'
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
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 34.015770000000010000
        Top = 64.252010000000000000
        Width = 718.009912533333500000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Width = 75.590600000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 86.929190000000000000
          Width = 309.921460000000000000
          Height = 34.015770000000010000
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
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850650000000000000
          Width = 90.708720000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1057#1027#1057#1026#1056#1109#1057#8225#1056#1108#1056#176' '#1056#1113#1056#1106#1056#1038#1056#1038#1056#1106)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 487.559370000000000000
          Width = 90.708720000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1057#1027#1057#1026#1056#1109#1057#8225#1056#1108#1056#176' '#1056#8216#1056#176#1056#1029#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 158.740260000000000000
        Width = 718.009912533333500000
        DataSet = frxDBPost
        DataSetName = 'frxDBPost'
        RowCount = 0
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPost."PostNo"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 86.929190000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPost."Name"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 396.850650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPost."DayDelayKassa"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 487.559370000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPost."DayDelayBank"]')
          ParentFont = False
        end
      end
    end
  end
  object UpdateSQL1: TUpdateSQL
    Left = 40
    Top = 96
  end
end
