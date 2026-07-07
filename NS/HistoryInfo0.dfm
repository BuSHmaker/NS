object fmHistoryInfo: TfmHistoryInfo
  Left = 313
  Top = 156
  Width = 649
  Height = 567
  BorderIcons = [biSystemMenu]
  Caption = #1046#1091#1088#1085#1072#1083' '#1080#1079#1084#1077#1085#1077#1085#1080#1081
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 16
  object pa1: TPanel
    Left = 0
    Top = 484
    Width = 641
    Height = 50
    Align = alBottom
    TabOrder = 1
    object bbOK: TBitBtn
      Left = 207
      Top = 10
      Width = 92
      Height = 31
      Caption = #1055#1077#1095#1072#1090#1100
      Default = True
      TabOrder = 0
      OnClick = bbOKClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object bbCancel: TBitBtn
      Left = 378
      Top = 10
      Width = 92
      Height = 31
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 104
    Width = 297
    Height = 249
    Align = alCustom
    Caption = #1044#1086#1082#1091#1084#1077#1085#1090#1099
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object clbDocs: TCheckListBox
      Left = 2
      Top = 18
      Width = 293
      Height = 229
      Align = alClient
      ItemHeight = 16
      TabOrder = 0
      OnKeyDown = clbDocsKeyDown
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 0
    Width = 297
    Height = 100
    Align = alCustom
    Caption = #1042#1074#1077#1076#1080#1090#1077' '#1087#1077#1088#1080#1086#1076
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object mdDate: TMaskEdit
      Left = 27
      Top = 39
      Width = 90
      Height = 21
      AutoSelect = False
      EditMask = '!90/90/0099;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      Text = '  .  .    '
    end
    object mdDate2: TMaskEdit
      Left = 147
      Top = 39
      Width = 90
      Height = 21
      AutoSelect = False
      EditMask = '!90/90/0099;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
    end
  end
  object GroupBox3: TGroupBox
    Left = 304
    Top = 0
    Width = 337
    Height = 353
    Align = alCustom
    Caption = #1056#1077#1075#1080#1089#1090#1088#1080#1088#1091#1077#1084#1099#1077' '#1089#1086#1073#1099#1090#1080#1103
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object clbEvents: TCheckListBox
      Left = 2
      Top = 18
      Width = 333
      Height = 333
      Align = alClient
      ItemHeight = 16
      TabOrder = 0
      OnKeyDown = clbEventsKeyDown
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 358
    Width = 641
    Height = 126
    Align = alBottom
    TabOrder = 4
    object Label1: TLabel
      Left = 59
      Top = 10
      Width = 157
      Height = 16
      Caption = #1055#1086#1083#1077' '#1089#1087#1088#1072#1074#1082#1072' '#1089#1086#1076#1077#1088#1078#1080#1090
    end
    object Label2: TLabel
      Left = 425
      Top = 10
      Width = 157
      Height = 16
      Caption = #1055#1086#1083#1077' '#1089#1087#1088#1072#1074#1082#1072' '#1089#1086#1076#1077#1088#1078#1080#1090
    end
    object Label3: TLabel
      Left = 10
      Top = 94
      Width = 214
      Height = 16
      Caption = #1050#1086#1076' '#1076#1086#1082#1091#1084#1077#1085#1090#1072' '#1080#1083#1080' '#1089#1087#1088#1072#1074#1086#1095#1085#1080#1082#1072
    end
    object GroupBox4: TGroupBox
      Left = 286
      Top = 10
      Width = 75
      Height = 70
      TabOrder = 0
      object rbAND: TRadioButton
        Left = 10
        Top = 10
        Width = 60
        Height = 21
        Caption = #1048
        TabOrder = 0
      end
      object rbOR: TRadioButton
        Left = 10
        Top = 30
        Width = 60
        Height = 20
        Caption = #1048#1051#1048
        TabOrder = 1
      end
    end
    object te1: TEdit
      Left = 10
      Top = 39
      Width = 267
      Height = 21
      MaxLength = 100
      TabOrder = 1
    end
    object te2: TEdit
      Left = 368
      Top = 39
      Width = 265
      Height = 21
      MaxLength = 100
      TabOrder = 2
    end
    object MaskEdit1: TMaskEdit
      Left = 250
      Top = 89
      Width = 135
      Height = 21
      EditMask = '!9999999999;1; '
      MaxLength = 10
      TabOrder = 3
      Text = '          '
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 192
    Top = 108
  end
  object spHistoryInfo: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.HistoryInfo'
    Left = 48
    Top = 152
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
        Value = '2011-10-01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '2011-10-30'
      end
      item
        DataType = ftString
        Name = '@ListDocs'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@ListEvents'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Spravka'
        ParamType = ptInput
      end>
  end
  object dsHistoryInfo: TDataSource
    DataSet = spHistoryInfo
    Left = 48
    Top = 200
  end
  object frxDBHistoryInfoNew: TfrxDBDataset
    UserName = 'frdbdsHistoryInfoNew'
    CloseDataSource = False
    DataSource = dsHistoryInfo
    Left = 176
    Top = 192
  end
  object frxReportHistoryInfo: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521807453700000000
    ReportOptions.LastChange = 40836.428888217590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 184
    Top = 256
    Datasets = <
      item
        DataSet = frxDBHistoryInfoNew
        DataSetName = 'frdbdsHistoryInfoNew'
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
      object ReportTitle1: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Width = 718.110700000000000000
          Height = 26.456710000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 68.031540000000010000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Top = 7.559060000000003000
          Width = 105.826840000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1105' '#1056#1030#1057#1026#1056#181#1056#1112#1057#1039' '#1056#1105#1056#183#1056#1112#1056#181#1056#1029#1056#181#1056#1029#1056#1105#1057#1039)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 105.826840000000000000
          Top = 7.559060000000003000
          Width = 120.944960000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057#8218)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 275.905690000000000000
          Top = 7.559060000000003000
          Width = 321.260050000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#8470#1057#1027#1057#8218#1056#1030#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 597.165740000000000000
          Top = 7.559060000000003000
          Width = 120.944960000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1034#1056#183#1056#1109#1056#1030#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 226.771800000000000000
          Top = 7.559060000000003000
          Width = 49.133890000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169' '#1056#1169#1056#1109#1056#1108'-'#1057#8218#1056#176)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 166.299320000000000000
        Width = 718.110700000000000000
        DataSet = frxDBHistoryInfoNew
        DataSetName = 'frdbdsHistoryInfoNew'
        RowCount = 0
        Stretched = True
        object Memo6: TfrxMemoView
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'DateTimeInsert'
          DataSet = frxDBHistoryInfoNew
          DataSetName = 'frdbdsHistoryInfoNew'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdbdsHistoryInfoNew."DateTimeInsert"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 105.826840000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'TipDocName'
          DataSet = frxDBHistoryInfoNew
          DataSetName = 'frdbdsHistoryInfoNew'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdbdsHistoryInfoNew."TipDocName"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 275.905690000000000000
          Width = 321.260050000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'Spravka'
          DataSet = frxDBHistoryInfoNew
          DataSetName = 'frdbdsHistoryInfoNew'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdbdsHistoryInfoNew."Spravka"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 597.165740000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'UserName'
          DataSet = frxDBHistoryInfoNew
          DataSetName = 'frdbdsHistoryInfoNew'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdbdsHistoryInfoNew."UserName"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 226.771800000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'DocNo'
          DataSet = frxDBHistoryInfoNew
          DataSetName = 'frdbdsHistoryInfoNew'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdbdsHistoryInfoNew."DocNo"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 241.889920000000000000
        Width = 718.110700000000000000
        object Memo10: TfrxMemoView
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1105#1056#183#1056#1112#1056#181#1056#1029#1056#181#1056#1029#1056#1105#1056#8470)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 275.905690000000000000
          Width = 442.205010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
