object fmOstatkiFull: TfmOstatkiFull
  Left = 46
  Top = 197
  Width = 1096
  Height = 675
  Caption = #1054#1089#1090#1072#1090#1082#1080' '#1086#1089#1085#1086#1074#1085#1086#1081' '#1073#1099#1079#1099' '#1080' '#1073#1072#1079#1099' '#1057#1054#1061
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 16
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1088
    Height = 24
    AutoSize = True
    ButtonWidth = 39
    Caption = 'ToolBar1'
    EdgeBorders = [ebLeft, ebRight, ebBottom]
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = aRefresh
    end
    object ToolButton2: TToolButton
      Left = 39
      Top = 0
      Action = aExcel
    end
    object ToolButton3: TToolButton
      Left = 78
      Top = 0
      Action = aExit
    end
    object Label1: TLabel
      Left = 117
      Top = 0
      Width = 85
      Height = 22
      Caption = #1055#1077#1088#1080#1086#1076'  '#1089'   '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object DateTimePicker1: TDateTimePicker
      Left = 202
      Top = 0
      Width = 129
      Height = 22
      Date = 39115.000000000000000000
      Time = 39115.000000000000000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnChange = DateTimePicker1Change
    end
    object Label2: TLabel
      Left = 331
      Top = 0
      Width = 35
      Height = 22
      Caption = '  '#1087#1086'  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object DateTimePicker2: TDateTimePicker
      Left = 366
      Top = 0
      Width = 129
      Height = 22
      Date = 39115.000000000000000000
      Time = 39115.000000000000000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnChange = DateTimePicker1Change
    end
    object Label3: TLabel
      Left = 495
      Top = 0
      Width = 69
      Height = 22
      Alignment = taRightJustify
      Caption = #1060#1080#1083#1080#1072#1083'   '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object cbPoints: TComboBox
      Left = 564
      Top = 0
      Width = 160
      Height = 24
      ItemHeight = 16
      TabOrder = 2
      OnChange = cbPointsChange
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 104
    Width = 1088
    Height = 538
    Align = alClient
    AllowedOperations = [alopUpdateEh]
    DataSource = dsOstatkiFull
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -13
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghAutoSortMarking, dghMultiSortMarking, dghRowHighlight, dghDialogFind]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    TitleLines = 3
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NameTovar'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1086#1074#1072#1088#1072
        Title.TitleButton = True
        Width = 400
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        Title.Caption = #1041#1088#1077#1085#1076
        Title.SortIndex = 1
        Title.SortMarker = smDownEh
        Title.TitleButton = True
        Width = 150
      end
      item
        EditButtons = <>
        FieldName = 'OstMain'
        Footers = <>
        Title.Caption = #1054#1089#1085#1086#1074#1085#1086#1081' '#1086#1089#1090#1072#1090#1086#1082
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'OstSOH'
        Footers = <>
        Title.Caption = #1054#1089#1090#1072#1090#1086#1082' '#1057#1054#1061
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'Rashod'
        Footers = <>
        Title.Caption = #1055#1088#1086#1076#1072#1078#1080
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'RashodPost'
        Footers = <>
        Title.Caption = #1056#1072#1089#1093#1086#1076' '#1087#1086' '#1074#1099#1073#1088#1072#1085#1085#1099#1084' '#1082#1083#1080#1077#1085#1090#1072#1084
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'DemandSOH'
        Footers = <>
        Title.Caption = #1053#1077#1086#1087#1088#1080#1093#1086#1076#1086#1074#1072#1085#1085#1099#1077' '#1079#1072#1082#1091#1087#1082#1080
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'ZakazPallet'
        Footers = <>
        Title.Caption = #1047#1072#1082#1072#1079', '#1087#1072#1083#1083#1077#1090
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'ZakazPak'
        Footers = <>
        Title.Caption = #1047#1072#1082#1072#1079', '#1103#1097
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'Zakaz'
        Footers = <>
        Title.Caption = #1047#1072#1082#1072#1079', '#1096#1090
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'OstFull'
        Footers = <>
        Title.Caption = #1048#1058#1054#1043#1054' '#1086#1089#1090#1072#1090#1086#1082
        Width = 80
      end
      item
        DisplayFormat = '0'
        EditButtons = <>
        FieldName = 'StockInDays'
        Footers = <>
        Title.Caption = #1047#1072#1087#1072#1089' '#1074' '#1076#1085#1103#1093
        Width = 70
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 24
    Width = 1088
    Height = 40
    Align = alTop
    TabOrder = 2
    object Label4: TLabel
      Left = 583
      Top = 13
      Width = 56
      Height = 16
      Caption = #1041#1088#1077#1085#1076#1099
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 16
      Top = 13
      Width = 63
      Height = 16
      Caption = #1050#1083#1080#1077#1085#1090#1099
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cePost: TComboEdit
      Left = 90
      Top = 11
      Width = 454
      Height = 22
      GlyphKind = gkEllipsis
      NumGlyphs = 1
      TabOrder = 0
      OnButtonClick = cePostButtonClick
    end
    object ceCompany: TComboEdit
      Left = 651
      Top = 11
      Width = 425
      Height = 22
      GlyphKind = gkEllipsis
      NumGlyphs = 1
      TabOrder = 1
      OnButtonClick = ceCompanyButtonClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 64
    Width = 1088
    Height = 40
    Align = alTop
    TabOrder = 3
    DesignSize = (
      1088
      40)
    object Label6: TLabel
      Left = 16
      Top = 8
      Width = 62
      Height = 16
      Caption = #1050#1086#1083#1086#1085#1082#1080
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Microsoft Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cxChCBColumn: TcxCheckComboBox
      Left = 90
      Top = 8
      Anchors = [akLeft, akTop, akBottom]
      Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
      Properties.Items = <>
      Properties.OnChange = cxChCBColumnPropertiesChange
      TabOrder = 0
      Width = 983
    end
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName'
      'from Points'
      'order by PointNo')
    Left = 456
    Top = 160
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
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 344
    Top = 344
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = aExitExecute
    end
    object aRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 20
      OnExecute = aRefreshExecute
    end
    object aExcel: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 21
      OnExecute = aExcelExecute
      OnUpdate = aExcelUpdate
    end
  end
  object spOstatkiFull: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = spOstatkiFullBeforePost
    OnCalcFields = spOstatkiFullCalcFields
    ProcedureName = 'OstatkiFull'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@DateBegin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 43101d
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 43101d
      end
      item
        Name = '@PointNo'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 1
      end
      item
        Name = '@PostOKPO'
        DataType = ftString
        Size = 4
        Value = '('#39#39')'
      end
      item
        Name = '@OrderBy'
        DataType = ftString
        Size = 22
        Value = 'CompanyName, NameTovar'
      end
      item
        Name = '@Company'
        DataType = ftString
        Size = 7
        Value = '(1,2,3)'
      end>
    Left = 344
    Top = 160
    object spOstatkiFullTovarNo: TSmallintField
      FieldName = 'TovarNo'
      ReadOnly = True
    end
    object spOstatkiFullNameTovar: TStringField
      FieldName = 'NameTovar'
      ReadOnly = True
      Size = 50
    end
    object spOstatkiFullCompanyName: TStringField
      FieldName = 'CompanyName'
      ReadOnly = True
    end
    object spOstatkiFullOstMain: TBCDField
      FieldName = 'OstMain'
      ReadOnly = True
      DisplayFormat = '#,.##'
      Precision = 32
      Size = 3
    end
    object spOstatkiFullOstSOH: TBCDField
      FieldName = 'OstSOH'
      ReadOnly = True
      DisplayFormat = '#,.##'
      Precision = 32
      Size = 3
    end
    object spOstatkiFullRashod: TBCDField
      FieldName = 'Rashod'
      ReadOnly = True
      DisplayFormat = '#,.##'
      Precision = 32
      Size = 3
    end
    object spOstatkiFullDemandSOH: TBCDField
      FieldName = 'DemandSOH'
      ReadOnly = True
      DisplayFormat = '#,.##'
      Precision = 32
      Size = 3
    end
    object spOstatkiFullRashodPost: TBCDField
      FieldName = 'RashodPost'
      ReadOnly = True
      DisplayFormat = '#,.##'
      Precision = 32
      Size = 3
    end
    object spOstatkiFullKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object spOstatkiFullKolPakOnTray: TSmallintField
      FieldName = 'KolPakOnTray'
    end
    object spOstatkiFullZakaz: TBCDField
      FieldName = 'Zakaz'
      Precision = 32
      Size = 3
    end
    object spOstatkiFullZakazPak: TBCDField
      FieldName = 'ZakazPak'
      Precision = 18
      Size = 3
    end
    object spOstatkiFullZakazPallet: TBCDField
      FieldName = 'ZakazPallet'
      Precision = 18
      Size = 3
    end
    object spOstatkiFullOstFull: TBCDField
      FieldKind = fkCalculated
      FieldName = 'OstFull'
      DisplayFormat = '#,.##'
      Calculated = True
    end
    object spOstatkiFullStockInDays: TBCDField
      FieldKind = fkCalculated
      FieldName = 'StockInDays'
      Calculated = True
    end
  end
  object dsOstatkiFull: TDataSource
    DataSet = spOstatkiFull
    Left = 344
    Top = 216
  end
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT CompanyNo,  CompanyName , AddKey1,AddKey2'
      'FROM  Company '
      'ORDER BY CompanyName')
    Macros = <>
    Left = 544
    Top = 160
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
      Origin = 'BASE.Company.CompanyNo'
    end
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
    object quCompanyAddKey1: TBooleanField
      FieldName = 'AddKey1'
      Origin = 'BASE.Company.AddKey1'
    end
    object quCompanyAddKey2: TBooleanField
      FieldName = 'AddKey2'
      Origin = 'BASE.Company.AddKey2'
    end
  end
  object quWork: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 648
    Top = 160
    object quWorkZakaz: TBCDField
      FieldName = 'Zakaz'
    end
    object quWorkPointNo: TIntegerField
      FieldName = 'PointNo'
    end
    object quWorkTovarNo: TIntegerField
      FieldName = 'TovarNo'
    end
  end
  object MemData: TRxMemoryData
    FieldDefs = <>
    Left = 624
    Top = 360
    object MemDataTovarNo: TBCDField
      FieldName = 'TovarNo'
    end
    object MemDataZakaz: TBCDField
      FieldName = 'Zakaz'
    end
    object MemDataPointNo: TIntegerField
      FieldName = 'PointNo'
    end
  end
end
