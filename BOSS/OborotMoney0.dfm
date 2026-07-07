object fmOborotMoney: TfmOborotMoney
  Left = 139
  Top = 82
  Width = 652
  Height = 486
  Caption = #1054#1073#1086#1088#1086#1090' '#1076#1077#1085#1077#1078#1085#1099#1093' '#1089#1088#1077#1076#1089#1090#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 644
    Height = 54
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
        MinHeight = 24
        Width = 640
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 627
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      DesignSize = (
        627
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
        OnChange = deDateBeginChange
      end
      object ToolButton7: TToolButton
        Left = 89
        Top = 0
        Width = 16
        Caption = 'ToolButton7'
        Style = tbsSeparator
      end
      object deDateEnd: TDateEdit
        Left = 105
        Top = 0
        Width = 89
        Height = 22
        Hint = #1044#1072#1090#1072' '#1085#1072#1095#1072#1083#1072
        Ctl3D = True
        NumGlyphs = 2
        ParentCtl3D = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnChange = deDateBeginChange
      end
      object Label1: TLabel
        Left = 194
        Top = 0
        Width = 87
        Height = 22
        AutoSize = False
        Caption = #1058#1080#1087#1099' '#1087#1083#1072#1090#1077#1078#1077#1081
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object ComboEdit3: TComboEdit
        Left = 281
        Top = 0
        Width = 216
        Height = 22
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        TabOrder = 2
        Text = 'ComboEdit3'
        OnButtonClick = ComboEdit3ButtonClick
        OnChange = deDateBeginChange
      end
      object ToolButton4: TToolButton
        Left = 497
        Top = 0
        Width = 15
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object ToolButton8: TToolButton
        Left = 512
        Top = 0
        Action = acRecount
      end
      object ToolButton1: TToolButton
        Left = 535
        Top = 0
        Caption = 'ToolButton1'
        DropdownMenu = PopupMenu2
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton10: TToolButton
        Left = 571
        Top = 0
        Width = 17
        Caption = 'ToolButton10'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object ToolButton11: TToolButton
        Left = 588
        Top = 0
        Action = acExit
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 26
      Width = 627
      Height = 24
      AutoSize = True
      Caption = 'ToolBar2'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 1
      DesignSize = (
        627
        22)
      object Label2: TLabel
        Left = 0
        Top = 0
        Width = 57
        Height = 22
        AutoSize = False
        Caption = #1060#1080#1083#1080#1072#1083#1099
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object ComboEdit1: TComboEdit
        Left = 57
        Top = 0
        Width = 416
        Height = 22
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        TabOrder = 1
        Text = 'ComboEdit1'
        OnButtonClick = ComboEdit1ButtonClick
        OnChange = deDateBeginChange
      end
      object Label3: TLabel
        Left = 473
        Top = 0
        Width = 64
        Height = 22
        AutoSize = False
        Caption = #1058#1080#1087' '#1086#1087#1083#1072#1090#1099
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object ComboEdit2: TComboEdit
        Left = 537
        Top = 0
        Width = 200
        Height = 22
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        TabOrder = 0
        Text = 'ComboEdit2'
        OnButtonClick = ComboEdit2ButtonClick
        OnChange = deDateBeginChange
      end
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 54
    Width = 644
    Height = 398
    ActivePage = tsAll
    Align = alClient
    TabOrder = 1
    OnChange = PageControl1Change
    object tsAll: TTabSheet
      Caption = #1057#1074#1077#1088#1085#1091#1090#1086
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 636
        Height = 370
        Align = alClient
        DataSource = dsOborotMoney
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = [fsBold]
        FooterRowCount = 1
        ParentFont = False
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        Columns = <
          item
            EditButtons = <>
            FieldName = 'PointName'
            Footer.Alignment = taRightJustify
            Footer.Value = #1042#1057#1045#1043#1054':'
            Footer.ValueType = fvtStaticText
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1060#1080#1083#1080#1072#1083
            Width = 265
          end
          item
            Color = clMoneyGreen
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SaldoBegin'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SaldoBegin'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1057#1072#1083#1100#1076#1086' '#1085#1072' '#1085#1072#1095#1072#1083#1086
            Width = 126
          end
          item
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SummaPrih'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SummaPrih'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1055#1088#1080#1093#1086#1076
            Width = 108
          end
          item
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SummaRash'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SummaRash'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1056#1072#1089#1093#1086#1076
            Width = 111
          end
          item
            Color = clMoneyGreen
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SaldoEnd'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SaldoEnd'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1057#1072#1083#1100#1076#1086' '#1085#1072' '#1082#1086#1085#1077#1094
            Width = 122
          end>
      end
    end
    object tsItems: TTabSheet
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 1
      object DBGridEh2: TDBGridEh
        Left = 0
        Top = 0
        Width = 774
        Height = 385
        Align = alClient
        DataSource = dsOborotMoneyItems
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = [fsBold]
        FooterRowCount = 1
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        Columns = <
          item
            EditButtons = <>
            FieldName = 'PointName'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1060#1080#1083#1080#1072#1083
            Width = 166
          end
          item
            EditButtons = <>
            FieldName = 'DatePlat'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1044#1072#1090#1072
            Width = 85
          end
          item
            EditButtons = <>
            FieldName = 'Nom'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #8470
            Width = 51
          end
          item
            EditButtons = <>
            FieldName = 'NamePost'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1055#1072#1088#1090#1085#1077#1088
            Width = 220
          end
          item
            EditButtons = <>
            FieldName = 'BuhName'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1058#1080#1087
            Width = 47
          end
          item
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SummaPrih'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SummaPrih'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1055#1088#1080#1093#1086#1076
            Width = 111
          end
          item
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SummaRash'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SummaRash'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1056#1072#1089#1093#1086#1076
            Width = 93
          end
          item
            EditButtons = <>
            FieldName = 'Spravka'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1057#1087#1088#1072#1074#1082#1072
            Width = 328
          end
          item
            EditButtons = <>
            FieldName = 'TipPlat'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1058#1080#1087' '#1087#1083#1072#1090#1077#1078#1072
          end>
      end
    end
  end
  object clbPoints: TCheckListBox
    Left = 160
    Top = 144
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 2
    Visible = False
    OnExit = clbPointsExit
    OnKeyDown = clbPointsKeyDown
  end
  object clbBuhs: TCheckListBox
    Left = 344
    Top = 168
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 3
    Visible = False
    OnExit = clbBuhsExit
    OnKeyDown = clbBuhsKeyDown
  end
  object clbTipPlats: TCheckListBox
    Left = 600
    Top = 224
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 4
    Visible = False
    OnExit = clbTipPlatsExit
    OnKeyDown = clbTipPlatsKeyDown
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 520
    Top = 152
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRecount: TAction
      Caption = #1056#1072#1089#1095#1077#1090
      Hint = #1056#1072#1089#1095#1077#1090
      ImageIndex = 20
      ShortCut = 16466
      OnExecute = acRecountExecute
    end
    object acPrintSvernuto: TAction
      Caption = #1057#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acPrintSvernutoExecute
    end
    object acPrintRazvernuto: TAction
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintRazvernutoExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 312
    Top = 128
    object N5: TMenuItem
      Caption = #1055#1077#1095#1072#1090#1100
      object N6: TMenuItem
        Action = acPrintSvernuto
      end
      object N7: TMenuItem
        Action = acPrintRazvernuto
      end
    end
    object N1: TMenuItem
      Action = acRecount
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
  object dsOborotMoney: TDataSource
    DataSet = spOborotMoney
    Left = 176
    Top = 118
  end
  object spOborotMoney: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OborotMoney'
    Left = 376
    Top = 118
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
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@TipPlats'
        ParamType = ptInput
        Value = '(0,1,2,3,4,5)'
      end>
    object spOborotMoneyPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spOborotMoneyPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spOborotMoneySaldoBegin: TBCDField
      FieldName = 'SaldoBegin'
      DisplayFormat = '# ##0.00'
      Precision = 32
      Size = 2
    end
    object spOborotMoneySummaPrih: TBCDField
      FieldName = 'SummaPrih'
      DisplayFormat = '# ##0.00'
      Precision = 32
      Size = 2
    end
    object spOborotMoneySummaRash: TBCDField
      FieldName = 'SummaRash'
      DisplayFormat = '# ##0.00'
      Precision = 32
      Size = 2
    end
    object spOborotMoneySaldoEnd: TBCDField
      FieldName = 'SaldoEnd'
      DisplayFormat = '# ##0.00'
      Precision = 32
      Size = 2
    end
  end
  object spOborotMoneyItems: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OborotMoneyItems'
    Left = 429
    Top = 224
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
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@TipPlats'
        ParamType = ptInput
      end>
    object spOborotMoneyItemsPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spOborotMoneyItemsPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spOborotMoneyItemsNom: TIntegerField
      FieldName = 'Nom'
    end
    object spOborotMoneyItemsDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object spOborotMoneyItemsBuhName: TStringField
      FieldName = 'BuhName'
      FixedChar = True
      Size = 6
    end
    object spOborotMoneyItemsNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 50
    end
    object spOborotMoneyItemsSummaPrih: TBCDField
      FieldName = 'SummaPrih'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spOborotMoneyItemsSummaRash: TBCDField
      FieldName = 'SummaRash'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spOborotMoneyItemsTipPlat: TStringField
      FieldName = 'TipPlat'
      FixedChar = True
    end
    object spOborotMoneyItemsSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 250
    end
  end
  object dsOborotMoneyItems: TDataSource
    DataSet = spOborotMoneyItems
    Left = 429
    Top = 272
  end
  object PopupMenu2: TPopupMenu
    Left = 540
    Top = 247
    object N3: TMenuItem
      Action = acPrintSvernuto
    end
    object N4: TMenuItem
      Action = acPrintRazvernuto
    end
  end
  object frxXLSExport1: TfrxXLSExport
    UseFileCache = True
    ShowProgress = True
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = True
    EmptyLines = True
    Left = 316
    Top = 311
  end
  object frxRTFExport1: TfrxRTFExport
    UseFileCache = True
    ShowProgress = True
    Wysiwyg = True
    Creator = 'FastReport http://www.fast-report.com'
    Left = 284
    Top = 311
  end
  object frxTXTExport1: TfrxTXTExport
    UseFileCache = True
    ShowProgress = True
    ScaleWidth = 1.000000000000000000
    ScaleHeight = 1.000000000000000000
    Borders = True
    Pseudogrpahic = False
    PageBreaks = True
    OEMCodepage = False
    EmptyLines = True
    LeadSpaces = True
    PrintAfter = False
    PrinterDialog = True
    UseSavedProps = True
    Left = 252
    Top = 287
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    PrintOptimized = False
    Outline = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Background = False
    Creator = 'FastReport (http://www.fast-report.com)'
    HTMLTags = True
    Left = 316
    Top = 263
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DataSet = frxDBDataset2
    DataSetName = 'frxDBDatasetOborotMoneyItems'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38706.475787928200000000
    ReportOptions.LastChange = 38706.588094965280000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 716
    Top = 343
    Datasets = <
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDatasetOborotMoneyItems'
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
      DataSet = frxDBDataset1
      DataSetName = 'frxDBDataset1'
      object ReportTitle1: TfrxReportTitle
        Height = 151.181200000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 714.331170000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Titul]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236240000000000000
          Width = 714.331170000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Filials]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 71.811070000000000000
          Width = 714.331170000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Buhs]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 3.779530000000000000
          Top = 105.826840000000000000
          Width = 714.331170000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[TipPlats]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897637800000000000
        Top = 340.157700000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDatasetOborotMoneyItems'
        RowCount = 0
        Stretched = True
        object Memo7: TfrxMemoView
          Width = 49.133694720000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'Nom'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetOborotMoneyItems."Nom"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 49.133890000000000000
          Width = 64.251814720000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetOborotMoneyItems."DatePlat"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 113.385900000000000000
          Width = 188.976304720000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'NamePost'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetOborotMoneyItems."NamePost"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 302.362400000000000000
          Width = 41.574634720000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'BuhName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetOborotMoneyItems."BuhName"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 343.937230000000000000
          Width = 60.472284720000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'SummaPrih'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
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
            '[frxDBDatasetOborotMoneyItems."SummaPrih"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 404.409710000000000000
          Width = 60.472284720000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'SummaRash'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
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
            '[frxDBDatasetOborotMoneyItems."SummaRash"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 464.882190000000000000
          Width = 75.590404720000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'TipPlat'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetOborotMoneyItems."TipPlat"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 540.472790000000000000
          Width = 181.417244720000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'Spravka'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetOborotMoneyItems."Spravka"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897637795275590000
        Top = 419.527830000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Width = 343.982300690000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115':')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 343.937230000000000000
          Width = 60.472440940000000000
          Height = 18.897637800000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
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
            '[SummaPrih]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 404.409710000000000000
          Width = 60.472440940000000000
          Height = 18.897637800000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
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
            '[SummaRash]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        Height = 41.574830000000000000
        Top = 230.551330000000000000
        Width = 718.110700000000000000
        object Memo6: TfrxMemoView
          Width = 49.133890000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 302.362400000000000000
          Width = 41.574830000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111' '#1056#1109#1056#1111#1056#187'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 343.937230000000000000
          Width = 60.472480000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 404.409710000000000000
          Width = 60.472480000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 464.882190000000000000
          Width = 75.590600000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111' '#1056#1111#1056#187#1056#176#1057#8218#1056#181#1056#182#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 49.133890000000000000
          Width = 64.252010000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 113.385900000000000000
          Width = 188.976500000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1056#181#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 540.472790000000000000
          Width = 177.637910000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1111#1057#1026#1056#176#1056#1030#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 294.803340000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDatasetOborotMoneyItems."PointNo"'
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Width = 706.772110000000000000
          Height = 18.897650000000000000
          DataField = 'PointName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDatasetOborotMoneyItems'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBDatasetOborotMoneyItems."PointName"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBDatasetOborotMoneyItems'
    CloseDataSource = False
    DataSource = dsOborotMoneyItems
    Left = 668
    Top = 359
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
    ReportOptions.CreateDate = 38706.475787928200000000
    ReportOptions.LastChange = 38706.529210601860000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 396
    Top = 351
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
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
      DataSet = frxDBDataset1
      DataSetName = 'frxDBDataset1'
      object ReportTitle1: TfrxReportTitle
        Height = 151.181200000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 714.331170000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitul]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236240000000000000
          Width = 714.331170000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Filials]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 71.811070000000000000
          Width = 714.331170000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Buhs]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 3.779530000000000000
          Top = 105.826840000000000000
          Width = 714.331170000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[TipPlats]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 294.803340000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo7: TfrxMemoView
          Width = 302.362204720000000000
          Height = 22.677165350000000000
          DataField = 'PointName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."PointName"]')
        end
        object Memo8: TfrxMemoView
          Left = 302.362400000000000000
          Width = 102.047310000000000000
          Height = 22.677165350000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SaldoBegin"]')
        end
        object Memo15: TfrxMemoView
          Left = 404.409710000000000000
          Width = 102.047310000000000000
          Height = 22.677165350000000000
          DataField = 'SummaPrih'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaPrih"]')
        end
        object Memo16: TfrxMemoView
          Left = 506.457020000000000000
          Width = 102.047310000000000000
          Height = 22.677165350000000000
          DataField = 'SummaRash'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaRash"]')
        end
        object Memo17: TfrxMemoView
          Left = 608.504330000000000000
          Width = 102.047310000000000000
          Height = 22.677165350000000000
          DataField = 'SaldoEnd'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SaldoEnd"]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 377.953000000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Width = 302.407470690000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115':')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 302.362400000000000000
          Width = 102.047310000000000000
          Height = 22.677165350000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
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
            '[SummaBegin]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 404.409710000000000000
          Width = 102.047310000000000000
          Height = 22.677165350000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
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
            '[SummaPrih]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 506.457020000000000000
          Width = 102.047310000000000000
          Height = 22.677165350000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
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
            '[SummaRash]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 608.504330000000000000
          Width = 102.047310000000000000
          Height = 22.677165350000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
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
            '[SummaEnd]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        Height = 41.574830000000000000
        Top = 230.551330000000000000
        Width = 718.110700000000000000
        object Memo6: TfrxMemoView
          Width = 302.362400000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#1105#1056#187#1056#1105#1056#176#1056#187#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 302.362400000000000000
          Width = 102.047310000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DateBegin]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 404.409710000000000000
          Width = 102.047310000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 506.457020000000000000
          Width = 102.047310000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 608.504330000000000000
          Width = 102.047310000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DateEnd]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = dsOborotMoney
    Left = 452
    Top = 367
  end
end
