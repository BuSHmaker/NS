object fmEditPereocenka: TfmEditPereocenka
  Left = 380
  Top = 80
  AutoSize = True
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1055#1077#1088#1077#1086#1094#1077#1085#1082#1072
  ClientHeight = 702
  ClientWidth = 655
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
    Top = 0
    Width = 655
    Height = 672
    Align = alClient
    AutoSize = True
    BorderWidth = 5
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 8
      Width = 76
      Height = 13
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    end
    object Label6: TLabel
      Left = 296
      Top = 48
      Width = 11
      Height = 13
      Caption = '% '
    end
    object Label8: TLabel
      Left = 544
      Top = 48
      Width = 41
      Height = 13
      Caption = #1062#1077#1085#1072' 8-)'
    end
    object Label9: TLabel
      Left = 368
      Top = 48
      Width = 44
      Height = 13
      Caption = #1053#1072#1094#1077#1085#1082#1072
    end
    object Label10: TLabel
      Left = 368
      Top = 8
      Width = 42
      Height = 13
      Caption = #1042#1093'. '#1094#1077#1085#1072
    end
    object Bevel1: TBevel
      Left = 24
      Top = 190
      Width = 505
      Height = 3
      Shape = bsTopLine
    end
    object Bevel2: TBevel
      Left = 24
      Top = 302
      Width = 505
      Height = 3
      Shape = bsTopLine
    end
    object Label15: TLabel
      Left = 448
      Top = 48
      Width = 74
      Height = 13
      Caption = #1062#1077#1085#1072' '#1073#1077#1079' '#1053#1044#1057
    end
    object deNameTovar: TDBEdit
      Left = 24
      Top = 24
      Width = 329
      Height = 24
      TabStop = False
      Color = clBtnFace
      DataField = 'NameTovar'
      DataSource = fmPereocenka.dsOstatok
      ReadOnly = True
      TabOrder = 0
    end
    object deLastPriceIn: TDBEdit
      Left = 368
      Top = 24
      Width = 49
      Height = 24
      TabStop = False
      Color = clBtnFace
      DataField = 'LastPriceIn'
      DataSource = fmPereocenka.dsOstatok
      ReadOnly = True
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 672
    Width = 655
    Height = 30
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      655
      30)
    object bbOk: TBitBtn
      Left = 460
      Top = 1
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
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
      Left = 556
      Top = 1
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
