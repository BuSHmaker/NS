object fmInputPereuchetTara: TfmInputPereuchetTara
  Left = 64
  Top = 176
  Width = 739
  Height = 471
  Caption = #1055#1077#1088#1077#1091#1095#1077#1090' '#1087#1086' '#1090#1072#1088#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 731
    Height = 77
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 29
        Width = 727
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 42
        Width = 727
      end>
    Images = dmDataModule.ImageList1
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 714
      Height = 29
      AutoSize = True
      ButtonHeight = 25
      Caption = 'ToolBar1'
      TabOrder = 0
      object Label2: TLabel
        Left = 0
        Top = 2
        Width = 32
        Height = 25
        AutoSize = False
        Caption = #1057#1082#1083#1072#1076
      end
      object ToolButton4: TToolButton
        Left = 32
        Top = 2
        Width = 8
        Caption = 'ToolButton4'
        Style = tbsSeparator
      end
      object cbOtdelNo: TComboBox
        Left = 40
        Top = 2
        Width = 193
        Height = 25
        Style = csDropDownList
        ItemHeight = 17
        TabOrder = 0
        Items.Strings = (
          #1057#1082#1083#1072#1076' '#8470'1'
          #1057#1082#1083#1072#1076' '#8470'2')
      end
      object ToolButton5: TToolButton
        Left = 233
        Top = 2
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object deDate: TDateTimePicker
        Left = 241
        Top = 2
        Width = 112
        Height = 25
        Date = 37064.665847569400000000
        Time = 37064.665847569400000000
        TabOrder = 1
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 31
      Width = 714
      Height = 42
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 76
      Caption = 'ToolBar2'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 1
      object ToolButton6: TToolButton
        Left = 0
        Top = 0
        Action = acStart
      end
      object tbPrint: TToolButton
        Left = 76
        Top = 0
        Caption = #1055#1077#1095#1072#1090#1100
        DropdownMenu = PopupMenu1
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton1: TToolButton
        Left = 169
        Top = 0
        Action = acWrite
      end
      object ToolButton2: TToolButton
        Left = 245
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 419
    Width = 731
    Height = 19
    Panels = <
      item
        Width = 300
      end
      item
        Width = 50
      end>
    object ProgressBar1: TProgressBar
      Left = 0
      Top = 2
      Width = 368
      Height = 21
      TabOrder = 0
      Visible = False
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 77
    Width = 731
    Height = 342
    Align = alClient
    DataSource = dsTara_InputPere
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -14
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    ParentFont = False
    PopupMenu = PopupMenu2
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = acKartTaraExecute
    OnKeyDown = RxDBGrid1KeyDown
    OnGetCellParams = RxDBGrid1GetCellParams
    Columns = <
      item
        Expanded = False
        FieldName = 'NameTara'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 170
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OstatokIn'
        ReadOnly = True
        Title.Caption = #1042#1093'. '#1086#1089#1090#1072#1090#1086#1082
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPrih'
        ReadOnly = True
        Title.Caption = #1055#1088#1080#1093#1086#1076
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolZak'
        ReadOnly = True
        Title.Caption = #1047#1072#1082#1091#1087#1082#1072
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolRas'
        ReadOnly = True
        Title.Caption = #1056#1072#1089#1093#1086#1076
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPrihM'
        ReadOnly = True
        Title.Caption = #1055#1088#1080#1093#1086#1076' '#1089#1086' '#1089#1082#1083#1072#1076#1072
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolRasM'
        ReadOnly = True
        Title.Caption = #1056#1072#1089#1093#1086#1076' '#1085#1072' '#1089#1082#1083#1072#1076
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolCalc'
        ReadOnly = True
        Title.Caption = #1056#1072#1089#1095'. '#1086#1089#1090
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPere'
        Title.Caption = #1060#1072#1082#1090'. '#1086#1089#1090'.'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PriceOut'
        Title.Caption = #1062#1077#1085#1072
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -9
        Title.Font.Name = 'MS Sans Serif'
        Title.Font.Style = []
        Width = 60
        Visible = True
      end>
  end
  object spTara_InputPere: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.Tara_InputPere'
    UpdateObject = UpdateSQL1
    Left = 256
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@OtdelNo'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DatePere'
        ParamType = ptInput
      end>
    object spTara_InputPereTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object spTara_InputPereOstatokIn: TBCDField
      FieldName = 'OstatokIn'
      Precision = 32
      Size = 3
    end
    object spTara_InputPereKolPrih: TBCDField
      FieldName = 'KolPrih'
      Precision = 32
      Size = 3
    end
    object spTara_InputPereKolZak: TBCDField
      FieldName = 'KolZak'
      Precision = 32
      Size = 3
    end
    object spTara_InputPereKolRas: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 3
    end
    object spTara_InputPereKolPrihM: TBCDField
      FieldName = 'KolPrihM'
      Precision = 32
      Size = 3
    end
    object spTara_InputPereKolRasM: TBCDField
      FieldName = 'KolRasM'
      Precision = 32
      Size = 3
    end
    object spTara_InputPereKolCalc: TBCDField
      FieldName = 'KolCalc'
      Precision = 32
      Size = 3
    end
    object spTara_InputPereNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spTara_InputPereKolPere: TBCDField
      FieldName = 'KolPere'
      Precision = 32
      Size = 3
    end
    object spTara_InputPerePriceOut: TBCDField
      FieldName = 'PriceOut'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 3
    end
  end
  object dsTara_InputPere: TDataSource
    DataSet = spTara_InputPere
    Left = 256
    Top = 136
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 400
    Top = 88
  end
  object quTara_Pereuchet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into Tara_Pereuchet'
      ' (DatePere,OtdelNo,TaraNo,KolOst,PriceOut)'
      'values'
      ' (:DatePere,:OtdelNo,:TaraNo,:KolOst,:PriceOut) ')
    Left = 400
    Top = 144
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DatePere'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TaraNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolOst'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceOut'
        ParamType = ptUnknown
      end>
  end
  object quOstatokTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists(select * from OstatokTara where OtdelNo=:OtdelNo and T' +
        'araNo=:TaraNo)'
      ' begin'
      '  update OstatokTara'
      '  set'
      '   Kol=:Kol,Price=:Price'
      '  where (OtdelNo=:OtdelNo) and'
      '        (TaraNo=:TaraNo)'
      ' end'
      'else'
      ' begin'
      '  insert into OstatokTara'
      '   (OtdelNo,TaraNo,Kol,Price)'
      '  values'
      '   (:OtdelNo,:TaraNo,:Kol,:Price)'
      ' end'
      ''
      '  ')
    Left = 496
    Top = 144
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TaraNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Kol'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TaraNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TaraNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Kol'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price'
        ParamType = ptUnknown
      end>
  end
  object UpdateSQL1: TUpdateSQL
    Left = 256
    Top = 184
  end
  object frxDBTara_InputPere: TfrxDBDataset
    UserName = 'frxDBTara_InputPere'
    CloseDataSource = False
    DataSet = spTara_InputPere
    Left = 256
    Top = 240
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.506039583300000000
    ReportOptions.LastChange = 38743.515761435190000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 256
    Top = 296
    Datasets = <
      item
        DataSet = frxDBTara_InputPere
        DataSetName = 'frxDBTara_InputPere'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      VGuides.Strings = (
        '710,55164')
      object PageHeader1: TfrxPageHeader
        Height = 79.370130000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Left = 3.779530000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#1027#1057#8218' '#1074#8222#8211'[PAGE#]')
        end
        object Memo5: TfrxMemoView
          Top = 26.456710000000000000
          Width = 30.236240000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1111'/'#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 30.236240000000000000
          Top = 26.456710000000000000
          Width = 226.771800000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 257.008040000000000000
          Top = 26.456710000000000000
          Width = 49.133890000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 306.141930000000000000
          Top = 26.456710000000000000
          Width = 116.053803529411800000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#1109#1056#181' '#1056#1029#1056#176#1056#187#1056#1105#1057#8225#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 306.141930000000000000
          Top = 60.472480000000000000
          Width = 58.026901764705920000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 364.168831764705900000
          Top = 60.472480000000000000
          Width = 58.026901764705920000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 422.195733529411800000
          Top = 26.456710000000000000
          Width = 107.457225490196100000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' '#1056#177#1057#1107#1057#8230'. '#1057#1107#1057#8225#1056#181#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 422.195733529411800000
          Top = 60.472480000000000000
          Width = 53.728612745098070000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 475.924346274509900000
          Top = 60.472480000000000000
          Width = 53.728612745098070000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 529.652959019608100000
          Top = 26.456710000000000000
          Width = 107.457225490196100000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 529.652959019608100000
          Top = 60.472480000000000000
          Width = 53.728612745098070000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 583.381571764706000000
          Top = 60.472480000000000000
          Width = 53.728612745098070000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 637.110184509804200000
          Top = 26.456710000000000000
          Width = 107.457225490196100000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 637.110184509804200000
          Top = 60.472480000000000000
          Width = 53.728612745098070000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 690.838797254902100000
          Top = 60.472480000000000000
          Width = 53.728612745098070000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 158.740260000000000000
        Width = 755.906000000000000000
        DataSet = frxDBTara_InputPere
        DataSetName = 'frxDBTara_InputPere'
        RowCount = 0
        object Memo15: TfrxMemoView
          Width = 30.236240000000000000
          Height = 15.118120000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 30.236240000000000000
          Width = 226.771800000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBTara_InputPere."NameTara"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 257.008040000000000000
          Width = 49.133890000000000000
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
            '[frxDBTara_InputPere."PriceOut"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 306.141930000000000000
          Width = 58.026901764705920000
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
            '[frxDBTara_InputPere."KolPere"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 364.168831764705900000
          Width = 58.026901764705920000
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
            
              '[<frxDBTara_InputPere."KolPere">*<frxDBTara_InputPere."PriceOut"' +
              '>]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 422.195733529411800000
          Width = 53.728612745098070000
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
            '[frxDBTara_InputPere."KolCalc"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 475.924346274509900000
          Width = 53.728612745098070000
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
            
              '[<frxDBTara_InputPere."KolCalc">*<frxDBTara_InputPere."PriceOut"' +
              '>]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 529.652959019608100000
          Width = 53.728612745098070000
          Height = 15.118120000000010000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolPere"> > <frxDBTara_InputPere."Kol' +
              'Calc">,<frxDBTara_InputPere."KolPere">-<frxDBTara_InputPere."Kol' +
              'Calc">,0)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 583.381571764706000000
          Width = 53.728612745098070000
          Height = 15.118120000000010000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolPere"> > <frxDBTara_InputPere."Kol' +
              'Calc">,(<frxDBTara_InputPere."KolPere"> - <frxDBTara_InputPere."' +
              'KolCalc">)*<frxDBTara_InputPere."PriceOut">,0)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 637.110184509804200000
          Width = 53.728612745098070000
          Height = 15.118120000000010000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolCalc"> >= <frxDBTara_InputPere."Ko' +
              'lPere">,<frxDBTara_InputPere."KolCalc"> - <frxDBTara_InputPere."' +
              'KolPere">,0)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 690.838797250000000000
          Width = 53.728612750000010000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolCalc"> >= <frxDBTara_InputPere."Ko' +
              'lPere">,(<frxDBTara_InputPere."KolCalc">-<frxDBTara_InputPere."K' +
              'olPere">)*<frxDBTara_InputPere."PriceOut">,0)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 746.008350000000000000
          Width = 14.897650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[mmm]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 241.889920000000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Left = 222.992270000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
        end
        object Memo24: TfrxMemoView
          Left = 18.897650000000000000
          Top = 49.133889999999980000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#1109#1056#181' '#1056#1029#1056#176#1056#187#1056#1105#1057#8225#1056#1105#1056#181':')
        end
        object Memo25: TfrxMemoView
          Left = 162.519790000000000000
          Top = 49.133889999999980000
          Width = 498.897960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SummaOstStr]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 18.897650000000000000
          Top = 71.811070000000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026#1057#1027#1056#1108#1056#1109#1056#1110#1056#1109' '#1057#1107#1057#8225#1056#181#1057#8218#1056#176':')
        end
        object Memo27: TfrxMemoView
          Left = 238.110390000000000000
          Top = 71.811070000000000000
          Width = 424.220780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SummaCalcStr]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 49.133890000000000000
          Top = 102.047310000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1056#181#1056#1169#1056#176#1057#8218#1056#181#1056#187#1057#1034' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105'_______________________' +
              '_____')
        end
        object Memo29: TfrxMemoView
          Left = 49.133890000000000000
          Top = 124.724490000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#167#1056#187#1056#181#1056#1029#1057#8249' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105'____________________________')
        end
        object Memo30: TfrxMemoView
          Left = 154.960730000000000000
          Top = 143.622140000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo31: TfrxMemoView
          Left = 154.960730000000000000
          Top = 166.299320000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo32: TfrxMemoView
          Left = 154.960730000000000000
          Top = 188.976500000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo45: TfrxMemoView
          Left = 529.652959019608100000
          Top = -0.000000000000028422
          Width = 107.457225490196100000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaIzl]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 637.110184509804200000
          Top = -0.000000000000028422
          Width = 107.457225490196100000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaNed]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo1: TfrxSysMemoView
          Left = 306.141930000000000000
          Top = -0.000000000000028422
          Width = 116.053803529411800000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[SUM(<frxDBTara_InputPere."KolPere">*<frxDBTara_InputPere."Price' +
              'Out">,MasterData1)]')
        end
        object SysMemo2: TfrxSysMemoView
          Left = 422.195733529411800000
          Top = -0.000000000000028422
          Width = 107.457225490196100000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[SUM(<frxDBTara_InputPere."KolCalc">*<frxDBTara_InputPere."Price' +
              'Out">,MasterData1)]')
        end
        object Memo43: TfrxMemoView
          Left = 18.897650000000000000
          Top = 26.456709999999960000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1109#1056#1111#1056#1105#1057#1027#1056#1105':')
        end
        object Memo44: TfrxMemoView
          Left = 22.677180000000000000
          Top = 211.653680000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1114#1056#176#1057#8218#1056#181#1057#1026#1056#1105#1056#176#1056#187#1057#1034#1056#1029#1056#1109' '#1056#1109#1057#8218#1056#1030#1056#181#1057#8218#1057#1027#1057#8218#1056#1030#1056#181#1056#1029#1056#1029#1056#1109#1056#181' '#1056#187#1056#1105#1057#8224#1056#1109'______' +
              '__________________')
        end
      end
    end
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.506039583300000000
    ReportOptions.LastChange = 38743.520041493060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnBeforePrint = frxReport2BeginDoc
    OnGetValue = frxReport2GetValue
    Left = 488
    Top = 296
    Datasets = <
      item
        DataSet = frxDBTara_InputPere
        DataSetName = 'frxDBTara_InputPere'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      VGuides.Strings = (
        '710,55164')
      object PageHeader1: TfrxPageHeader
        Height = 79.370130000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Left = 3.779530000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#1027#1057#8218' '#1074#8222#8211'[PAGE#]')
        end
        object Memo5: TfrxMemoView
          Top = 26.456710000000000000
          Width = 30.236240000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1111'/'#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 30.236240000000000000
          Top = 26.456710000000000000
          Width = 226.771800000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 257.008040000000000000
          Top = 26.456710000000000000
          Width = 49.133890000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 306.141930000000000000
          Top = 26.456710000000000000
          Width = 116.053803529412000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#1109#1056#181' '#1056#1029#1056#176#1056#187#1056#1105#1057#8225#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 306.141930000000000000
          Top = 60.472480000000000000
          Width = 58.026901764705890000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 364.168831764706000000
          Top = 60.472480000000000000
          Width = 58.026901764705890000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 422.195733529412000000
          Top = 26.456710000000000000
          Width = 107.457225490196000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' '#1056#177#1057#1107#1057#8230'. '#1057#1107#1057#8225#1056#181#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 422.195733529412000000
          Top = 60.472480000000000000
          Width = 53.728612745098100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 475.924346274510000000
          Top = 60.472480000000000000
          Width = 53.728612745098100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 529.652959019608000000
          Top = 26.456710000000000000
          Width = 107.457225490196000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 529.652959019608000000
          Top = 60.472480000000000000
          Width = 53.728612745098100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 583.381571764706000000
          Top = 60.472480000000000000
          Width = 53.728612745098100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 637.110184509804000000
          Top = 26.456710000000000000
          Width = 107.457225490196000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 637.110184509804000000
          Top = 60.472480000000000000
          Width = 53.728612745098100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 690.838797254902000000
          Top = 60.472480000000000000
          Width = 53.728612745098100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 158.740260000000000000
        Width = 755.906000000000000000
        DataSet = frxDBTara_InputPere
        DataSetName = 'frxDBTara_InputPere'
        RowCount = 0
        object Memo15: TfrxMemoView
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 30.236240000000000000
          Width = 226.771800000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBTara_InputPere."NameTara"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 257.008040000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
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
            '[frxDBTara_InputPere."PriceOut"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 306.141930000000000000
          Width = 58.026901764705890000
          Height = 15.118120000000000000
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
            '[frxDBTara_InputPere."KolPere"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 364.168831764706000000
          Width = 58.026901764705890000
          Height = 15.118120000000000000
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
            
              '[<frxDBTara_InputPere."KolPere">*<frxDBTara_InputPere."PriceOut"' +
              '>]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 422.195733529412000000
          Width = 53.728612745098100000
          Height = 15.118120000000000000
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
            '[frxDBTara_InputPere."KolCalc"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 475.924346274510000000
          Width = 53.728612745098100000
          Height = 15.118120000000000000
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
            
              '[<frxDBTara_InputPere."KolCalc">*<frxDBTara_InputPere."PriceOut"' +
              '>]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 529.652959019608000000
          Width = 53.728612745098100000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolPere"> > <frxDBTara_InputPere."Kol' +
              'Calc">,<frxDBTara_InputPere."KolPere">-<frxDBTara_InputPere."Kol' +
              'Calc">,0)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 583.381571764706000000
          Width = 53.728612745098100000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolPere"> > <frxDBTara_InputPere."Kol' +
              'Calc">,(<frxDBTara_InputPere."KolPere"> - <frxDBTara_InputPere."' +
              'KolCalc">)*<frxDBTara_InputPere."PriceOut">,0)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 637.110184509804000000
          Width = 53.728612745098100000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolCalc"> >= <frxDBTara_InputPere."Ko' +
              'lPere">,<frxDBTara_InputPere."KolCalc"> - <frxDBTara_InputPere."' +
              'KolPere">,0)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 690.838797250000000000
          Width = 53.728612750000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolCalc"> >= <frxDBTara_InputPere."Ko' +
              'lPere">,(<frxDBTara_InputPere."KolCalc">-<frxDBTara_InputPere."K' +
              'olPere">)*<frxDBTara_InputPere."PriceOut">,0)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 746.008350000000000000
          Width = 14.897650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[mmm]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 241.889920000000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Left = 222.992270000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
        end
        object Memo24: TfrxMemoView
          Left = 18.897650000000000000
          Top = 49.133889999999980000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#1109#1056#181' '#1056#1029#1056#176#1056#187#1056#1105#1057#8225#1056#1105#1056#181':')
        end
        object Memo25: TfrxMemoView
          Left = 162.519790000000000000
          Top = 49.133889999999980000
          Width = 589.440907145804000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SummaOstStr]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 18.897650000000000000
          Top = 71.811070000000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026#1057#1027#1056#1108#1056#1109#1056#1110#1056#1109' '#1057#1107#1057#8225#1056#181#1057#8218#1056#176':')
        end
        object Memo27: TfrxMemoView
          Left = 251.829018355424900000
          Top = 71.811070000000000000
          Width = 501.210871644575600000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SummaCalcStr]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 49.133890000000000000
          Top = 102.047310000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1056#181#1056#1169#1056#176#1057#8218#1056#181#1056#187#1057#1034' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105'_______________________' +
              '_____')
        end
        object Memo29: TfrxMemoView
          Left = 49.133890000000000000
          Top = 124.724490000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#167#1056#187#1056#181#1056#1029#1057#8249' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105'____________________________')
        end
        object Memo30: TfrxMemoView
          Left = 154.960730000000000000
          Top = 143.622140000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo31: TfrxMemoView
          Left = 154.960730000000000000
          Top = 166.299320000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo32: TfrxMemoView
          Left = 154.960730000000000000
          Top = 188.976500000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo45: TfrxMemoView
          Left = 529.652959019608000000
          Top = -0.000000000000028422
          Width = 107.457225490196000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaIzl]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 637.110184509804000000
          Top = -0.000000000000028422
          Width = 107.457225490196000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaNed]')
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo1: TfrxSysMemoView
          Left = 306.141930000000000000
          Top = -0.000000000000028422
          Width = 116.053803529412000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[SUM(<frxDBTara_InputPere."KolPere">*<frxDBTara_InputPere."Price' +
              'Out">,MasterData1)]')
        end
        object SysMemo2: TfrxSysMemoView
          Left = 422.195733529412000000
          Top = -0.000000000000028422
          Width = 107.457225490196000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[SUM(<frxDBTara_InputPere."KolCalc">*<frxDBTara_InputPere."Price' +
              'Out">,MasterData1)]')
        end
        object Memo43: TfrxMemoView
          Left = 18.897650000000000000
          Top = 26.456710000000020000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1109#1056#1111#1056#1105#1057#1027#1056#1105':')
        end
        object Memo44: TfrxMemoView
          Left = 22.677180000000000000
          Top = 211.653680000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1114#1056#176#1057#8218#1056#181#1057#1026#1056#1105#1056#176#1056#187#1057#1034#1056#1029#1056#1109' '#1056#1109#1057#8218#1056#1030#1056#181#1057#8218#1057#1027#1057#8218#1056#1030#1056#181#1056#1029#1056#1029#1056#1109#1056#181' '#1056#187#1056#1105#1057#8224#1056#1109'______' +
              '__________________')
        end
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 512
    Top = 216
    object acWrite: TAction
      Caption = #1047#1072#1087#1080#1089#1072#1090#1100
      ImageIndex = 15
      OnExecute = acWriteExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
    end
    object acStart: TAction
      Caption = #1056#1072#1089#1095#1080#1090#1072#1090#1100
      ImageIndex = 1
      OnExecute = acStartExecute
    end
    object acKartTara: TAction
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072
      OnExecute = acKartTaraExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 32
    Top = 128
    object N1: TMenuItem
      Caption = #1056#1077#1079#1091#1083#1100#1090#1072#1090
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #1048#1085#1074#1077#1085#1090#1072#1088#1080#1079#1072#1094#1080#1103
      OnClick = N2Click
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 360
    Top = 232
    object N3: TMenuItem
      Action = acKartTara
    end
  end
end
