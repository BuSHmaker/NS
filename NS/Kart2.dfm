object fmKart2: TfmKart2
  Left = 415
  Top = 425
  Width = 863
  Height = 499
  ActiveControl = RxDBGrid1
  Caption = 'fmKart2'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 67
    Width = 847
    Height = 393
    Align = alClient
    DataSource = dsKartTovar
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    ClearSelection = False
    MultiSelect = True
    OnGetCellParams = RxDBGrid1GetCellParams
    Columns = <
      item
        Expanded = False
        FieldName = 'DateKart'
        Title.Caption = #1044#1072#1090#1072
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #1053#1086#1084#1077#1088
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameBuh'
        Title.Caption = #1058#1080#1087
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082'/'#1087#1086#1082#1091#1087#1072#1090#1077#1083#1100
        Width = 223
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPrih'
        Title.Caption = #1055#1088#1080#1093#1086#1076
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolRas'
        Title.Caption = #1056#1072#1089#1093#1086#1076
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        Title.Caption = #1062#1077#1085#1072
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Ostatok'
        Title.Caption = #1054#1089#1090#1072#1090#1086#1082
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PartyNo'
        Title.Caption = #1055#1072#1088#1090#1080#1103
        Width = 120
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 28
    Width = 847
    Height = 39
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 2
    TabOrder = 0
    object Label2: TLabel
      Left = 15
      Top = 13
      Width = 31
      Height = 13
      Caption = #1057#1082#1083#1072#1076
    end
    object Label1: TLabel
      Left = 286
      Top = 12
      Width = 48
      Height = 16
      Caption = 'Label1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cbSklad: TComboBox
      Left = 53
      Top = 9
      Width = 212
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = cbSkladChange
    end
    object ComboBox1: TComboBox
      Left = 680
      Top = 8
      Width = 153
      Height = 21
      ItemHeight = 13
      TabOrder = 1
      Text = #1058#1080#1087
      OnChange = ComboBox1Change
      Items.Strings = (
        #1042#1089#1077
        '1'
        '2'
        '0'
        '1+0'
        '00')
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 847
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 843
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 830
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        AutoSize = True
        Caption = 'ToolButton1'
        DropdownMenu = PopupMenuPrint
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton2: TToolButton
        Left = 38
        Top = 0
        Action = acExit
      end
    end
  end
  object dsKartTovar: TDataSource
    DataSet = spKartTovar
    Left = 96
    Top = 264
  end
  object spKartTovar: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetKartTovar'
    UpdateObject = UpdateSQL1
    Left = 96
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@BuhBegin'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@BuhEnd'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftSmallint
        Name = '@SkladNo'
        ParamType = ptInput
      end>
    object spKartTovarNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spKartTovarName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object spKartTovarKolPrih: TBCDField
      FieldName = 'KolPrih'
      DisplayFormat = '0.00#'
      Precision = 18
      Size = 3
    end
    object spKartTovarKolRas: TBCDField
      FieldName = 'KolRas'
      DisplayFormat = '0.00#'
      Precision = 18
      Size = 3
    end
    object spKartTovarPrice: TBCDField
      FieldName = 'Price'
      DisplayFormat = '0.00####'
      Precision = 18
      Size = 6
    end
    object spKartTovarOstatok: TBCDField
      FieldName = 'Ostatok'
      DisplayFormat = '0.00#'
      Precision = 18
      Size = 3
    end
    object spKartTovarDateKart: TDateTimeField
      FieldName = 'DateKart'
    end
    object spKartTovarTip: TSmallintField
      FieldName = 'Tip'
    end
    object spKartTovarNameBuh: TStringField
      FieldName = 'NameBuh'
      FixedChar = True
      Size = 6
    end
    object spKartTovarPartyNo: TStringField
      FieldName = 'PartyNo'
      FixedChar = True
    end
    object spKartTovarPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spKartTovarNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 10
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 224
    Top = 144
  end
  object UpdateSQL1: TUpdateSQL
    Left = 96
    Top = 320
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 304
    Top = 408
    object acFilterParty: TAction
      Caption = #1060#1080#1083#1100#1090#1088' '#1087#1086' '#1087#1072#1088#1090#1080#1080
      ShortCut = 114
      OnExecute = acFilterPartyExecute
    end
    object acReplaceParty: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100' '#1087#1072#1088#1090#1080#1102
      OnExecute = acReplacePartyExecute
    end
    object acFilterPost: TAction
      Caption = #1060#1080#1083#1100#1090#1088' '#1087#1086' '#1087#1072#1088#1090#1085#1077#1088#1091
      ShortCut = 115
      OnExecute = acFilterPostExecute
    end
    object acPrintKart: TAction
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintKartExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrintBuhKart: TAction
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072' '#1073#1091#1093#1075#1072#1083#1090#1077#1088#1089#1082#1072#1103' '
      ImageIndex = 0
      ShortCut = 16450
      OnExecute = acPrintBuhKartExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 304
    Top = 288
    object N1: TMenuItem
      Action = acFilterParty
    end
    object N2: TMenuItem
      Action = acReplaceParty
    end
    object acFilterPost1: TMenuItem
      Action = acFilterPost
    end
  end
  object frxReportKartTovar: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 38727.503262893500000000
    ReportOptions.LastChange = 38743.460078831020000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportKartTovarGetValue
    Left = 408
    Top = 144
    Datasets = <
      item
        DataSet = frDBdsKartTovar
        DataSetName = 'frDBdsKartTovar'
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
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 98.267780000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 151.181200000000000000
          Top = 3.779530000000001000
          Width = 423.307360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 90.708720000000000000
          Top = 37.795300000000000000
          Width = 559.370440000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8 = (
            '[Tovar]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 79.370130000000000000
          Width = 71.811070000000000000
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
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 83.149660000000000000
          Top = 79.370130000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1029#1056#176#1056#1108#1056#187'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Top = 79.370130000000000000
          Width = 260.787570000000300000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108'/'#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 415.748300000000000000
          Top = 79.370130000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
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
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 495.118430000000000000
          Top = 79.370130000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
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
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
          Top = 79.370130000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 177.637910000000000000
        Width = 718.110700000000000000
        DataSet = frDBdsKartTovar
        DataSetName = 'frDBdsKartTovar'
        RowCount = 0
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsKartTovar."DateKart"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 83.149660000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsKartTovar."Nom"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Width = 260.787570000000300000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[IIF(<frDBdsKartTovar."NameBuh"><>'#39#1056#1113#1056#1106#1056#1038#1056#1038#1056#1106#39',<frDBdsKartTovar.' +
              '"Name">,'#39#1056#1113#1056#1109#1056#1029#1056#181#1057#8225#1056#1029#1057#8249#1056#8470' '#1056#1111#1056#1109#1057#8218#1057#1026#1056#181#1056#177#1056#1105#1057#8218#1056#181#1056#187#1057#1034#39')]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 415.748300000000000000
          Width = 79.370130000000000000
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
            '[frDBdsKartTovar."KolPrih"] ')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 495.118430000000000000
          Width = 79.370130000000000000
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
            '[frDBdsKartTovar."KolRas"] ')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 574.488560000000000000
          Width = 79.370130000000000000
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
            '[frDBdsKartTovar."Ostatok"] ')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Frame.Typ = []
        Height = 49.133890000000000000
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 321.260050000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          AllowVectorExport = True
          Left = 415.748300000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8 = (
            '[SUM(<frDBdsKartTovar."KolPrih">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          AllowVectorExport = True
          Left = 495.118430000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8 = (
            '[SUM(<frDBdsKartTovar."KolRas">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 283.464750000000000000
          Top = 26.456709999999990000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470' '#1056#1109#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108':')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 415.748300000000000000
          Top = 26.456709999999990000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8 = (
            '[Ostatok]')
          ParentFont = False
        end
      end
    end
  end
  object frDBdsKartTovar: TfrxDBDataset
    UserName = 'frDBdsKartTovar'
    CloseDataSource = False
    DataSource = dsKartTovar
    BCDToCurrency = False
    Left = 408
    Top = 200
  end
  object PopupMenuPrint: TPopupMenu
    Left = 304
    Top = 344
    object N3: TMenuItem
      Action = acPrintKart
    end
    object N4: TMenuItem
      Action = acPrintBuhKart
    end
  end
end
