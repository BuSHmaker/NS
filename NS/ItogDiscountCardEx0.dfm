object fmItogDiscountCardEx: TfmItogDiscountCardEx
  Left = 149
  Top = 170
  Width = 785
  Height = 429
  Caption = #1048#1090#1086#1075#1080' '#1087#1086' '#1076#1080#1089#1082#1086#1085#1090#1085#1099#1084' '#1082#1072#1088#1090#1086#1095#1082#1072#1084
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 777
    Height = 341
    Align = alClient
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsItogDiscountCardExAll
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = acGroupExecute
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        Alignment = taCenter
        EditButtons = <>
        FieldName = 'CardNo'
        Footers = <>
        Title.Caption = #8470' '#1082#1072#1088#1090#1086#1095#1082#1080
        Width = 87
      end
      item
        EditButtons = <>
        FieldName = 'DiscountCardName'
        Footers = <>
        Title.Caption = #1042#1083#1072#1076#1077#1083#1077#1094' '#1082#1072#1088#1090#1086#1095#1082#1080
        Width = 387
      end
      item
        EditButtons = <>
        FieldName = 'S'
        Footers = <>
        Title.Caption = #1054#1073#1098#1077#1084' '#1079#1072#1082#1091#1087#1086#1082
        Width = 141
      end
      item
        EditButtons = <>
        FieldName = 'P'
        Footers = <>
        Title.Caption = #1057#1082#1080#1076#1082#1072
        Width = 138
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 383
    Width = 777
    Height = 19
    Panels = <>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 777
    Height = 42
    AutoSize = True
    Bands = <
      item
        Break = False
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 773
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 325
      Height = 38
      Align = alNone
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 65
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = aPrint
      end
      object ToolButton2: TToolButton
        Left = 65
        Top = 0
        Action = acGroup
      end
      object ToolButton4: TToolButton
        Left = 130
        Top = 0
        Action = acNakl
      end
      object ToolButton5: TToolButton
        Left = 195
        Top = 0
        Action = acCompare
      end
      object ToolButton3: TToolButton
        Left = 260
        Top = 0
        Action = aExit
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object spItogDiscountCardEx: TStoredProc
    AfterOpen = spItogDiscountCardExAfterOpen
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ItogDiscountCardEx'
    Left = 248
    Top = 104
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
      end>
  end
  object dsItogDiscountCardEx: TDataSource
    DataSet = spItogDiscountCardEx
    Left = 248
    Top = 152
  end
  object ActionList: TActionList
    Images = dmDataModule.ImageList1
    Left = 640
    Top = 136
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = aPrintExecute
    end
    object acGroup: TAction
      Caption = #1043#1088#1091#1087#1087#1099
      ImageIndex = 1
      ShortCut = 13
      OnExecute = acGroupExecute
    end
    object acNakl: TAction
      Caption = #1053#1072#1082#1083#1072#1076#1085#1099#1077
      ImageIndex = 6
      ShortCut = 16462
      OnExecute = acNaklExecute
    end
    object acCompare: TAction
      Caption = #1057#1088#1072#1074#1085#1077#1085#1080#1077
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acCompareExecute
    end
  end
  object PopupMenu: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 232
    Top = 48
    object N3: TMenuItem
      Action = aPrint
    end
    object N2: TMenuItem
      Action = acGroup
    end
    object N4: TMenuItem
      Action = acNakl
    end
    object N6: TMenuItem
      Action = acCompare
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object N1: TMenuItem
      Action = aExit
    end
  end
  object quGroup: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DiscountGroupName'
      'from DiscountForCardM'
      'where DiscountGroupNo=:DiscountGroupNo and '
      'DateBegin = :DateBegin')
    Left = 96
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'DiscountGroupNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end>
    object quGroupDiscountGroupName: TStringField
      FieldName = 'DiscountGroupName'
      Origin = 'BASE.DiscountForCardM.DiscountGroupName'
      FixedChar = True
      Size = 50
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.515514224540000000
    ReportOptions.LastChange = 38734.639452766210000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 176
    Top = 304
    Datasets = <
      item
        DataSet = frxDBItogDiscountCardEx
        DataSetName = 'frxDBItogDiscountCardEx'
      end
      item
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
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
      object Header1: TfrxHeader
        Height = 94.488250000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 37.795300000000000000
          Top = 15.118120000000000000
          Width = 680.315400000000000000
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
        object Memo2: TfrxMemoView
          Left = 22.677180000000000000
          Top = 56.692949999999990000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#176#1057#1026#1057#8218#1056#1109#1057#8225#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 22.677180000000000000
          Top = 75.590600000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1112#1056#181#1057#1026)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 75.590600000000000000
          Top = 75.590600000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#187#1056#176#1056#1169#1056#181#1056#187#1056#181#1057#8224)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 226.771800000000000000
          Top = 56.692949999999990000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColn]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 226.771800000000000000
          Top = 75.590600000000000000
          Width = 56.692950000000010000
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
        end
        object Memo9: TfrxMemoView
          Left = 283.464750000000000000
          Top = 75.590600000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1108#1056#1105#1056#1169#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 370.393940000000000000
          Top = 56.692949999999990000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 370.393940000000000000
          Top = 75.590600000000000000
          Width = 56.692950000000010000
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
        end
        object Memo12: TfrxMemoView
          Left = 427.086890000000000000
          Top = 75.590600000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1108#1056#1105#1056#1169#1056#1108#1056#176)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 136.063080000000000000
        Width = 718.110700000000000000
        DataSet = frxDBItogDiscountCardEx
        DataSetName = 'frxDBItogDiscountCardEx'
        RowCount = 0
        object Memo5: TfrxMemoView
          Left = 22.677180000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[CARDNO]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 75.590600000000000000
          Width = 128.504020000000000000
          Height = 15.118120000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBItogDiscountCardEx."DiscountCardName"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 226.771800000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000010000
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
            '[SUMMA]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 283.464750000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000010000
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
            '[DISCOUNT]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 370.393940000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000010000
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
            '[SUM_SUMMA]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 427.086890000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000010000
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
            '[SUM_DISCOUNT]')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        Height = 1046.929810000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 181.417440000000000000
      end
      object MasterData2: TfrxMasterData
        Height = 1046.929810000000000000
        Left = 226.771800000000000000
        Vertical = True
        Width = 113.385900000000000000
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 1046.929810000000000000
        Left = 370.393940000000000000
        Vertical = True
        Width = 113.385900000000000000
      end
    end
  end
  object frxDBItogDiscountCardEx: TfrxDBDataset
    UserName = 'frxDBItogDiscountCardEx'
    CloseDataSource = False
    DataSource = dsItogDiscountCardEx
    Left = 248
    Top = 200
  end
  object frxUserDataset1: TfrxUserDataSet
    UserName = 'frxUserDataset1'
    OnCheckEOF = frxUserDataset1CheckEOF
    OnFirst = frxUserDataset1First
    OnNext = frxUserDataset1Next
    Left = 360
    Top = 200
  end
  object quGroupSum: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DiscountGroupNo, ItemNo, Summa,DiscountPercent '
      'from DiscountForCardSD '
      'where DateBegin =  :DateBegin '
      'order by  DiscountGroupNo, Summa')
    Left = 176
    Top = 104
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end>
    object quGroupSumDiscountGroupNo: TSmallintField
      FieldName = 'DiscountGroupNo'
      Origin = 'BASE.DiscountForCardSD.DiscountGroupNo'
    end
    object quGroupSumItemNo: TSmallintField
      FieldName = 'ItemNo'
      Origin = 'BASE.DiscountForCardSD.ItemNo'
    end
    object quGroupSumSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.DiscountForCardSD.Summa'
      Precision = 18
      Size = 2
    end
    object quGroupSumDiscountPercent: TBCDField
      FieldName = 'DiscountPercent'
      Origin = 'BASE.DiscountForCardSD.DiscountPercent'
      Precision = 18
      Size = 2
    end
  end
  object spItogDiscountCardExAll: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ItogDiscountCardExAll'
    Left = 392
    Top = 104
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
        Name = '@TipSort'
        ParamType = ptInput
      end>
    object spItogDiscountCardExAllDiscountCardName: TStringField
      FieldName = 'DiscountCardName'
      FixedChar = True
      Size = 50
    end
    object spItogDiscountCardExAllDiscountCardNo: TStringField
      FieldName = 'DiscountCardNo'
      FixedChar = True
      Size = 13
    end
    object spItogDiscountCardExAllCardNo: TStringField
      FieldName = 'CardNo'
      FixedChar = True
      Size = 5
    end
    object spItogDiscountCardExAllS: TBCDField
      FieldName = 'S'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spItogDiscountCardExAllP: TBCDField
      FieldName = 'P'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
  end
  object dsItogDiscountCardExAll: TDataSource
    DataSet = spItogDiscountCardExAll
    Left = 392
    Top = 152
  end
end
