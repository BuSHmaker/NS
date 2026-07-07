object fmEditPlatR: TfmEditPlatR
  Left = 316
  Top = 214
  ActiveControl = deDatePlat
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1056#1072#1089#1093#1086#1076#1085#1099#1081' '#1087#1083#1072#1090#1077#1078
  ClientHeight = 331
  ClientWidth = 537
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 17
  object Panel2: TPanel
    Left = 0
    Top = 281
    Width = 537
    Height = 50
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 276
      Top = 10
      Width = 92
      Height = 31
      Caption = 'OK'
      TabOrder = 0
      OnClick = bbOkClick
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
      Left = 384
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbPrint: TBitBtn
      Left = 103
      Top = 10
      Width = 93
      Height = 31
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 2
      OnClick = bbPrintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        0003377777777777777308888888888888807F33333333333337088888888888
        88807FFFFFFFFFFFFFF7000000000000000077777777777777770F8F8F8F8F8F
        8F807F333333333333F708F8F8F8F8F8F9F07F333333333337370F8F8F8F8F8F
        8F807FFFFFFFFFFFFFF7000000000000000077777777777777773330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3F37F3733333330F08F0F0333333337F7337F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 537
    Height = 281
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 1
    object Label1: TLabel
      Left = 20
      Top = 10
      Width = 34
      Height = 17
      Caption = #1044#1072#1090#1072
    end
    object Label2: TLabel
      Left = 207
      Top = 10
      Width = 79
      Height = 17
      Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
    end
    object Label3: TLabel
      Left = 20
      Top = 177
      Width = 55
      Height = 17
      Caption = #1057#1087#1088#1072#1074#1082#1072
    end
    object Label4: TLabel
      Left = 20
      Top = 59
      Width = 42
      Height = 17
      Caption = #1057#1091#1084#1084#1072
    end
    object Label5: TLabel
      Left = 207
      Top = 59
      Width = 25
      Height = 17
      Caption = #1058#1080#1087
      Visible = False
    end
    object Label6: TLabel
      Left = 108
      Top = 10
      Width = 14
      Height = 17
      Caption = #8470
    end
    object Label7: TLabel
      Left = 22
      Top = 122
      Width = 95
      Height = 17
      Caption = #1057#1090#1072#1090#1100#1103' '#1079#1072#1090#1088#1072#1090
    end
    object deDatePlat: TDBEdit
      Left = 20
      Top = 30
      Width = 80
      Height = 25
      AutoSelect = False
      DataField = 'DatePlat'
      DataSource = dmDataModule.dsPlatRKassa
      TabOrder = 0
    end
    object deNamePost: TDBEdit
      Left = 207
      Top = 30
      Width = 314
      Height = 25
      DataField = 'NamePost'
      DataSource = dmDataModule.dsPlatRKassa
      ReadOnly = True
      TabOrder = 2
      OnDblClick = deNamePostDblClick
      OnEnter = deNamePostEnter
      OnKeyDown = deNamePostKeyDown
    end
    object deSumma: TDBEdit
      Left = 20
      Top = 79
      Width = 109
      Height = 25
      DataField = 'Summa'
      DataSource = dmDataModule.dsPlatRKassa
      TabOrder = 3
    end
    object DBMemo1: TDBMemo
      Left = 20
      Top = 197
      Width = 501
      Height = 60
      DataField = 'Spravka'
      DataSource = dmDataModule.dsPlatRKassa
      TabOrder = 6
    end
    object lcTipName: TDBLookupComboBox
      Left = 207
      Top = 79
      Width = 314
      Height = 25
      DataField = 'TipName'
      DataSource = dmDataModule.dsPlatRKassa
      TabOrder = 4
    end
    object deNom: TDBEdit
      Left = 108
      Top = 30
      Width = 90
      Height = 25
      DataField = 'Nom'
      DataSource = dmDataModule.dsPlatRKassa
      TabOrder = 1
    end
    object ceArticle: TComboEdit
      Left = 22
      Top = 143
      Width = 499
      Height = 26
      ButtonWidth = 26
      NumGlyphs = 1
      TabOrder = 5
      OnButtonClick = ceArticleButtonClick
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.533880636600000000
    ReportOptions.LastChange = 38740.569848136600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 240
    Top = 88
    Datasets = <
      item
        DataSet = frxDBPlatRKassa
        DataSetName = 'frxDBPlatRKassa'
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
        Height = 544.252320000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Top = 11.338590000000000000
          Width = 302.362400000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 589.606680000000000000
          Top = 11.338590000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsUnderline]
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111#1056#1109#1056#1030#1056#176' '#1057#8222#1056#1109#1057#1026#1056#1112#1056#176' '#1074#8222#8211' '#1056#1113#1056#1115'-2')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 476.220780000000000000
          Top = 30.236240000000000000
          Width = 234.330860000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#8212#1056#176#1057#8218#1056#1030#1056#181#1057#1026#1056#1169#1056#182#1056#181#1056#1029#1056#1109' '#1056#1029#1056#176#1056#1108#1056#176#1056#183#1056#1109#1056#1112' '#1056#1114#1057#8211#1056#1029#1057#1027#1057#8218#1056#176#1057#8218#1057#1107' '#1056#1032#1056#1108#1057#1026#1056#176#1057 +
              #8212#1056#1029#1056#1105' '#1056#1030#1057#8211#1056#1169' 15,02,1996'#1057#1026'. '#1074#8222#8211'51')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 15.118120000000000000
          Top = 45.354360000000000000
          Width = 90.708720000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8224#1056#1169#1056#181#1056#1029#1057#8218#1056#1105#1057#8222#1057#8211#1056#1108#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470
            #1056#1108#1056#1109#1056#1169' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 83.149660000000000000
          Top = 60.472480000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 1.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            '[OKPO]')
        end
        object Memo6: TfrxMemoView
          Left = 544.252320000000000000
          Top = 60.472480000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169' '#1056#183#1056#176' '#1056#1032#1056#1113#1056#1032#1056#8221)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 612.283860000000000000
          Top = 60.472480000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 1.500000000000000000
        end
        object Memo8: TfrxMemoView
          Left = 215.433210000000000000
          Top = 90.708720000000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#152#1056#8221#1056#1106#1056#1118#1056#1113#1056#1115#1056#8217#1056#152#1056#8482' '#1056#1113#1056#1106#1056#1038#1056#1115#1056#8217#1056#152#1056#8482' '#1056#1115#1056#160#1056#8221#1056#8226#1056#160)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 7.559060000000000000
          Top = 113.385900000000000000
          Width = 68.031540000000000000
          Height = 52.913420000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1112#1056#181#1057#1026' '#1056#1169#1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057#8218#1056#176)
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 75.590600000000000000
          Top = 113.385900000000000000
          Width = 71.811070000000000000
          Height = 52.913420000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1057#1027#1056#1108#1056#187#1056#176#1056#1169#1056#176#1056#1029#1056#1029#1057#1039)
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 147.401670000000000000
          Top = 113.385900000000000000
          Width = 56.692950000000000000
          Height = 52.913420000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 204.094620000000000000
          Top = 113.385900000000000000
          Width = 117.165430000000000000
          Height = 52.913420000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1113#1056#1109#1057#1026#1056#181#1057#1027#1056#1111#1056#1109#1056#1029#1056#1169#1057#1107#1057#1035#1057#8225#1056#1105#1056#8470' '#1057#1026#1056#176#1057#8230#1057#1107#1056#1029#1056#1109#1056#1108', '#1057#1027#1057#1107#1056#177#1057#1026#1056#176#1057#8230#1057#1107#1056#1029#1056#1109#1056 +
              #1108)
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 321.260050000000000000
          Top = 113.385900000000000000
          Width = 90.708720000000000000
          Height = 52.913420000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169' '#1056#176#1056#1029#1056#176#1056#187#1057#8211#1057#8218#1056#1105#1057#8225#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177#1056#187#1057#8211#1056#1108#1057#1107)
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 411.968770000000000000
          Top = 113.385900000000000000
          Width = 147.401670000000000000
          Height = 52.913420000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#176)
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 559.370440000000000000
          Top = 113.385900000000000000
          Width = 83.149660000000000000
          Height = 52.913420000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169' '#1057#8224#1057#8211#1056#187#1057#1034#1056#1109#1056#1030#1056#1109#1056#1110#1056#1109' '#1056#1111#1057#1026#1056#1105#1056#183#1056#1029#1056#176#1057#8225#1056#181#1056#1029#1056#1029#1057#1039)
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 642.520100000000000000
          Top = 113.385900000000000000
          Width = 68.031540000000000000
          Height = 52.913420000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 7.559060000000000000
          Top = 166.299320000000000000
          Width = 68.031540000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPlatRKassa."Nom"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 75.590600000000000000
          Top = 166.299320000000000000
          Width = 71.811070000000000000
          Height = 52.913420000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPlatRKassa."DatePlat"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 147.401670000000000000
          Top = 166.299320000000000000
          Width = 56.692950000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 204.094620000000000000
          Top = 166.299320000000000000
          Width = 117.165430000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 321.260050000000000000
          Top = 166.299320000000000000
          Width = 90.708720000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 411.968770000000000000
          Top = 166.299320000000000000
          Width = 147.401670000000000000
          Height = 52.913420000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPlatRKassa."Summa"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 559.370440000000000000
          Top = 166.299320000000000000
          Width = 83.149660000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 642.520100000000000000
          Top = 166.299320000000000000
          Width = 68.031540000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Top = 241.889920000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#1105#1056#1169#1056#176#1057#8218#1056#1105)
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 56.692950000000000000
          Top = 241.889920000000000000
          Width = 653.858690000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDBPlatRKassa."NamePost"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Top = 264.567100000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1057#8211#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#176':')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 60.472480000000000000
          Top = 264.567100000000000000
          Width = 650.079160000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDBPlatRKassa."Spravka"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Top = 287.244280000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#176':')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 41.574830000000000000
          Top = 287.244280000000000000
          Width = 668.976810000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[SummaStr]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 302.362400000000000000
          Top = 299.362400000000000000
          Width = 49.133890000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1111#1057#1026#1056#1109#1056#1111#1056#1105#1057#1027#1056#1109#1056#1112)
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Top = 325.039580000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#1169#1056#176#1057#8218#1056#1109#1056#1108':')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 60.472480000000000000
          Top = 325.039580000000000000
          Width = 589.606680000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Top = 355.275820000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1113#1056#181#1057#1026#1057#8211#1056#1030#1056#1029#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 498.897960000000000000
          Top = 355.275820000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8220#1056#1109#1056#187#1056#1109#1056#1030#1056#1029#1056#1105#1056#8470' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026)
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Top = 385.512060000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1030':')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 64.252010000000000000
          Top = 385.512060000000000000
          Width = 585.827150000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1110#1057#1026#1056#1029'.                       '#1056#1108#1056#1109#1056#1111'.')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 313.700990000000000000
          Top = 400.630180000000000000
          Width = 49.133890000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1111#1057#1026#1056#1109#1056#1111#1056#1105#1057#1027#1056#1109#1056#1112)
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 3.779530000000000000
          Top = 427.086890000000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '"____ " _______________200    '#1057#1026'.')
        end
        object Memo40: TfrxMemoView
          Left = 427.086890000000000000
          Top = 427.086890000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027'                          ___________')
        end
        object Memo41: TfrxMemoView
          Top = 472.441250000000000000
          Width = 650.079160000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo42: TfrxMemoView
          Left = 154.960730000000000000
          Top = 491.338900000000000000
          Width = 355.275820000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1116#1056#176#1056#183#1056#1030#1056#176', '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026', '#1056#1169#1056#176#1057#8218#1056#176' '#1057#8218#1056#176' '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181' '#1056#1030#1056#1105#1056#1169#1056#176#1057#8225#1057#8211' '#1056#1169 +
              #1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057#8218#1057#1107', '#1057#1039#1056#1108#1056#1105#1056#8470' '#1056#183#1056#176#1057#1027#1056#1030#1057#8211#1056#1169#1057#8225#1057#1107#1057#8221' '#1056#1109#1057#1027#1056#1109#1056#177#1057#1107' '#1056#1109#1056#1169#1056#181#1057 +
              #1026#1056#182#1057#1107#1056#1030#1056#176#1057#8225#1056#176)
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 11.338590000000000000
          Top = 517.795610000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#1105#1056#1169#1056#176#1056#1030' '#1056#1108#1056#176#1057#1027#1056#1105#1057#1026)
          ParentFont = False
        end
      end
    end
  end
  object frxDBPlatRKassa: TfrxDBDataset
    UserName = 'frxDBPlatRKassa'
    CloseDataSource = False
    DataSet = dmDataModule.quPlatRKassa
    Left = 192
    Top = 88
  end
end
