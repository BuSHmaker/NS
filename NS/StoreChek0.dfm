object fmStroreCheck: TfmStroreCheck
  Left = 224
  Top = 132
  Width = 800
  Height = 350
  Caption = #1057#1090#1086#1088#1095#1077#1082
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
    Width = 792
    Height = 255
    Align = alClient
    DataSource = dsStoreCheck
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = aPhotoExecute
    OnKeyDown = DBGridEhKeyDown
    OnKeyPress = DBGridEhKeyPress
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 297
    Width = 792
    Height = 19
    Panels = <>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 792
    Height = 42
    AutoSize = True
    Bands = <
      item
        Break = False
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 788
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 775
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
        Action = aPhoto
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
  object spStoreCheck: TStoredProc
    AfterOpen = spStoreCheckAfterOpen
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StoreCheck'
    Left = 376
    Top = 64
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
        Name = '@GroupsSotrud'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
        Value = 'Sotrud.SotrudName, Post.Name'
      end>
  end
  object dsStoreCheck: TDataSource
    DataSet = spStoreCheck
    Left = 376
    Top = 104
  end
  object ActionList: TActionList
    Images = dmDataModule.ImageList1
    Left = 440
    Top = 56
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
    object aPhoto: TAction
      Caption = #1060#1086#1090#1086
      ImageIndex = 5
      ShortCut = 16454
      OnExecute = aPhotoExecute
    end
  end
  object PopupMenu: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 304
    Top = 56
    object N3: TMenuItem
      Action = aPrint
    end
    object N2: TMenuItem
      Action = aPhoto
    end
    object N1: TMenuItem
      Action = aExit
    end
  end
  object quCompany: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CompanyName'
      'from Company'
      'where CompanyNo=:CompanyNo')
    Left = 264
    Top = 104
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'CompanyNo'
        ParamType = ptUnknown
      end>
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
    end
  end
  object ilPhoto: TImageList
    Left = 456
    Top = 192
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
    Left = 144
    Top = 72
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
    ReportOptions.LastChange = 38756.525121840280000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 272
    Top = 240
    Datasets = <
      item
        DataSet = frxDBStoreCheck
        DataSetName = 'frxDBStoreCheck'
      end
      item
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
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
      object Header1: TfrxHeader
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 11.338590000000000000
          Width = 313.700990000000000000
          Height = 56.692950000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1056#181#1057#1026#1057#8249'->'#1056#1106#1056#1169#1057#1026#1056#181#1057#1027#1056#176' '#1057#8218#1056#1109#1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 359.055350000000000000
          Top = 11.338590000000000000
          Width = 215.433210000000400000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColn]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 359.055350000000000000
          Top = 30.236239999999990000
          Width = 107.716605000000200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 466.771955000000200000
          Top = 30.236239999999990000
          Width = 107.716605000000200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 359.055350000000000000
          Top = 49.133890000000010000
          Width = 45.354360000000080000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#183'.')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 404.409710000000100000
          Top = 49.133890000000010000
          Width = 62.362245000000120000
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
        end
        object Memo10: TfrxMemoView
          Left = 466.771955000000200000
          Top = 49.133890000000010000
          Width = 45.354360000000080000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#183'.')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 512.126315000000300000
          Top = 49.133890000000010000
          Width = 62.362245000000120000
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
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 18.897650000000000000
        Vertical = True
        Width = 313.700990000000000000
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 151.181200000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBStoreCheck."SotrudName"'
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBStoreCheck."SotrudName"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 359.055350000000000000
          Top = 0.000000000000028422
          Width = 215.433210000000400000
          Height = 18.897650000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
        object Memo22: TfrxMemoView
          Left = 608.504330000000000000
          Width = 3.779530000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft]
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBStoreCheck
        DataSetName = 'frxDBStoreCheck'
        RowCount = 0
        object Memo4: TfrxMemoView
          Left = 18.897650000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBStoreCheck."NamePost"]')
        end
        object Memo14: TfrxMemoView
          Left = 359.055350000000000000
          Width = 45.354360000000080000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CP]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 404.409710000000100000
          Width = 62.362245000000120000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SP]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 466.771955000000200000
          Width = 45.354360000000080000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CF]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 512.126315000000300000
          Width = 62.362245000000120000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SF]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 359.055350000000000000
        Vertical = True
        Width = 215.433210000000000000
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
        RowCount = 0
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 257.008040000000000000
        Width = 1046.929810000000000000
        object Memo18: TfrxMemoView
          Left = 18.897650000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1110#1057#1026#1057#1107#1056#1111#1056#1111#1056#181':  '#1056#1119#1056#187#1056#176#1056#1029':[SUMP]  '#1056#164#1056#176#1056#1108#1057#8218':[SUMF]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 359.055350000000000000
          Width = 107.716605000000200000
          Height = 18.897650000000000000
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
            '[SUM_SP]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 466.771955000000200000
          Width = 107.716605000000200000
          Height = 18.897650000000000000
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
            '[SUM_SF]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 608.504330000000000000
        Vertical = True
        Width = 3.779530000000000000
      end
      object GroupFooter2: TfrxGroupFooter
        Top = 234.330860000000000000
        Width = 1046.929810000000000000
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 109.606370000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBStoreCheck."GroupNo"'
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBStoreCheck."GroupNo"]')
        end
        object Memo12: TfrxMemoView
          Left = 359.055350000000000000
          Top = 0.000000000000014211
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
        object Memo21: TfrxMemoView
          Left = 608.504330000000000000
          Width = 3.779530000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft]
        end
      end
    end
  end
  object quAkt: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select Contracts.NomContract,Contracts.DateContract,'
      '          ContractAppendix.DateAppendix,Company.CompanyName,'
      '          ContractAppendixCompany.MinCount, '
      '          ContractAppendixCompany.PriceCount,'
      '          ContractAppendixCompany.MinSumma'
      
        'From  Contracts,Company,ContractAppendix,ContractAppendixCompany' +
        '          '
      'Where Contracts.ContractNo =  ContractAppendix.ContractNo and'
      
        '           Contracts.ContractNo = ContractAppendixCompany.Contra' +
        'ctNo and'
      
        '           ContractAppendixCompany.CompanyNo = Company.CompanyNo' +
        ' and'
      '           Contracts.PostNo = :PostNo and '
      '           Contracts.ContractNo = :ContractNo and'
      '           Contracts.TipContract = 3')
    Left = 440
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ContractNo'
        ParamType = ptInput
      end>
  end
  object frxDBStoreCheck: TfrxDBDataset
    UserName = 'frxDBStoreCheck'
    CloseDataSource = False
    DataSource = dsStoreCheck
    Left = 376
    Top = 152
  end
  object frxUserDataset1: TfrxUserDataSet
    UserName = 'frxUserDataset1'
    OnCheckEOF = frxUserDataset1CheckEOF
    OnFirst = frxUserDataset1First
    OnNext = frxUserDataset1Next
    Left = 376
    Top = 240
  end
end
