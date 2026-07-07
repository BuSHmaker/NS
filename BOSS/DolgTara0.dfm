object fmDolgTara: TfmDolgTara
  Left = 127
  Top = 150
  Width = 800
  Height = 494
  Caption = #1044#1074#1080#1078#1077#1085#1080#1077' '#1087#1086' '#1074#1086#1079#1074#1088#1072#1090#1085#1086#1081' '#1090#1072#1088#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 792
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 788
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 775
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      DesignSize = (
        775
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
        TabOrder = 0
        Text = 'ComboEdit1'
        OnButtonClick = ComboEdit1ButtonClick
        OnChange = deDateBeginChange
      end
      object ToolButton10: TToolButton
        Left = 473
        Top = 0
        Width = 17
        Caption = 'ToolButton10'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object ToolButton8: TToolButton
        Left = 490
        Top = 0
        Action = acRefresh
      end
      object ToolButton4: TToolButton
        Left = 513
        Top = 0
        Width = 15
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 528
        Top = 0
        Caption = 'ToolButton1'
        DropdownMenu = PopupMenu2
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton11: TToolButton
        Left = 568
        Top = 0
        Action = acExit
      end
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 28
    Width = 792
    Height = 433
    ActivePage = tsAll
    Align = alClient
    TabOrder = 1
    OnChange = PageControl1Change
    object tsAll: TTabSheet
      Caption = #1057#1074#1077#1088#1085#1091#1090#1086
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 784
        Height = 401
        Align = alClient
        DataSource = dsDolgTara
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -14
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnKeyDown = DBGridEh2KeyDown
        OnKeyPress = DBGridEh1KeyPress
        Columns = <
          item
            EditButtons = <>
            FieldName = 'Name'
            Footer.Alignment = taRightJustify
            Footer.Value = #1042#1057#1045#1043#1054':'
            Footer.ValueType = fvtStaticText
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1055#1072#1088#1090#1085#1077#1088
            Width = 361
          end
          item
            Color = clMoneyGreen
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SummaIn'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SummaIn'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1053#1072' '#1085#1072#1095#1072#1083#1086
            Width = 163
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
            Width = 149
          end
          item
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SummaRas'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SummaRas'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1056#1072#1089#1093#1086#1076
            Width = 159
          end
          item
            Color = clMoneyGreen
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SummaDolg'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SummaDolg'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1044#1086#1083#1075
            Width = 165
          end>
      end
    end
    object tsItems: TTabSheet
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 1
      object DBGridEh2: TDBGridEh
        Left = 0
        Top = 0
        Width = 784
        Height = 401
        Align = alClient
        DataSource = dsDolgTara
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -14
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnKeyDown = DBGridEh2KeyDown
        OnKeyPress = DBGridEh2KeyPress
        Columns = <
          item
            EditButtons = <>
            FieldName = 'PointName'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1060#1080#1083#1080#1072#1083
            Width = 167
          end
          item
            EditButtons = <>
            FieldName = 'Name'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1055#1072#1088#1090#1085#1077#1088
            Width = 256
          end
          item
            EditButtons = <>
            FieldName = 'SummaIn'
            Footer.FieldName = 'SummaIn'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1053#1072' '#1085#1072#1095#1072#1083#1086
            Width = 153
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
            Width = 142
          end
          item
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'SummaRas'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'SummaRas'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1056#1072#1089#1093#1086#1076
            Width = 140
          end
          item
            EditButtons = <>
            FieldName = 'SummaDolg'
            Footer.FieldName = 'SummaDolg'
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1044#1086#1083#1075
            Width = 149
          end>
      end
    end
    object tsPost: TTabSheet
      Caption = #1055#1086' '#1087#1072#1088#1090#1085#1077#1088#1091' '#1089#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 2
      object DBGridEh3: TDBGridEh
        Left = 0
        Top = 0
        Width = 784
        Height = 401
        Align = alClient
        DataSource = dsDolgTaraPost
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -14
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnKeyDown = DBGridEh2KeyDown
        OnKeyPress = DBGridEh3KeyPress
        Columns = <
          item
            EditButtons = <>
            FieldName = 'NameTara'
            Footer.Alignment = taRightJustify
            Footer.Value = #1042#1057#1045#1043#1054':'
            Footer.ValueType = fvtStaticText
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1058#1072#1088#1072
            Width = 361
          end
          item
            Color = clMoneyGreen
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'KolInSaldo'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'KolInSaldo'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1053#1072' '#1085#1072#1095#1072#1083#1086
            Width = 162
          end
          item
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'KolPrih'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'KolPrih'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1055#1088#1080#1093#1086#1076
            Width = 169
          end
          item
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'KolRas'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'KolRas'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1056#1072#1089#1093#1086#1076
            Width = 150
          end
          item
            Color = clMoneyGreen
            DisplayFormat = '# ### ##0.00'
            EditButtons = <>
            FieldName = 'KolDolg'
            Footer.DisplayFormat = '# ### ##0.00'
            Footer.FieldName = 'KolDolg'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1044#1086#1083#1075
            Width = 164
          end>
      end
    end
  end
  object clbPoints: TCheckListBox
    Left = 197
    Top = 177
    Width = 149
    Height = 120
    ItemHeight = 17
    TabOrder = 2
    Visible = False
    OnExit = clbPointsExit
    OnKeyDown = clbPointsKeyDown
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
      OnExecute = acRecountExecute
    end
    object acPrintSvernuto: TAction
      Caption = #1057#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 0
      ShortCut = 16467
    end
    object acPrintRazvernuto: TAction
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 0
      ShortCut = 16464
    end
    object acAct: TAction
      Caption = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
      ImageIndex = 0
      OnExecute = acActExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 20
      ShortCut = 16466
      OnExecute = acRefreshExecute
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
      Action = acRefresh
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
  object dsDolgTara: TDataSource
    DataSet = spDolgTara
    Left = 176
    Top = 118
  end
  object spDolgTara: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgTara'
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
        DataType = ftSmallint
        Name = '@Order'
        ParamType = ptInput
        Value = 1
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1,5,6,7)'
      end>
    object spDolgTaraName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spDolgTaraOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object spDolgTaraDateSaldoIn: TDateTimeField
      FieldName = 'DateSaldoIn'
    end
    object spDolgTaraSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object spDolgTaraSummaIn: TBCDField
      FieldName = 'SummaIn'
      Precision = 18
      Size = 2
    end
    object spDolgTaraSummaRas: TBCDField
      FieldName = 'SummaRas'
      Precision = 18
      Size = 2
    end
    object spDolgTaraSummaPrih: TBCDField
      FieldName = 'SummaPrih'
      Precision = 18
      Size = 2
    end
    object spDolgTaraSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Precision = 18
      Size = 2
    end
    object spDolgTaraPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
  end
  object spDolgTaraPost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgTaraPost'
    Left = 445
    Top = 248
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
        Name = '@OKPO'
        ParamType = ptInput
        Value = '1000'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftSmallint
        Name = '@Order'
        ParamType = ptInput
        Value = 3
      end>
    object spDolgTaraPostKolInSaldo: TBCDField
      FieldName = 'KolInSaldo'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostKolRas: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostKolPrih: TBCDField
      FieldName = 'KolPrih'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostKolOplat: TBCDField
      FieldName = 'KolOplat'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostKolDolg: TBCDField
      FieldName = 'KolDolg'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostPrice: TBCDField
      FieldName = 'Price'
      Precision = 10
      Size = 3
    end
    object spDolgTaraPostNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spDolgTaraPostTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
  end
  object dsDolgTaraPost: TDataSource
    DataSet = spDolgTaraPost
    Left = 365
    Top = 216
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
    object N8: TMenuItem
      Action = acAct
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
    Left = 676
    Top = 319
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
    DataSource = dsDolgTaraPost
    Left = 628
    Top = 343
  end
  object frxReport1: TfrxReport
    Version = '3.20'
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
    DataSource = dsDolgTara
    Left = 452
    Top = 367
  end
  object spMinDateBeginRetTara: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.MinDateBeginRetTara'
    Left = 660
    Top = 124
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@OKPO'
        ParamType = ptInput
        Value = '10000000'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spMinDateBeginRetTaraMinDateBegin: TDateTimeField
      FieldName = 'MinDateBegin'
    end
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38729.418039826400000000
    ReportOptions.LastChange = 38764.614605300930000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 88
    Top = 304
    Datasets = <
      item
        DataSet = frDBDolgTaraPostForAct
        DataSetName = 'frDBDolgTaraPostForAct'
      end
      item
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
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
        '22,67718')
      object ReportTitle1: TfrxReportTitle
        Height = 230.551330000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 22.677180000000000000
          Width = 695.433520000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1108#1057#8218
            #1057#1027#1056#1030#1056#181#1057#1026#1056#1108#1056#1105' '#1056#1030#1056#183#1056#176#1056#1105#1056#1112#1056#1029#1057#8249#1057#8230' '#1057#1026#1056#176#1057#1027#1057#8225#1056#181#1057#8218#1056#1109#1056#1030
            #1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 578.268090000000000000
          Top = 56.692949999999990000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[CurDate] '#1056#1110'.')
        end
        object Memo3: TfrxMemoView
          Left = 22.677180000000000000
          Top = 75.590600000000000000
          Width = 680.315400000000000000
          Height = 64.252010000000000000
          Memo.UTF8 = (
            
              '         '#1056#1114#1057#8249' '#1056#1029#1056#1105#1056#182#1056#181' '#1056#1111#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1056#176#1056#1030#1057#8364#1056#1105#1056#181#1057#1027#1057#1039' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218 +
              #1056#181#1057#1026' [FirmName], '#1057#1027' '#1056#1109#1056#1169#1056#1029#1056#1109#1056#8470' '#1057#1027#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1057#8249
            #1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026' [PostName] '#1057#1027' '#1056#1169#1057#1026#1057#1107#1056#1110#1056#1109#1056#8470' '#1057#1027#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1057#8249', '
            
              #1057#1027#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1105#1056#187#1056#1105' '#1056#1029#1056#176#1057#1027#1057#8218#1056#1109#1057#1039#1057#8240#1056#1105#1056#8470' '#1056#176#1056#1108#1057#8218' '#1056#1030' '#1057#8218#1056#1109#1056#1112', '#1057#8225#1057#8218#1056#1109' '#1057 +
              #1027#1056#1030#1056#181#1057#1026#1056#1108#1056#1109#1056#8470' '#1056#1030#1056#183#1056#176#1056#1105#1056#1112#1056#1029#1057#8249#1057#8230' '#1057#1026#1056#176#1057#1027#1057#8225#1056#181#1057#8218#1056#1109#1056#1030' '#1056#1111#1056#1109' '#1057#1027#1056#1109#1057#1027#1057#8218#1056#1109#1057 +
              #1039#1056#1029#1056#1105#1057#1035' '
            #1056#1029#1056#176' [DateRes] '#1056#1110'., '#1057#1107#1057#1027#1057#8218#1056#176#1056#1029#1056#1109#1056#1030#1056#187#1056#181#1056#1029#1056#1109' '#1057#1027#1056#187#1056#181#1056#1169#1057#1107#1057#1035#1057#8240#1056#181#1056#181':')
        end
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Top = 139.842610000000000000
          Width = 317.480520000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1029#1056#1105#1056#181' '#1056#183#1056#176#1056#1111#1056#1105#1057#1027#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 566.929499999999900000
          Top = 139.842610000000000000
          Width = 151.181102360000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[PostName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 415.748300000000000000
          Top = 139.842610000000000000
          Width = 151.181102360000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 22.677180000000000000
          Top = 173.858380000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1169#1056#1109#1056#1108'-'#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 86.929190000000000000
          Top = 173.858380000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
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
        object Memo9: TfrxMemoView
          Left = 151.181200000000000000
          Top = 173.858380000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 415.748300000000000000
          Top = 173.858380000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 491.338900000000000000
          Top = 173.858380000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 566.929499999999900000
          Top = 173.858380000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 642.520100000000000000
          Top = 173.858380000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 22.677180000000000000
          Top = 192.756030000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 170.078850000000000000
          Top = 192.756030000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DatePrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 415.748300000000000000
          Top = 192.756030000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DebetPrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 491.338900000000000000
          Top = 192.756030000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[KreditPrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 566.929499999999900000
          Top = 192.756030000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 642.520100000000000000
          Top = 192.756030000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 22.677180000000000000
          Top = 211.653680000000000000
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1116#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1056#181' '#1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181':')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 340.157700000000000000
          Top = 139.842610000000000000
          Width = 75.590502360000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#1105#1056#187#1056#1105#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 14.897650000000000000
        Top = 309.921460000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
        RowCount = 0
        object Memo21: TfrxMemoView
          Left = 22.677180000000000000
          Width = 393.071120000000000000
          Height = 14.897650000000000000
          DataField = 'NameTara'
          DataSet = frxDBDolgTaraPost
          DataSetName = 'frxDBDolgTaraPost'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 415.748300000000000000
          Width = 75.590551180000000000
          Height = 14.897650000000000000
          DataSet = frxDBDolgTaraPost
          DataSetName = 'frxDBDolgTaraPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBDolgTaraPost."KolInSaldo">>0,<frxDBDolgTaraPost."KolI' +
              'nSaldo">,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 491.338900000000000000
          Width = 75.590551180000000000
          Height = 14.897650000000000000
          DataSet = frxDBDolgTaraPost
          DataSetName = 'frxDBDolgTaraPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBDolgTaraPost."KolInSaldo">>0,0,0-<frxDBDolgTaraPost."' +
              'KolInSaldo">)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 566.929499999999900000
          Width = 75.590551180000000000
          Height = 14.897650000000000000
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
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 642.520100000000000000
          Width = 75.590551180000000000
          Height = 14.897650000000000000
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
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 347.716760000000000000
        Width = 718.110700000000000000
        Condition = 
          '100000*<frDBDolgTaraPostForAct."TipDoc">+<frDBDolgTaraPostForAct' +
          '."Num">'
        Stretched = True
        object Memo26: TfrxMemoView
          Left = 22.677180000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frDBDolgTaraPostForAct
          DataSetName = 'frDBDolgTaraPostForAct'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."Num"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 86.929190000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."DateNakl"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 151.181200000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."Address"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 415.748300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."SumDebet"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 491.338900000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."SumKredit"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 566.929499999999900000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 642.520100000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 340.157700000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'PointName'
          DataSet = frDBDolgTaraPostForAct
          DataSetName = 'frDBDolgTaraPostForAct'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."PointName"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 12.897650000000000000
        Top = 389.291590000000000000
        Width = 718.110700000000000000
        DataSet = frDBDolgTaraPostForAct
        DataSetName = 'frDBDolgTaraPostForAct'
        RowCount = 0
        object Memo33: TfrxMemoView
          Left = 22.677180000000000000
          Width = 393.071120000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 415.748300000000000000
          Width = 75.590551180000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."KolDebet"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 491.338900000000000000
          Width = 75.590551180000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."KolKredit"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 566.929499999999900000
          Width = 75.590551180000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 642.520100000000000000
          Width = 75.590551180000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 423.307360000000000000
        Width = 718.110700000000000000
      end
      object Footer1: TfrxFooter
        Height = 18.897650000000000000
        Top = 445.984540000000000000
        Width = 718.110700000000000000
        object Memo38: TfrxMemoView
          Left = 22.677180000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1029#1056#181#1057#8225#1056#1029#1056#1109#1056#181' '#1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181':')
          ParentFont = False
        end
      end
      object MasterData3: TfrxMasterData
        Height = 14.740157480000000000
        Top = 487.559370000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
        RowCount = 0
        object Memo39: TfrxMemoView
          Left = 22.677180000000000000
          Width = 393.071120000000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 415.748300000000000000
          Width = 75.590551180000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBDolgTaraPost."KolDolg"> > 0,<frxDBDolgTaraPost."KolDo' +
              'lg">,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 491.338900000000000000
          Width = 75.590551180000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBDolgTaraPost."KolDolg"> >0,0,0-<frxDBDolgTaraPost."Ko' +
              'lDolg">)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 566.929499999999900000
          Width = 75.590551180000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 642.520100000000000000
          Width = 75.590551180000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 381.732530000000000000
        Top = 563.149970000000100000
        Width = 718.110700000000000000
        object Memo44: TfrxMemoView
          Left = 22.677180000000000000
          Width = 393.071120000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177#1056#1109#1057#1026#1056#1109#1057#8218#1057#8249':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 415.748300000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumRas]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 491.338900000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumPrih]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 566.929499999999900000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 642.520100000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 22.677180000000000000
          Top = 18.897650000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 415.748300000000000000
          Top = 18.897650000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[DebetRes]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 491.338900000000000000
          Top = 18.897650000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KreditRes]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 566.929499999999900000
          Top = 18.897650000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 642.520100000000000000
          Top = 18.897650000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Left = 181.417440000000000000
          Top = 18.897650000000000000
          Width = 234.330860000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DateRes]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          Left = 22.677180000000000000
          Top = 37.795300000000000000
          Width = 680.315400000000000000
          Height = 34.015770000000010000
          Memo.UTF8 = (
            
              '        '#1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' [FirmName] '#1056#1111#1056#1109' '#1057#1027#1056#1109'c'#1057#8218#1056#1109#1057#1039#1056#1029#1056#1105#1057#1035' '#1056#1029#1056#176 +
              '  [DateRes] '#1056#1110'.'
            #1056#1169#1056#1109#1056#187#1056#1110' [FirmName1] '#1056#1111#1056#181#1057#1026#1056#181#1056#1169' [FirmName2] '#1057#1027#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1056#181#1057#8218)
        end
        object Memo56: TfrxMemoView
          Left = 22.677180000000000000
          Top = 71.811069999999970000
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[StringSumma]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 22.677180000000000000
          Top = 94.488250000000000000
          Width = 680.315400000000000000
          Height = 86.929190000000000000
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            
              '        '#1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' [PostName] '#1056#1111#1056#1109' '#1057#1027#1056#1109'c'#1057#8218#1056#1109#1057#1039#1056#1029#1056#1105#1057#1035' '#1056#1029#1056#176 +
              '  [DateRes] '#1056#1110'.'
            ' '
            
              '________________________________________________________________' +
              '___________________________'
            '  '
            
              '________________________________________________________________' +
              '___________________________')
        end
        object Memo58: TfrxMemoView
          Left = 22.677180000000000000
          Top = 181.417440000000100000
          Width = 680.315400000000000000
          Height = 52.913420000000000000
          Memo.UTF8 = (
            
              '        '#1056#8217#1057#8218#1056#1109#1057#1026#1056#1109#1056#8470' '#1057#1036#1056#1108#1056#183#1056#181#1056#1112#1056#1111#1056#187#1057#1039#1057#1026' '#1056#176#1056#1108#1057#8218#1056#176', '#1056#1111#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1056#176 +
              #1056#1029#1056#1029#1057#8249#1056#8470' '#1056#1105' '#1057#1027#1056#1108#1057#1026#1056#181#1056#1111#1056#187#1056#181#1056#1029#1056#1029#1057#8249#1056#8470' '#1056#8217#1056#176#1057#8364#1056#181#1056#8470' '#1056#1111#1056#181#1057#8225#1056#176#1057#8218#1057#1034#1057#1035', '#1056#1111 +
              #1057#1026#1056#1109#1057#1027#1056#1105#1056#1112' '#1056#1030' [Srok]-'#1056#1169#1056#1029#1056#181#1056#1030#1056#1029#1057#8249#1056#8470' '#1057#1027#1057#1026#1056#1109#1056#1108' '
            
              #1056#1030#1056#181#1057#1026#1056#1029#1057#1107#1057#8218#1057#1034' '#1056#1030' '#1056#1029#1056#176#1057#8364' '#1056#176#1056#1169#1057#1026#1056#181#1057#1027'. '#1056#1119#1056#1109' '#1056#1105#1057#1027#1057#8218#1056#181#1057#8225#1056#181#1056#1029#1056#1105#1056#1105' [La' +
              'stSrok] '#1056#1169#1056#1029#1056#181#1056#8470' '#1057#1027#1056#1109' '#1056#1169#1056#1029#1057#1039' '#1056#1111#1056#1109#1056#187#1057#1107#1057#8225#1056#181#1056#1029#1056#1105#1057#1039' '#1056#176#1056#1108#1057#8218#1056#176' '#1056#1111#1057#1026#1056#181#1057 +
              #8218#1056#181#1056#1029#1056#183#1056#1105#1056#1105' '#1056#1029#1056#181' '#1056#1111#1057#1026#1056#1105#1056#1029#1056#1105#1056#1112#1056#176#1057#1035#1057#8218#1057#1027#1057#1039' '#1056#1105
            #1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1057#1027#1057#8225#1056#1105#1057#8218#1056#176#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1111#1056#1109#1056#1169#1057#8218#1056#1030#1056#181#1057#1026#1056#182#1056#1169#1056#181#1056#1029#1056#1029#1057#8249#1056#1112'.')
        end
        object Memo59: TfrxMemoView
          Left = 22.677180000000000000
          Top = 238.110390000000100000
          Width = 325.039580000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 393.071120000000000000
          Top = 238.110390000000100000
          Width = 313.700990000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[PostName]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 11.338590000000000000
          Top = 302.362400000000000000
          Width = 347.716760000000000000
          Height = 79.370130000000000000
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1026#1056#181#1056#1108#1057#8218#1056#1109#1057#1026' _______________/[DirFirmName]/'
            ' '
            #1056#8216#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026'_______________/[BuhFirmName]/'
            ' '
            '                                     '#1056#1114#1056#1119)
        end
        object Memo62: TfrxMemoView
          Left = 362.834880000000000000
          Top = 302.362400000000000000
          Width = 347.716760000000000000
          Height = 79.370130000000000000
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1026#1056#181#1056#1108#1057#8218#1056#1109#1057#1026' ____________________/_________________/'
            ' '
            #1056#8216#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026'____________________/_________________/'
            ' '
            '                                     '#1056#1114#1056#1119)
        end
      end
    end
  end
  object frDBDolgTaraPostForAct: TfrxDBDataset
    UserName = 'frDBDolgTaraPostForAct'
    CloseDataSource = False
    DataSet = spDolgTaraPostForAct
    Left = 184
    Top = 264
  end
  object frxDBDolgTaraPost: TfrxDBDataset
    UserName = 'frxDBDolgTaraPost'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = spDolgTaraPost
    Left = 88
    Top = 240
  end
  object spDolgTaraPostForAct: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgTaraPostForAct'
    Left = 452
    Top = 132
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
        Name = '@OKPO'
        ParamType = ptInput
        Value = '100000'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftSmallint
        Name = '@Order'
        ParamType = ptInput
        Value = '1'
      end>
    object spDolgTaraPostForActTipDoc: TSmallintField
      FieldName = 'TipDoc'
    end
    object spDolgTaraPostForActNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spDolgTaraPostForActNum: TStringField
      FieldName = 'Num'
      FixedChar = True
      Size = 15
    end
    object spDolgTaraPostForActDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spDolgTaraPostForActTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object spDolgTaraPostForActPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActKolDebet: TBCDField
      FieldName = 'KolDebet'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActKolKredit: TBCDField
      FieldName = 'KolKredit'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActSumDebet: TBCDField
      FieldName = 'SumDebet'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActSumKredit: TBCDField
      FieldName = 'SumKredit'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spDolgTaraPostForActPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spDolgTaraPostForActAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spDolgTaraPostForActAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 612
    Top = 212
  end
end
