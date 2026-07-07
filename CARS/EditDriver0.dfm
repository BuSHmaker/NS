object fmEditDriver: TfmEditDriver
  Left = 249
  Top = 94
  ActiveControl = deDriverName
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1042#1086#1076#1080#1090#1077#1083#1100
  ClientHeight = 178
  ClientWidth = 372
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 372
    Height = 137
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
      Left = 88
      Top = 8
      Width = 49
      Height = 13
      Caption = #1060#1072#1084#1080#1083#1080#1103
    end
    object Label3: TLabel
      Left = 16
      Top = 48
      Width = 45
      Height = 13
      Caption = #1058#1077#1083#1077#1092#1086#1085
    end
    object Label4: TLabel
      Left = 144
      Top = 48
      Width = 31
      Height = 13
      Caption = #1040#1076#1088#1077#1089
    end
    object Label5: TLabel
      Left = 16
      Top = 88
      Width = 63
      Height = 13
      Caption = #1055#1088#1080#1084#1077#1095#1072#1085#1080#1077
    end
    object deDriverNo: TDBEdit
      Left = 16
      Top = 24
      Width = 57
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'DriverNo'
      DataSource = dmDataModule.dsDrivers
      ReadOnly = True
      TabOrder = 0
    end
    object deDriverName: TDBEdit
      Left = 88
      Top = 24
      Width = 273
      Height = 21
      AutoSelect = False
      DataField = 'DriverName'
      DataSource = dmDataModule.dsDrivers
      TabOrder = 1
    end
    object dePhone: TDBEdit
      Left = 16
      Top = 64
      Width = 121
      Height = 21
      DataField = 'Phone'
      DataSource = dmDataModule.dsDrivers
      TabOrder = 2
    end
    object deAddress: TDBEdit
      Left = 144
      Top = 64
      Width = 217
      Height = 21
      DataField = 'Address'
      DataSource = dmDataModule.dsDrivers
      TabOrder = 3
    end
    object deDescription: TDBEdit
      Left = 16
      Top = 104
      Width = 345
      Height = 21
      DataField = 'Description'
      DataSource = dmDataModule.dsDrivers
      TabOrder = 4
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 137
    Width = 372
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      372
      41)
    object bbOk: TBitBtn
      Left = 178
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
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
      Left = 266
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
