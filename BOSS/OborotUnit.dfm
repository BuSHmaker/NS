object frmOborot: TfrmOborot
  Left = 314
  Top = 195
  Width = 696
  Height = 480
  Caption = #1054#1073#1086#1088#1086#1090
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 24
    AutoSize = True
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    DesignSize = (
      688
      22)
    object deDateBegin: TDateEdit
      Left = 0
      Top = 0
      Width = 89
      Height = 22
      Hint = #1044#1072#1090#1072' '#1085#1072#1095#1072#1083#1072
      Ctl3D = True
      NumGlyphs = 2
      ParentCtl3D = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object ToolButton5: TToolButton
      Left = 89
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ComboEdit1: TComboEdit
      Left = 97
      Top = 0
      Width = 360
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
    object ToolButton2: TToolButton
      Left = 457
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object ToolButton1: TToolButton
      Left = 465
      Top = 0
      Action = AcExec
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton6: TToolButton
      Left = 488
      Top = 0
      Action = AcExport
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton4: TToolButton
      Left = 511
      Top = 0
      Action = AcPrint
    end
    object ToolButton3: TToolButton
      Left = 534
      Top = 0
      Action = AcExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 24
    Width = 688
    Height = 422
    Align = alClient
    DataSource = DataSource1
    Flat = True
    FooterColor = clBtnFace
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    SortLocal = True
    SumList.Active = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footer.FieldName = 'NamePost'
        Footer.ValueType = fvtCount
        Footers = <>
        Width = 242
      end
      item
        EditButtons = <>
        FieldName = 'OKPO'
        Footers = <>
      end
      item
        EditButtons = <>
        FieldName = 'SummaD'
        Footer.FieldName = 'SummaD'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 113
      end
      item
        EditButtons = <>
        FieldName = 'SummaK'
        Footer.FieldName = 'SummaK'
        Footer.ValueType = fvtSum
        Footers = <>
        Width = 104
      end>
  end
  object clbPoints: TCheckListBox
    Left = 200
    Top = 88
    Width = 121
    Height = 97
    Ctl3D = False
    ItemHeight = 13
    ParentCtl3D = False
    TabOrder = 1
    Visible = False
    OnExit = clbPointsExit
    OnKeyDown = clbPointsKeyDown
  end
  object spOborot: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.Oborot361_631'
    Left = 96
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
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
        Name = '@Buhs'
        ParamType = ptInput
      end>
    object spOborotNamePost: TStringField
      DisplayLabel = #1055#1072#1088#1090#1085#1105#1088
      FieldName = 'NamePost'
      Size = 35
    end
    object spOborotOKPO: TStringField
      DisplayLabel = #1054#1050#1055#1054
      FieldName = 'OKPO'
    end
    object spOborotSummaK: TBCDField
      DisplayLabel = #1050#1088#1077#1076#1080#1090
      FieldName = 'SummaK'
      DisplayFormat = ',0.00;-0.00'
      Size = 2
    end
    object spOborotSummaD: TBCDField
      DisplayLabel = #1044#1077#1073#1077#1090
      FieldName = 'SummaD'
      DisplayFormat = ',0.00;-0.00'
      Size = 2
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 416
    Top = 120
    object AcExec: TAction
      Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      Hint = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 1
      OnExecute = AcExecExecute
    end
    object AcExport: TAction
      Caption = #1069#1082#1089#1090#1086#1087#1088' '#1074' Excel'
      Hint = #1069#1082#1089#1090#1086#1087#1088' '#1074' Excel'
      ImageIndex = 21
      OnExecute = AcExportExecute
    end
    object AcPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = AcPrintExecute
    end
    object AcExit: TAction
      Caption = 'AcExit'
      ImageIndex = 2
      OnExecute = AcExitExecute
    end
  end
  object DataSource1: TDataSource
    DataSet = spOborot
    Left = 120
    Top = 232
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DataSet = frDBOborot
    DataSetName = 'frDBOborot'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38686.712966296300000000
    ReportOptions.LastChange = 38686.746466423610000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 272
    Top = 216
    Datasets = <
      item
        DataSet = frDBOborot
        DataSetName = 'frDBOborot'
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
      VGuides.Strings = (
        '400,63018')
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 321.260050000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218' / '#1056#1108#1057#1026#1056#181#1056#1169#1056#1105#1057#8218' '#1056#1029#1056#176)
        end
        object Memo2: TfrxMemoView
          Left = 438.425480000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Memo.UTF8 = (
            '[Dat]')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 718.110700000000000000
        DataSet = frDBOborot
        DataSetName = 'frDBOborot'
        RowCount = 0
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          DataField = 'NamePost'
          DataSet = frDBOborot
          DataSetName = 'frDBOborot'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBOborot."NamePost"]')
        end
        object Memo4: TfrxMemoView
          Left = 287.244280000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'OKPO'
          DataSet = frDBOborot
          DataSetName = 'frDBOborot'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBOborot."OKPO"]')
        end
        object Memo5: TfrxMemoView
          Left = 502.677490000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'SummaD'
          DataSet = frDBOborot
          DataSetName = 'frDBOborot'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBOborot."SummaD"]')
        end
        object Memo6: TfrxMemoView
          Left = 400.630180000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'SummaD'
          DataSet = frDBOborot
          DataSetName = 'frDBOborot'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBOborot."SummaD"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo7: TfrxMemoView
          Left = 7.559060000000000000
          Top = 3.779529999999994000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          DataSet = frDBOborot
          DataSetName = 'frDBOborot'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 287.244280000000000000
          Top = 3.779529999999994000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataSet = frDBOborot
          DataSetName = 'frDBOborot'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1115#1056#1113#1056#1119#1056#1115)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 502.677490000000000000
          Top = 3.779529999999994000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = frDBOborot
          DataSetName = 'frDBOborot'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 400.630180000000000000
          Top = 3.779529999999994000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = frDBOborot
          DataSetName = 'frDBOborot'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        object Memo11: TfrxMemoView
          Left = 7.559060000000000000
          Width = 393.071120000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
        end
        object Memo12: TfrxMemoView
          Left = 400.630180000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SD]')
        end
        object Memo13: TfrxMemoView
          Left = 502.677490000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SK]')
        end
      end
    end
  end
  object frDBOborot: TfrxDBDataset
    UserName = 'frDBOborot'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = spOborot
    Left = 320
    Top = 216
  end
end
