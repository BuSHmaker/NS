object fmPereocenka: TfmPereocenka
  Left = 109
  Top = 195
  Width = 710
  Height = 474
  Caption = #1055#1077#1088#1077#1086#1094#1077#1085#1082#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 38
    Width = 702
    Height = 363
    Align = alClient
    DataSource = dsOstatok
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    OnCheckButton = RxDBGrid1CheckButton
    OnGetCellParams = RxDBGrid1GetCellParams
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        Title.Caption = #1050#1086#1076
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 243
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price0Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nacenka0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Title.Caption = #1053#1072#1094
        Width = 30
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price1Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nacenka1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Title.Caption = #1053#1072#1094
        Width = 30
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price2Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price3Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nacenka3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Title.Caption = #1053#1072#1094
        Width = 30
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price4Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nacenka4'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Title.Caption = #1053#1072#1094
        Width = 30
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price5Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price6Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price7Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price8Old'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LastPriceIn'
        Title.Caption = #1042#1093'. '#1094#1077#1085#1072
        Width = 55
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 401
    Width = 702
    Height = 40
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      702
      40)
    object bbOk: TBitBtn
      Left = 542
      Top = 5
      Width = 121
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1055#1077#1088#1077#1086#1094#1077#1085#1080#1090#1100
      ModalResult = 1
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
      Left = 689
      Top = 5
      Width = 93
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object ProgressBar1: TProgressBar
      Left = 20
      Top = 10
      Width = 474
      Height = 20
      Anchors = [akLeft, akRight]
      TabOrder = 2
      Visible = False
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 702
    Height = 38
    AutoSize = True
    Bands = <
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 34
        Width = 698
      end>
    object ToolBar2: TToolBar
      Left = 9
      Top = 0
      Width = 685
      Height = 34
      AutoSize = True
      ButtonHeight = 32
      ButtonWidth = 37
      Caption = 'ToolBar2'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 1
      object spOnlyOstatok: TSpeedButton
        Left = 0
        Top = 0
        Width = 37
        Height = 32
        Hint = #1058#1086#1083#1100#1082#1086' '#1090#1086#1074#1072#1088' '#1080#1084#1077#1102#1097#1080#1081#1089#1103' '#13#10'           '#1074' '#1086#1089#1090#1072#1090#1082#1072#1093
        AllowAllUp = True
        GroupIndex = 1
        Flat = True
        Glyph.Data = {
          36080000424D3608000000000000360400002800000020000000200000000100
          0800000000000004000000000000000000000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A60004040400080808000C0C0C0011111100161616001C1C1C00222222002929
          2900555555004D4D4D004242420039393900807CFF005050FF009300D600FFEC
          CC00C6D6EF00D6E7E70090A9AD000000330000006600000099000000CC000033
          00000033330000336600003399000033CC000033FF0000660000006633000066
          6600006699000066CC000066FF00009900000099330000996600009999000099
          CC000099FF0000CC000000CC330000CC660000CC990000CCCC0000CCFF0000FF
          660000FF990000FFCC00330000003300330033006600330099003300CC003300
          FF00333300003333330033336600333399003333CC003333FF00336600003366
          330033666600336699003366CC003366FF003399000033993300339966003399
          99003399CC003399FF0033CC000033CC330033CC660033CC990033CCCC0033CC
          FF0033FF330033FF660033FF990033FFCC0033FFFF0066000000660033006600
          6600660099006600CC006600FF00663300006633330066336600663399006633
          CC006633FF00666600006666330066666600666699006666CC00669900006699
          330066996600669999006699CC006699FF0066CC000066CC330066CC990066CC
          CC0066CCFF0066FF000066FF330066FF990066FFCC00CC00FF00FF00CC009999
          000099339900990099009900CC009900000099333300990066009933CC009900
          FF00996600009966330099336600996699009966CC009933FF00999933009999
          6600999999009999CC009999FF0099CC000099CC330066CC660099CC990099CC
          CC0099CCFF0099FF000099FF330099CC660099FF990099FFCC0099FFFF00CC00
          000099003300CC006600CC009900CC00CC0099330000CC333300CC336600CC33
          9900CC33CC00CC33FF00CC660000CC66330099666600CC669900CC66CC009966
          FF00CC990000CC993300CC996600CC999900CC99CC00CC99FF00CCCC0000CCCC
          3300CCCC6600CCCC9900CCCCCC00CCCCFF00CCFF0000CCFF330099FF6600CCFF
          9900CCFFCC00CCFFFF00CC003300FF006600FF009900CC330000FF333300FF33
          6600FF339900FF33CC00FF33FF00FF660000FF663300CC666600FF669900FF66
          CC00CC66FF00FF990000FF993300FF996600FF999900FF99CC00FF99FF00FFCC
          0000FFCC3300FFCC6600FFCC9900FFCCCC00FFCCFF00FFFF3300CCFF6600FFFF
          9900FFFFCC006666FF0066FF660066FFFF00FF666600FF66FF00FFFF66002100
          A5005F5F5F00777777008686860096969600CBCBCB00B2B2B200D7D7D700DDDD
          DD00E3E3E300EAEAEA00F1F1F100F8F8F800F0FBFF00A4A0A000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00EEEEEEEEEEEE
          EEEEEE0A0AEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A290A0AEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EE6D0A0A2929290A0AEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          6D6D0A0A290A0A29290A0AEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE6D
          6D6D0A0A290ABC0A0A29290A0AEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE6D6D
          6D6D0A0A290ABCBCBC0A0A4A290A0AEEEEEEEEEEEEEEEEEEEEEEEEEEEE6D6D6D
          6D6D0A0A290ABCBCF9BCBC0A0A4A4A0A0AEEEEEEEEEEEEEEEEEEEEEE6D6D6D6D
          6D6D0A0A290ABCF9F9F9BCBDBC0A0A4A4A0A0AEEEEEEEEEEEEEEEEEEEE6D6D6D
          6D6D0A0A4A0AF9F9F9F9DDC2BCBCBC0A0A4A0AEEEEEEEEEEEEEEEEEEEEEEEE6D
          6D6D0A0A290ABCFFBCF9BCBC6DBCBCFF0A4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EE6D0A0A4A0ABCBCBCBCF9BCBC6D6DBC0A4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0ABC6D6DBCF9BCBCBCBCBC0A4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0ABC6DBC6D6DF9FFBCBCBC0A4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0ABC6DFFBC6DFFBCFFBCFF0A4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0AFF6D6DFF6DBC0A0AFFFF6D4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0ABCFFBC6D6DFFDE0A0A23234A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0ABC6D6DC2FFDEC20AC3C323236DEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0AFF6DFF6D6DFFFFFF23C323312323EEEEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0ABC6DBCFF6DFFFFFFFF233838312323EEEEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0AFF6D6DFF6DFF6DFFFFFF233838312323EEEEEEEEEEEEEEEEEEEE
          EEEE0A0A4A0AFFFFFF6D6DFFFF6D6DFF0A233838312323EEEEEEEEEEEEEEEEEE
          EEEE0A0A6D0AFFFFFFFFFFFFFFFFFFFF0A4A233838312121EEEEEEEEEEEEEEEE
          EEEE0A0A4A0A0AFF0A0AFFFFFFFFFFFF0A4A0A234EFAFA1E1EEEEEEEEEEEEEEE
          EEEE0A0A0A6D6D0A0AED0A0AFFFFFFFF0A4A0AEE21341EF91E1EEEEEEEEEEEEE
          EEEEEE0A0A0A0A6D0AEDEDED0A0AFFFF0A4A0AEEEE1E1EF9F91EEEEEEEEEEEEE
          EEEEEEEEEE0A0A0A0ABCBCEDED6D0AFF0A4A0AEEEEEE1E1E1EEEEEEEEEEEEEEE
          EEEEEEEEEEEEEE0A6D0A6DBCBC0A0AFF0A4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEE0A6D0ABC6D0A726E0A0A4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEE0A6D0AFFFF0A0A0A726E4A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEE0A0A6D0A0A0A0A0A0A0A720AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEE0A0AEEEEEEEE0A0A0A0AEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE}
        ParentShowHint = False
        ShowHint = True
        OnClick = spOnlyOstatokClick
      end
      object spLastPrihod: TSpeedButton
        Left = 37
        Top = 0
        Width = 37
        Height = 32
        Hint = #1055#1086#1089#1083#1077#1076#1085#1080#1077' '#1087#1086#1089#1090#1091#1087#1083#1077#1085#1080#1103
        Flat = True
        Glyph.Data = {
          360D0000424D360D000000000000360400002800000030000000300000000100
          0800000000000009000000000000000000000001000000010000000000000000
          80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
          A60004040400080808000C0C0C0011111100161616001C1C1C00222222002929
          2900555555004D4D4D004242420039393900807CFF005050FF009300D600FFEC
          CC00C6D6EF00D6E7E70090A9AD000000330000006600000099000000CC000033
          00000033330000336600003399000033CC000033FF0000660000006633000066
          6600006699000066CC000066FF00009900000099330000996600009999000099
          CC000099FF0000CC000000CC330000CC660000CC990000CCCC0000CCFF0000FF
          660000FF990000FFCC00330000003300330033006600330099003300CC003300
          FF00333300003333330033336600333399003333CC003333FF00336600003366
          330033666600336699003366CC003366FF003399000033993300339966003399
          99003399CC003399FF0033CC000033CC330033CC660033CC990033CCCC0033CC
          FF0033FF330033FF660033FF990033FFCC0033FFFF0066000000660033006600
          6600660099006600CC006600FF00663300006633330066336600663399006633
          CC006633FF00666600006666330066666600666699006666CC00669900006699
          330066996600669999006699CC006699FF0066CC000066CC330066CC990066CC
          CC0066CCFF0066FF000066FF330066FF990066FFCC00CC00FF00FF00CC009999
          000099339900990099009900CC009900000099333300990066009933CC009900
          FF00996600009966330099336600996699009966CC009933FF00999933009999
          6600999999009999CC009999FF0099CC000099CC330066CC660099CC990099CC
          CC0099CCFF0099FF000099FF330099CC660099FF990099FFCC0099FFFF00CC00
          000099003300CC006600CC009900CC00CC0099330000CC333300CC336600CC33
          9900CC33CC00CC33FF00CC660000CC66330099666600CC669900CC66CC009966
          FF00CC990000CC993300CC996600CC999900CC99CC00CC99FF00CCCC0000CCCC
          3300CCCC6600CCCC9900CCCCCC00CCCCFF00CCFF0000CCFF330099FF6600CCFF
          9900CCFFCC00CCFFFF00CC003300FF006600FF009900CC330000FF333300FF33
          6600FF339900FF33CC00FF33FF00FF660000FF663300CC666600FF669900FF66
          CC00CC66FF00FF990000FF993300FF996600FF999900FF99CC00FF99FF00FFCC
          0000FFCC3300FFCC6600FFCC9900FFCCCC00FFCCFF00FFFF3300CCFF6600FFFF
          9900FFFFCC006666FF0066FF660066FFFF00FF666600FF66FF00FFFF66002100
          A5005F5F5F00777777008686860096969600CBCBCB00B2B2B200D7D7D700DDDD
          DD00E3E3E300EAEAEA00F1F1F100F8F8F800F0FBFF00A4A0A000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00EEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF80000000000000000000000000000
          0000000000000000EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807070707070707070707070707070707070707070700EEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF0700EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0700EEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF0700EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFEEEEEEEEEEEEEEEEEEEEEEEEEEFFFFFF0700EEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFEDEDEDEDEDEDEDEDEDED
          EDEDEDFFFFFF0700EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0700EEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFF8000000000000000000EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFEEEEEEEEEEEEEEEEEEEEEEEEEEFFF838FB38FB38FB38FB00EEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFEDEDEDEDEDEDEDEDEDED
          EDEDEEFFF8FB38FB38FB38FB3800EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF838FB38FB38FB38FB00EEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFF8FB38FB38FB38FB3800EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFEEEEEEEEEEEEEEEEEEEEEEEEEEFFF838FB38FB38FB38FB00EEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFEDEDEDEDEDEDEDEDEDED
          EDEDEEFFF8FB38FB38FB38FB3800EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8F8F8F8F8F8F8F8EEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFF8EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFEEEEEEEEEEEEEEEEEEEEEEEEEEFFFFFFFFF8EEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFEDEDEDEDEDEDEDEDEDED
          EDEDEEFF000000000000000000EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEC38FB38FB38FB3800EEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFF8F8F8ECFB38FB38FB38FBF8EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFFFFFFFFFFFFFFFFFFFFFFF07FFFFEC38FB38FB38FB383800EEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF807FFFFFFFFFFFFFFFFFFFFFFFFFF
          FF07FFFFFFEC38FB38FB38FB3838F8F8EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF807FFFFFFFFFFFFFFFFFFFFFFFFFFFF07FFFF07EC3838FB38FB38FB383838
          F8EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF80707070707070707070707070707
          07070707EEEEEC3838FB38FB38FB38FB38F8EEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEF8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8F8EEEEEEEEEEECEC38FB38FB38FB38
          FB38F8EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEC38FB38FB38FB3838F8EEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEC38FB38FB38
          FB3838EBEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEC38FB38FB38FB38EBEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEECECEEEEEEEEEEECFB38FB38
          FB38FBEBEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE38
          38FB38FB38ECEEEEEEEEEEEC38FB38FB38FB38EBEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE38FB38FB38FBECEEEEEEEEEEECFB38FB38
          FB38FBEBEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE38
          38FB38FB3838ECEEEEEEEEEC38FB38FB38FB38EBEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEFB38FB38FB3838ECECECEC38FB38FB38
          FB3838EBEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          38FB38FB38FB38FB38FB38FB38FB38FB38FBEBEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE38FB38FB38FB38FB38FB38FB38FB38
          FB38EBEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEE38FB38FB38FB38FB38FB38FB38FB38EDEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE38FB38FB38FB38FB38FB38FB38
          EDEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEE3838FB38FB38FB3838EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE}
        ParentShowHint = False
        ShowHint = True
        OnClick = spLastPrihodClick
      end
      object ToolButton2: TToolButton
        Left = 74
        Top = 0
        Action = acShowSurPrice
        ParentShowHint = False
        ShowHint = True
      end
    end
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 8
      Height = 2
      Align = alNone
      AutoSize = True
      ButtonHeight = 32
      ButtonWidth = 36
      Caption = 'ToolBar1'
      Flat = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
    end
  end
  object quOstatok: TRxQuery
    CachedUpdates = True
    OnCalcFields = quOstatokCalcFields
    DatabaseName = 'Base'
    Filter = 'Kol>0'
    SQL.Strings = (
      'select Tovar.TovarNo,'
      '       Tovar.AvgPriceIn,Tovar.NameTovar,'
      '       Tovar.LastPriceIn,'
      '       Tovar.Price0 Price0Old,Tovar.Price0 Price0New,'
      '       Tovar.Price1 Price1Old,Tovar.Price1 Price1New,'
      '       Tovar.Price2 Price2Old,Tovar.Price2 Price2New,'
      '       Tovar.Price3 Price3Old,Tovar.Price3 Price3New,'
      '       Tovar.Price4 Price4Old,Tovar.Price4 Price4New,'
      '       Tovar.Price5 Price5Old,Tovar.Price5 Price5New,'
      '       Tovar.Price6 Price6Old,Tovar.Price6 Price6New,'
      '       Tovar.Price7 Price7Old,Tovar.Price7 Price7New,'
      '       Tovar.Price8 Price8Old,Tovar.Price8 Price8New,'
      '       Tovar.Price9 Price9Old,Tovar.Price9 Price9New,'
      '       Tovar.Price10 Price10Old,Tovar.Price10 Price10New,'
      '       Tovar.Price11 Price11Old,Tovar.Price11 Price11New,'
      '       Tovar.Price12 Price12Old,Tovar.Price12 Price12New,'
      '       Tovar.Price13 Price13Old,Tovar.Price13 Price13New,'
      '       Tovar.Price14 Price14Old,Tovar.Price14 Price14New,'
      '       Tovar.Price15 Price15Old,Tovar.Price15 Price15New,'
      '       Tovar.Price16 Price16Old,Tovar.Price16 Price16New,'
      '       '
      
        '       Tovar.SurPrice0 SurPrice0Old,Tovar.SurPrice0 SurPrice0New' +
        ','
      
        '       Tovar.SurPrice1 SurPrice1Old,Tovar.SurPrice1 SurPrice1New' +
        ','
      
        '       Tovar.SurPrice2 SurPrice2Old,Tovar.SurPrice2 SurPrice2New' +
        ','
      
        '       Tovar.SurPrice3 SurPrice3Old,Tovar.SurPrice3 SurPrice3New' +
        ','
      
        '       Tovar.SurPrice4 SurPrice4Old,Tovar.SurPrice4 SurPrice4New' +
        ','
      
        '       Tovar.SurPrice5 SurPrice5Old,Tovar.SurPrice5 SurPrice5New' +
        ','
      
        '       Tovar.SurPrice6 SurPrice6Old,Tovar.SurPrice6 SurPrice6New' +
        ','
      
        '       Tovar.SurPrice7 SurPrice7Old,Tovar.SurPrice7 SurPrice7New' +
        ','
      
        '       Tovar.SurPrice8 SurPrice8Old,Tovar.SurPrice8 SurPrice8New' +
        ','
      
        '       Tovar.SurPrice9 SurPrice9Old,Tovar.SurPrice9 SurPrice9New' +
        ','
      
        '       Tovar.SurPrice10 SurPrice10Old,Tovar.SurPrice10 SurPrice1' +
        '0New,'
      
        '       Tovar.SurPrice11 SurPrice11Old,Tovar.SurPrice11 SurPrice1' +
        '1New,'
      
        '       Tovar.SurPrice12 SurPrice12Old,Tovar.SurPrice12 SurPrice1' +
        '2New,'
      
        '       Tovar.SurPrice13 SurPrice13Old,Tovar.SurPrice13 SurPrice1' +
        '3New,'
      
        '       Tovar.SurPrice14 SurPrice14Old,Tovar.SurPrice14 SurPrice1' +
        '4New,'
      
        '       Tovar.SurPrice15 SurPrice15Old,Tovar.SurPrice15 SurPrice1' +
        '5New,'
      
        '       Tovar.SurPrice16 SurPrice16Old,Tovar.SurPrice16 SurPrice1' +
        '6New,'
      ''
      ''
      
        '       /*cast(((Price3/Price0)-1)*100 as decimal(10,2)) Percent3' +
        ','
      
        '         cast(((Price4/Price0)-1)*100 as decimal(10,2)) Percent4' +
        ','
      
        '         cast(((Price5/Price0)-1)*100 as decimal(10,2)) Percent5' +
        ',*/'
      
        '       Tovar.Percent0,Tovar.Percent1,Tovar.Percent2,Tovar.Percen' +
        't3,Tovar.Percent4,Tovar.Percent5,'
      
        '       Tovar.Percent6,Tovar.Percent7,Tovar.Percent8,Tovar.Percen' +
        't9,Tovar.Percent10,'
      
        '       Tovar.Percent11,Tovar.Percent12,Tovar.Percent13, Tovar.Pe' +
        'rcent14, Tovar.Percent15,Tovar.Percent16,'
      
        '       (SELECT SUM(Ostatok.Kol) FROM Ostatok WHERE Ostatok.Tovar' +
        'No=Tovar.TovarNo) Kol,'
      '       Tovar.Tip,Company.CompanyName, TipNDS.TipNDSValue'
      
        'from Tovar left outer join Company on (Tovar.CompanyNo=Company.C' +
        'ompanyNo) '
      
        '                  left outer join TipNDS   on (Tovar.TipNDS = Ti' +
        'pNDS.TipNDS)'
      'where (%_where)'
      'order by %_order'
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Tovar.NameTovar'
      end>
    Left = 80
    Top = 80
    object quOstatokTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quOstatokNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 30
    end
    object quOstatokNacenka0: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Nacenka0'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object quOstatokNacenka1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Nacenka1'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object quOstatokNacenka2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Nacenka2'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object quOstatokNacenka3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Nacenka3'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object quOstatokPrice0Old: TBCDField
      FieldName = 'Price0Old'
      Origin = 'BASE.Ostatok.Price'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice1Old: TBCDField
      FieldName = 'Price1Old'
      Origin = 'BASE.Ostatok.Price1'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice2Old: TBCDField
      FieldName = 'Price2Old'
      Origin = 'BASE.Ostatok.Price2'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice3Old: TBCDField
      FieldName = 'Price3Old'
      Origin = 'BASE.Ostatok.Price3'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice0New: TBCDField
      FieldName = 'Price0New'
      Origin = 'BASE.Ostatok.Price0'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice1New: TBCDField
      FieldName = 'Price1New'
      Origin = 'BASE.Ostatok.Price1'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice2New: TBCDField
      FieldName = 'Price2New'
      Origin = 'BASE.Ostatok.Price2'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice3New: TBCDField
      FieldName = 'Price3New'
      Origin = 'BASE.Ostatok.Price3'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokAvgPriceIn: TBCDField
      FieldName = 'AvgPriceIn'
      Origin = 'BASE.Ostatok.AvgPriceIn'
      DisplayFormat = '0.00##'
      Precision = 18
    end
    object quOstatokPercent1: TBCDField
      FieldName = 'Percent1'
      Origin = 'BASE.Ostatok.Percent1'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPercent0: TBCDField
      FieldName = 'Percent0'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent2: TBCDField
      FieldName = 'Percent2'
      Origin = 'BASE.Ostatok.Percent2'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPercent3: TBCDField
      FieldName = 'Percent3'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent4: TBCDField
      FieldName = 'Percent4'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent5: TBCDField
      FieldName = 'Percent5'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent6: TBCDField
      FieldName = 'Percent6'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPercent7: TBCDField
      FieldName = 'Percent7'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent8: TBCDField
      FieldName = 'Percent8'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent9: TBCDField
      FieldName = 'Percent9'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent10: TBCDField
      FieldName = 'Percent10'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent11: TBCDField
      FieldName = 'Percent11'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent12: TBCDField
      FieldName = 'Percent12'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent13: TBCDField
      FieldName = 'Percent13'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokLastPriceIn: TBCDField
      FieldName = 'LastPriceIn'
      Origin = 'BASE.Ostatok.LastPriceIn'
      DisplayFormat = '0.00##'
      Precision = 18
    end
    object quOstatokPrice4Old: TBCDField
      FieldName = 'Price4Old'
      Origin = 'BASE.Ostatok.Price4'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice4New: TBCDField
      FieldName = 'Price4New'
      Origin = 'BASE.Ostatok.Price4'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice5Old: TBCDField
      FieldName = 'Price5Old'
      Origin = 'BASE.Ostatok.Price5'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice5New: TBCDField
      FieldName = 'Price5New'
      Origin = 'BASE.Ostatok.Price5'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokNacenka4: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Nacenka4'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object quOstatokNacenka5: TFloatField
      DisplayLabel = 'Nacenka4'
      FieldKind = fkCalculated
      FieldName = 'Nacenka5'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object quOstatokPrice6Old: TBCDField
      FieldName = 'Price6Old'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice6New: TBCDField
      FieldName = 'Price6New'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice1Old: TBCDField
      FieldName = 'SurPrice1Old'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice1New: TBCDField
      FieldName = 'SurPrice1New'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice2Old: TBCDField
      FieldName = 'SurPrice2Old'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice2New: TBCDField
      FieldName = 'SurPrice2New'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice3Old: TBCDField
      FieldName = 'SurPrice3Old'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice3New: TBCDField
      FieldName = 'SurPrice3New'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice4Old: TBCDField
      FieldName = 'SurPrice4Old'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice4New: TBCDField
      FieldName = 'SurPrice4New'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice5Old: TBCDField
      FieldName = 'SurPrice5Old'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice5New: TBCDField
      FieldName = 'SurPrice5New'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice6Old: TBCDField
      FieldName = 'SurPrice6Old'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice6New: TBCDField
      FieldName = 'SurPrice6New'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 2
    end
    object quOstatokNacenka6: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka6'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokPrice7Old: TBCDField
      FieldName = 'Price7Old'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice7New: TBCDField
      FieldName = 'Price7New'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice8Old: TBCDField
      FieldName = 'Price8Old'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice8New: TBCDField
      FieldName = 'Price8New'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice7Old: TBCDField
      FieldName = 'SurPrice7Old'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice7New: TBCDField
      FieldName = 'SurPrice7New'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice8Old: TBCDField
      FieldName = 'SurPrice8Old'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokSurPrice8New: TBCDField
      FieldName = 'SurPrice8New'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOstatokKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quOstatokTip: TSmallintField
      FieldName = 'Tip'
    end
    object quOstatokCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quOstatokPrice9Old: TBCDField
      FieldName = 'Price9Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice9New: TBCDField
      FieldName = 'Price9New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice10Old: TBCDField
      FieldName = 'Price10Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice10New: TBCDField
      FieldName = 'Price10New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice11Old: TBCDField
      FieldName = 'Price11Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice11New: TBCDField
      FieldName = 'Price11New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice12Old: TBCDField
      FieldName = 'Price12Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice12New: TBCDField
      FieldName = 'Price12New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice13Old: TBCDField
      FieldName = 'Price13Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice13New: TBCDField
      FieldName = 'Price13New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice9Old: TBCDField
      FieldName = 'SurPrice9Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice9New: TBCDField
      FieldName = 'SurPrice9New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice10Old: TBCDField
      FieldName = 'SurPrice10Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice10New: TBCDField
      FieldName = 'SurPrice10New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice11Old: TBCDField
      FieldName = 'SurPrice11Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice11New: TBCDField
      FieldName = 'SurPrice11New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice12Old: TBCDField
      FieldName = 'SurPrice12Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice12New: TBCDField
      FieldName = 'SurPrice12New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice13Old: TBCDField
      FieldName = 'SurPrice13Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice13New: TBCDField
      FieldName = 'SurPrice13New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokNacenka7: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka7'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokNacenka8: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka8'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokNacenka9: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka9'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokNacenka10: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka10'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokNacenka11: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka11'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokNacenka12: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka12'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokNacenka13: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka13'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokSurPrice0Old: TBCDField
      FieldName = 'SurPrice0Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice0New: TBCDField
      FieldName = 'SurPrice0New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice14Old: TBCDField
      FieldName = 'Price14Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice14New: TBCDField
      FieldName = 'Price14New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice14Old: TBCDField
      FieldName = 'SurPrice14Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice14New: TBCDField
      FieldName = 'SurPrice14New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent14: TBCDField
      FieldName = 'Percent14'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokNacenka14: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka14'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quOstatokTipNDSValue: TBCDField
      FieldName = 'TipNDSValue'
      Precision = 5
      Size = 2
    end
    object quOstatokPrice15Old: TBCDField
      FieldName = 'Price15Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice15New: TBCDField
      FieldName = 'Price15New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice15Old: TBCDField
      FieldName = 'SurPrice15Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice15New: TBCDField
      FieldName = 'SurPrice15New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent15: TBCDField
      FieldName = 'Percent15'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokNacenka15: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka15'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object quOstatokPrice16Old: TBCDField
      FieldName = 'Price16Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice16New: TBCDField
      FieldName = 'Price16New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice16Old: TBCDField
      FieldName = 'SurPrice16Old'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice16New: TBCDField
      FieldName = 'SurPrice16New'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokPercent16: TBCDField
      FieldName = 'Percent16'
      OnChange = quOstatokPercent0Change
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokNacenka16: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka16'
      DisplayFormat = '0.00'
      Size = 0
      Calculated = True
    end
  end
  object dsOstatok: TDataSource
    DataSet = quOstatok
    Left = 80
    Top = 136
  end
  object UpdateSQL1: TUpdateSQL
    Left = 80
    Top = 192
  end
  object quUpdateOstatok: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'update Tovar set'
      ' Price0=:Price0,'
      ' Price1=:Price1,'
      ' Price2=:Price2,'
      ' Price3=:Price3,'
      ' Price4=:Price4,'
      ' Price5=:Price5,'
      ' Price6=:Price6,'
      ' Price7=:Price7,'
      ' Price8=:Price8,'
      ' Price9=:Price9,'
      ' Price10=:Price10,'
      ' Price11=:Price11,'
      ' Price12=:Price12,'
      ' Price13=:Price13,'
      ' Price14=:Price14,'
      ' Price15=:Price15,'
      ' Price16=:Price16,'
      ''
      ' SurPrice0=:SurPrice0,'
      ' SurPrice1=:SurPrice1,'
      ' SurPrice2=:SurPrice2,'
      ' SurPrice3=:SurPrice3,'
      ' SurPrice4=:SurPrice4,'
      ' SurPrice5=:SurPrice5,'
      ' SurPrice6=:SurPrice6,'
      ' SurPrice7=:SurPrice7,'
      ' SurPrice8=:SurPrice8,'
      ' SurPrice9=:SurPrice9,'
      ' SurPrice10=:SurPrice10,'
      ' SurPrice11=:SurPrice11,'
      ' SurPrice12=:SurPrice12,'
      ' SurPrice13=:SurPrice13,'
      ' SurPrice14=:SurPrice14,'
      ' SurPrice15=:SurPrice15,'
      ' SurPrice16=:SurPrice16,'
      ''
      ' Percent0=:Percent0,'
      ' Percent1=:Percent1,'
      ' Percent2=:Percent2,'
      ' Percent3=:Percent3,'
      ' Percent4=:Percent4,'
      ' Percent5=:Percent5,'
      ' Percent6=:Percent6,'
      ' Percent7=:Percent7,'
      ' Percent8=:Percent8,'
      ' Percent9=:Percent9,'
      ' Percent10=:Percent10,'
      ' Percent11=:Percent11,'
      ' Percent12=:Percent12,'
      ' Percent13=:Percent13,'
      ' Percent14=:Percent14,'
      ' Percent15=:Percent15,'
      ' Percent16=:Percent16'
      ''
      ''
      'where (TovarNo=:TovarNo)'
      ''
      ''
      ''
      '')
    Left = 192
    Top = 248
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Price0'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price1'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price2'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price3'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price4'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price5'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price6'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price7'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price8'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price9'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price10'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price11'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price12'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price13'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price14'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price15'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price16'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice0'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice1'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice2'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice3'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice4'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice5'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice6'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice7'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice8'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice9'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice10'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice11'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice12'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice13'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice14'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice15'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice16'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent0'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent1'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent2'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent3'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent4'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent5'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent6'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent7'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent8'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent9'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent10'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent11'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent12'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent13'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent14'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent15'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Percent16'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end>
  end
  object quInsertPereocenka: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into Pereocenka'
      ' (DatePereocen,TovarNo,Kol,'
      
        '  PriceOld,Price1Old,Price2Old,Price3Old,Price4Old,Price5Old,Pri' +
        'ce6Old,Price7Old,Price8Old,Price9Old,Price10Old,Price11Old,Price' +
        '12Old,Price13Old,Price14Old,Price15Old,Price16Old,'
      
        '  PriceNew,Price1New,Price2New,Price3New,Price4New,Price5New,Pri' +
        'ce6New,Price7New,Price8New,Price9New,Price10New,Price11New,Price' +
        '12New,Price13New,Price14New,Price15New,Price16New,'
      
        '  SurPriceOld,SurPrice1Old,SurPrice2Old,SurPrice3Old,SurPrice4Ol' +
        'd,SurPrice5Old,SurPrice6Old,SurPrice7Old,SurPrice8Old,SurPrice9O' +
        'ld,SurPrice10Old,SurPrice11Old,SurPrice12Old,SurPrice13Old,SurPr' +
        'ice14Old,SurPrice15Old,SurPrice16Old,'
      
        '  SurPriceNew,SurPrice1New,SurPrice2New,SurPrice3New,SurPrice4Ne' +
        'w,SurPrice5New,SurPrice6New,SurPrice7New,SurPrice8New,SurPrice9N' +
        'ew,SurPrice10New,SurPrice11New,SurPrice12New,SurPrice13New,SurPr' +
        'ice14New,SurPrice15New,SurPrice16New,'
      '  UserNo)'
      'values'
      ' (:DatePereocen,:TovarNo,:Kol,'
      
        '  :Price0Old,:Price1Old,:Price2Old,:Price3Old,:Price4Old,:Price5' +
        'Old,:Price6Old,:Price7Old,:Price8Old,:Price9Old,:Price10Old,:Pri' +
        'ce11Old,:Price12Old,:Price13Old,:Price14Old,:Price15Old,:Price16' +
        'Old,'
      
        '  :Price0New,:Price1New,:Price2New,:Price3New,:Price4New,:Price5' +
        'New,:Price6New,:Price7New,:Price8New,:Price9New,:Price10New,:Pri' +
        'ce11New,:Price12New,:Price13New,:Price14New,:Price15New,:Price16' +
        'New,'
      
        '  :SurPrice0Old,:SurPrice1Old,:SurPrice2Old,:SurPrice3Old,:SurPr' +
        'ice4Old,:SurPrice5Old,:SurPrice6Old,:SurPrice7Old,:SurPrice8Old,' +
        ':SurPrice9Old,:SurPrice10Old,:SurPrice11Old,:SurPrice12Old,:SurP' +
        'rice13Old,:SurPrice14Old,:SurPrice15Old,:SurPrice16Old,'
      
        '  :SurPrice0New,:SurPrice1New,:SurPrice2New,:SurPrice3New,:SurPr' +
        'ice4New,:SurPrice5New,:SurPrice6New,:SurPrice7New,:SurPrice8New,' +
        ':SurPrice9New,:SurPrice10New,:SurPrice11New,:SurPrice12New,:SurP' +
        'rice13New,:SurPrice14New,:SurPrice15New,:SurPrice16New,'
      '  :UserNo)'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 304
    Top = 248
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DatePereocen'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Kol'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price0Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price1Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price2Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price3Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price4Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price5Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price6Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price7Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price8Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price9Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price10Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price11Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price12Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price13Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price14Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price15Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price16Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price0New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price1New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price2New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price3New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price4New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price5New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price6New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price7New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price8New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price9New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price10New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price11New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price12New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price13New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price14New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price15New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price16New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice0Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice1Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice2Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice3Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice4Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice5Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice6Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice7Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice8Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice9Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice10Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice11Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice12Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice13Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice14Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice15Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice16Old'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice0New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice1New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice2New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice3New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice4New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice5New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice6New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice7New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice8New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice9New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice10New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice11New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice12New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice13New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice14New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice15New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice16New'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'UserNo'
        ParamType = ptUnknown
      end>
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 408
    Top = 96
  end
  object FormStorage1: TFormStorage
    UseRegistry = True
    StoredProps.Strings = (
      'RxDBGrid1.Columns'
      'acShowSurPrice.Checked')
    StoredValues = <>
    Left = 304
    Top = 96
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 520
    Top = 96
    object acShowSurPrice: TAction
      Caption = #1055#1086#1082#1072#1079#1099#1074#1072#1090#1100' :) '#1094#1077#1085#1099
      Hint = #1055#1086#1082#1072#1079#1099#1074#1072#1090#1100' :) '#1094#1077#1085#1099
      ImageIndex = 18
      OnExecute = acShowSurPriceExecute
    end
  end
end
