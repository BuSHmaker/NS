object fmDolgPostKassaForPeriod: TfmDolgPostKassaForPeriod
  Left = 320
  Top = 212
  Width = 644
  Height = 480
  Caption = #1044#1074#1080#1078#1077#1085#1080#1077' '#1076#1077#1085#1077#1078#1085#1099#1093' '#1089#1088#1077#1076#1089#1090#1074' '#1087#1086' '#1087#1088#1086#1095#1080#1084' '#1087#1072#1088#1090#1085#1077#1088#1072#1084' '#1079#1072' '#1087#1077#1088#1080#1086#1076
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 636
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 632
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 619
      Height = 24
      AutoSize = True
      ButtonWidth = 34
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      DesignSize = (
        619
        22)
      object StaticText2: TStaticText
        Left = 0
        Top = 0
        Width = 10
        Height = 22
        Align = alClient
        Alignment = taCenter
        Caption = 'c'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object deDateBegin: TDateEdit
        Left = 10
        Top = 0
        Width = 121
        Height = 22
        NumGlyphs = 2
        TabOrder = 1
      end
      object StaticText1: TStaticText
        Left = 131
        Top = 0
        Width = 16
        Height = 22
        Align = alClient
        Alignment = taCenter
        Caption = #1087#1086
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object deDateEnd: TDateEdit
        Left = 147
        Top = 0
        Width = 121
        Height = 22
        NumGlyphs = 2
        TabOrder = 0
      end
      object cbeBuhs: TComboEdit
        Left = 268
        Top = 0
        Width = 173
        Height = 22
        Hint = #1058#1080#1087#1099' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        Text = 'cbeBuhs'
      end
      object ToolButton2: TToolButton
        Left = 441
        Top = 0
        Action = acRefresh
      end
      object ToolButton1: TToolButton
        Left = 475
        Top = 0
        Action = acPrint
      end
      object ToolButton5: TToolButton
        Left = 509
        Top = 0
        Width = 17
        Caption = 'ToolButton5'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 526
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 28
    Width = 636
    Height = 418
    Align = alClient
    DataSource = dsDolgPostKassa2
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = acSelectExecute
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Title.TitleButton = True
        Width = 208
      end
      item
        EditButtons = <>
        FieldName = 'TipName'
        Footers = <>
        Title.Caption = #1058#1080#1087' '#1086#1087#1083#1072#1090#1099
        Title.TitleButton = True
        Width = 43
      end
      item
        EditButtons = <>
        FieldName = 'SaldoIn'
        Footers = <>
        Title.Caption = #1057#1072#1083#1100#1076#1086' '#1085#1072' '#1085#1072#1095#1072#1083#1086
        Title.TitleButton = True
        Width = 81
      end
      item
        EditButtons = <>
        FieldName = 'SummaRash'
        Footers = <>
        Title.Caption = #1055#1086#1083#1091#1095#1077#1085#1086' '#1087#1072#1088#1090#1085#1077#1088#1086#1084
        Title.TitleButton = True
        Width = 81
      end
      item
        EditButtons = <>
        FieldName = 'SummaPrih'
        Footers = <>
        Title.Caption = #1048#1079#1088#1072#1089#1093#1086#1076#1086#1074#1072#1085#1086' ('#1072#1074#1072#1085#1089#1086#1074#1099#1081' '#1086#1090#1095#1077#1090', '#1074#1086#1079#1088#1072#1090' '#1076'/'#1089' )'
        Title.TitleButton = True
        Width = 104
      end
      item
        EditButtons = <>
        FieldName = 'Saldo'
        Footers = <>
        Title.Caption = #1057#1072#1083#1100#1076#1086' '#1085#1072' '#1082#1086#1085#1077#1094
        Title.TitleButton = True
        Width = 80
      end>
  end
  object clbBuhs: TCheckListBox
    Left = 152
    Top = 96
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 2
    Visible = False
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 472
    Top = 168
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 1
      ShortCut = 16466
      OnExecute = acRefreshExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acSelect: TAction
      Caption = #1042#1099#1073#1086#1088
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acSelectExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 464
    Top = 104
    object N5: TMenuItem
      Action = acSelect
    end
    object N1: TMenuItem
      Action = acRefresh
    end
    object N2: TMenuItem
      Action = acPrint
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Action = acExit
    end
  end
  object spDolgPostKassa2: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgPostKassa2'
    Left = 336
    Top = 144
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
        Name = '@OrderBy'
        ParamType = ptInput
        Value = 'PostKassa.NamePost, TipNakl.TipName'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
      end>
    object spDolgPostKassa2NamePost: TStringField
      FieldName = 'NamePost'
      Origin = 'PostKassa.NamePost, TipNakl.TipName'
      FixedChar = True
      Size = 50
    end
    object spDolgPostKassa2TipName: TStringField
      FieldName = 'TipName'
      Origin = 'TipNakl.TipName, PostKassa.NamePost'
      FixedChar = True
      Size = 6
    end
    object spDolgPostKassa2Buh: TSmallintField
      FieldName = 'Buh'
    end
    object spDolgPostKassa2PostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spDolgPostKassa2SaldoIn: TBCDField
      FieldName = 'SaldoIn'
      Origin = 'SaldoIn'
      Precision = 32
      Size = 2
    end
    object spDolgPostKassa2SummaPrih: TBCDField
      FieldName = 'SummaPrih'
      Origin = 'SummaPrih'
      Precision = 32
      Size = 2
    end
    object spDolgPostKassa2SummaRash: TBCDField
      FieldName = 'SummaRash'
      Origin = 'SummaRash'
      Precision = 32
      Size = 2
    end
    object spDolgPostKassa2Saldo: TBCDField
      FieldName = 'Saldo'
      Origin = 'Saldo'
      Precision = 32
      Size = 2
    end
  end
  object dsDolgPostKassa2: TDataSource
    DataSet = spDolgPostKassa2
    Left = 248
    Top = 136
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NamePost=NamePost'
      'TipName=TipName'
      'Buh=Buh'
      'PostNo=PostNo'
      'SaldoIn=SaldoIn'
      'SummaPrih=SummaPrih'
      'SummaRash=SummaRash'
      'Saldo=Saldo')
    DataSource = dsDolgPostKassa2
    Left = 384
    Top = 200
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521807453700000000
    ReportOptions.LastChange = 38982.754891493050000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 392
    Top = 248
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
      VGuides.Strings = (
        '275,90569'
        '359,05535'
        '442,20501'
        '574,48856'
        '665,19728')
      object ReportTitle1: TfrxReportTitle
        Height = 45.354360000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 37.795300000000000000
          Top = 7.559059999999999000
          Width = 642.520100000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 56.692950000000010000
        Top = 86.929190000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Top = 7.559060000000003000
          Width = 192.756030000000000000
          Height = 49.133890000000000000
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
        object Memo3: TfrxMemoView
          Left = 275.905690000000000000
          Top = 7.559060000000003000
          Width = 83.149660000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' '#1056#1029#1056#176#1057#8225#1056#176#1056#187#1056#1109' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 442.205010000000000000
          Top = 7.559060000000003000
          Width = 132.283550000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1057#1026#1056#176#1057#1027#1057#8230#1056#1109#1056#1169#1056#1109#1056#1030#1056#176#1056#1029#1056#1109
            '('#1056#176#1056#1030#1056#176#1056#1029#1057#1027#1056#1109#1056#1030#1057#8249#1056#8470' '#1056#1109#1057#8218#1057#8225#1056#181#1057#8218','
            #1056#1030#1056#1109#1056#183#1057#1026#1056#176#1057#8218' '#1056#1169'/'#1057#1027')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 359.055350000000000000
          Top = 7.559060000000003000
          Width = 83.149660000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#181#1056#1029#1056#1109' '
            #1056#1111#1056#176#1057#1026#1057#8218#1056#1029#1056#181#1057#1026#1056#1109#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 574.488560000000000000
          Top = 7.559060000000003000
          Width = 90.708720000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' '#1056#1108#1056#1109#1056#1029#1056#181#1057#8224' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 192.756030000000000000
          Top = 7.559060000000003000
          Width = 83.149660000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111' '#1056#1109#1057#8218#1056#1111#1056#187#1056#176#1057#8218#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo10: TfrxMemoView
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."NamePost"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 192.756030000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."TipName"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 275.905690000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."SaldoIn"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 442.205010000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."SummaPrih"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 359.055350000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."SummaRash"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 574.488560000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."Saldo"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 283.464750000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 192.756030000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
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
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 442.205010000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBDataset1."SummaPrih">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 359.055350000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBDataset1."SummaRash">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 574.488560000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBDataset1."Saldo">,MasterData1)]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 275.905690000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBDataset1."SaldoIn">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
