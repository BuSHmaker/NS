object frmPrognozProdaz: TfrmPrognozProdaz
  Left = 148
  Top = 78
  Width = 652
  Height = 492
  Caption = #1055#1088#1086#1075#1085#1086#1079' '#1087#1088#1086#1076#1072#1078
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 644
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 640
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 627
      Height = 24
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      DesignSize = (
        627
        22)
      object MonthEd: TComboBox
        Left = 0
        Top = 0
        Width = 81
        Height = 21
        BevelInner = bvLowered
        BevelOuter = bvRaised
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 0
        Text = #1071#1085#1074#1072#1088#1100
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
      object ToolButton4: TToolButton
        Left = 81
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object spYear: TSpinEdit
        Left = 89
        Top = 0
        Width = 64
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 2
        Value = 0
      end
      object ToolButton5: TToolButton
        Left = 153
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object cbToPrice: TComboBox
        Left = 161
        Top = 0
        Width = 104
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 3
        Text = #1044#1080#1089#1090#1088#1080#1073#1100#1102#1094#1080#1103
        Items.Strings = (
          #1044#1080#1089#1090#1088#1080#1073#1100#1102#1094#1080#1103
          #1055#1088#1086#1095#1077#1077)
      end
      object ToolButton6: TToolButton
        Left = 265
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ComboEdit1: TComboEdit
        Left = 273
        Top = 0
        Width = 304
        Height = 22
        Hint = #1055#1086#1076#1088#1072#1079#1076#1077#1083#1077#1085#1080#1103
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        Text = 'ComboEdit1'
        OnButtonClick = ComboEdit1ButtonClick
      end
      object ToolButton3: TToolButton
        Left = 577
        Top = 0
        Action = AcExec
      end
      object ToolButton7: TToolButton
        Left = 600
        Top = 0
        Action = Print
      end
      object ToolButton1: TToolButton
        Left = 623
        Top = 0
        Action = AcExit
      end
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 28
    Width = 644
    Height = 411
    ActivePage = TabSheet1
    Align = alClient
    MultiLine = True
    TabOrder = 2
    object TabSheet1: TTabSheet
      Caption = #1057#1074#1105#1088#1085#1091#1090#1086
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 636
        Height = 383
        Align = alClient
        Ctl3D = False
        DataSource = dsInputPlanCompany
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        ParentCtl3D = False
        ReadOnly = True
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
        OnDblClick = acShowDetailExecute
        Columns = <
          item
            EditButtons = <>
            FieldName = 'CompanyName'
            Footers = <>
            Width = 186
          end
          item
            EditButtons = <>
            FieldName = 'SummaOutPred'
            Footer.FieldName = 'SummaOutPred'
            Footer.ValueType = fvtSum
            Footers = <>
            Width = 88
          end
          item
            EditButtons = <>
            FieldName = 'SummaPlan'
            Footer.FieldName = 'SummaPlan'
            Footer.ValueType = fvtSum
            Footers = <>
            Width = 85
          end
          item
            EditButtons = <>
            FieldName = 'SummaOutCurr'
            Footer.FieldName = 'SummaOutCurr'
            Footer.ValueType = fvtSum
            Footers = <>
            Width = 76
          end
          item
            EditButtons = <>
            FieldName = 'PercentUp'
            Footers = <>
            Width = 70
          end
          item
            EditButtons = <>
            FieldName = 'PercentExec'
            Footers = <>
            Width = 66
          end>
      end
      object Memo1: TMemo
        Left = 544
        Top = 312
        Width = 185
        Height = 89
        TabOrder = 1
        Visible = False
      end
    end
    object TabSheet2: TTabSheet
      Caption = #1056#1072#1079#1074#1105#1088#1085#1091#1090#1086
      ImageIndex = 1
      object DBGridEh2: TDBGridEh
        Left = 0
        Top = 0
        Width = 733
        Height = 433
        Align = alClient
        Ctl3D = False
        DataSource = dsInputPlanDetail
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        ParentCtl3D = False
        ReadOnly = True
        SumList.Active = True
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
            FieldName = 'PointName'
            Footers = <>
            Width = 135
          end
          item
            EditButtons = <>
            FieldName = 'CompanyName'
            Footers = <>
            Width = 149
          end
          item
            EditButtons = <>
            FieldName = 'SummaOutPred'
            Footer.FieldName = 'SummaOutPred'
            Footer.ValueType = fvtSum
            Footers = <>
            Width = 82
          end
          item
            EditButtons = <>
            FieldName = 'SummaPlan'
            Footer.FieldName = 'SummaPlan'
            Footer.ValueType = fvtSum
            Footers = <>
            Width = 68
          end
          item
            EditButtons = <>
            FieldName = 'SummaOutCurr'
            Footer.FieldName = 'SummaOutCurr'
            Footer.ValueType = fvtSum
            Footers = <>
            Width = 66
          end
          item
            EditButtons = <>
            FieldName = 'PercentUp'
            Footers = <>
            Width = 63
          end
          item
            EditButtons = <>
            FieldName = 'PercentExec'
            Footers = <>
            Width = 71
          end>
      end
    end
  end
  object clbPoints: TCheckListBox
    Left = 248
    Top = 192
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 1
    Visible = False
    OnExit = clbPointsExit
    OnKeyDown = clbPointsKeyDown
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 439
    Width = 644
    Height = 19
    Panels = <
      item
        Width = 200
      end
      item
        Width = 500
      end
      item
        Width = 50
      end>
    DesignSize = (
      644
      19)
    object ProgressBar1: TProgressBar
      Left = 201
      Top = 2
      Width = 499
      Height = 17
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
    end
  end
  object dsInputPlanDetail: TDataSource
    DataSet = mdInputPlanDetail
    Left = 368
    Top = 296
  end
  object InputPlanCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanCompany'
    Left = 104
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDate
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftBoolean
        Name = '@ToPrice'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 400
    Top = 168
    object AcExec: TAction
      Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      Hint = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 1
      OnExecute = AcExecExecute
    end
    object AcExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = AcExitExecute
    end
    object acShowDetail: TAction
      Caption = 'acShowDetail'
      OnExecute = acShowDetailExecute
    end
    object Print: TAction
      Caption = 'Print'
      ImageIndex = 0
      OnExecute = PrintExecute
    end
  end
  object mdInputPlanDetail: TRxMemoryData
    FieldDefs = <
      item
        Name = 'PointNo'
        DataType = ftInteger
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'SummaOutPred'
        DataType = ftCurrency
      end
      item
        Name = 'SummaOutCurr'
        DataType = ftCurrency
      end
      item
        Name = 'SummaPlan'
        DataType = ftCurrency
      end
      item
        Name = 'PercentUp'
        DataType = ftCurrency
      end>
    OnCalcFields = mdInputPlanDetailCalcFields
    OnFilterRecord = mdInputPlanDetailFilterRecord
    Left = 368
    Top = 232
    object mdInputPlanDetailPointNo: TIntegerField
      FieldName = 'PointNo'
      Visible = False
    end
    object mdInputPlanDetailPointName: TStringField
      DisplayLabel = #1055#1086#1076#1088#1072#1079#1076#1077#1083#1077#1085#1080#1077
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'PointName'
      Calculated = True
    end
    object mdInputPlanDetailCompanyName: TStringField
      DisplayLabel = #1041#1088#1077#1085#1076
      DisplayWidth = 35
      FieldName = 'CompanyName'
    end
    object mdInputPlanDetailSummaOutPred: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072'|'#1055#1088#1077#1076#1099#1076#1091#1097#1072#1103
      DisplayWidth = 20
      FieldName = 'SummaOutPred'
      DisplayFormat = '#,##0.00'
    end
    object mdInputPlanDetailSummaPlan: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072'|'#1055#1083#1072#1085
      DisplayWidth = 20
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
    end
    object mdInputPlanDetailSummaOutCurr: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072'|'
      DisplayWidth = 20
      FieldName = 'SummaOutCurr'
      DisplayFormat = '#,##0.00'
    end
    object mdInputPlanDetailPercentUp: TCurrencyField
      DisplayLabel = #1055#1088#1086#1094#1077#1085#1090' '#1087#1088#1080#1088#1086#1089#1090#1072
      DisplayWidth = 20
      FieldName = 'PercentUp'
      DisplayFormat = '0.00'
    end
    object mdInputPlanDetailPercentExec: TCurrencyField
      DisplayLabel = #1055#1088#1086#1094#1077#1085#1090' '#1074#1099#1087#1086#1083#1085#1077#1085#1080#1103
      FieldKind = fkCalculated
      FieldName = 'PercentExec'
      DisplayFormat = '0.00'
      Calculated = True
    end
  end
  object mdInputPlanCompany: TRxMemoryData
    FieldDefs = <
      item
        Name = 'PointNo'
        DataType = ftInteger
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'SummaOutPred'
        DataType = ftCurrency
      end
      item
        Name = 'SummaOutCurr'
        DataType = ftCurrency
      end
      item
        Name = 'SummaPlan'
        DataType = ftCurrency
      end
      item
        Name = 'PercentUp'
        DataType = ftCurrency
      end>
    OnCalcFields = mdInputPlanCompanyCalcFields
    Left = 64
    Top = 240
    object mdInputPlanCompanyPointNo: TIntegerField
      FieldName = 'PointNo'
      Visible = False
    end
    object mdInputPlanCompanyPointName: TStringField
      DisplayLabel = #1055#1086#1076#1088#1072#1079#1076#1077#1083#1077#1085#1080#1077
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'PointName'
      Visible = False
      Calculated = True
    end
    object mdInputPlanCompanyCompanyName: TStringField
      DisplayLabel = #1041#1088#1077#1085#1076
      DisplayWidth = 35
      FieldName = 'CompanyName'
    end
    object mdInputPlanCompanySummaOutPred: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072'|'#1055#1088#1077#1076#1099#1076#1091#1097#1072#1103
      DisplayWidth = 20
      FieldName = 'SummaOutPred'
      DisplayFormat = '#,##0.00'
    end
    object mdInputPlanCompanySummaPlan: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072'|'#1055#1083#1072#1085
      DisplayWidth = 20
      FieldName = 'SummaPlan'
      DisplayFormat = '#,##0.00'
    end
    object mdInputPlanCompanySummaOutCurr: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072'|'
      DisplayWidth = 20
      FieldName = 'SummaOutCurr'
      DisplayFormat = '#,##0.00'
    end
    object mdInputPlanCompanyPercentUp: TCurrencyField
      DisplayLabel = #1055#1088#1086#1094#1077#1085#1090' '#1087#1088#1080#1088#1086#1089#1090#1072
      DisplayWidth = 20
      FieldName = 'PercentUp'
      DisplayFormat = '0.00'
    end
    object mdInputPlanCompanyPercentExec: TCurrencyField
      DisplayLabel = #1055#1088#1086#1094#1077#1085#1090' '#1074#1099#1087#1086#1083#1085#1077#1085#1080#1103
      FieldKind = fkCalculated
      FieldName = 'PercentExec'
      DisplayFormat = '0.00'
      Calculated = True
    end
  end
  object dsInputPlanCompany: TDataSource
    DataSet = mdInputPlanCompany
    Left = 60
    Top = 300
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38723.492538206020000000
    ReportOptions.LastChange = 38723.501333518520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 164
    Top = 340
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDataset2'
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
        Height = 60.472480000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo1: TfrxMemoView
          Left = 219.212740000000000000
          Top = 3.779530000000001000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182)
        end
        object Memo2: TfrxMemoView
          Left = 15.118120000000000000
          Top = 26.456710000000000000
          Width = 697.897750000000000000
          Height = 22.677180000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[Title]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 102.047310000000000000
        Width = 718.009912533333500000
        object Memo9: TfrxMemoView
          Left = 18.897650000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1057#1026#1056#176#1056#183#1056#1169#1056#181#1056#187#1056#181#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 219.212740000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1057#1026#1056#181#1056#1029#1056#1169)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 347.716760000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1119#1057#1026#1056#181#1056#1169'.')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 434.645950000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 536.693260000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#176#1057#1039)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 638.740570000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1030#1057#8249#1056#1111#1056#1109#1056#187#1056#1029'.')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 181.417440000000000000
        Width = 718.009912533333500000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DataField = 'PointName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."PointName"]')
        end
        object Memo4: TfrxMemoView
          Left = 219.212740000000000000
          Width = 128.504020000000100000
          Height = 18.897650000000000000
          DataField = 'CompanyName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."CompanyName"]')
        end
        object Memo5: TfrxMemoView
          Left = 347.716760000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataField = 'SummaOutPred'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaOutPred"]')
        end
        object Memo6: TfrxMemoView
          Left = 434.645950000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'SummaPlan'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaPlan"]')
        end
        object Memo7: TfrxMemoView
          Left = 536.693260000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'SummaOutCurr'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaOutCurr"]')
        end
        object Memo8: TfrxMemoView
          Left = 638.740570000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'PercentUp'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."PercentUp"]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 260.787570000000000000
        Width = 718.009912533333500000
        object SysMemo1: TfrxSysMemoView
          Left = 347.716760000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."SummaOutPred">,MasterData1)]')
        end
        object SysMemo2: TfrxSysMemoView
          Left = 434.645950000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."SummaPlan">,MasterData1)]')
        end
        object SysMemo3: TfrxSysMemoView
          Left = 536.693260000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."SummaOutCurr">,MasterData1)]')
        end
        object Memo15: TfrxMemoView
          Left = 272.126160000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = mdInputPlanDetail
    Left = 212
    Top = 340
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBDataset2'
    CloseDataSource = False
    DataSet = mdInputPlanCompany
    Left = 268
    Top = 340
  end
end
