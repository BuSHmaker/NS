object fmBudget_MarkUp: TfmBudget_MarkUp
  Left = 339
  Top = 272
  Width = 652
  Height = 466
  Caption = #1056#1072#1089#1095#1077#1090' '#1085#1072#1094#1077#1085#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 644
    Height = 84
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 640
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 26
        Width = 640
      end
      item
        Control = ToolBar3
        ImageIndex = -1
        MinHeight = 26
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
      object ToolButton4: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object spYear: TSpinEdit
        Left = 8
        Top = 0
        Width = 64
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 1
        Value = 0
      end
      object ToolButton5: TToolButton
        Left = 72
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object cbeOrganization: TComboEdit
        Left = 80
        Top = 0
        Width = 409
        Height = 22
        Hint = #1054#1088#1075#1072#1085#1080#1079#1072#1094#1080#1080
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbeOrganization'
      end
      object ToolButton6: TToolButton
        Left = 489
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 497
        Top = 0
        Action = AcExec
      end
      object ToolButton7: TToolButton
        Left = 520
        Top = 0
        Action = Print
      end
      object ToolButton10: TToolButton
        Left = 543
        Top = 0
        Width = 8
        Caption = 'ToolButton10'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 551
        Top = 0
        Action = AcExit
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 26
      Width = 627
      Height = 26
      Caption = 'ToolBar2'
      TabOrder = 1
      DesignSize = (
        627
        24)
      object ToolButton2: TToolButton
        Left = 0
        Top = 2
        Width = 8
        Caption = 'ToolButton2'
        Style = tbsDivider
      end
      object cbePlace: TComboEdit
        Left = 8
        Top = 2
        Width = 481
        Height = 22
        Hint = #1043#1086#1088#1086#1076#1072
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbePlace'
      end
    end
    object ToolBar3: TToolBar
      Left = 9
      Top = 54
      Width = 627
      Height = 26
      AutoSize = True
      Caption = 'ToolBar3'
      TabOrder = 2
      DesignSize = (
        627
        24)
      object ToolButton8: TToolButton
        Left = 0
        Top = 2
        Width = 8
        Caption = 'ToolButton8'
        Style = tbsDivider
      end
      object cbeVidNaklR: TComboEdit
        Left = 8
        Top = 2
        Width = 409
        Height = 22
        Hint = #1058#1080#1087#1099' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbeVidNaklR'
      end
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 84
    Width = 644
    Height = 329
    ActivePage = TabSheet1
    Align = alClient
    MultiLine = True
    TabOrder = 1
    object TabSheet1: TTabSheet
      Caption = #1057#1074#1105#1088#1085#1091#1090#1086
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 636
        Height = 301
        Align = alClient
        Ctl3D = False
        DataSource = dsmdBudget_MarkUp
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
        OnSumListAfterRecalcAll = DBGridEh1SumListAfterRecalcAll
      end
      object Memo1: TMemo
        Left = 432
        Top = 160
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
        Width = 636
        Height = 301
        Align = alClient
        Ctl3D = False
        DataSource = dsBudget_MarkUp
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
        OnSumListAfterRecalcAll = DBGridEh2SumListAfterRecalcAll
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 413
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
  object clbPlace: TCheckListBox
    Left = 256
    Top = 152
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 3
    Visible = False
  end
  object clbOrganization: TCheckListBox
    Left = 400
    Top = 96
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 4
    Visible = False
  end
  object clbVidNaklR: TCheckListBox
    Left = 256
    Top = 104
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 5
    Visible = False
  end
  object spBudget_MarkUp: TStoredProc
    AfterOpen = spBudget_MarkUpAfterOpen
    DatabaseName = 'Base'
    StoredProcName = 'dbo.Budget_MarkUp'
    Left = 104
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@Year'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = ''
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
  object dsBudget_MarkUp: TDataSource
    DataSet = spBudget_MarkUp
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
    ReportOptions.CreateDate = 38727.438237569400000000
    ReportOptions.LastChange = 38800.503065347220000000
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
        DataSet = frxUserDataSet1
        DataSetName = 'frxUserDataSet1'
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
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 26.456710000000000000
        Vertical = True
        Width = 313.700990000000000000
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 264.567100000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."PlaceNo"'
        object Memo3: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          DataField = 'PlaceName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."PlaceName"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 359.055350000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
        object Memo22: TfrxMemoView
          Left = 612.283860000000000000
          Width = 3.779530000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft]
        end
      end
      object MasterData1: TfrxMasterData
        Height = 11.338582677165350000
        Top = 306.141930000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo4: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 11.338582680000000000
          DataField = 'CompanyName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."CompanyName"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 359.055350000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[P]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 419.527830000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[F]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 480.000000000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[D]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 540.472440939999900000
          Width = 34.015748030000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[C]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 359.055350000000000000
        Vertical = True
        Width = 215.433210000000000000
        DataSet = frxUserDataSet1
        DataSetName = 'frxUserDataSet1'
        RowCount = 0
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 11.338582677165350000
        Top = 340.157700000000000000
        Width = 1046.929810000000000000
        object Memo18: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1110#1056#1109#1057#1026#1056#1109#1056#1169#1057#1107':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 359.055350000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[P1]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 419.527830000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[F1]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 480.000000000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[D1]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 540.472440939999900000
          Width = 34.015748030000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[C1]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 612.283860000000000000
        Vertical = True
        Width = 3.779530000000000000
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 11.338582677165350000
        Top = 374.173470000000000000
        Width = 1046.929810000000000000
        object Memo25: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115' :')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 359.055350000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[P2]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 419.527830000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[F2]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 480.000000000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[D2]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 540.472440939999900000
          Width = 34.015748030000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[C2]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."PlaceGroupNo"'
        object Memo2: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."PlaceGroupName"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 359.055350000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
        object Memo21: TfrxMemoView
          Left = 612.283860000000000000
          Width = 3.779530000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft]
        end
      end
      object GroupHeader3: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 177.637910000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."OrganizationNo"'
        object Memo11: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          DataField = 'OrganizationName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."OrganizationName"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 359.055350000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
        object Memo41: TfrxMemoView
          Left = 612.283860000000000000
          Width = 3.779530000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft]
        end
      end
      object GroupFooter3: TfrxGroupFooter
        Height = 11.338582677165350000
        Top = 408.189240000000000000
        Width = 1046.929810000000000000
        object Memo26: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1109#1057#1026#1056#1110#1056#176#1056#1029#1056#1105#1056#183#1056#176#1057#8224#1056#1105#1056#1105' :')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 359.055350000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[P3]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 419.527830000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[F3]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 480.000000000000000000
          Width = 60.472440940000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[D3]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 540.472440939999900000
          Width = 34.015748030000000000
          Height = 11.338582680000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[C3]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 15.118110240000000000
        Top = 480.000310000000000000
        Width = 1046.929810000000000000
        object Memo35: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115' :')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 359.055350000000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[P4]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 419.527830000000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[F4]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 480.000000000000000000
          Width = 60.472440940000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[D4]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 540.472440939999900000
          Width = 34.015748030000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[C4]')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        Height = 30.236240000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
      end
      object Memo10: TfrxMemoView
        Left = 26.456710000000000000
        Top = 15.118120000000000000
        Width = 309.921460000000000000
        Height = 30.236240000000000000
        StretchMode = smActualHeight
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Memo.UTF8 = (
          '[RepTitle]')
        ParentFont = False
      end
      object PageHeader1: TfrxPageHeader
        Height = 45.354360000000000000
        Top = 71.811070000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Width = 313.700990000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1026#1056#1110#1056#176#1056#1029#1056#1105#1056#183#1056#176#1057#8224#1056#1105#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 359.055350000000000000
          Top = 0.000000000000014211
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[ColumnTitle]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 359.055350000000000000
          Top = 18.897650000000010000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 419.527830000000000000
          Top = 18.897650000000010000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 480.000310000000000000
          Top = 18.897650000000010000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 540.472790000000000000
          Top = 18.897650000000010000
          Width = 34.015770000000010000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1109#1057#8218' '#1056#1111#1056#187#1056#176#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = spBudget_MarkUp
    Left = 236
    Top = 284
  end
  object mdBudget_MarkUp: TRxMemoryData
    FieldDefs = <>
    AfterOpen = mdBudget_MarkUpAfterOpen
    Left = 188
    Top = 120
  end
  object dsmdBudget_MarkUp: TDataSource
    DataSet = mdBudget_MarkUp
    Left = 204
    Top = 192
  end
  object frxUserDataSet1: TfrxUserDataSet
    UserName = 'frxUserDataSet1'
    OnCheckEOF = frxUserDataSet1CheckEOF
    OnFirst = frxUserDataSet1First
    OnNext = frxUserDataSet1Next
    Left = 236
    Top = 340
  end
end
