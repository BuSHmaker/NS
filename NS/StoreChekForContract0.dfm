object fmStroreCheckForContract: TfmStroreCheckForContract
  Left = 32
  Top = 172
  Width = 980
  Height = 344
  Caption = #1057#1090#1086#1088#1095#1077#1082' '#1076#1083#1103' '#1076#1086#1075#1086#1074#1086#1088#1072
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
  object DBGridEh: TDBGridEh
    Left = 0
    Top = 42
    Width = 972
    Height = 256
    Align = alClient
    DataSource = dsStoreCheckForContract
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FrozenCols = 2
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = aPhotoExecute
    Columns = <
      item
        EditButtons = <>
        FieldName = 'CompanyNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 34
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Width = 205
      end
      item
        EditButtons = <>
        FieldName = 'CP'
        Footers = <>
        Title.Caption = #1055#1086#1079#1080#1094#1080#1081'|'#1055#1083#1072#1085
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'CF'
        Footers = <>
        Title.Caption = #1055#1086#1079#1080#1094#1080#1081'|'#1060#1072#1082#1090
        Width = 53
      end
      item
        EditButtons = <>
        FieldName = 'SP'
        Footers = <>
        Title.Caption = #1057#1091#1084#1084#1072' '#1087#1088#1086#1076#1072#1078'|'#1055#1083#1072#1085
        Width = 67
      end
      item
        EditButtons = <>
        FieldName = 'SF'
        Footers = <>
        Title.Caption = #1057#1091#1084#1084#1072' '#1087#1088#1086#1076#1072#1078'|'#1060#1072#1082#1090
        Width = 68
      end
      item
        EditButtons = <>
        FieldName = 'SummaOplat'
        Footers = <>
        Title.Caption = #1057#1091#1084#1084#1072' '#1086#1087#1083#1072#1090' |'#1042#1089#1077#1075#1086
        Width = 68
      end
      item
        EditButtons = <>
        FieldName = 'SummaOplatV'
        Footers = <>
        Title.Caption = #1057#1091#1084#1084#1072' '#1086#1087#1083#1072#1090' |'#1042#1086#1074#1088#1077#1084#1103
        Width = 73
      end
      item
        EditButtons = <>
        FieldName = 'PercentOplat'
        Footers = <>
        Title.Caption = #1057#1091#1084#1084#1072' '#1086#1087#1083#1072#1090' |%'
        Width = 41
      end
      item
        EditButtons = <>
        FieldName = 'Oplata'
        Footers = <>
        Title.Caption = #1052#1072#1088#1082#1077#1090#1080#1085#1075'| '#1087#1086' '#1087#1088#1086#1076#1072#1078#1072#1084
        Width = 67
      end
      item
        EditButtons = <>
        FieldName = 'BonusOnOplat'
        Footers = <>
        Title.Caption = #1052#1072#1088#1082#1077#1090#1080#1085#1075'| '#1087#1086' '#1076#1077#1085#1100#1075#1072#1084
        Width = 62
      end
      item
        EditButtons = <>
        FieldName = 'SummaConst'
        Footers = <>
        Title.Caption = #1052#1072#1088#1082#1077#1090#1080#1085#1075'| '#1079#1072' '#1087#1086#1083#1082#1080
        Width = 60
      end
      item
        DisplayFormat = '#.##'
        EditButtons = <>
        FieldName = 'ITOG'
        Footers = <>
        Title.Caption = #1052#1072#1088#1082#1077#1090#1080#1085#1075'| '#1048#1058#1054#1043#1054
        Width = 70
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 298
    Width = 972
    Height = 19
    Panels = <>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 972
    Height = 42
    AutoSize = True
    Bands = <
      item
        Break = False
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 968
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 955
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
        Action = aPrint
      end
      object ToolButton2: TToolButton
        Left = 43
        Top = 0
        Caption = #1060#1086#1090#1086
        ImageIndex = 5
        OnClick = aPhotoExecute
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Action = aExit
        ParentShowHint = False
        Wrap = True
        ShowHint = True
      end
    end
  end
  object spStoreCheckForContract: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StoreCheckForContract'
    Left = 536
    Top = 120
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
        Name = '@ContractNo'
        ParamType = ptInput
      end>
    object spStoreCheckForContractCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spStoreCheckForContractCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spStoreCheckForContractPhotoExist: TBooleanField
      FieldName = 'PhotoExist'
    end
    object spStoreCheckForContractCP: TBCDField
      FieldName = 'CP'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForContractCF: TBCDField
      FieldName = 'CF'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForContractSP: TBCDField
      FieldName = 'SP'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForContractSF: TBCDField
      FieldName = 'SF'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForContractOplata: TBCDField
      FieldName = 'Oplata'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 5
    end
    object spStoreCheckForContractPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spStoreCheckForContractAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spStoreCheckForContractITOG: TBCDField
      FieldName = 'ITOG'
      Precision = 32
      Size = 5
    end
    object spStoreCheckForContractSummaConst: TBCDField
      FieldName = 'SummaConst'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForContractSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForContractSummaOplatV: TBCDField
      FieldName = 'SummaOplatV'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForContractBonusOnOplat: TBCDField
      FieldName = 'BonusOnOplat'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForContractPercentOplat: TBCDField
      FieldName = 'PercentOplat'
      Precision = 18
      Size = 2
    end
  end
  object dsStoreCheckForContract: TDataSource
    DataSet = spStoreCheckForContract
    Left = 536
    Top = 168
  end
  object ActionList: TActionList
    Images = dmDataModule.ImageList1
    Left = 424
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 16472
      OnExecute = aExitExecute
    end
    object aPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = aPrintExecute
    end
    object acNakl: TAction
      Caption = #1053#1072#1082#1083#1072#1076#1085#1099#1077
      ImageIndex = 1
      ShortCut = 16462
      OnExecute = acNaklExecute
    end
  end
  object PopupMenu: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 368
    object N3: TMenuItem
      Action = aPrint
    end
    object N2: TMenuItem
      Caption = #1060#1086#1090#1086
      ImageIndex = 5
      ShortCut = 16454
      OnClick = aPhotoExecute
    end
    object acNakl1: TMenuItem
      Action = acNakl
    end
    object N1: TMenuItem
      Action = aExit
    end
  end
  object ilPhoto: TImageList
    Left = 288
    Bitmap = {
      494C010102000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      00000000000000000000000000000000000000000000000000007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B00FFFFFF00000000000000000000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF007B7B7B007B7B7B0000000000000000000000000000000000000000000000
      0000FFFFFF00000000007B7B7B00FFFFFF00000000000000000000FFFF0000FF
      FF00000000000000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF007B7B7B0000000000FFFFFF00000000000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF007B7B7B00FFFFFF00000000000000000000FFFF0000FF
      FF000000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000
      000000FFFF0000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF00000000007B7B7B00FFFFFF00FFFFFF0000000000000000007B7B7B007B7B
      7B007B7B7B00000000007B7B7B00FFFFFF00000000000000000000FFFF0000FF
      FF0000FFFF000000000000FFFF0000FFFF0000FFFF0000FFFF00000000000000
      00000000000000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF00000000007B7B7B007B7B7B00FFFFFF00000000007B7B7B007B7B7B000000
      000000000000000000007B7B7B00FFFFFF00000000000000000000FFFF0000FF
      FF0000FFFF00000000000000000000FFFF0000FFFF00000000000000000000FF
      FF0000FFFF0000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF0000000000000000007B7B7B00FFFFFF007B7B7B007B7B7B00000000000000
      000000000000000000007B7B7B00FFFFFF00000000000000000000FFFF0000FF
      FF0000FFFF0000FFFF000000000000FFFF00000000000000000000FFFF0000FF
      FF0000FFFF0000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF0000000000000000007B7B7B007B7B7B007B7B7B00FFFFFF00000000000000
      000000000000000000007B7B7B00FFFFFF00000000000000000000FFFF0000FF
      FF0000FFFF0000FFFF0000000000000000000000000000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF0000000000FFFFFF007B7B7B007B7B7B007B7B7B00FFFFFF00FFFFFF00FFFF
      FF0000000000000000007B7B7B00FFFFFF000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000000000000000000000000000FFFF0000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF007B7B7B0000000000FFFFFF007B7B7B007B7B7B007B7B7B007B7B7B000000
      000000000000000000007B7B7B00FFFFFF000000000000000000FFFF0000FFFF
      000000000000FFFF0000BDBDBD0000000000000000000000000000000000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF00000000007B7B7B00000000007B7B7B007B7B7B00FFFFFF00000000000000
      000000000000000000007B7B7B00FFFFFF000000000000000000FFFF0000FFFF
      0000FFFF000000000000BDBDBD000000000000000000FFFF0000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF0000000000000000007B7B7B007B7B7B007B7B7B00FFFFFF00000000000000
      000000000000000000007B7B7B00FFFFFF000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000000000000000000000000000FFFF0000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF000000000000000000000000007B7B7B007B7B7B00FFFFFF00FFFFFF000000
      000000000000000000007B7B7B00FFFFFF000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF00000000000000000000FFFF0000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF00000000000000000000000000000000007B7B7B007B7B7B00FFFFFF000000
      000000000000000000007B7B7B00FFFFFF000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF00000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF00000000000000000000000000000000007B7B7B007B7B7B00000000000000
      000000000000000000007B7B7B00FFFFFF000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF00000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FFFFFF000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B00000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00C000C00300000000C3F4C00300000000
      C5E0C00300000000C8C4C00300000000C89CC00300000000CC3CC00300000000
      CC3CC00300000000C80CC00300000000C41CC00300000000CA3CC00300000000
      CC3CC00300000000CE1CC00300000000CF1CC00300000000CF3CC00300000000
      C000C00300000000C001C0030000000000000000000000000000000000000000
      000000000000}
  end
  object guPhotosFileName: TQuery
    Left = 544
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38734.663207338000000000
    ReportOptions.LastChange = 41918.736642256950000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 56
    Top = 184
    Datasets = <
      item
        DataSet = frxDBStoreCheckForContract
        DataSetName = 'frxDBStoreCheckForContract'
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
      object ReportTitle1: TfrxReportTitle
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Width = 1016.693570000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 52.913420000000000000
          Width = 245.669450000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 249.448980000000000000
          Top = 52.913420000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 249.448980000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 321.260050000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 393.071120000000000000
          Top = 52.913420000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 393.071120000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 464.882190000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 718.110700000000000000
          Top = 52.913420000000000000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#1026#1056#1108#1056#181#1057#8218#1056#1105#1056#1029#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 536.693260000000000000
          Top = 52.913420000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 536.693260000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 608.504330000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1030#1057#1026#1056#181#1056#1112#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 680.315400000000000000
          Top = 71.811070000000000000
          Width = 37.795300000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '%')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 718.110700000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 789.921770000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#181#1056#1029#1057#1034#1056#1110#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 861.732840000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176' '#1056#1111#1056#1109#1056#187#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 933.543910000000000000
          Top = 71.811070000000000000
          Width = 102.047310000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBStoreCheckForContract
        DataSetName = 'frxDBStoreCheckForContract'
        RowCount = 0
        object Memo10: TfrxMemoView
          Left = 3.779530000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."CompanyName"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 249.448980000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."CP"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 321.260050000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."CF"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 393.071120000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."SP"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 464.882190000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."SF"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 718.110700000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."Oplata"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 536.693260000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'SummaOplat'
          DataSet = frxDBStoreCheckForContract
          DataSetName = 'frxDBStoreCheckForContract'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."SummaOplat"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 608.504330000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'SummaOplatV'
          DataSet = frxDBStoreCheckForContract
          DataSetName = 'frxDBStoreCheckForContract'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."SummaOplatV"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 680.315400000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataField = 'PercentOplat'
          DataSet = frxDBStoreCheckForContract
          DataSetName = 'frxDBStoreCheckForContract'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."PercentOplat"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 789.921770000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'BonusOnOplat'
          DataSet = frxDBStoreCheckForContract
          DataSetName = 'frxDBStoreCheckForContract'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."BonusOnOplat"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 861.732840000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'SummaConst'
          DataSet = frxDBStoreCheckForContract
          DataSetName = 'frxDBStoreCheckForContract'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."SummaConst"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 933.543910000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'ITOG'
          DataSet = frxDBStoreCheckForContract
          DataSetName = 'frxDBStoreCheckForContract'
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
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBStoreCheckForContract."ITOG"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 264.567100000000000000
        Width = 1046.929810000000000000
        object Memo16: TfrxMemoView
          Left = 3.779530000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 249.448980000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."CP">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 321.260050000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."CF">,MasterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 393.071120000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."SP">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 464.882190000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."SF">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 718.110700000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."Oplata">,MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 536.693260000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."SummaOplat">,MasterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 608.504330000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."SummaOplatV">,MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 680.315400000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBStoreCheckForContract
          DataSetName = 'frxDBStoreCheckForContract'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 789.921770000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."BonusOnOplat">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 861.732840000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."SummaConst">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 933.543910000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBStoreCheckForContract."ITOG">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBStoreCheckForContract: TfrxDBDataset
    UserName = 'frxDBStoreCheckForContract'
    CloseDataSource = False
    DataSource = dsStoreCheckForContract
    Left = 136
    Top = 184
  end
  object frxUserDataset1: TfrxUserDataSet
    UserName = 'frxUserDataset1'
    Left = 256
    Top = 192
  end
end
