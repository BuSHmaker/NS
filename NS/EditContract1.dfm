object fmEditContract_: TfmEditContract_
  Left = 206
  Top = 132
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1044#1086#1075#1086#1074#1086#1088
  ClientHeight = 390
  ClientWidth = 332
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 332
    Height = 347
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 150
      Width = 11
      Height = 13
      Caption = #8470
    end
    object Label3: TLabel
      Left = 16
      Top = 246
      Width = 91
      Height = 13
      Caption = #1055#1077#1088#1080#1086#1076' '#1076#1077#1081#1089#1090#1074#1080#1103' '
    end
    object Label4: TLabel
      Left = 16
      Top = 198
      Width = 100
      Height = 13
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1076#1086#1075#1086#1074#1086#1088#1072
    end
    object Label5: TLabel
      Left = 16
      Top = 262
      Width = 6
      Height = 13
      Caption = #1089
    end
    object Label6: TLabel
      Left = 104
      Top = 262
      Width = 12
      Height = 13
      Caption = #1087#1086
    end
    object Label7: TLabel
      Left = 16
      Top = 12
      Width = 69
      Height = 13
      Caption = #1058#1080#1087' '#1076#1086#1075#1086#1074#1086#1088#1072
    end
    object Label1: TLabel
      Left = 16
      Top = 52
      Width = 31
      Height = 13
      Caption = #1040#1076#1088#1077#1089
    end
    object Label8: TLabel
      Left = 16
      Top = 100
      Width = 53
      Height = 13
      Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082
    end
    object deDateContract: TDBEdit
      Left = 16
      Top = 278
      Width = 73
      Height = 21
      AutoSelect = False
      DataField = 'DateContract'
      DataSource = fmEditPost.dsContracts
      TabOrder = 4
    end
    object deNameContract: TDBEdit
      Left = 16
      Top = 214
      Width = 297
      Height = 21
      DataField = 'NameContract'
      DataSource = fmEditPost.dsContracts
      TabOrder = 3
    end
    object deNomContract: TDBEdit
      Left = 16
      Top = 166
      Width = 193
      Height = 21
      AutoSelect = False
      DataField = 'NomContract'
      DataSource = fmEditPost.dsContracts
      TabOrder = 2
    end
    object deDateEndContract: TDBEdit
      Left = 104
      Top = 278
      Width = 81
      Height = 21
      AutoSelect = False
      DataField = 'DateEndContract'
      DataSource = fmEditPost.dsContracts
      TabOrder = 5
    end
    object Button1: TButton
      Left = 16
      Top = 310
      Width = 100
      Height = 25
      Caption = #1057#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1080
      TabOrder = 6
      OnClick = Button1Click
    end
    object lcNameTipContractLC: TDBLookupComboBox
      Left = 16
      Top = 28
      Width = 297
      Height = 21
      DataField = 'NameTipContractLC'
      DataSource = fmEditPost.dsContracts
      TabOrder = 0
      OnCloseUp = lcNameTipContractLCCloseUp
    end
    object lcAddressLC: TDBLookupComboBox
      Left = 16
      Top = 68
      Width = 297
      Height = 21
      DataField = 'AddressLC'
      DataSource = fmEditPost.dsContracts
      TabOrder = 1
      OnCloseUp = lcAddressLCCloseUp
    end
    object Button2: TButton
      Left = 210
      Top = 308
      Width = 102
      Height = 25
      Caption = #1058#1077#1082#1089#1090' '#1076#1086#1075#1086#1074#1086#1088#1072
      TabOrder = 7
      OnClick = Button2Click
    end
    object lcSotrudLC: TDBLookupComboBox
      Left = 16
      Top = 116
      Width = 297
      Height = 21
      DataField = 'SotrudLC'
      DataSource = fmEditPost.dsContracts
      TabOrder = 8
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 347
    Width = 332
    Height = 43
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 144
      Top = 10
      Width = 75
      Height = 25
      Caption = #1054#1050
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
      Left = 232
      Top = 10
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
