object fmEditKlassEdIzm: TfmEditKlassEdIzm
  Left = 202
  Top = 105
  Width = 429
  Height = 253
  BorderIcons = [biSystemMenu]
  Caption = #1050#1083#1072#1089#1089#1080#1092#1080#1082#1072#1090#1086#1088' '#1077#1076#1080#1085#1080#1094#1099' '#1080#1079#1084#1077#1088#1077#1085#1080#1103
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 185
    Width = 421
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 120
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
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
      Left = 208
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 421
    Height = 185
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 0
    object Label1: TLabel
      Left = 80
      Top = 24
      Width = 19
      Height = 13
      Caption = #1050#1086#1076
    end
    object Label2: TLabel
      Left = 24
      Top = 56
      Width = 76
      Height = 13
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    end
    object Label3: TLabel
      Left = 112
      Top = 88
      Width = 141
      Height = 13
      Caption = #1059#1089#1083#1086#1074#1085#1099#1077' '#1086#1073#1086#1079#1085#1072#1095#1077#1085#1080#1103
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 40
      Top = 112
      Width = 62
      Height = 13
      Caption = #1059#1082#1088#1072#1080#1085#1089#1082#1086#1077
    end
    object Label5: TLabel
      Left = 24
      Top = 144
      Width = 82
      Height = 13
      Caption = #1052#1077#1078#1076#1091#1085#1072#1088#1086#1076#1085#1086#1077
    end
    object deKlassNo: TDBEdit
      Left = 112
      Top = 16
      Width = 97
      Height = 21
      DataField = 'KlassNo'
      DataSource = dmDataModule.dsKlassEdIzm
      TabOrder = 0
    end
    object deKlassName: TDBEdit
      Left = 112
      Top = 48
      Width = 225
      Height = 21
      AutoSelect = False
      DataField = 'KlassName'
      DataSource = dmDataModule.dsKlassEdIzm
      TabOrder = 1
    end
    object deSymbolUkr: TDBEdit
      Left = 112
      Top = 104
      Width = 97
      Height = 21
      AutoSelect = False
      DataField = 'SymbolUkr'
      DataSource = dmDataModule.dsKlassEdIzm
      TabOrder = 2
    end
    object deSymbolWord: TDBEdit
      Left = 112
      Top = 136
      Width = 97
      Height = 21
      AutoSelect = False
      DataField = 'SymbolWord'
      DataSource = dmDataModule.dsKlassEdIzm
      TabOrder = 3
    end
  end
end
