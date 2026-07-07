object fmPlatKassaArticle: TfmPlatKassaArticle
  Left = 113
  Top = 165
  Width = 795
  Height = 480
  Caption = #1055#1083#1072#1090#1077#1078#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 787
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 783
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 770
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 43
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acPrint
      end
      object ToolButton3: TToolButton
        Left = 43
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 51
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 787
    Height = 404
    Align = alClient
    DataSource = dsPlatKassa
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    PopupMenu = PopupMenu1
    SumList.Active = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'PlatNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 57
      end
      item
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        Title.Caption = #8470
        Title.TitleButton = True
        Width = 50
      end
      item
        EditButtons = <>
        FieldName = 'DatePlat'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072
        Title.TitleButton = True
        Width = 62
      end
      item
        EditButtons = <>
        FieldName = 'TipName'
        Footers = <>
        Title.Caption = #1058#1080#1087' '#1086#1087#1083#1072#1090#1099
        Width = 67
      end
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -11
        Footer.Font.Name = 'MS Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.Value = #1048#1058#1054#1043#1054':'
        Footer.ValueType = fvtStaticText
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Title.TitleButton = True
        Width = 159
      end
      item
        EditButtons = <>
        FieldName = 'SummaPrih'
        Footer.DisplayFormat = '# ##0.00'
        Footer.FieldName = 'SummaPrih'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -11
        Footer.Font.Name = 'MS Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1055#1088#1080#1093#1086#1076
        Title.TitleButton = True
        Width = 76
      end
      item
        EditButtons = <>
        FieldName = 'SummaRash'
        Footer.DisplayFormat = '# ##0.00'
        Footer.FieldName = 'SummaRash'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -11
        Footer.Font.Name = 'MS Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1056#1072#1089#1093#1086#1076
        Title.TitleButton = True
        Width = 72
      end
      item
        EditButtons = <>
        FieldName = 'Spravka'
        Footers = <>
        Title.Caption = #1057#1087#1088#1072#1074#1082#1072
        Title.TitleButton = True
        Width = 183
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 496
    Top = 128
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 360
    Top = 152
    object N1: TMenuItem
      Action = acPrint
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Action = acExit
    end
  end
  object dsPlatKassa: TDataSource
    DataSet = spInputPlanArticlesItem
    Left = 288
    Top = 144
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBdsPlatKassa'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PlatNo=PlatNo'
      'Nom=Nom'
      'DatePlat=DatePlat'
      'TipName=TipName'
      'NamePost=NamePost'
      'SummaPrih=SummaPrih'
      'SummaRash=SummaRash'
      'Spravka=Spravka'
      'Tip=Tip')
    DataSource = dsPlatKassa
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
    ReportOptions.LastChange = 39001.492405590280000000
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
        DataSetName = 'frxDBdsPlatKassa'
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
        '56,69295'
        '124,72449'
        '207,87415'
        '385,51206'
        '468,66172'
        '551,81138')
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
        Height = 56.692950000000000000
        Top = 86.929190000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 207.874150000000000000
          Top = 7.559060000000000000
          Width = 177.637910000000000000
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
          Top = 7.559060000000000000
          Width = 56.692950000000000000
          Height = 49.133890000000000000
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
        object Memo6: TfrxMemoView
          Left = 385.512060000000000000
          Top = 7.559060000000000000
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
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 56.692950000000000000
          Top = 7.559060000000000000
          Width = 68.031540000000000000
          Height = 49.133890000000000000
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
        object Memo8: TfrxMemoView
          Left = 468.661720000000000000
          Top = 7.559060000000000000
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
            #1056#160#1056#176#1057#1027#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 124.724490000000000000
          Top = 7.559060000000000000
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
        object Memo9: TfrxMemoView
          Left = 551.811380000000000000
          Top = 7.559060000000000000
          Width = 166.299320000000000000
          Height = 49.133890000000000000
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
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBdsPlatKassa'
        RowCount = 0
        Stretched = True
        object Memo10: TfrxMemoView
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsPlatKassa."Nom"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 207.874150000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBdsPlatKassa."NamePost"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 468.661720000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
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
            '[frxDBdsPlatKassa."SummaRash"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 385.512060000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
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
            '[frxDBdsPlatKassa."SummaPrih"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 551.811380000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsPlatKassa."Spravka"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 124.724490000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBdsPlatKassa."TipName"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 56.692950000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBdsPlatKassa."DatePlat"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 283.464750000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Left = 3.779530000000000000
          Width = 381.732530000000000000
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
        object Memo22: TfrxMemoView
          Left = 468.661720000000000000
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
            '[SUM(<frxDBdsPlatKassa."SummaRash">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 385.512060000000000000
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
            '[SUM(<frxDBdsPlatKassa."SummaPrih">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 551.811380000000000000
          Width = 166.299320000000000000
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
            '')
          ParentFont = False
        end
      end
    end
  end
  object spInputPlanArticlesItem: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanArticlesItem'
    Left = 288
    Top = 96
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
        DataType = ftSmallint
        Name = '@ArticleID'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
        Value = 'Plat.DatePlat'
      end>
    object spInputPlanArticlesItemPlatNo: TIntegerField
      FieldName = 'PlatNo'
      Origin = 'Plat.PlatNo'
    end
    object spInputPlanArticlesItemNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'Plat.Nom'
    end
    object spInputPlanArticlesItemDatePlat: TDateTimeField
      FieldName = 'DatePlat'
      Origin = 'Plat.DatePlat'
    end
    object spInputPlanArticlesItemTipName: TStringField
      FieldName = 'TipName'
      Origin = 'TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
    object spInputPlanArticlesItemNamePost: TStringField
      FieldName = 'NamePost'
      Origin = 'PostKassa.NamePost'
      FixedChar = True
      Size = 50
    end
    object spInputPlanArticlesItemSummaPrih: TBCDField
      FieldName = 'SummaPrih'
      Origin = 'Plat.SummaPrih'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanArticlesItemSummaRash: TBCDField
      FieldName = 'SummaRash'
      Origin = 'Plat.SummaRash'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanArticlesItemSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'Plat.Spravka'
      FixedChar = True
      Size = 250
    end
    object spInputPlanArticlesItemTip: TSmallintField
      FieldName = 'Tip'
    end
  end
end
