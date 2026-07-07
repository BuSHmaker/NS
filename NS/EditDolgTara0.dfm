object fmEditDolgTara: TfmEditDolgTara
  Left = 42
  Top = 46
  Width = 635
  Height = 375
  Caption = #1044#1086#1083#1075' '#1087#1086' '#1090#1072#1088#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 627
    Height = 307
    Align = alClient
    DataSource = dsDolgTaraPost
    Options = [dgEditing, dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'NameTara'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 197
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolInSaldo'
        ReadOnly = True
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPrih'
        ReadOnly = True
        Title.Caption = #1055#1088#1080#1093#1086#1076
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolRas'
        ReadOnly = True
        Title.Caption = #1056#1072#1089#1093#1086#1076
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolOplat'
        Title.Caption = #1053#1072' '#1086#1087#1083#1072#1090#1091
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolDolg'
        Title.Caption = #1044#1086#1083#1075
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072
        Width = 65
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 307
    Width = 627
    Height = 41
    Align = alBottom
    TabOrder = 1
    object Label1: TLabel
      Left = 10
      Top = 13
      Width = 66
      Height = 13
      Caption = #1057#1091#1084#1084#1072' '#1076#1086#1083#1075#1072
    end
    object bbOtchet: TBitBtn
      Left = 424
      Top = 8
      Width = 75
      Height = 25
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 0
      OnClick = bbOtchetClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0777777777777770888888888888888F077777777777
        7770888888888888888F0000000000000000FFFFFFFFFFFFFFFF0F7F7F7F7F7F
        7F70888888888888888F07F7F7F7F7F7F9F0888888888888888F0F7F7F7F7F7F
        7F708888888888888F8F0000000000000000888888888888888F3330FFFFFFFF
        03333338F3FFFF3F8F333330F0000F0F03333338F88883838F333330FFFFFFFF
        03333338F3FF3FFF8F333330F00F000003333338F883888883333330FFFF0FF0
        33333338F3FF8F3833333330F07F0F0333333338F8838F8333333330FFFF0033
        33333338FFFF8833333333300000033333333338888883333333}
      NumGlyphs = 2
    end
    object bbCancel: TBitBtn
      Left = 504
      Top = 8
      Width = 75
      Height = 25
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
      TabOrder = 1
      OnClick = bbCancelClick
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
    object bbWriteSaldo: TBitBtn
      Left = 187
      Top = 8
      Width = 113
      Height = 25
      Caption = #1042#1085#1077#1089#1090#1080' '#1072#1082#1090' '#1089#1074#1077#1088#1082#1080
      TabOrder = 2
      OnClick = bbWriteSaldoClick
    end
    object edSum: TMaskEdit
      Left = 85
      Top = 10
      Width = 95
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object bbPrintAct: TBitBtn
      Left = 320
      Top = 8
      Width = 91
      Height = 25
      Caption = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
      TabOrder = 4
      OnClick = bbPrintActClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0777777777777770888888888888888F077777777777
        7770888888888888888F0000000000000000FFFFFFFFFFFFFFFF0F7F7F7F7F7F
        7F70888888888888888F07F7F7F7F7F7F9F0888888888888888F0F7F7F7F7F7F
        7F708888888888888F8F0000000000000000888888888888888F3330FFFFFFFF
        03333338F3FFFF3F8F333330F0000F0F03333338F88883838F333330FFFFFFFF
        03333338F3FF3FFF8F333330F00F000003333338F883888883333330FFFF0FF0
        33333338F3FF8F3833333330F07F0F0333333338F8838F8333333330FFFF0033
        33333338FFFF8833333333300000033333333338888883333333}
      NumGlyphs = 2
    end
  end
  object meDateSaldo: TMaskEdit
    Left = 409
    Top = 50
    Width = 67
    Height = 21
    EditMask = '!99/99/0099;1;_'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    MaxLength = 10
    ParentFont = False
    TabOrder = 2
    Text = '  .  .    '
    Visible = False
    OnKeyDown = meDateSaldoKeyDown
  end
  object UpdateSQL1: TUpdateSQL
    Left = 136
    Top = 176
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38729.418039826400000000
    ReportOptions.LastChange = 38821.635699884260000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 320
    Top = 264
    Datasets = <
      item
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
      end
      item
        DataSet = frDBDolgTaraPostForAct
        DataSetName = 'frDBDolgTaraPostForAct'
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
      HGuides.Strings = (
        '710,55164')
      VGuides.Strings = (
        '22,67718')
      object ReportTitle1: TfrxReportTitle
        Height = 230.551330000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 264.567100000000000000
          Width = 238.110390000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1108#1057#8218
            #1057#1027#1056#1030#1056#181#1057#1026#1056#1108#1056#1105' '#1056#1030#1056#183#1056#176#1056#1105#1056#1112#1056#1029#1057#8249#1057#8230' '#1057#1026#1056#176#1057#1027#1057#8225#1056#181#1057#8218#1056#1109#1056#1030
            #1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 578.268090000000000000
          Top = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[CurDate] '#1056#1110'.')
        end
        object Memo3: TfrxMemoView
          Left = 22.677180000000000000
          Top = 75.590600000000000000
          Width = 680.315400000000000000
          Height = 64.252010000000000000
          Memo.UTF8 = (
            
              '         '#1056#1114#1057#8249' '#1056#1029#1056#1105#1056#182#1056#181' '#1056#1111#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1056#176#1056#1030#1057#8364#1056#1105#1056#181#1057#1027#1057#1039' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218 +
              #1056#181#1057#1026' [FirmName], '#1057#1027' '#1056#1109#1056#1169#1056#1029#1056#1109#1056#8470' '#1057#1027#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1057#8249
            #1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026' [PostName] '#1057#1027' '#1056#1169#1057#1026#1057#1107#1056#1110#1056#1109#1056#8470' '#1057#1027#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1057#8249', '
            
              #1057#1027#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1105#1056#187#1056#1105' '#1056#1029#1056#176#1057#1027#1057#8218#1056#1109#1057#1039#1057#8240#1056#1105#1056#8470' '#1056#176#1056#1108#1057#8218' '#1056#1030' '#1057#8218#1056#1109#1056#1112', '#1057#8225#1057#8218#1056#1109' '#1057 +
              #1027#1056#1030#1056#181#1057#1026#1056#1108#1056#1109#1056#8470' '#1056#1030#1056#183#1056#176#1056#1105#1056#1112#1056#1029#1057#8249#1057#8230' '#1057#1026#1056#176#1057#1027#1057#8225#1056#181#1057#8218#1056#1109#1056#1030' '#1056#1111#1056#1109' '#1057#1027#1056#1109#1057#1027#1057#8218#1056#1109#1057 +
              #1039#1056#1029#1056#1105#1057#1035' '
            #1056#1029#1056#176' [DateRes] '#1056#1110'., '#1057#1107#1057#1027#1057#8218#1056#176#1056#1029#1056#1109#1056#1030#1056#187#1056#181#1056#1029#1056#1109' '#1057#1027#1056#187#1056#181#1056#1169#1057#1107#1057#1035#1057#8240#1056#181#1056#181':')
        end
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Top = 139.842610000000000000
          Width = 317.480520000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1029#1056#1105#1056#181' '#1056#183#1056#176#1056#1111#1056#1105#1057#1027#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 521.575140000000000000
          Top = 139.842610000000000000
          Width = 181.417440000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[PostName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 340.157700000000000000
          Top = 139.842610000000000000
          Width = 181.417440000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 22.677180000000000000
          Top = 173.858380000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1169#1056#1109#1056#1108'-'#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 86.929190000000000000
          Top = 173.858380000000000000
          Width = 64.252010000000000000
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
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 151.181200000000000000
          Top = 173.858380000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 340.157700000000000000
          Top = 173.858380000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 430.866420000000000000
          Top = 173.858380000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 521.575140000000000000
          Top = 173.858380000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 612.283860000000000000
          Top = 173.858380000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 22.677180000000000000
          Top = 192.756030000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 170.078850000000000000
          Top = 192.756030000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DatePrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 340.157700000000000000
          Top = 192.756030000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DebetPrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 430.866420000000000000
          Top = 192.756030000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[KreditPrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 521.575140000000000000
          Top = 192.756030000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 612.283860000000000000
          Top = 192.756030000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 22.677180000000000000
          Top = 211.653680000000000000
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1116#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1056#181' '#1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181':')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 14.897650000000000000
        Top = 309.921460000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
        RowCount = 0
        object Memo21: TfrxMemoView
          Left = 22.677180000000000000
          Width = 317.480520000000000000
          Height = 14.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 340.157700000000000000
          Width = 90.708720000000000000
          Height = 14.897650000000000000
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
            
              '[IIF(<frxDBDolgTaraPost."KolInSaldo">>0,<frxDBDolgTaraPost."KolI' +
              'nSaldo">,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 430.866420000000000000
          Width = 90.708720000000000000
          Height = 14.897650000000000000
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
            
              '[IIF(<frxDBDolgTaraPost."KolInSaldo">>0,0,0-<frxDBDolgTaraPost."' +
              'KolInSaldo">)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 521.575140000000000000
          Width = 90.708720000000000000
          Height = 14.897650000000000000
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
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 612.283860000000000000
          Width = 90.708720000000000000
          Height = 14.897650000000000000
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
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 347.716760000000000000
        Width = 718.110700000000000000
        Condition = 
          '100000*<frDBDolgTaraPostForAct."TipDoc">+<frDBDolgTaraPostForAct' +
          '."Num">'
        object Memo26: TfrxMemoView
          Left = 22.677180000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."Num"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 86.929190000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."DateNakl"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 151.181200000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."Address"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 340.157700000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."SumDebet"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 430.866420000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."SumKredit"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 521.575140000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 612.283860000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 12.897650000000000000
        Top = 389.291590000000000000
        Width = 718.110700000000000000
        DataSet = frDBDolgTaraPostForAct
        DataSetName = 'frDBDolgTaraPostForAct'
        RowCount = 0
        object Memo33: TfrxMemoView
          Left = 22.677180000000000000
          Width = 317.480520000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 340.157700000000000000
          Width = 90.708720000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."KolDebet"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 430.866420000000000000
          Width = 90.708720000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."KolKredit"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 521.575140000000000000
          Width = 90.708720000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 612.283860000000000000
          Width = 90.708720000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 423.307360000000000000
        Width = 718.110700000000000000
      end
      object Footer1: TfrxFooter
        Height = 18.897650000000000000
        Top = 445.984540000000000000
        Width = 718.110700000000000000
        object Memo38: TfrxMemoView
          Left = 22.677180000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1029#1056#181#1057#8225#1056#1029#1056#1109#1056#181' '#1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181':')
          ParentFont = False
        end
      end
      object MasterData3: TfrxMasterData
        Height = 14.740157480000000000
        Top = 487.559370000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
        RowCount = 0
        object Memo39: TfrxMemoView
          Left = 22.677180000000000000
          Width = 317.480520000000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 340.157700000000000000
          Width = 90.708720000000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBDolgTaraPost."KolDolg"> > 0,<frxDBDolgTaraPost."KolDo' +
              'lg">,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 430.866420000000000000
          Width = 90.708720000000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBDolgTaraPost."KolDolg"> >0,0,0-<frxDBDolgTaraPost."Ko' +
              'lDolg">)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 521.575140000000000000
          Width = 90.708720000000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 612.283860000000000000
          Width = 90.708720000000000000
          Height = 14.740157480000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 389.291590000000000000
        Top = 563.149970000000100000
        Width = 718.110700000000000000
        object Memo44: TfrxMemoView
          Left = 22.677180000000000000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177#1056#1109#1057#1026#1056#1109#1057#8218#1057#8249':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 340.157700000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumRas]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 430.866420000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumPrih]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 521.575140000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 612.283860000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 22.677180000000000000
          Top = 18.897650000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 340.157700000000000000
          Top = 18.897650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[DebetRes]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 430.866420000000000000
          Top = 18.897650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KreditRes]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 521.575140000000000000
          Top = 18.897650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 612.283860000000000000
          Top = 18.897650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Left = 181.417440000000000000
          Top = 18.897650000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DateRes]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          Left = 22.677180000000000000
          Top = 37.795300000000000000
          Width = 680.315400000000000000
          Height = 34.015770000000000000
          Memo.UTF8 = (
            
              '        '#1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' [FirmName] '#1056#1111#1056#1109' '#1057#1027#1056#1109'c'#1057#8218#1056#1109#1057#1039#1056#1029#1056#1105#1057#1035' '#1056#1029#1056#176 +
              '  [DateRes] '#1056#1110'.'
            #1056#1169#1056#1109#1056#187#1056#1110' [FirmName1] '#1056#1111#1056#181#1057#1026#1056#181#1056#1169' [FirmName2] '#1057#1027#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1056#181#1057#8218)
        end
        object Memo56: TfrxMemoView
          Left = 22.677180000000000000
          Top = 71.811069999999970000
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[StringSumma]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 22.677180000000000000
          Top = 94.488250000000000000
          Width = 680.315400000000000000
          Height = 86.929190000000000000
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            
              '        '#1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' [PostName] '#1056#1111#1056#1109' '#1057#1027#1056#1109'c'#1057#8218#1056#1109#1057#1039#1056#1029#1056#1105#1057#1035' '#1056#1029#1056#176 +
              '  [DateRes] '#1056#1110'.'
            ' '
            
              '________________________________________________________________' +
              '___________________________'
            '  '
            
              '________________________________________________________________' +
              '___________________________')
        end
        object Memo58: TfrxMemoView
          Left = 22.677180000000000000
          Top = 181.417440000000100000
          Width = 680.315400000000000000
          Height = 52.913420000000000000
          Memo.UTF8 = (
            
              '        '#1056#8217#1057#8218#1056#1109#1057#1026#1056#1109#1056#8470' '#1057#1036#1056#1108#1056#183#1056#181#1056#1112#1056#1111#1056#187#1057#1039#1057#1026' '#1056#176#1056#1108#1057#8218#1056#176', '#1056#1111#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1056#176 +
              #1056#1029#1056#1029#1057#8249#1056#8470' '#1056#1105' '#1057#1027#1056#1108#1057#1026#1056#181#1056#1111#1056#187#1056#181#1056#1029#1056#1029#1057#8249#1056#8470' '#1056#8217#1056#176#1057#8364#1056#181#1056#8470' '#1056#1111#1056#181#1057#8225#1056#176#1057#8218#1057#1034#1057#1035', '#1056#1111 +
              #1057#1026#1056#1109#1057#1027#1056#1105#1056#1112' '#1056#1030' [Srok]-'#1056#1169#1056#1029#1056#181#1056#1030#1056#1029#1057#8249#1056#8470' '#1057#1027#1057#1026#1056#1109#1056#1108' '
            
              #1056#1030#1056#181#1057#1026#1056#1029#1057#1107#1057#8218#1057#1034' '#1056#1030' '#1056#1029#1056#176#1057#8364' '#1056#176#1056#1169#1057#1026#1056#181#1057#1027'. '#1056#1119#1056#1109' '#1056#1105#1057#1027#1057#8218#1056#181#1057#8225#1056#181#1056#1029#1056#1105#1056#1105' [La' +
              'stSrok] '#1056#1169#1056#1029#1056#181#1056#8470' '#1057#1027#1056#1109' '#1056#1169#1056#1029#1057#1039' '#1056#1111#1056#1109#1056#187#1057#1107#1057#8225#1056#181#1056#1029#1056#1105#1057#1039' '#1056#176#1056#1108#1057#8218#1056#176' '#1056#1111#1057#1026#1056#181#1057 +
              #8218#1056#181#1056#1029#1056#183#1056#1105#1056#1105' '#1056#1029#1056#181' '#1056#1111#1057#1026#1056#1105#1056#1029#1056#1105#1056#1112#1056#176#1057#1035#1057#8218#1057#1027#1057#1039' '#1056#1105
            #1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1057#1027#1057#8225#1056#1105#1057#8218#1056#176#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1111#1056#1109#1056#1169#1057#8218#1056#1030#1056#181#1057#1026#1056#182#1056#1169#1056#181#1056#1029#1056#1029#1057#8249#1056#1112'.')
        end
        object Memo59: TfrxMemoView
          Left = 22.677180000000000000
          Top = 238.110389999999900000
          Width = 325.039580000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 393.071120000000000000
          Top = 238.110390000000100000
          Width = 313.700990000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[PostName]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 22.677180000000000000
          Top = 294.803340000000100000
          Width = 347.716760000000000000
          Height = 90.708720000000000000
          Memo.UTF8 = (
            #1056#1116#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#1109#1056#1110#1056#1109' '
            #1056#1109#1057#8218#1056#1169#1056#181#1056#187#1056#176'     _______________/[DirFirmName]/'
            ' '
            #1056#8216#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026'_______________/[BuhFirmName]/'
            ' '
            '                                     '#1056#1114#1056#1119)
        end
        object Memo62: TfrxMemoView
          Left = 362.834880000000000000
          Top = 309.921460000000000000
          Width = 347.716760000000000000
          Height = 79.370130000000000000
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1026#1056#181#1056#1108#1057#8218#1056#1109#1057#1026' ____________________/_________________/'
            ' '
            #1056#8216#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026'____________________/_________________/'
            ' '
            '                                     '#1056#1114#1056#1119)
        end
      end
    end
  end
  object frxDBDolgTaraPost: TfrxDBDataset
    UserName = 'frxDBDolgTaraPost'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = spDolgTaraPost
    Left = 320
    Top = 216
  end
  object spDolgTaraPost: TStoredProc
    CachedUpdates = True
    AfterPost = spDolgTaraPostAfterPost
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgTaraPost'
    UpdateObject = UpdateSQL1
    Left = 136
    Top = 56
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
        Name = '@PostNo'
        ParamType = ptInput
      end>
    object spDolgTaraPostKolInSaldo: TBCDField
      FieldName = 'KolInSaldo'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostKolRas: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostKolPrih: TBCDField
      FieldName = 'KolPrih'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spDolgTaraPostKolDolg: TBCDField
      FieldName = 'KolDolg'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostPrice: TBCDField
      FieldName = 'Price'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 3
    end
    object spDolgTaraPostTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object spDolgTaraPostKolOplat: TBCDField
      FieldName = 'KolOplat'
      Precision = 32
      Size = 3
    end
  end
  object dsDolgTaraPost: TDataSource
    DataSet = spDolgTaraPost
    Left = 136
    Top = 112
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 240
    Top = 64
  end
  object quWriteSaldo: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into SaldoTara'
      ' (DateBegin,PostNo,TaraNo,Price,KolSaldo)'
      'values'
      ' (:DateBegin,:PostNo,:TaraNo,:Price,:KolSaldo)')
    Left = 440
    Top = 96
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TaraNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolSaldo'
        ParamType = ptUnknown
      end>
  end
  object spDolgTaraPostForAct: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgTaraPostForAct'
    Left = 328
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
        DataType = ftInteger
        Name = '@PostNo'
        ParamType = ptInput
      end>
    object spDolgTaraPostForActTipDoc: TSmallintField
      FieldName = 'TipDoc'
    end
    object spDolgTaraPostForActNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spDolgTaraPostForActNum: TStringField
      FieldName = 'Num'
      FixedChar = True
      Size = 15
    end
    object spDolgTaraPostForActDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spDolgTaraPostForActTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object spDolgTaraPostForActPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActKolDebet: TBCDField
      FieldName = 'KolDebet'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActKolKredit: TBCDField
      FieldName = 'KolKredit'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActSumDebet: TBCDField
      FieldName = 'SumDebet'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActSumKredit: TBCDField
      FieldName = 'SumKredit'
      Precision = 18
      Size = 3
    end
    object spDolgTaraPostForActNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spDolgTaraPostForActAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spDolgTaraPostForActAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
  end
  object frDBDolgTaraPostForAct: TfrxDBDataset
    UserName = 'frDBDolgTaraPostForAct'
    CloseDataSource = False
    DataSet = spDolgTaraPostForAct
    Left = 448
    Top = 216
  end
  object dsDolgTaraPostForAct: TDataSource
    DataSet = spDolgTaraPostForAct
    Left = 328
    Top = 152
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.508192002300000000
    ReportOptions.LastChange = 38729.458331898150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 384
    Top = 264
    Datasets = <
      item
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
      end
      item
        DataSet = frDBDolgTaraPostForAct
        DataSetName = 'frDBDolgTaraPostForAct'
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
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        Condition = 
          '100000*<frDBDolgTaraPostForAct."TipDoc">+<frDBDolgTaraPostForAct' +
          '."Num">'
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."Num"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 90.708720000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."DateNakl"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 154.960730000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."Address"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 343.937230000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."SumDebet"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 434.645950000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."SumKredit"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 525.354670000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 616.063390000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 60.472480000000000000
        Width = 718.110700000000000000
        DataSet = frDBDolgTaraPostForAct
        DataSetName = 'frDBDolgTaraPostForAct'
        RowCount = 0
        object Memo8: TfrxMemoView
          Left = 26.456710000000000000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 343.937230000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."KolDebet"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 434.645950000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."KolKredit"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 525.354670000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 616.063390000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 166.299320000000000000
        Width = 718.110700000000000000
        object Memo13: TfrxMemoView
          Left = 18.897650000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1029#1056#181#1057#8225#1056#1029#1056#1109#1056#181' '#1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181':')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 3.779530000000000000
        Top = 102.047310000000000000
        Width = 718.110700000000000000
      end
    end
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.508192002320000000
    ReportOptions.LastChange = 38727.508192002320000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 456
    Top = 264
    Datasets = <>
    Variables = <>
    Style = <>
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 248
    Top = 120
    object N1: TMenuItem
      Caption = #1055#1077#1088#1077#1074#1086#1076' '#1090#1072#1088#1085#1086#1075#1086' '#1076#1086#1083#1075#1072' '#1074' '#1076#1077#1085#1077#1078#1085#1099#1081
      ShortCut = 116
      OnClick = N1Click
    end
  end
  object spDolgTaraToMoney: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgTaraToMoney'
    Left = 48
    Top = 48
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
        Name = '@PostNo'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@UserNo'
        ParamType = ptInput
        Value = 0
      end>
    object spDolgTaraToMoneyNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spDolgTaraToMoneyDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spDolgTaraToMoneyNom: TIntegerField
      FieldName = 'Nom'
    end
    object spDolgTaraToMoneyTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object spDolgTaraToMoneyTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 50
    end
  end
end
