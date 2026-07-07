object fmComparePrihodRashod: TfmComparePrihodRashod
  Left = 145
  Top = 165
  BorderStyle = bsSingle
  Caption = #1057#1088#1072#1074#1085#1077#1085#1080#1077' '#1087#1088#1080#1093#1086#1076' - '#1088#1072#1089#1093#1086#1076
  ClientHeight = 760
  ClientWidth = 750
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 17
  object GroupBox1: TGroupBox
    Left = 0
    Top = 33
    Width = 369
    Height = 727
    Align = alLeft
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -14
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label3: TLabel
      Left = 8
      Top = 240
      Width = 73
      Height = 17
      Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
    end
    object GroupBox4: TGroupBox
      Left = 2
      Top = 19
      Width = 365
      Height = 60
      Align = alTop
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object Label1: TLabel
        Left = 16
        Top = 25
        Width = 9
        Height = 16
        Caption = #1089
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 167
        Top = 25
        Width = 19
        Height = 16
        Caption = #1087#1086
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DateTimePicker1: TDateTimePicker
        Left = 30
        Top = 20
        Width = 129
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object DateTimePicker2: TDateTimePicker
        Left = 197
        Top = 20
        Width = 129
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
    end
    object GroupBox6: TGroupBox
      Left = 2
      Top = 79
      Width = 365
      Height = 120
      Align = alTop
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 1
      object CheckListBox1: TCheckListBox
        Left = 2
        Top = 19
        Width = 361
        Height = 99
        Align = alClient
        ItemHeight = 17
        TabOrder = 0
      end
      object clbPoints: TCheckListBox
        Left = 2
        Top = 19
        Width = 361
        Height = 99
        Align = alClient
        ItemHeight = 17
        TabOrder = 1
      end
    end
    object CEdit: TComboEdit
      Left = 8
      Top = 264
      Width = 353
      Height = 22
      GlyphKind = gkEllipsis
      NumGlyphs = 1
      TabOrder = 2
      OnButtonClick = CEditButtonClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 369
    Top = 33
    Width = 381
    Height = 727
    Align = alLeft
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
    TabOrder = 1
    object clbCompany: TCheckListBox
      Left = 2
      Top = 19
      Width = 377
      Height = 706
      Align = alClient
      ItemHeight = 17
      PopupMenu = PopupMenu2
      TabOrder = 0
      OnKeyDown = clbCompanyKeyDown
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 750
    Height = 33
    ButtonHeight = 33
    ButtonWidth = 39
    Caption = 'ToolBar1'
    EdgeBorders = [ebLeft, ebRight, ebBottom]
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Hint = #1055#1077#1095#1072#1090#1100
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnClick = ToolButton2Click
    end
    object ToolButton3: TToolButton
      Left = 64
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName'
      'from Points'
      'order by PointNo')
    Left = 88
    Top = 328
    object quPointPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quPointPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
    object quPointDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'BASE.Points.DataBaseName'
      FixedChar = True
      Size = 50
    end
  end
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT CompanyNo, LTRIM(CompanyName ) CompanyName1, IsBrand'
      'FROM  Company '
      'ORDER BY CompanyName')
    Macros = <>
    Left = 488
    Top = 104
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quCompanyCompanyName1: TStringField
      FieldName = 'CompanyName1'
      FixedChar = True
    end
    object quCompanyIsBrand: TBooleanField
      FieldName = 'IsBrand'
    end
  end
  object frxComparePrihodRashod: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 43227.709525231480000000
    ReportOptions.LastChange = 43227.720149351850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxComparePrihodRashodGetValue
    Left = 528
    Top = 408
    Datasets = <
      item
        DataSet = frxDbComparePrihodRashod
        DataSetName = 'frxDbComparePrihodRashod'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 209.973333333333300000
      PaperHeight = 296.968333333333300000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333300000
        object Memo10: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1038#1057#1026#1056#176#1056#1030#1056#1029#1056#181#1056#1029#1056#1105#1056#181' '#1056#1111#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169' '#1056#1030' '#1056#1109#1057#1027#1056#1029#1056#1109#1056#1030#1056#1029#1056#1109#1056#8470' '#1056#177#1056#176#1056#183#1056#181' - '#1057 +
              #1026#1056#176#1057#1027#1057#8230#1056#1109#1056#1169' '#1056#1030' '#1056#177#1056#176#1056#183#1056#181' '#1056#1038#1056#1115#1056#1168)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 718.009912533333300000
        DataSet = frxDbComparePrihodRashod
        DataSetName = 'frxDbComparePrihodRashod'
        RowCount = 0
        object Memo6: TfrxMemoView
          Width = 415.748300000000000000
          Height = 18.897650000000000000
          DataField = 'NameTovar'
          DataSet = frxDbComparePrihodRashod
          DataSetName = 'frxDbComparePrihodRashod'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDbComparePrihodRashod."NameTovar"]')
        end
        object Memo7: TfrxMemoView
          Left = 415.748300000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'Prih'
          DataSet = frxDbComparePrihodRashod
          DataSetName = 'frxDbComparePrihodRashod'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbComparePrihodRashod."Prih"]')
        end
        object Memo8: TfrxMemoView
          Left = 529.134200000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'Ras'
          DataSet = frxDbComparePrihodRashod
          DataSetName = 'frxDbComparePrihodRashod'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbComparePrihodRashod."Ras"]')
        end
        object Memo9: TfrxMemoView
          Left = 642.520100000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'Diff'
          DataSet = frxDbComparePrihodRashod
          DataSetName = 'frxDbComparePrihodRashod'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDbComparePrihodRashod."Diff"]')
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 241.889920000000000000
        Width = 718.009912533333300000
        object Memo1: TfrxMemoView
          Left = 642.419312533333300000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 64.252010000000000000
        Width = 718.009912533333300000
        object Memo2: TfrxMemoView
          Width = 415.748300000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 415.748300000000000000
          Width = 113.385900000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169' '#1056#1030' '#1056#1109#1057#1027#1056#1029#1056#1109#1056#1030#1056#1029#1056#1109#1056#8470' '#1056#177#1056#176#1056#183#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 529.134200000000000000
          Width = 113.385900000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027#1057#8230#1056#1109#1056#1169' '#1056#1030' '#1056#177#1056#176#1056#183#1056#181' '#1056#1038#1056#1115#1056#1168)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 642.520100000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1056#1029#1056#1105#1057#8224#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object spComparePrihodRashod: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ComparePrihodRashod'
    Left = 528
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Company'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@OKPO'
        ParamType = ptInput
      end>
    object spComparePrihodRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spComparePrihodRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spComparePrihodRashodPrih: TBCDField
      FieldName = 'Prih'
      Precision = 38
      Size = 3
    end
    object spComparePrihodRashodRas: TBCDField
      FieldName = 'Ras'
      Precision = 38
      Size = 3
    end
    object spComparePrihodRashodDiff: TBCDField
      FieldName = 'Diff'
      Precision = 38
      Size = 3
    end
  end
  object dsComparePrihodRashod: TDataSource
    Left = 528
    Top = 280
  end
  object frxDbComparePrihodRashod: TfrxDBDataset
    UserName = 'frxDbComparePrihodRashod'
    CloseDataSource = False
    DataSet = spComparePrihodRashod
    Left = 528
    Top = 344
  end
  object PopupMenu2: TPopupMenu
    Left = 536
    Top = 536
    object N3: TMenuItem
      Caption = #1042#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077
      OnClick = N3Click
    end
    object N4: TMenuItem
      Caption = #1057#1085#1103#1090#1100' '#1074#1089#1077
      OnClick = N4Click
    end
    object N5: TMenuItem
      Caption = #1058#1086#1083#1100#1082#1086' "'#1073#1088#1077#1085#1076'"'
      OnClick = N5Click
    end
    object N6: TMenuItem
      Caption = #1058#1086#1083#1100#1082#1086' '#1085#1077' "'#1073#1088#1077#1085#1076'"'
      OnClick = N6Click
    end
  end
end
