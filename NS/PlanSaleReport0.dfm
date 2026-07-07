object fmPlanSaleReport: TfmPlanSaleReport
  Left = 42
  Top = 14
  Width = 785
  Height = 531
  Caption = #1054#1090#1095#1077#1090' '#1086' '#1074#1099#1087#1086#1083#1085#1077#1085#1080#1080' '#1087#1083#1072#1085#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 153
    Top = 28
    Width = 4
    Height = 469
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 777
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 773
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 760
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object cbMonth: TComboBox
        Left = 0
        Top = 0
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        Items.Strings = (
          #1103#1085#1074#1072#1088#1100
          #1092#1077#1074#1088#1072#1083#1100
          #1084#1072#1088#1090
          #1072#1087#1088#1077#1083#1100
          #1084#1072#1081
          #1080#1102#1085#1100
          #1080#1102#1083#1100
          #1072#1074#1075#1091#1089#1090
          #1089#1077#1085#1090#1103#1073#1088#1100
          #1086#1082#1090#1103#1073#1088#1100
          #1085#1086#1103#1073#1088#1100
          #1076#1077#1082#1072#1073#1088#1100)
      end
      object ToolButton1: TToolButton
        Left = 145
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object seYear: TSpinEdit
        Left = 153
        Top = 0
        Width = 88
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 1
        Value = 0
      end
      object ToolButton5: TToolButton
        Left = 241
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object cbGroupSotrud: TComboEdit
        Left = 249
        Top = 0
        Width = 304
        Height = 22
        GlyphKind = gkDropDown
        NumGlyphs = 1
        TabOrder = 2
        Text = 'cbGroupSotrud'
        OnButtonClick = cbGroupSotrudButtonClick
      end
      object ToolButton3: TToolButton
        Left = 553
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 561
        Top = 0
        Action = acStart
      end
      object ToolButton6: TToolButton
        Left = 584
        Top = 0
        Caption = 'ToolButton6'
        DropdownMenu = PopupMenu1
        ImageIndex = 0
        Style = tbsDropDown
        OnClick = ToolButton6Click
      end
      object ToolButton4: TToolButton
        Left = 620
        Top = 0
        Action = acExit
      end
    end
  end
  object PageControl1: TPageControl
    Left = 157
    Top = 28
    Width = 620
    Height = 469
    ActivePage = tsGroupSotrud
    Align = alClient
    TabOrder = 1
    object tsGroupSotrud: TTabSheet
      Caption = #1055#1086' '#1075#1088#1091#1087#1087'a'#1084' '#1072#1075#1077#1085#1090#1086#1074
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 441
        Align = alClient
        DataSource = dsPlanSaleSotrud
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'GroupSotrudName'
            Title.Caption = #1043#1088#1091#1087#1087#1072
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaPred'
            Title.Caption = #1057#1091#1084#1084#1072' '#1087#1088#1077#1076
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaPlan'
            Title.Caption = #1057#1091#1084#1084#1072' '#1087#1083#1072#1085
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaCurr'
            Title.Caption = #1057#1091#1084#1084#1072' '#1090#1077#1082#1091#1097'.'
            Width = 90
            Visible = True
          end>
      end
    end
    object tsAgent: TTabSheet
      Caption = 'tsAgent'
      ImageIndex = 3
      object RxDBGrid4: TRxDBGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 448
        Align = alClient
        DataSource = dsSotruds
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'SotrudName'
            Title.Caption = #1040#1075#1077#1085#1090
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaPrev'
            Title.Caption = #1057#1091#1084#1084#1072' '#1087#1088#1077#1076'.'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaPlan'
            Title.Caption = #1057#1091#1084#1084#1072' '#1087#1083#1072#1085
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaCurr'
            Title.Caption = #1057#1091#1084#1084#1072' '#1090#1077#1082#1091#1097'.'
            Width = 90
            Visible = True
          end>
      end
    end
    object tsCompanyOnSotrud: TTabSheet
      Caption = 'tsCompanyOnSotrud'
      ImageIndex = 4
      object RxDBGrid5: TRxDBGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 448
        Align = alClient
        DataSource = dsCompanyOnSotrud
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'CompanyName'
            Title.Caption = #1041#1088#1077#1085#1076
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaPred'
            Title.Caption = #1057#1091#1084#1084#1072' '#1087#1088#1077#1076'.'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaPlan'
            Title.Caption = #1057#1091#1084#1084#1072' '#1087#1083#1072#1085
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaCurr'
            Title.Caption = #1057#1091#1084#1084#1072' '#1090#1077#1082#1091#1097'.'
            Width = 90
            Visible = True
          end>
      end
    end
    object tsTovarOnSotrud: TTabSheet
      Caption = 'tsTovarOnSotrud'
      ImageIndex = 3
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 448
        Align = alClient
        DataSource = dsPlanSaleReportDetailSotrudCompany
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'NameTovar'
            Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KolPred'
            Title.Caption = #1050#1086#1083'-'#1074#1086' '#1087#1088#1077#1076'.'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KolPlan'
            Title.Caption = #1050#1086#1083'-'#1074#1086' '#1087#1083#1072#1085
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KolCurr'
            Title.Caption = #1050#1086#1083'-'#1074#1086' '#1090#1077#1082#1091#1097'.'
            Width = 90
            Visible = True
          end>
      end
    end
    object tsPostAddress: TTabSheet
      Caption = 'tsPostAddress'
      ImageIndex = 4
      object RxDBGrid3: TRxDBGrid
        Left = 0
        Top = 0
        Width = 612
        Height = 448
        Align = alClient
        DataSource = dsPlanSaleReportDetailSotrudTovar
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'NamePost'
            Title.Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
            Width = 221
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Address'
            Title.Caption = #1040#1076#1088#1077#1089
            Width = 147
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KolPred'
            Title.Caption = #1050#1086#1083'-'#1074#1086' '#1087#1088#1077#1076'.'
            Width = 68
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KolPlan'
            Title.Caption = #1050#1086#1083'-'#1074#1086' '#1087#1083#1072#1085
            Width = 68
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KolCurr'
            Title.Caption = #1050#1086#1083'-'#1074#1086' '#1090#1077#1082#1091#1097'.'
            Width = 68
            Visible = True
          end>
      end
    end
  end
  object clbGroupSotrud: TCheckListBox
    Left = 256
    Top = 280
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 2
    Visible = False
    OnExit = clbGroupSotrudExit
    OnKeyDown = clbGroupSotrudKeyDown
  end
  object TreeView1: TTreeView
    Left = 0
    Top = 28
    Width = 153
    Height = 469
    Align = alLeft
    HideSelection = False
    Indent = 19
    ReadOnly = True
    TabOrder = 3
    OnChange = TreeView1Change
  end
  object mdPlanSaleSotrud: TRxMemoryData
    FieldDefs = <>
    Left = 184
    Top = 96
    object mdPlanSaleSotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Size = 50
    end
    object mdPlanSaleSotrudSummaPred: TBCDField
      FieldName = 'SummaPred'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPlanSaleSotrudSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPlanSaleSotrudSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
  end
  object spPlanSaleReport: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PlanSaleReport_old'
    Left = 36
    Top = 75
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@GroupsSotrud'
        ParamType = ptInput
      end>
    object spPlanSaleReportSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spPlanSaleReportCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spPlanSaleReportCompanyGroupName: TStringField
      FieldName = 'CompanyGroupName'
      FixedChar = True
      Size = 50
    end
    object spPlanSaleReportGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object spPlanSaleReportSummaPred: TBCDField
      FieldName = 'SummaPred'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportKolPred: TBCDField
      FieldName = 'KolPred'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportKolPlan: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportKolCurr: TBCDField
      FieldName = 'KolCurr'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spPlanSaleReportCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spPlanSaleReportGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 684
    Top = 251
    object acStart: TAction
      Caption = 'acStart'
      ImageIndex = 1
      OnExecute = acStartExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acPrint0: TAction
      Caption = #1055#1086' '#1073#1088#1077#1085#1076#1072#1084'->'#1075#1088#1091#1087#1087#1072#1084' '#1072#1075#1077#1085#1090#1086#1074
      OnExecute = acPrint0Execute
    end
    object acPrint1: TAction
      Caption = #1055#1086' '#1075#1088#1091#1087#1087#1072#1084' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1077#1081
      OnExecute = acPrint1Execute
    end
    object acPrint2: TAction
      Caption = #1055#1086#1076#1077#1090#1072#1083#1100#1085#1086' '#1087#1086' '#1072#1075#1077#1085#1090#1091
      OnExecute = acPrint2Execute
    end
    object acPrint3: TAction
      Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1040#1075#1077#1085#1090' -> '#1041#1088#1077#1085#1076
      Hint = #1058#1086#1088#1075#1086#1074#1099#1081' '#1040#1075#1077#1085#1090' -> '#1041#1088#1077#1085#1076
      OnExecute = acPrint3Execute
    end
  end
  object dsPlanSaleSotrud: TDataSource
    DataSet = mdPlanSaleSotrud
    Left = 188
    Top = 158
  end
  object mdPlanSaleCompany: TRxMemoryData
    FieldDefs = <>
    Left = 452
    Top = 84
    object mdPlanSaleCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      Size = 50
    end
    object mdPlanSaleCompanySummaPrev: TBCDField
      FieldName = 'SummaPrev'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPlanSaleCompanySummaPlan: TBCDField
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPlanSaleCompanySummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
  end
  object dsPlanSaleCompany: TDataSource
    DataSet = mdPlanSaleCompany
    Left = 452
    Top = 156
  end
  object mdPlanSaleGroupCompany: TRxMemoryData
    FieldDefs = <>
    Left = 180
    Top = 308
    object mdPlanSaleGroupCompanyCompanyGroupName: TStringField
      FieldName = 'CompanyGroupName'
      Size = 50
    end
    object mdPlanSaleGroupCompanySummaPlan: TBCDField
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPlanSaleGroupCompanySummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdPlanSaleGroupCompanySummaPrev: TBCDField
      FieldName = 'SummaPrev'
      Size = 2
    end
    object mdPlanSaleGroupCompanyKolPred: TBCDField
      FieldName = 'KolPred'
      Size = 3
    end
    object mdPlanSaleGroupCompanyKolPlan: TBCDField
      FieldName = 'KolPlan'
      Size = 3
    end
    object mdPlanSaleGroupCompanyKolCurr: TBCDField
      FieldName = 'KolCurr'
      Size = 3
    end
  end
  object dsPlanSaleGroupCompany: TDataSource
    DataSet = mdPlanSaleGroupCompany
    Left = 180
    Top = 364
  end
  object quGroupSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select GroupSotrudNo,GroupSotrudName'
      'from GroupSotrud'
      'where %_where'
      'order by GroupSotrudNo')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 644
    Top = 4
    object quGroupSotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object quGroupSotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 596
    Top = 20
    object acPrint01: TMenuItem
      Action = acPrint0
    end
    object N1: TMenuItem
      Action = acPrint1
    end
    object N2: TMenuItem
      Action = acPrint2
    end
    object N3: TMenuItem
      Action = acPrint3
    end
  end
  object mdPrint0: TRxMemoryData
    Active = True
    FieldDefs = <
      item
        Name = 'CompanyGroupName'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'GroupSotrudName'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'SummaPred'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'SummaPlan'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'SummaCurr'
        DataType = ftBCD
        Precision = 32
        Size = 3
      end
      item
        Name = 'KolPred'
        DataType = ftBCD
        Size = 3
      end
      item
        Name = 'KolPlan'
        DataType = ftBCD
        Size = 3
      end
      item
        Name = 'KolCurr'
        DataType = ftBCD
        Size = 3
      end>
    OnCalcFields = mdPrint0CalcFields
    Left = 60
    Top = 284
    object mdPrint0CompanyGroupName: TStringField
      DisplayWidth = 24
      FieldName = 'CompanyGroupName'
      Size = 50
    end
    object mdPrint0GroupSotrudName: TStringField
      DisplayWidth = 35
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object mdPrint0SummaPred: TBCDField
      DisplayWidth = 19
      FieldName = 'SummaPred'
      Precision = 32
      Size = 3
    end
    object mdPrint0SummaPlan: TBCDField
      DisplayWidth = 40
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 3
    end
    object mdPrint0SummaCurr: TBCDField
      DisplayWidth = 40
      FieldName = 'SummaCurr'
      Precision = 32
      Size = 3
    end
    object mdPrint0KolPred: TBCDField
      FieldName = 'KolPred'
      Size = 3
    end
    object mdPrint0KolPlan: TBCDField
      FieldName = 'KolPlan'
      Size = 3
    end
    object mdPrint0KolCurr: TBCDField
      FieldName = 'KolCurr'
      Size = 3
    end
    object mdPrint0PercentKol: TBCDField
      FieldKind = fkCalculated
      FieldName = 'PercentKol'
      Size = 2
      Calculated = True
    end
    object mdPrint0PercentSumma: TBCDField
      FieldKind = fkCalculated
      FieldName = 'PercentSumma'
      Size = 2
      Calculated = True
    end
  end
  object dsPrint0: TDataSource
    DataSet = mdPrint0
    Left = 60
    Top = 332
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = mdPrint0
    Left = 60
    Top = 388
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38730.760812777800000000
    ReportOptions.LastChange = 38783.511567743060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 60
    Top = 436
    Datasets = <
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxDBPlanSaleGroupCompany'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = -0.000000000000001273
          Width = 495.118430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset2
        DataSetName = 'frxDBPlanSaleGroupCompany'
        RowCount = 0
        object Memo14: TfrxMemoView
          Left = 3.779530000000000000
          Top = 0.000000000000000416
          Width = 213.889920000000000000
          Height = 18.897650000000000000
          DataField = 'CompanyGroupName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPlanSaleGroupCompany."CompanyGroupName"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 217.669450000000000000
          Top = 0.000000000000000416
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataField = 'SummaPrev'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanSaleGroupCompany."SummaPrev"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 284.661616670000000000
          Top = 0.000000000000000416
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataField = 'KolPred'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanSaleGroupCompany."KolPred"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 351.653783330000000000
          Top = 0.000000000000000416
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataField = 'SummaPlan'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanSaleGroupCompany."SummaPlan"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 418.645950000000000000
          Top = 0.000000000000000416
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataField = 'KolPlan'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanSaleGroupCompany."KolPlan"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 485.638116670000000000
          Top = 0.000000000000000416
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataField = 'SummaCurr'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanSaleGroupCompany."SummaCurr"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 552.630283330000000000
          Top = 0.000000000000000416
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataField = 'KolCurr'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanSaleGroupCompany."KolCurr"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 619.622450000000000000
          Top = 0.000000000000000416
          Width = 59.212636670000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBPlanSaleGroupCompany."SummaPlan">>0,(<frxDBPlanSaleGr' +
              'oupCompany."SummaCurr">/<frxDBPlanSaleGroupCompany."SummaPlan">)' +
              '*100,0)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = -0.000000000000001485
          Width = 213.889920000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 217.669450000000000000
          Top = -0.000000000000001485
          Width = 133.984333330000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#181#1056#1169'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 217.669450000000000000
          Top = 18.897650000000000000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 284.661616670000000000
          Top = 18.897650000000000000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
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
        object Memo6: TfrxMemoView
          Left = 351.653783330000000000
          Top = -0.000000000000001485
          Width = 133.984333330000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 351.653783330000000000
          Top = 18.897650000000000000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 418.645950000000000000
          Top = 18.897650000000000000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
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
        object Memo9: TfrxMemoView
          Left = 485.638116670000000000
          Top = -0.000000000000001485
          Width = 133.984333330000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 485.638116670000000000
          Top = 18.897650000000000000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 552.630283330000000000
          Top = 18.897650000000000000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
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
        object Memo12: TfrxMemoView
          Left = 619.622450000000000000
          Top = -0.000000000000001485
          Width = 59.212636670000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '%')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 26.456710000000000000
        Top = 241.889920000000000000
        Width = 718.110700000000000000
        object Memo13: TfrxMemoView
          Left = 3.779530000000000000
          Top = 7.559059999999977000
          Width = 213.889920000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 217.669450000000000000
          Top = 7.559059999999977000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanSaleGroupCompany."SummaPrev">)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 284.661616670000000000
          Top = 7.559059999999977000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanSaleGroupCompany."KolPred">)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 351.653783330000000000
          Top = 7.559059999999977000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanSaleGroupCompany."SummaPlan">)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 418.645950000000000000
          Top = 7.559059999999977000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanSaleGroupCompany."KolPlan">)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 485.638116670000000000
          Top = 7.559059999999977000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanSaleGroupCompany."SummaCurr">)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 552.630283330000000000
          Top = 7.559059999999977000
          Width = 66.992166670000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBPlanSaleGroupCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPlanSaleGroupCompany."KolCurr">)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 619.622450000000000000
          Top = 7.559059999999977000
          Width = 59.212636670000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBPlanSaleGroupCompany."SummaPlan">)>0,(SUM(<frxDBP' +
              'lanSaleGroupCompany."SummaCurr">)/SUM(<frxDBPlanSaleGroupCompany' +
              '."SummaPlan">))*100,0)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBPlanSaleGroupCompany'
    CloseDataSource = False
    DataSet = mdPlanSaleGroupCompany
    Left = 180
    Top = 420
  end
  object dsPlanSaleReport: TDataSource
    DataSet = spPlanSaleReport
    Left = 40
    Top = 132
  end
  object mdSotruds: TRxMemoryData
    FieldDefs = <
      item
        Name = 'SummaPlan'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'SummaPrev'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'SummaCurr'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'SotrudNo'
        DataType = ftSmallint
      end
      item
        Name = 'SotrudName'
        DataType = ftString
        Size = 50
      end>
    OnFilterRecord = mdSotrudsFilterRecord
    Left = 264
    Top = 100
    object mdSotrudsSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      DisplayFormat = '0.00#,##'
      Size = 2
    end
    object mdSotrudsSummaPrev: TBCDField
      FieldName = 'SummaPrev'
      DisplayFormat = '0.00#,##'
      Size = 2
    end
    object mdSotrudsSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '0.00#,##'
      Size = 2
    end
    object mdSotrudsSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object mdSotrudsSotrudName: TStringField
      FieldName = 'SotrudName'
      Size = 50
    end
    object mdSotrudsGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
  end
  object dsSotruds: TDataSource
    DataSet = mdSotruds
    Left = 264
    Top = 156
  end
  object mdCompanyOnSotrud: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdCompanyOnSotrudFilterRecord
    Left = 344
    Top = 96
    object mdCompanyOnSotrudSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object mdCompanyOnSotrudCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object mdCompanyOnSotrudCompanyName: TStringField
      FieldName = 'CompanyName'
      Size = 50
    end
    object mdCompanyOnSotrudSummaPred: TBCDField
      FieldName = 'SummaPred'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdCompanyOnSotrudSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object mdCompanyOnSotrudSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
  end
  object dsCompanyOnSotrud: TDataSource
    DataSet = mdCompanyOnSotrud
    Left = 344
    Top = 156
  end
  object spPlanSaleReportDetailSotrudCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PlanSaleReportDetailSotrudCompany'
    Left = 568
    Top = 108
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@CompanyNo'
        ParamType = ptInput
      end>
    object spPlanSaleReportDetailSotrudCompanyTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spPlanSaleReportDetailSotrudCompanyNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spPlanSaleReportDetailSotrudCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spPlanSaleReportDetailSotrudCompanySummaPred: TBCDField
      FieldName = 'SummaPred'
      DisplayFormat = '0.00#,##'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudCompanySummaPlan: TBCDField
      FieldName = 'SummaPlan'
      DisplayFormat = '0.00#,##'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudCompanySummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '0.00#,##'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudCompanyKolPred: TBCDField
      FieldName = 'KolPred'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudCompanyKolPlan: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudCompanyKolCurr: TBCDField
      FieldName = 'KolCurr'
      Precision = 32
      Size = 3
    end
  end
  object dsPlanSaleReportDetailSotrudCompany: TDataSource
    DataSet = spPlanSaleReportDetailSotrudCompany
    Left = 568
    Top = 148
  end
  object spPlanSaleReportDetailSotrudTovar: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PlanSaleReportDetailSotrudTovar'
    Left = 672
    Top = 92
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
      end>
    object spPlanSaleReportDetailSotrudTovarNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object spPlanSaleReportDetailSotrudTovarAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spPlanSaleReportDetailSotrudTovarKolPred: TBCDField
      FieldName = 'KolPred'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudTovarKolPlan: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudTovarKolCurr: TBCDField
      FieldName = 'KolCurr'
      Precision = 32
      Size = 3
    end
  end
  object dsPlanSaleReportDetailSotrudTovar: TDataSource
    DataSet = spPlanSaleReportDetailSotrudTovar
    Left = 720
    Top = 156
  end
  object spPlanSaleReportDetailSotrud: TStoredProc
    DatabaseName = 'Base'
    OnFilterRecord = spPlanSaleReportDetailSotrudFilterRecord
    StoredProcName = 'dbo.PlanSaleReportDetailSotrud'
    Left = 601
    Top = 332
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
      end>
    object spPlanSaleReportDetailSotrudNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object spPlanSaleReportDetailSotrudAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spPlanSaleReportDetailSotrudCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spPlanSaleReportDetailSotrudNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spPlanSaleReportDetailSotrudKolPred: TBCDField
      FieldName = 'KolPred'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudKolPlan: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudKolCurr: TBCDField
      FieldName = 'KolCurr'
      Precision = 32
      Size = 3
    end
    object spPlanSaleReportDetailSotrudSummaPred: TBCDField
      FieldName = 'SummaPred'
      Precision = 32
      Size = 2
    end
    object spPlanSaleReportDetailSotrudSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object spPlanSaleReportDetailSotrudSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      Precision = 32
      Size = 2
    end
  end
  object frxDBDataset3: TfrxDBDataset
    UserName = 'frxDBpPlanSaleReportDetailSotrud'
    CloseDataSource = False
    DataSet = spPlanSaleReportDetailSotrud
    Left = 601
    Top = 396
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38779.637638518520000000
    ReportOptions.LastChange = 38779.763471678240000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 601
    Top = 452
    Datasets = <
      item
        DataSet = frxDBDataset3
        DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.001250000000000000
      RightMargin = 10.001250000000000000
      TopMargin = 10.001250000000000000
      BottomMargin = 10.001250000000000000
      object MasterData1: TfrxMasterData
        Height = 16.000000000000000000
        Top = 228.000000000000000000
        Width = 718.101251175000100000
        DataSet = frxDBDataset3
        DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
        RowCount = 0
        object Memo1: TfrxMemoView
          Width = 296.000000000000000000
          Height = 16.000000000000000000
          DataField = 'NameTovar'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBpPlanSaleReportDetailSotrud."NameTovar"]')
        end
        object Memo2: TfrxMemoView
          Left = 296.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataField = 'KolPred'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBpPlanSaleReportDetailSotrud."KolPred"]')
        end
        object Memo3: TfrxMemoView
          Left = 364.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataField = 'SummaPred'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBpPlanSaleReportDetailSotrud."SummaPred"]')
        end
        object Memo4: TfrxMemoView
          Left = 436.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataField = 'KolPlan'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBpPlanSaleReportDetailSotrud."KolPlan"]')
        end
        object Memo5: TfrxMemoView
          Left = 504.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataField = 'SummaPlan'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBpPlanSaleReportDetailSotrud."SummaPlan"]')
        end
        object Memo6: TfrxMemoView
          Left = 576.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataField = 'KolCurr'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBpPlanSaleReportDetailSotrud."KolCurr"]')
        end
        object Memo7: TfrxMemoView
          Left = 644.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataField = 'SummaCurr'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBpPlanSaleReportDetailSotrud."SummaCurr"]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 16.000000000000000000
        Top = 124.000000000000000000
        Width = 718.101251175000100000
        Condition = 
          '<frxDBpPlanSaleReportDetailSotrud."NamePost">+<frxDBpPlanSaleRep' +
          'ortDetailSotrud."Address">'
        object Memo8: TfrxMemoView
          Width = 716.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              '[<frxDBpPlanSaleReportDetailSotrud."NamePost">+<frxDBpPlanSaleRe' +
              'portDetailSotrud."Address">]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 32.000000000000000000
        Top = 68.000000000000000000
        Width = 718.101251175000100000
        object Memo9: TfrxMemoView
          Width = 296.000000000000000000
          Height = 32.000000000000000000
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
        object Memo10: TfrxMemoView
          Left = 296.000000000000000000
          Width = 140.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#181#1056#1169#1057#8249#1056#1169#1057#1107#1057#8240#1056#1105#1056#8470' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 296.000000000000000000
          Top = 16.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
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
        end
        object Memo12: TfrxMemoView
          Left = 364.000000000000000000
          Top = 16.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 436.000000000000000000
          Width = 140.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 436.000000000000000000
          Top = 16.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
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
        end
        object Memo15: TfrxMemoView
          Left = 504.000000000000000000
          Top = 16.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 576.000000000000000000
          Width = 140.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 576.000000000000000000
          Top = 16.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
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
        end
        object Memo18: TfrxMemoView
          Left = 644.000000000000000000
          Top = 16.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        Height = 20.000000000000000000
        Top = 16.000000000000000000
        Width = 718.101251175000100000
        object Memo19: TfrxMemoView
          Width = 708.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 16.000000000000000000
        Top = 164.000000000000000000
        Width = 718.101251175000100000
        Condition = 'frxDBpPlanSaleReportDetailSotrud."CompanyName"'
        object Memo20: TfrxMemoView
          Width = 716.000000000000000000
          Height = 16.000000000000000000
          DataField = 'CompanyName'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBpPlanSaleReportDetailSotrud."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 16.000000000000000000
        Top = 300.000000000000000000
        Width = 718.101251175000100000
        object Memo21: TfrxMemoView
          Left = 296.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."KolPred">)]')
        end
        object Memo22: TfrxMemoView
          Left = 364.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."SummaPred">)]')
        end
        object Memo23: TfrxMemoView
          Left = 436.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."KolPlan">)]')
        end
        object Memo24: TfrxMemoView
          Left = 504.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."SummaPlan">)]')
        end
        object Memo25: TfrxMemoView
          Left = 576.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."KolCurr">)]')
        end
        object Memo26: TfrxMemoView
          Left = 644.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."SummaCurr">)]')
        end
        object Memo27: TfrxMemoView
          Width = 296.000000000000000000
          Height = 16.000000000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 48.000000000000000000
        Top = 352.000000000000000000
        Width = 718.101251175000100000
        object Memo28: TfrxMemoView
          Left = 296.000000000000000000
          Top = 4.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."KolPred">)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 364.000000000000000000
          Top = 4.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."SummaPred">)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 436.000000000000000000
          Top = 4.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."KolPlan">)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 504.000000000000000000
          Top = 4.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."SummaPlan">)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 576.000000000000000000
          Top = 4.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."KolCurr">)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 644.000000000000000000
          Top = 4.000000000000000000
          Width = 72.000000000000000000
          Height = 16.000000000000000000
          DataSet = frxDBDataset3
          DataSetName = 'frxDBpPlanSaleReportDetailSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBpPlanSaleReportDetailSotrud."SummaCurr">)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Top = 4.000000000000000000
          Width = 296.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 576.000000000000000000
          Top = 24.000000000000000000
          Width = 68.000000000000000000
          Height = 16.000000000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              '[(<SUM(<frxDBpPlanSaleReportDetailSotrud."SummaCurr">)>/<SUM(<fr' +
              'xDBpPlanSaleReportDetailSotrud."SummaPlan">)>)*100]%')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 316.000000000000000000
          Top = 24.000000000000000000
          Width = 260.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '% '#1056#1030#1056#1111#1056#1109#1056#187#1056#1029#1056#181#1056#1029#1056#1105#1057#1039' '#1056#1111#1056#187#1056#176#1056#1029#1056#176)
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 4.000000000000000000
        Top = 268.000000000000000000
        Width = 718.101251175000100000
      end
    end
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38793.604323715300000000
    ReportOptions.LastChange = 38793.814444976850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 297
    Top = 436
    Datasets = <
      item
        DataSet = frxDBDataset4
        DataSetName = 'frxDBDataset4'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      VGuides.Strings = (
        '1065,82746'
        '3,77953')
      object ReportTitle1: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo36: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000000000
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Date]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 215.433210000000000000
        Width = 1084.725110000000000000
        DataSet = frxDBDataset4
        DataSetName = 'frxDBDataset4'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          DataField = 'CompanyName'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset4."CompanyName"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 151.181200000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataField = 'PlSumma'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."PlSumma"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 219.212740000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'PlKol'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."PlKol"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 279.685220000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'PlKolPos'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."PlKolPos"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 340.157700000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'PlKolToch'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."PlKolToch"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 400.630180000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataField = 'TekSumma'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."TekSumma"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 468.661720000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'TekKol'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."TekKol"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 529.134200000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'TekKolPos'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."TekKolPos"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 589.606680000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataField = 'TekKolToch'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."TekKolToch"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 653.858690000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataField = 'PersSumma'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."PersSumma"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 721.890230000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'PersKol'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."PersKol"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 782.362710000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'PersKolToch'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."PersKolToch"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 842.835190000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataField = 'PersKolPos'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."PersKolPos"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 907.087200000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'NeadSum'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."NeadSum"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 986.457330000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'NeadKol'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset4."NeadKol"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 173.858380000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDBDataset4."SotrudNo"'
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Width = 1062.047930000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              '[frxDBDataset4."SotrudName"] - ('#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#183#1056#176#1056#1108#1057#1026#1056#181#1056#1111#1056#187#1057#8216#1056#1029#1056#1029 +
              #1057#8249#1057#8230' '#1057#8218#1056#1109#1057#8225#1056#181#1056#1108' [frxDBDataset4."KolZakrPost"] )')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 15.118120000000000000
        Top = 253.228510000000000000
        Width = 1084.725110000000000000
        object Memo37: TfrxMemoView
          Left = 3.779530000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 151.181200000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PlSumma">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 219.212740000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PlKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 279.685220000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PlKolPos">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 340.157700000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PlKolToch">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 400.630180000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."TekSumma">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 468.661720000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."TekKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 529.134200000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."TekKolPos">,MasterData1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 589.606680000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."TekKolToch">,MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 653.858690000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PersSumma">,MasterData1)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 721.890230000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PersKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 782.362710000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PersKolToch">,MasterData1)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 842.835190000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PersKolPos">,MasterData1)]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 907.087200000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."NeadSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 986.457330000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."NeadKol">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 328.819110000000000000
        Width = 1084.725110000000000000
        object Memo52: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 151.181200000000000000
          Top = 3.779530000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PlSumma">,MasterData1)]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 219.212740000000000000
          Top = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PlKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 279.685220000000000000
          Top = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PlKolPos">,MasterData1)]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 340.157700000000000000
          Top = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PlKolToch">,MasterData1)]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 400.630180000000000000
          Top = 3.779530000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."TekSumma">,MasterData1)]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 468.661720000000000000
          Top = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."TekKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 529.134200000000000000
          Top = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."TekKolPos">,MasterData1)]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 589.606680000000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."TekKolToch">,MasterData1)]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 653.858690000000000000
          Top = 3.779530000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PersSumma">,MasterData1)]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 721.890230000000000000
          Top = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PersKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 782.362710000000000000
          Top = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PersKolToch">,MasterData1)]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 842.835190000000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."PersKolPos">,MasterData1)]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 907.087200000000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."NeadSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 986.457330000000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDataset4'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset4."NeadKol">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 45.354360000000000000
        Top = 68.031540000000000000
        Width = 1084.725110000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Top = 0.000000000000000007
          Width = 147.401670000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 151.181200000000000000
          Top = 18.897650000000000000
          Width = 68.031540000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 219.212740000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 279.685220000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 340.157700000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1057#8218#1056#1109#1057#1026#1056#1110'. '#1057#8218#1056#1109#1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 907.087200000000000000
          Top = 18.897650000000000000
          Width = 79.370130000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 986.457330000000000000
          Top = 18.897650000000000000
          Width = 79.370130000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 400.630180000000000000
          Top = 18.897650000000000000
          Width = 68.031540000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 468.661720000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 529.134200000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 589.606680000000000000
          Top = 18.897650000000000000
          Width = 64.252010000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1057#8218#1056#1109#1057#1026#1056#1110'. '#1057#8218#1056#1109#1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 653.858690000000000000
          Top = 18.897650000000000000
          Width = 68.031540000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 721.890230000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 782.362710000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'. '#1056#1118#1056#1109#1057#1026#1056#1110'. '#1057#8218#1056#1109#1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 842.835190000000000000
          Top = 18.897650000000000000
          Width = 64.252010000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1057#8225#1056#1108#1056#1105' + '#1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 151.181200000000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 400.630180000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 653.858690000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1030#1057#8249#1056#1111#1056#1109#1056#187#1056#1029#1056#181#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 907.087200000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1109#1056#177#1057#8230#1056#1109#1056#1169#1056#1105#1056#1112#1056#1109' '#1056#1030' '#1056#1169#1056#181#1056#1029#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBDataset4: TfrxDBDataset
    UserName = 'frxDBDataset4'
    CloseDataSource = False
    DataSet = mdSotrudCompany
    Left = 297
    Top = 396
  end
  object mdSotrudCompany: TRxMemoryData
    FieldDefs = <
      item
        Name = 'SotrudNo'
        DataType = ftSmallint
      end
      item
        Name = 'SotrudName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'CompanyNo'
        DataType = ftSmallint
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PlSumma'
        DataType = ftCurrency
      end
      item
        Name = 'PlKol'
        DataType = ftInteger
      end
      item
        Name = 'PlKolPos'
        DataType = ftInteger
      end
      item
        Name = 'PlKolToch'
        DataType = ftInteger
      end
      item
        Name = 'TekSumma'
        DataType = ftCurrency
      end
      item
        Name = 'TekKol'
        DataType = ftInteger
      end
      item
        Name = 'TekKolPos'
        DataType = ftInteger
      end
      item
        Name = 'TekKolToch'
        DataType = ftInteger
      end
      item
        Name = 'PersSumma'
        DataType = ftCurrency
      end
      item
        Name = 'PersKol'
        DataType = ftCurrency
      end
      item
        Name = 'PersKolPos'
        DataType = ftCurrency
      end
      item
        Name = 'PersKolToch'
        DataType = ftCurrency
      end
      item
        Name = 'NeadSum'
        DataType = ftCurrency
      end
      item
        Name = 'NeadKol'
        DataType = ftInteger
      end
      item
        Name = 'KolZakrPost'
        DataType = ftSmallint
      end>
    Left = 361
    Top = 388
    object mdSotrudCompanySotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object mdSotrudCompanySotrudName: TStringField
      FieldName = 'SotrudName'
    end
    object mdSotrudCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object mdSotrudCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
    end
    object mdSotrudCompanyPlSumma: TCurrencyField
      FieldName = 'PlSumma'
    end
    object mdSotrudCompanyPlKol: TIntegerField
      FieldName = 'PlKol'
    end
    object mdSotrudCompanyPlKolPos: TIntegerField
      FieldName = 'PlKolPos'
    end
    object mdSotrudCompanyPlKolToch: TIntegerField
      FieldName = 'PlKolToch'
    end
    object mdSotrudCompanyTekSumma: TCurrencyField
      FieldName = 'TekSumma'
    end
    object mdSotrudCompanyTekKol: TIntegerField
      FieldName = 'TekKol'
    end
    object mdSotrudCompanyTekKolPos: TIntegerField
      FieldName = 'TekKolPos'
    end
    object mdSotrudCompanyTekKolToch: TIntegerField
      FieldName = 'TekKolToch'
    end
    object mdSotrudCompanyPersSumma: TCurrencyField
      FieldName = 'PersSumma'
    end
    object mdSotrudCompanyPersKol: TCurrencyField
      FieldName = 'PersKol'
    end
    object mdSotrudCompanyPersKolPos: TCurrencyField
      FieldName = 'PersKolPos'
    end
    object mdSotrudCompanyPersKolToch: TCurrencyField
      FieldName = 'PersKolToch'
    end
    object mdSotrudCompanyNeadSum: TCurrencyField
      FieldName = 'NeadSum'
    end
    object mdSotrudCompanyNeadKol: TIntegerField
      FieldName = 'NeadKol'
    end
    object mdSotrudCompanyKolZakrPost: TSmallintField
      FieldName = 'KolZakrPost'
    end
  end
  object KolPos: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo, CompanyNo, count(*) as KolPos from'
      '( Select PlanSale.SotrudNo, Tovar.CompanyNo, PlanSale.tovarNo'
      ' from plansale, Tovar'
      'Where'
      '      PlanSale.TovarNo=Tovar.TovarNo and'
      '      Year(DatePlan)=:Year and'
      '      Month(DatePlan)=:Month'
      
        'Group by PlanSale.SotrudNo, Tovar.CompanyNo, PlanSale.TovarNo) a' +
        's mm'
      'Group by SotrudNo, CompanyNo')
    Macros = <>
    Left = 361
    Top = 436
    ParamData = <
      item
        DataType = ftString
        Name = 'Year'
        ParamType = ptInput
        Value = '2006'
      end
      item
        DataType = ftString
        Name = 'Month'
        ParamType = ptInput
        Value = '01'
      end>
    object KolPosKolPos: TIntegerField
      FieldName = 'KolPos'
    end
    object KolPosSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object KolPosCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
  end
  object KolToch: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo, CompanyNo, count(*) as KolToch from'
      
        '( Select PlanSale.SotrudNo, Tovar.CompanyNo, PlanSale.AddressNo,' +
        'PlanSale.PostNo from plansale, Tovar'
      'Where'
      '      Year(DatePlan)=:Year and'
      '      Month(DatePlan)=:Month and'
      '      PlanSale.TovarNo=Tovar.TovarNo'
      
        'Group by PlanSale.SotrudNo, Tovar.CompanyNo, PlanSale.AddressNo,' +
        'PlanSale.PostNo) as mm'
      'Group by SotrudNo, CompanyNo')
    Macros = <>
    Left = 401
    Top = 436
    ParamData = <
      item
        DataType = ftString
        Name = 'Year'
        ParamType = ptInput
        Value = '2006'
      end
      item
        DataType = ftString
        Name = 'Month'
        ParamType = ptInput
        Value = '01'
      end>
    object KolTochKolToch: TIntegerField
      FieldName = 'KolToch'
    end
    object KolTochSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object KolTochCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
  end
  object KolTochTek: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo, CompanyNo, count(*) as KolToch from'
      
        '( Select NaklR.SotrudNo, Tovar.CompanyNo, NaklR.AddressNo, NaklR' +
        '.PostNo from NaklR, Rashod, Tovar'
      'Where'
      '      Rashod.NaklNo=NaklR.NaklNo and'
      '      Rashod.TovarNo=Tovar.TovarNo and'
      '      Year(DateNakl)=:Year and'
      '      Month(DateNakl)=:Month'
      
        'Group by NaklR.SotrudNo, Tovar.CompanyNo, NaklR.AddressNo, NaklR' +
        '.PostNo) as mm'
      'Group by SotrudNo, CompanyNo')
    Macros = <>
    Left = 481
    Top = 436
    ParamData = <
      item
        DataType = ftString
        Name = 'Year'
        ParamType = ptInput
        Value = '2006'
      end
      item
        DataType = ftString
        Name = 'Month'
        ParamType = ptInput
        Value = '01'
      end>
    object KolTochTekSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object KolTochTekCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object KolTochTekKolToch: TIntegerField
      FieldName = 'KolToch'
    end
  end
  object KolPosTek: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo, CompanyNo, count(*) as KolPos from'
      
        '( Select NaklR.SotrudNo, Tovar.CompanyNo, Rashod.tovarNo from Ra' +
        'shod, NaklR, Tovar'
      'Where'
      '     NaklR.NaklNo=Rashod.NaklNo and'
      '     Rashod.TovarNo=Tovar.TovarNo and'
      '     Year(DateNakl)=:Year and'
      '     Month(DateNakl)=:Month'
      'Group by NaklR.SotrudNo, Tovar.CompanyNo,Rashod.tovarNo) as mm'
      'Group By SotrudNo, CompanyNo')
    Macros = <>
    Left = 441
    Top = 436
    ParamData = <
      item
        DataType = ftString
        Name = 'Year'
        ParamType = ptInput
        Value = '2006'
      end
      item
        DataType = ftString
        Name = 'Month'
        ParamType = ptInput
        Value = '01'
      end>
    object KolPosTekKolPos: TIntegerField
      FieldName = 'KolPos'
    end
    object KolPosTekSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object KolPosTekCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
  end
  object quCountZakrPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT SotrudNo, Count(AddressNo) C'
      'FROM AddressPost'
      'WHERE NotWork = 0'
      'GROUP BY SotrudNo')
    Macros = <>
    Left = 441
    Top = 380
    object quCountZakrPostSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'BASE.AddressPost.SotrudNo'
    end
    object quCountZakrPostC: TIntegerField
      FieldName = 'C'
      Origin = 'BASE.AddressPost.AddressNo'
    end
  end
end
