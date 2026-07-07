object fmPrognozOplatEx: TfmPrognozOplatEx
  Left = 88
  Top = 184
  Width = 973
  Height = 492
  Caption = #1055#1088#1086#1075#1085#1086#1079' '#1086#1087#1083#1072#1090
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object StatusBar1: TStatusBar
    Left = 0
    Top = 440
    Width = 965
    Height = 19
    Panels = <
      item
        Width = 300
      end
      item
        Width = 50
      end>
    object ProgressBar1: TProgressBar
      Left = 0
      Top = 2
      Width = 369
      Height = 21
      TabOrder = 0
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 965
    Height = 56
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 961
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        Width = 961
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 948
      Height = 25
      AutoSize = True
      ButtonHeight = 21
      Caption = 'ToolBar1'
      TabOrder = 0
      DesignSize = (
        948
        23)
      object Label1: TLabel
        Left = 0
        Top = 2
        Width = 57
        Height = 21
        AutoSize = False
        Caption = #1060#1080#1083#1080#1072#1083#1099
      end
      object ToolButton1: TToolButton
        Left = 57
        Top = 2
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object ComboEdit1: TComboEdit
        Left = 65
        Top = 2
        Width = 360
        Height = 21
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        TabOrder = 0
        Text = 'ComboEdit1'
        OnButtonClick = ComboEdit1ButtonClick
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 27
      Width = 948
      Height = 25
      AutoSize = True
      ButtonHeight = 23
      Caption = 'ToolBar2'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 1
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acRecount
      end
      object ToolButton4: TToolButton
        Left = 23
        Top = 0
        Action = acPrintDetail
        DropdownMenu = PopupMenu2
        Style = tbsDropDown
      end
      object ToolButton3: TToolButton
        Left = 63
        Top = 0
        Action = axExit
      end
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 56
    Width = 965
    Height = 384
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 2
    TabStop = False
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = #1057#1074#1105#1088#1085#1091#1090#1086
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 957
        Height = 352
        Align = alClient
        AllowedSelections = [gstRecordBookmarks, gstAll]
        DataSource = dsDolg
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -14
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        OptionsEh = [dghFixed3D, dghHighlightFocus]
        PopupMenu = PopupMenu1
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnDblClick = acInfoExecute
        OnKeyDown = DBGridEh1KeyDown
        OnKeyPress = DBGridEh1KeyPress
        Columns = <
          item
            EditButtons = <>
            FieldName = 'NamePost'
            Footer.Value = #1048#1090#1086#1075#1086
            Footer.ValueType = fvtStaticText
            Footers = <>
            ReadOnly = True
            Title.Caption = #1055#1072#1088#1090#1085#1077#1088
            Width = 290
          end
          item
            EditButtons = <>
            FieldName = 'SummaDolg'
            Footer.FieldName = 'SummaDolg'
            Footer.ValueType = fvtSum
            Footers = <>
            ReadOnly = True
            Title.Caption = #1044#1086#1083#1075
            Width = 114
          end
          item
            EditButtons = <>
            FieldName = 'SummaKOplat'
            Footer.ValueType = fvtSum
            Footers = <>
            ReadOnly = True
            Title.Caption = #1050' '#1086#1087#1083#1072#1090#1077
            Width = 113
          end
          item
            EditButtons = <>
            FieldName = 'SummaOplat'
            Footer.FieldName = 'SummaOplat'
            Footer.ValueType = fvtSum
            Footers = <>
            Width = 113
          end
          item
            EditButtons = <>
            FieldName = 'SummaOstTov'
            Footer.FieldName = 'SummaOstTov'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1054#1089#1090'. '#1090#1086#1074#1072#1088#1072' '
            Width = 113
          end
          item
            EditButtons = <>
            FieldName = 'OKPO'
            Footers = <>
            ReadOnly = True
            Title.Caption = #1054#1050#1055#1054
            Width = 94
          end>
      end
    end
    object TabSheet2: TTabSheet
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 1
      object DBGridEh2: TDBGridEh
        Left = 0
        Top = 0
        Width = 957
        Height = 352
        Align = alClient
        DataSource = dsPrognozOplatEx
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -14
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        PopupMenu = PopupMenu3
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnTitleBtnClick = DBGridEh2TitleBtnClick
        Columns = <
          item
            EditButtons = <>
            FieldName = 'NamePost'
            Footers = <>
            ReadOnly = True
            Title.Caption = #1055#1072#1088#1090#1085#1077#1088
            Title.TitleButton = True
            Width = 290
          end
          item
            EditButtons = <>
            FieldName = 'PointName'
            Footers = <>
            ReadOnly = True
            Title.Caption = #1060#1080#1083#1080#1072#1083
            Title.TitleButton = True
            Width = 116
          end
          item
            EditButtons = <>
            FieldName = 'OKPO'
            Footers = <>
            ReadOnly = True
            Title.Caption = #1054#1050#1055#1054
            Width = 90
          end
          item
            EditButtons = <>
            FieldName = 'SummaDolg'
            Footers = <>
            ReadOnly = True
            Title.Caption = #1044#1086#1083#1075
            Width = 120
          end
          item
            EditButtons = <>
            FieldName = 'SummaKOplat'
            Footers = <>
            ReadOnly = True
            Title.Caption = #1050' '#1086#1087#1083#1072#1090#1077
            Width = 120
          end
          item
            EditButtons = <>
            FieldName = 'SummaOplat'
            Footer.FieldName = 'SummaOplat'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1054#1087#1083#1072#1090#1072
            Width = 120
          end
          item
            EditButtons = <>
            FieldName = 'DayDelay'
            Footers = <>
            ReadOnly = True
            Title.Caption = #1054#1090#1089#1088#1086#1095#1082#1072
            Width = 70
          end
          item
            EditButtons = <>
            FieldName = 'TovarKredit'
            Footers = <>
            ReadOnly = True
            Title.Caption = #1058'. '#1082#1088#1077#1076#1080#1090
            Width = 90
          end
          item
            EditButtons = <>
            FieldName = 'SummaOstTov'
            Footer.FieldName = 'SummaOstTov'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1054#1089#1090'. '#1090#1086#1074#1072#1088#1072
            Width = 120
          end>
      end
    end
  end
  object clbPoints: TCheckListBox
    Left = 256
    Top = 138
    Width = 149
    Height = 119
    ItemHeight = 17
    TabOrder = 3
    Visible = False
    OnExit = clbPointsExit
    OnKeyDown = clbPointsKeyDown
  end
  object mdDolg: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdDolgFilterRecord
    Left = 48
    Top = 136
    object mdDolgOKPO: TStringField
      FieldName = 'OKPO'
    end
    object mdDolgSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdDolgNamePost: TStringField
      FieldName = 'NamePost'
      Size = 50
    end
    object mdDolgSummaKOplat: TBCDField
      FieldName = 'SummaKOplat'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdDolgSummaOplat: TBCDField
      DisplayLabel = #1054#1087#1083#1072#1090#1072
      FieldName = 'SummaOplat'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdDolgTovarKreditIsNull: TBooleanField
      FieldName = 'TovarKreditIsNull'
    end
    object mdDolgSummaOstTov: TBCDField
      FieldName = 'SummaOstTov'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
  end
  object dsDolg: TDataSource
    DataSet = mdDolg
    Left = 48
    Top = 184
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 520
    Top = 176
    object acRecount: TAction
      Caption = #1056#1072#1089#1095#1080#1090#1072#1090#1100
      ImageIndex = 1
      OnExecute = acRecountExecute
    end
    object acInfo: TAction
      Caption = 'acInfo'
      OnExecute = acInfoExecute
    end
    object acActSverki: TAction
      Caption = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
      OnExecute = acActSverkiExecute
    end
    object axExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = axExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100' ('#1089#1074#1077#1088#1085#1091#1090#1086' '#1087#1086' '#1092#1080#1083#1080#1072#1083#1072#1084')'
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
    object acOnlyOplat: TAction
      Caption = #1058#1086#1083#1100#1082#1086' '#1089' '#1085#1077#1085#1091#1083#1077#1074#1086#1081' '#1086#1087#1083#1072#1090#1086#1081
      OnExecute = acOnlyOplatExecute
    end
    object acOnlyTovarKredit: TAction
      Caption = #1058#1086#1083#1100#1082#1086' '#1087#1072#1088#1090#1085#1077#1088#1099' '#1089' '#1090#1086#1074#1072#1088#1085#1099#1084' '#1082#1088#1077#1076#1080#1090#1086#1084
      OnExecute = acOnlyTovarKreditExecute
    end
    object acPrintDetail: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1086#1087#1083#1072#1090' ('#1088#1072#1079#1074#1077#1088#1085#1091#1090#1086' '#1087#1086' '#1092#1080#1083#1080#1072#1083#1072#1084')'
      ImageIndex = 0
      OnExecute = acPrintDetailExecute
    end
    object acOnlyTovarKreditDetail: TAction
      Caption = #1058#1086#1083#1100#1082#1086' '#1087#1072#1088#1090#1085#1077#1088#1099' '#1089' '#1090#1086#1074#1072#1088#1085#1099#1084' '#1082#1088#1077#1076#1080#1090#1086#1084
      OnExecute = acOnlyTovarKreditDetailExecute
    end
  end
  object spPrognozOplatEx: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PrognozOplatEx'
    Left = 432
    Top = 392
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.01.2005'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.2005'
      end>
    object spPrognozOplatExPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spPrognozOplatExOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object spPrognozOplatExNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object spPrognozOplatExSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spPrognozOplatExDayDelay: TSmallintField
      FieldName = 'DayDelay'
    end
    object spPrognozOplatExTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object spPrognozOplatExSummaKOplat: TBCDField
      FieldName = 'SummaKOplat'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object spPrognozOplatExPointName: TStringField
      FieldKind = fkLookup
      FieldName = 'PointName'
      LookupDataSet = dmDataModule.quPoints
      LookupKeyFields = 'PointNo'
      LookupResultField = 'PointName'
      KeyFields = 'PointNo'
      Lookup = True
    end
    object spPrognozOplatExSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spPrognozOplatExSummaOstTov: TBCDField
      FieldName = 'SummaOstTov'
      Precision = 18
      Size = 2
    end
  end
  object dsPrognozOplatEx: TDataSource
    DataSet = mdPrognozOplatEx
    Left = 320
    Top = 200
  end
  object PopupMenu1: TPopupMenu
    Left = 120
    Top = 120
    object N1: TMenuItem
      Action = acActSverki
    end
    object N2: TMenuItem
      Action = acPrint
    end
    object acPrintDetail1: TMenuItem
      Action = acPrintDetail
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = acOnlyTovarKredit
    end
    object N3: TMenuItem
      Action = acOnlyOplat
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset15'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OKPO=OKPO'
      'SummaDolg=SummaDolg'
      'NamePost=NamePost'
      'SummaKOplat=SummaKOplat'
      'SummaOplat=SummaOplat'
      'TovarKreditIsNull=TovarKreditIsNull'
      'SummaOstTov=SummaOstTov')
    DataSource = dsDolg
    Left = 56
    Top = 352
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38658.689573275500000000
    ReportOptions.LastChange = 39092.567768726850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 56
    Top = 392
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset15'
      end>
    Variables = <>
    Style = <>
  end
  object mdPrintDetail: TRxMemoryData
    FieldDefs = <
      item
        Name = 'PointName'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'SummaDolg'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'SummaKOplat'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'SummaOplat'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'NamePost'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'TovarKredit'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'DayDelay'
        DataType = ftSmallint
      end>
    Left = 456
    Top = 256
    object mdPrintDetailPointName: TStringField
      FieldName = 'PointName'
      Size = 50
    end
    object mdPrintDetailSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Size = 2
    end
    object mdPrintDetailSummaKOplat: TBCDField
      FieldName = 'SummaKOplat'
      Size = 2
    end
    object mdPrintDetailSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Size = 2
    end
    object mdPrintDetailNamePost: TStringField
      FieldName = 'NamePost'
      Size = 50
    end
    object mdPrintDetailTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      Size = 2
    end
    object mdPrintDetailDayDelay: TSmallintField
      FieldName = 'DayDelay'
    end
    object mdPrintDetailSummaOstTov: TBCDField
      FieldName = 'SummaOstTov'
      Size = 3
    end
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBDataset23'
    CloseDataSource = False
    DataSource = dsPrintDetail
    Left = 144
    Top = 352
  end
  object dsPrintDetail: TDataSource
    DataSet = mdPrintDetail
    Left = 456
    Top = 312
  end
  object PopupMenu2: TPopupMenu
    Left = 64
    Top = 64
    object N7: TMenuItem
      Action = acPrintDetail
    end
    object N6: TMenuItem
      Action = acPrint
    end
  end
  object mdPrognozOplatEx: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdPrognozOplatExFilterRecord
    Left = 312
    Top = 152
    object mdPrognozOplatExPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object mdPrognozOplatExOKPO: TStringField
      FieldName = 'OKPO'
      Size = 10
    end
    object mdPrognozOplatExNamePost: TStringField
      FieldName = 'NamePost'
      Size = 50
    end
    object mdPrognozOplatExSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPrognozOplatExDayDelay: TSmallintField
      FieldName = 'DayDelay'
    end
    object mdPrognozOplatExTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPrognozOplatExSummaKOplat: TBCDField
      FieldName = 'SummaKOplat'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPrognozOplatExSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPrognozOplatExPointName: TStringField
      FieldName = 'PointName'
    end
    object mdPrognozOplatExSummaOstTov: TBCDField
      FieldName = 'SummaOstTov'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
  end
  object PopupMenu3: TPopupMenu
    Left = 548
    Top = 119
    object N8: TMenuItem
      Action = acOnlyTovarKreditDetail
    end
  end
  object spSummaDo: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SummaDo'
    Left = 140
    Top = 224
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@PointNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftDateTime
        Name = '@DateToPlat'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@OKPO'
        ParamType = ptInput
        Value = '45'
      end>
    object spSummaDoSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 2
    end
  end
end
