object fmEditSotrud: TfmEditSotrud
  Left = 491
  Top = 168
  ActiveControl = deSotrudName
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082
  ClientHeight = 257
  ClientWidth = 317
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
    Width = 317
    Height = 217
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 19
      Height = 13
      Caption = #1050#1086#1076
    end
    object Label2: TLabel
      Left = 80
      Top = 8
      Width = 49
      Height = 13
      Caption = #1060#1072#1084#1080#1083#1080#1103
    end
    object Label3: TLabel
      Left = 16
      Top = 48
      Width = 35
      Height = 13
      Caption = #1043#1088#1091#1087#1087#1072
    end
    object Label4: TLabel
      Left = 14
      Top = 117
      Width = 53
      Height = 13
      Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 16
      Top = 168
      Width = 125
      Height = 13
      Caption = #1055#1072#1088#1086#1083#1100' '#1076#1083#1103' '#1084#1086#1073'. '#1091#1089#1090#1088'-'#1074#1072
    end
    object Label6: TLabel
      Left = 168
      Top = 168
      Width = 45
      Height = 13
      Caption = #1058#1077#1083#1077#1092#1086#1085
    end
    object deSotrudNo: TDBEdit
      Left = 16
      Top = 24
      Width = 49
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'SotrudNo'
      DataSource = fmSotrud.dsSotrud
      ReadOnly = True
      TabOrder = 0
    end
    object deSotrudName: TDBEdit
      Left = 80
      Top = 24
      Width = 217
      Height = 21
      AutoSelect = False
      DataField = 'SotrudName'
      DataSource = fmSotrud.dsSotrud
      TabOrder = 1
    end
    object cbNotWork: TDBCheckBox
      Left = 176
      Top = 64
      Width = 97
      Height = 17
      Caption = #1059#1074#1086#1083#1077#1085
      DataField = 'NotWork'
      DataSource = fmSotrud.dsSotrud
      TabOrder = 3
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object lcGroupSotrudName: TDBLookupComboBox
      Left = 16
      Top = 64
      Width = 145
      Height = 21
      DataField = 'GroupSotrudName'
      DataSource = fmSotrud.dsSotrud
      TabOrder = 2
      OnKeyDown = lcGroupSotrudNameKeyDown
    end
    object DBCheckBox1: TDBCheckBox
      Left = 16
      Top = 93
      Width = 161
      Height = 17
      Caption = #1053#1077' '#1087#1086#1082#1072#1079#1099#1074#1072#1090#1100' '#1074' '#1086#1090#1095#1077#1090#1072#1093
      DataField = 'NotShowInReports'
      DataSource = fmSotrud.dsSotrud
      TabOrder = 4
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object ComboEdit1: TComboEdit
      Left = 15
      Top = 137
      Width = 280
      Height = 20
      DirectInput = False
      ButtonWidth = 17
      NumGlyphs = 1
      TabOrder = 5
      OnButtonClick = ComboEdit1ButtonClick
      OnKeyDown = ComboEdit1KeyDown
    end
    object deMdPassword: TDBEdit
      Left = 16
      Top = 184
      Width = 129
      Height = 21
      AutoSelect = False
      DataField = 'MdPassword'
      DataSource = fmSotrud.dsSotrud
      TabOrder = 6
    end
    object dePhone: TDBEdit
      Left = 168
      Top = 184
      Width = 129
      Height = 21
      AutoSelect = False
      DataField = 'Phone'
      DataSource = fmSotrud.dsSotrud
      TabOrder = 7
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 217
    Width = 317
    Height = 40
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 136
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
      Left = 224
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
