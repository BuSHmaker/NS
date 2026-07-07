object fmEditCompanyGroup: TfmEditCompanyGroup
  Left = 128
  Top = 266
  ActiveControl = deCompanyGroupName
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1043#1088#1091#1087#1087#1072
  ClientHeight = 127
  ClientWidth = 391
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 76
    Width = 391
    Height = 51
    Align = alBottom
    TabOrder = 0
    object bbCancel: TBitBtn
      Left = 256
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbOk: TBitBtn
      Left = 148
      Top = 10
      Width = 92
      Height = 31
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 391
    Height = 76
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 1
    TabStop = True
    object Label1: TLabel
      Left = 20
      Top = 10
      Width = 25
      Height = 17
      Caption = #1050#1086#1076
    end
    object Label2: TLabel
      Left = 98
      Top = 10
      Width = 98
      Height = 17
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    end
    object deCompanyGroupNo: TDBEdit
      Left = 20
      Top = 30
      Width = 60
      Height = 25
      Color = clBtnFace
      DataField = 'CompanyGroupNo'
      DataSource = dmDataModule.dsCompanyGroup
      ReadOnly = True
      TabOrder = 0
    end
    object deCompanyGroupName: TDBEdit
      Left = 98
      Top = 30
      Width = 277
      Height = 25
      AutoSelect = False
      DataField = 'CompanyGroupName'
      DataSource = dmDataModule.dsCompanyGroup
      TabOrder = 1
    end
  end
end
