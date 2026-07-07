object fmPlanSaleReport1: TfmPlanSaleReport1
  Left = 10
  Top = 31
  Width = 786
  Height = 518
  Caption = #1042#1099#1087#1086#1083#1085#1077#1085#1080#1077' '#1087#1083#1072#1085#1072'...'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 161
    Top = 28
    Width = 8
    Height = 456
  end
  object PageControl1: TPageControl
    Left = 169
    Top = 28
    Width = 609
    Height = 456
    ActivePage = TSGroupAgent
    Align = alClient
    TabOrder = 0
    object TSGroupAgent: TTabSheet
      Caption = #1043#1088#1091#1087#1087#1099' '#1040#1075#1077#1085#1090#1086#1074
      ImageIndex = 1
      object DBGridEh2: TDBGridEh
        Left = 0
        Top = 0
        Width = 601
        Height = 428
        Align = alClient
        DataSource = dsGroupAgent
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
        Columns = <
          item
            EditButtons = <>
            FieldName = 'GroupSotrudName'
            Footers = <>
            STFilter.DataField = 'GroupsSotrudNo'
            Title.Caption = #1043#1088#1091#1087#1087#1072' '#1040#1075#1077#1085#1090#1086#1074
            Width = 280
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaPred'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1055#1088#1077#1076#1099#1076#1091#1097#1072#1103
            Width = 100
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaPlan'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1055#1083#1072#1085#1086#1074#1072#1103
            Width = 100
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaCurr'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1058#1077#1082#1091#1097#1072#1103
            Width = 85
          end>
      end
    end
    object TSAgentu: TTabSheet
      Caption = #1040#1075#1077#1085#1090#1099
      object DBGridAgent: TDBGridEh
        Left = 0
        Top = 0
        Width = 601
        Height = 428
        Align = alClient
        DataSource = dsAgents
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
        Columns = <
          item
            EditButtons = <>
            FieldName = 'SotrudName'
            Footers = <>
            Title.Caption = #1040#1075#1077#1085#1090#1099
            Width = 280
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaPred'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1055#1088#1077#1076#1099#1076#1091#1097#1072#1103
            Width = 100
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaPlan'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1055#1083#1072#1085#1086#1074#1072#1103
            Width = 100
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaCurr'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1058#1077#1082#1091#1097#1072#1103
            Width = 85
          end>
      end
    end
    object TSBrendu: TTabSheet
      Caption = #1041#1088#1077#1085#1076#1099
      ImageIndex = 2
      object DBGridEh3: TDBGridEh
        Left = 0
        Top = 0
        Width = 601
        Height = 428
        Align = alClient
        DataSource = dsCompany
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
        Columns = <
          item
            EditButtons = <>
            FieldName = 'CompanyGroupName'
            Footers = <>
            Title.Caption = #1041#1088#1077#1085#1076#1099
            Width = 280
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaPred'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1055#1088#1077#1076#1099#1076#1091#1097#1072#1103
            Width = 100
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaPlan'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1055#1083#1072#1085#1086#1074#1072#1103
            Width = 100
          end
          item
            DisplayFormat = '00.00'
            EditButtons = <>
            FieldName = 'SummaCurr'
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1058#1077#1082#1091#1097#1072#1103
            Width = 85
          end>
      end
    end
    object TSPost: TTabSheet
      Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082#1080
      ImageIndex = 3
      object DBGridEh4: TDBGridEh
        Left = 0
        Top = 0
        Width = 601
        Height = 428
        Align = alClient
        DataSource = dsPostAddressPost
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
        Columns = <
          item
            EditButtons = <>
            FieldName = 'Name'
            Footers = <>
            Title.Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
            Width = 214
          end
          item
            EditButtons = <>
            FieldName = 'Address'
            Footers = <>
            Title.Caption = #1040#1076#1088#1077#1089
            Width = 253
          end
          item
            EditButtons = <>
            FieldName = 'SummaPred'
            Footers = <>
            Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081'|'#1057#1091#1084#1084#1072
          end
          item
            EditButtons = <>
            FieldName = 'KolPosPred'
            Footers = <>
            Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081'|'#1050#1086#1083'-'#1074#1086
          end
          item
            EditButtons = <>
            FieldName = 'SummaPlan'
            Footers = <>
            Title.Caption = #1055#1083#1072#1085'|'#1057#1091#1084#1084#1072
          end
          item
            EditButtons = <>
            FieldName = 'KolPosPlan'
            Footers = <>
            Title.Caption = #1055#1083#1072#1085'|'#1050#1086#1083'-'#1074#1086
          end
          item
            EditButtons = <>
            FieldName = 'SummaCurr'
            Footers = <>
            Title.Caption = #1058#1077#1082#1091#1097#1080#1081'|'#1057#1091#1084#1084#1072
          end
          item
            EditButtons = <>
            FieldName = 'KolPosCurr'
            Footers = <>
            Title.Caption = #1058#1077#1082#1091#1097#1080#1081'|'#1050#1086#1083'-'#1074#1086
          end>
      end
    end
  end
  object Tree: TTreeView
    Left = 0
    Top = 28
    Width = 161
    Height = 456
    Align = alLeft
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    HideSelection = False
    Indent = 19
    ParentFont = False
    ReadOnly = True
    TabOrder = 2
    OnChange = TreeChange
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 778
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 774
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 761
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object cbMonth: TComboBox
        Left = 0
        Top = 0
        Width = 153
        Height = 21
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ItemHeight = 13
        ItemIndex = 10
        ParentFont = False
        TabOrder = 0
        Text = #1053#1086#1103#1073#1088#1100
        Items.Strings = (
          #1071#1085#1074#1072#1088#1100
          #1060#1077#1074#1088#1072#1083#1100
          #1052#1072#1088#1090
          #1040#1087#1088#1077#1083#1100
          #1052#1072#1081
          #1048#1102#1085#1100
          #1048#1102#1083#1100
          #1040#1074#1075#1091#1089#1090
          #1057#1077#1085#1090#1103#1073#1088#1100
          #1054#1082#1090#1103#1073#1088#1100
          #1053#1086#1103#1073#1088#1100
          #1044#1077#1082#1072#1073#1088#1100)
      end
      object ToolButton1: TToolButton
        Left = 153
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object seYear: TRxSpinEdit
        Left = 161
        Top = 0
        Width = 57
        Height = 22
        Value = 2006.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object ToolButton2: TToolButton
        Left = 218
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object cbGroupSotrud: TComboEdit
        Left = 226
        Top = 0
        Width = 304
        Height = 22
        DirectInput = False
        GlyphKind = gkDropDown
        NumGlyphs = 1
        TabOrder = 2
        Text = 'cbGroupSotrud'
        OnButtonClick = cbGroupSotrudButtonClick
      end
      object ToolButton6: TToolButton
        Left = 530
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 538
        Top = 0
        Action = acStart
      end
      object ToolButton4: TToolButton
        Left = 561
        Top = 0
        Action = acPrint
        DropdownMenu = PopupMenu1
        Style = tbsDropDown
      end
      object ToolButton5: TToolButton
        Left = 597
        Top = 0
        Action = acClose
      end
    end
  end
  object clbGroupAgent: TCheckListBox
    Left = 288
    Top = 168
    Width = 249
    Height = 225
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemHeight = 13
    ParentFont = False
    TabOrder = 1
    Visible = False
    OnExit = clbGroupAgentExit
    OnKeyDown = clbGroupAgentKeyDown
  end
  object rxmdAgents: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = rxmdAgentsFilterRecord
    Left = 288
    Top = 88
    object rxmdAgentsSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object rxmdAgentsSotrudName: TStringField
      FieldName = 'SotrudName'
      Size = 50
    end
    object rxmdAgentsGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
    object rxmdAgentsSummaPred: TFloatField
      FieldName = 'SummaPred'
      DisplayFormat = '#,##0.00'
    end
    object rxmdAgentsSummaPlan: TFloatField
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
    end
    object rxmdAgentsSummaCurr: TFloatField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
    end
  end
  object rxmdGroupAgent: TRxMemoryData
    FieldDefs = <>
    Left = 205
    Top = 80
    object rxmdGroupAgentGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
    object rxmdGroupAgentGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Size = 120
    end
    object rxmdGroupAgentSummaPred: TFloatField
      FieldName = 'SummaPred'
      DisplayFormat = '#,##0.00'
    end
    object rxmdGroupAgentSummaPlan: TFloatField
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
    end
    object rxmdGroupAgentSummaCurr: TFloatField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
    end
  end
  object rxmdCompany: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = rxmdCompanyFilterRecord
    Left = 368
    Top = 88
    object rxmdCompanySotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object rxmdCompanyCompanyGroupNo: TSmallintField
      FieldName = 'CompanyGroupNo'
    end
    object rxmdCompanyCompanyGroupName: TStringField
      FieldName = 'CompanyGroupName'
      Size = 100
    end
    object rxmdCompanySummaPred: TFloatField
      FieldName = 'SummaPred'
      DisplayFormat = '#,##0.00'
    end
    object rxmdCompanySummaPlan: TFloatField
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
    end
    object rxmdCompanySummaCurr: TFloatField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
    end
  end
  object spPlanSaleReport: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PlanSaleReport'
    Left = 96
    Top = 160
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
        DataType = ftString
        Name = '@GroupsSotrud'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spPlanSaleReportName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spPlanSaleReportAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spPlanSaleReportSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spPlanSaleReportCompanyGroupNo: TSmallintField
      FieldName = 'CompanyGroupNo'
    end
    object spPlanSaleReportPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spPlanSaleReportAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spPlanSaleReportSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spPlanSaleReportSummaPred: TBCDField
      FieldName = 'SummaPred'
      Precision = 32
      Size = 2
    end
    object spPlanSaleReportKolPosPred: TIntegerField
      FieldName = 'KolPosPred'
    end
    object spPlanSaleReportSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      Precision = 32
      Size = 2
    end
    object spPlanSaleReportKolPosCurr: TIntegerField
      FieldName = 'KolPosCurr'
    end
    object spPlanSaleReportSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object spPlanSaleReportKolPosPlan: TIntegerField
      FieldName = 'KolPosPlan'
    end
    object spPlanSaleReportCompanyGroupName: TStringField
      FieldName = 'CompanyGroupName'
      FixedChar = True
      Size = 50
    end
    object spPlanSaleReportSotrudGroupNo: TSmallintField
      FieldName = 'SotrudGroupNo'
    end
    object spPlanSaleReportGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object quGroupSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select GroupSotrudNo,GroupSotrudName'
      'from  GroupSotrud'
      'where %_where '
      'order by GroupSotrudNo')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 240
    Top = 360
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
  object spCompanyPlan: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PlanSotrudCompanyDetailReport'
    Left = 448
    Top = 216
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
      end>
  end
  object rxmdPostAdress: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = rxmdPostAdressFilterRecord
    Left = 552
    Top = 80
    object rxmdPostAdressName: TStringField
      FieldName = 'Name'
      Size = 100
    end
    object rxmdPostAdressAddress: TStringField
      FieldName = 'Address'
      Size = 150
    end
    object rxmdPostAdressCompanyGroupName: TStringField
      FieldName = 'CompanyGroupName'
      Size = 100
    end
    object rxmdPostAdressSummaPlan: TFloatField
      FieldName = 'SummaPlan'
    end
    object rxmdPostAdressSummaCurr: TFloatField
      FieldName = 'SummaCurr'
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 612
    Top = 184
    object acStart: TAction
      Caption = #1056#1072#1089#1095#1080#1090#1072#1090#1100
      ImageIndex = 1
      OnExecute = acStartExecute
    end
    object acClose: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acCloseExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 685
    Top = 12
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39041.682505057900000000
    ReportOptions.LastChange = 39063.542195810190000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 621
    Top = 308
    Datasets = <
      item
        DataSet = frxDBset
        DataSetName = 'frxDBset'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBset: TfrxDBDataset
    UserName = 'frxDBset'
    CloseDataSource = False
    DataSet = rxmdPostAddressPost
    Left = 669
    Top = 276
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 605
    Top = 420
  end
  object dsGroupAgent: TDataSource
    DataSet = rxmdGroupAgent
    Left = 205
    Top = 140
  end
  object dsAgents: TDataSource
    DataSet = rxmdAgents
    Left = 285
    Top = 140
  end
  object dsCompany: TDataSource
    DataSet = rxmdCompany
    Left = 365
    Top = 140
  end
  object dsPostAddressPost: TDataSource
    DataSet = rxmdPostAddressPost
    Left = 448
    Top = 144
  end
  object rxmdPostAddressPost: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = rxmdPostAddressPostFilterRecord
    Left = 445
    Top = 92
    object rxmdPostAddressPostSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object rxmdPostAddressPostCompanyGroupNo: TSmallintField
      FieldName = 'CompanyGroupNo'
    end
    object rxmdPostAddressPostSummaPred: TBCDField
      FieldName = 'SummaPred'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object rxmdPostAddressPostSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object rxmdPostAddressPostSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object rxmdPostAddressPostName: TStringField
      FieldName = 'Name'
      Size = 50
    end
    object rxmdPostAddressPostAddress: TStringField
      FieldName = 'Address'
      Size = 100
    end
    object rxmdPostAddressPostKolPosPlan: TIntegerField
      FieldName = 'KolPosPlan'
    end
    object rxmdPostAddressPostKolPosPred: TIntegerField
      FieldName = 'KolPosPred'
    end
    object rxmdPostAddressPostKolPosCurr: TIntegerField
      FieldName = 'KolPosCurr'
    end
  end
end
