object fmInpPere: TfmInpPere
  Left = 113
  Top = 182
  Width = 665
  Height = 515
  Caption = #1055#1077#1088#1077#1091#1095#1077#1090
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 77
    Width = 657
    Height = 386
    Align = alClient
    DataSource = dsInputPereuchet
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    OnGetCellParams = RxDBGrid1GetCellParams
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        ReadOnly = True
        Title.Caption = #1050#1086#1076
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        ReadOnly = True
        Title.Caption = #1058#1086#1074#1072#1088
        Width = 370
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OstatokIn'
        ReadOnly = True
        Title.Caption = #1042#1093'. '#1086#1089#1090#1072#1090#1086#1082
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPrih'
        ReadOnly = True
        Title.Caption = #1055#1088#1080#1093#1086#1076#1099
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolRas'
        ReadOnly = True
        Title.Caption = #1056#1072#1089#1093#1086#1076#1099
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolCalc'
        ReadOnly = True
        Title.Caption = #1056#1072#1089#1095'. '#1086#1089#1090#1072#1090#1086#1082
        Width = 85
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'KolPere'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Title.Caption = #1060#1072#1082#1090'. '#1086#1089#1090'.'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -14
        Title.Font.Name = 'Microsoft Sans Serif'
        Title.Font.Style = []
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PriceOut'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072
        Width = 80
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 657
    Height = 77
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 29
        Width = 653
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 42
        Width = 653
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 640
      Height = 29
      AutoSize = True
      ButtonHeight = 25
      Caption = 'ToolBar1'
      TabOrder = 0
      object Label2: TLabel
        Left = 0
        Top = 2
        Width = 31
        Height = 25
        AutoSize = False
        Caption = #1057#1082#1083#1072#1076
      end
      object ToolButton1: TToolButton
        Left = 31
        Top = 2
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object cbSklad: TComboBox
        Left = 39
        Top = 2
        Width = 202
        Height = 25
        Style = csDropDownList
        ItemHeight = 17
        TabOrder = 0
      end
      object Label3: TLabel
        Left = 241
        Top = 2
        Width = 26
        Height = 25
        AutoSize = False
        Caption = #1044#1072#1090#1072
      end
      object ToolButton2: TToolButton
        Left = 267
        Top = 2
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object deDatePere: TDateEdit
        Left = 275
        Top = 2
        Width = 102
        Height = 25
        NumGlyphs = 2
        TabOrder = 1
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 31
      Width = 640
      Height = 42
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 76
      Caption = 'ToolBar2'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowCaptions = True
      ShowHint = True
      TabOrder = 1
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Action = acRecount
      end
      object tbPrint: TToolButton
        Left = 76
        Top = 0
        Caption = #1055#1077#1095#1072#1090#1100
        DropdownMenu = PopupMenu2
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton5: TToolButton
        Left = 169
        Top = 0
        Action = acWritePere
      end
      object ToolButton6: TToolButton
        Left = 245
        Top = 0
        Action = acLoadFromFile
        Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100
      end
      object ToolButton4: TToolButton
        Left = 321
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 463
    Width = 657
    Height = 19
    Panels = <
      item
        Width = 400
      end
      item
        Width = 50
      end>
    DesignSize = (
      657
      19)
    object ProgressBar1: TProgressBar
      Left = 0
      Top = 2
      Width = 492
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
      Visible = False
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 192
    Top = 344
  end
  object spInputPereuchet: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    OnFilterRecord = spInputPereuchetFilterRecord
    StoredProcName = 'dbo.InputPereuchet'
    UpdateObject = UpdateSQL1
    Left = 56
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@SkladNo'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DatePere'
        ParamType = ptInput
      end
      item
        DataType = ftBoolean
        Name = '@EqualOst'
        ParamType = ptInput
      end>
    object spInputPereuchetTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spInputPereuchetOstatokIn: TBCDField
      FieldName = 'OstatokIn'
      DisplayFormat = '0.###'
      Precision = 32
      Size = 3
    end
    object spInputPereuchetKolPrih: TBCDField
      FieldName = 'KolPrih'
      DisplayFormat = '0.###'
      Precision = 32
      Size = 3
    end
    object spInputPereuchetKolRas: TBCDField
      FieldName = 'KolRas'
      DisplayFormat = '0.###'
      Precision = 32
      Size = 3
    end
    object spInputPereuchetKolCalc: TBCDField
      FieldName = 'KolCalc'
      DisplayFormat = '0.###'
      Precision = 18
      Size = 3
    end
    object spInputPereuchetKolPere: TBCDField
      FieldName = 'KolPere'
      DisplayFormat = '0.###'
      Precision = 32
      Size = 3
    end
    object spInputPereuchetKolOstatok: TBCDField
      FieldName = 'KolOstatok'
      DisplayFormat = '0.###'
      Precision = 32
      Size = 3
    end
    object spInputPereuchetPriceOut: TBCDField
      FieldName = 'PriceOut'
      DisplayFormat = '0.00####'
      Precision = 18
      Size = 6
    end
    object spInputPereuchetNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
    object spInputPereuchetVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object spInputPereuchetPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 18
      Size = 3
    end
    object spInputPereuchetCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spInputPereuchetCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
  end
  object dsInputPereuchet: TDataSource
    DataSet = spInputPereuchet
    Left = 56
    Top = 200
  end
  object quPereuchet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into Pereuchet'
      
        ' (SkladNo,DatePere,TovarNo,KolOst,KolCalc,PriceOut,PriceIn,UserN' +
        'o)'
      'values'
      
        ' (:SkladNo,:DatePere,:TovarNo,:KolOst,:KolCalc,:PriceOut,:PriceI' +
        'n,:UserNo)'
      ''
      ' '
      ' '
      ' ')
    Left = 464
    Top = 144
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'SkladNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePere'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolOst'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolCalc'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceOut'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceIn'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'UserNo'
        ParamType = ptUnknown
      end>
  end
  object UpdateSQL1: TUpdateSQL
    Left = 56
    Top = 256
  end
  object spInpPereForOst: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPereuchet'
    Left = 568
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@SkladNo'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DatePere'
        ParamType = ptInput
      end
      item
        DataType = ftBoolean
        Name = '@EqualOst'
        ParamType = ptInput
        Value = 'False'
      end>
    object spInpPereForOstTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spInpPereForOstKolCalc: TBCDField
      FieldName = 'KolCalc'
      Precision = 18
      Size = 3
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 200
    Top = 96
    object N2: TMenuItem
      Action = acKartPere
    end
    object N7: TMenuItem
      Action = acKart
    end
    object N4: TMenuItem
      Action = acOnlyRed
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object N1: TMenuItem
      Action = acEqualOst
    end
  end
  object frxReport1: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 38727.503568518500000000
    ReportOptions.LastChange = 38741.648727314820000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 128
    Top = 344
    Datasets = <
      item
        DataSet = frxDBInputPereuchet
        DataSetName = 'frxDBInputPereuchet'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 525.354670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 551.811380000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8 = (
            '[Date]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 638.740570000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'hh:mm'
          DisplayFormat.Kind = fkDateTime
          Frame.Typ = []
          Memo.UTF8 = (
            '[Time]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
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
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 86.929190000000000000
          Width = 328.819110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 415.748300000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 638.740570000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8 = (
            '[Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBInputPereuchet."CompanyName"'
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 532.913730000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBInputPereuchet."CompanyName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 718.110700000000000000
        DataSet = frxDBInputPereuchet
        DataSetName = 'frxDBInputPereuchet'
        RowCount = 0
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBInputPereuchet."TovarNo"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 86.929190000000000000
          Width = 328.819110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBInputPereuchet."NameTovar"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 415.748300000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Frame.Typ = []
        Top = 226.771800000000000000
        Width = 718.110700000000000000
      end
    end
  end
  object frxDBInputPereuchet: TfrxDBDataset
    UserName = 'frxDBInputPereuchet'
    CloseDataSource = False
    DataSet = spInputPereuchet
    BCDToCurrency = False
    Left = 56
    Top = 344
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 328
    Top = 176
    object acRecount: TAction
      Caption = #1056#1072#1089#1095#1080#1090#1072#1090#1100
      Hint = #1056#1072#1089#1095#1080#1090#1072#1090#1100
      ImageIndex = 1
      OnExecute = acRecountExecute
    end
    object acKartPere: TAction
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072' '#1087#1077#1088#1077#1091#1095#1077#1090#1072
      OnExecute = acKartPereExecute
    end
    object acEqualOst: TAction
      Caption = #1057#1088#1072#1074#1085#1103#1090#1100' '#1086#1089#1090#1072#1090#1082#1080
      OnExecute = acEqualOstExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acWritePere: TAction
      Caption = #1047#1072#1087#1080#1089#1072#1090#1100
      Hint = #1047#1072#1087#1080#1089#1072#1090#1100
      ImageIndex = 15
      OnExecute = acWritePereExecute
    end
    object acOnlyRed: TAction
      Caption = #1058#1086#1083#1100#1082#1086' "'#1082#1088#1072#1089#1085#1086#1077'"'
      OnExecute = acOnlyRedExecute
    end
    object acPrintBlank: TAction
      Caption = #1041#1083#1072#1085#1082
      OnExecute = acPrintBlankExecute
    end
    object acPrintItog: TAction
      Caption = #1056#1077#1079#1091#1083#1100#1090#1072#1090
      OnExecute = acPrintItogExecute
    end
    object acKart: TAction
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072' '#1089' '#1086#1089#1090#1072#1090#1082#1086#1084
      OnExecute = acKartExecute
    end
    object acPrintBlankWOOstatok: TAction
      Caption = #1041#1083#1072#1085#1082' '#1073#1077#1079' '#1086#1089#1090#1072#1090#1082#1086#1074
      OnExecute = acPrintBlankWOOstatokExecute
    end
    object acLoadFromFile: TAction
      Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100' '#1080#1079' '#1092#1072#1081#1083#1072
      Hint = #1047#1072#1075#1088#1091#1079#1080#1090#1100' '#1076#1072#1085#1085#1099#1077' '#1080#1079' '#1090#1077#1082#1089#1090#1086#1074#1086#1075#1086' '#1092#1072#1081#1083#1072
      ImageIndex = 12
      OnExecute = acLoadFromFileExecute
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 272
    Top = 224
    object N5: TMenuItem
      Action = acPrintBlank
    end
    object N6: TMenuItem
      Action = acPrintItog
    end
    object N8: TMenuItem
      Action = acPrintBlankWOOstatok
    end
  end
  object quActTovarD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into ActTovarD'
      
        ' (ActNo,DetailNo,TovarNo,PartyNo,Kol,PriceIn,PriceInWithoutNDS,P' +
        'riceOut, TipNDS)'
      'select :ActNo,'
      '      (select ISNULL(Max(DetailNo),0)+1'
      '        from ActTovarD where ActNo=:ActNo),'
      '       :TovarNo,'
      '       :PartyNo,'
      '       :Kol,'
      '       :PriceIn,'
      '       (:PriceIn)/1.2,'
      '       :PriceOut,'
      '       :TipNDS'
      ' '
      ' '
      ' ')
    Left = 464
    Top = 312
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'ActNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ActNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PartyNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Kol'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceIn'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceIn'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceOut'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TipNDS'
        ParamType = ptUnknown
      end>
  end
  object quOstatok: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Ostatok.PartyNo,Ostatok.Kol,InfoParty.PriceIn,Tovar.Price' +
        '0 PriceOut, Tovar.TipNDS'
      
        'from Ostatok join InfoParty on (Ostatok.TovarNo=InfoParty.TovarN' +
        'o and Ostatok.PartyNo=InfoParty.PartyNo),'
      '     Tovar'
      'where Ostatok.SkladNo=:SkladNo and'
      '      Ostatok.TovarNo=:TovarNo and'
      '      Ostatok.TovarNo=Tovar.TovarNo and'
      '      ISNULL(InfoParty.DateParty,'#39'01.01.2005'#39')<=:DatePere'
      'order by InfoParty.DateParty')
    Left = 536
    Top = 312
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SkladNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DatePere'
        ParamType = ptInput
      end>
    object quOstatokPartyNo: TStringField
      FieldName = 'PartyNo'
      Origin = 'BASE.Ostatok.PartyNo'
      FixedChar = True
    end
    object quOstatokKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Ostatok.Kol'
      Precision = 18
      Size = 3
    end
    object quOstatokPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.InfoParty.PriceIn'
      Precision = 18
      Size = 6
    end
    object quOstatokPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Tovar.Price0'
      Precision = 10
      Size = 2
    end
    object quOstatokTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object spGetOstatokForRashod: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetOstatokForRashod'
    Left = 464
    Top = 384
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftBCD
        Name = '@Kol'
        ParamType = ptUnknown
      end>
  end
  object quOstatokAdd: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Ostatok.PartyNo,Ostatok.Kol,Tovar.Price0 PriceOut,InfoPar' +
        'ty.PriceIn'
      
        'from Ostatok join InfoParty on (Ostatok.TovarNo=InfoParty.TovarN' +
        'o and Ostatok.PartyNo=InfoParty.PartyNo),'
      '     Tovar'
      'where Ostatok.SkladNo=:SkladNo and'
      '      Ostatok.TovarNo=:TovarNo and'
      '      Tovar.TovarNo=Ostatok.TovarNo and '
      '      ISNULL(InfoParty.DateParty,'#39'01.01.2005'#39')<=:DatePere and'
      '      %_where'
      'order by %_order'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL2
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = 'Kol<0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Kol'
      end>
    Left = 280
    Top = 392
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SkladNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DatePere'
        ParamType = ptInput
      end>
    object quOstatokAddPartyNo: TStringField
      FieldName = 'PartyNo'
      FixedChar = True
    end
    object quOstatokAddKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quOstatokAddPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 10
      Size = 2
    end
    object quOstatokAddPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 18
      Size = 6
    end
  end
  object UpdateSQL2: TUpdateSQL
    Left = 352
    Top = 408
  end
  object spCorrOstatok: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CorrOstatok'
    Left = 168
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@SkladNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftBCD
        Name = '@KolRight'
        ParamType = ptInput
      end>
  end
  object OpenDialog1: TOpenDialog
    Filter = #1090#1077#1082#1089#1090'|*.txt'
    Left = 256
    Top = 160
  end
  object mdTovar: TRxMemoryData
    FieldDefs = <
      item
        Name = 'mdTovarTovarNo'
        DataType = ftInteger
      end
      item
        Name = 'mdTovarKol'
        DataType = ftCurrency
      end>
    Left = 376
    Top = 112
  end
  object quGetPriceTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Price1 PriceOut, dbo.GetPriceInForPereuchet(:TovarNo,:Dat' +
        'ePere) PriceIn'
      'from Tovar'
      'where Tovar.TovarNo = :TovarNo')
    Left = 80
    Top = 416
    ParamData = <
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DatePere'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quGetPriceTovarPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 10
      Size = 2
    end
    object quGetPriceTovarPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 10
    end
  end
end
