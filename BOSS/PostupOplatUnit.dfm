object frmPostupOplat: TfrmPostupOplat
  Left = 191
  Top = 302
  Width = 751
  Height = 411
  Caption = #1055#1086#1089#1090#1091#1087#1083#1077#1085#1080#1077' '#1086#1087#1083#1072#1090
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  DesignSize = (
    743
    384)
  PixelsPerInch = 96
  TextHeight = 13
  object cxGrid1: TcxGrid
    Left = 0
    Top = 28
    Width = 743
    Height = 356
    Align = alClient
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnKeyUp = cxGrid1DBTableView1KeyUp
      NavigatorButtons.ConfirmDelete = False
      DataController.DataModeController.SmartRefresh = True
      DataController.DataSource = DSPostupOplat
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsBehavior.NavigatorHints = True
      OptionsCustomize.ColumnMoving = False
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.Indicator = True
      Styles.Inactive = dmDataModule.cxStyle3
      Styles.Footer = dmDataModule.cxStyle2
      Styles.Group = dmDataModule.cxStyle1
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 743
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 739
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 726
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      DesignSize = (
        726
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
      object ToolButton3: TToolButton
        Left = 89
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object deDateEnd: TDateEdit
        Left = 97
        Top = 0
        Width = 89
        Height = 22
        Hint = #1044#1072#1090#1072' '#1082#1086#1085#1094#1072
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
      end
      object ToolButton5: TToolButton
        Left = 186
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ComboEdit1: TComboEdit
        Left = 194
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
        TabOrder = 2
        Text = 'ComboEdit1'
        OnButtonClick = ComboEdit1ButtonClick
      end
      object ToolButton2: TToolButton
        Left = 554
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 562
        Top = 0
        Action = ReportExec
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton6: TToolButton
        Left = 585
        Top = 0
        Action = ReportPrint
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton4: TToolButton
        Left = 608
        Top = 0
        Action = ExportToExcel
      end
      object ToolButton7: TToolButton
        Left = 631
        Top = 0
        Action = acExit
      end
    end
  end
  object clbPoints: TCheckListBox
    Left = 208
    Top = 32
    Width = 121
    Height = 97
    Ctl3D = False
    ItemHeight = 13
    ParentCtl3D = False
    TabOrder = 2
    Visible = False
    OnExit = clbPointsExit
    OnKeyDown = clbPointsKeyDown
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 280
    Width = 281
    Height = 72
    DataSource = DSPostupOplat
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Visible = False
  end
  object cxButton1: TcxButton
    Left = 648
    Top = 40
    Width = 65
    Height = 17
    Anchors = [akTop, akRight]
    Caption = #1044#1077#1081#1089#1090#1074#1080#1103
    TabOrder = 4
    DropDownMenu = PopupMenu4
    Kind = cxbkDropDown
  end
  object DSPostupOplat: TDataSource
    DataSet = mdPrognozPlat
    Left = 444
    Top = 228
  end
  object spPrognozPlatP: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PrognozPlatP'
    Left = 444
    Top = 132
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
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
      end>
  end
  object mdPrognozPlat: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdPrognozPlatFilterRecord
    Left = 444
    Top = 180
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 360
    Top = 208
    object ReportExec: TAction
      Caption = 'ReportExec'
      ImageIndex = 1
      OnExecute = ReportExecExecute
    end
    object ExportToExcel: TAction
      Caption = 'ExportToExcel'
      ImageIndex = 21
      OnExecute = ExportToExcelExecute
    end
    object ReportPrint: TAction
      Caption = 'Print'
      ImageIndex = 0
      OnExecute = ReportPrintExecute
    end
    object acExit: TAction
      Caption = 'Exit'
      ImageIndex = 2
      OnExecute = acExitExecute
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 96
    Top = 128
  end
  object PopupMenu4: TPopupMenu
    Left = 668
    Top = 164
    object N4: TMenuItem
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1100' '#1090#1072#1073#1083#1080#1094#1091
      OnClick = N4Click
    end
    object N5: TMenuItem
      Caption = #1057#1074#1077#1088#1085#1091#1090#1100' '#1090#1072#1073#1083#1080#1094#1091
      OnClick = N5Click
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DataSet = frxDBDataset1
    DataSetName = 'frxDBDataset1'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38677.688177280100000000
    ReportOptions.LastChange = 38686.546157731480000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 192
    Top = 208
    Datasets = <
      item
        DataSet = frxUserDataSet1
        DataSetName = 'frxUserDataSet1'
      end
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 196.535560000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 94.488250000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."VidPlat"]')
        end
        object Memo4: TfrxMemoView
          Left = 249.448980000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Cell]')
        end
        object Memo7: TfrxMemoView
          Left = 370.393940000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[itogoCell]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 26.456710000000000000
        Top = 102.047310000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."PointNo"'
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Width = 192.756030000000000000
          Height = 26.456710000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."PointName"]')
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 249.448980000000000000
          Width = 94.488250000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[dateCell]'
            '[Week]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 370.393940000000000000
          Width = 105.826840000000000000
          Height = 26.456710000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 3.779530000000000000
        Top = 238.110390000000000000
        Width = 1046.929810000000000000
      end
      object Header1: TfrxHeader
        Height = 718.110700000000000000
        Left = 26.456710000000000000
        Vertical = True
        Width = 192.756030000000000000
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 249.448980000000000000
        Vertical = True
        Width = 94.488250000000000000
        DataSet = frxUserDataSet1
        DataSetName = 'frxUserDataSet1'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 370.393940000000000000
        Vertical = True
        Width = 105.826840000000000000
      end
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo19: TfrxMemoView
          Left = 430.866420000000000000
          Width = 241.889920000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1110#1056#1029#1056#1109#1056#183' '#1056#1111#1056#1109#1057#1027#1057#8218#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1105#1057#1039' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218)
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 151.181200000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."GroupPlat"'
        object Memo26: TfrxMemoView
          Left = 41.574830000000000000
          Width = 177.637910000000000000
          Height = 22.677180000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."GroupPlat"]')
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 3.779530000000000000
        Top = 264.567100000000000000
        Width = 1046.929810000000000000
      end
    end
  end
  object frxUserDataSet1: TfrxUserDataSet
    UserName = 'frxUserDataSet1'
    OnCheckEOF = frxUserDataSet1CheckEOF
    OnFirst = frxUserDataSet1First
    OnNext = frxUserDataSet1Next
    Left = 232
    Top = 208
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = DSPostupOplat
    Left = 280
    Top = 208
  end
  object spFactPostOplat: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.FactPlatP'
    Left = 528
    Top = 128
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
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
      end>
  end
end
