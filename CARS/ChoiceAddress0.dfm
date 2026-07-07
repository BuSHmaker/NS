object fmChoiceAddress: TfmChoiceAddress
  Left = 476
  Top = 398
  Width = 456
  Height = 171
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1072#1076#1088#1077#1089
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
  object Label1: TLabel
    Left = 15
    Top = 9
    Width = 32
    Height = 13
    Caption = #1059#1083#1080#1094#1072
  end
  object Label2: TLabel
    Left = 16
    Top = 59
    Width = 23
    Height = 13
    Caption = #1044#1086#1084
  end
  object BitBtn1: TBitBtn
    Left = 344
    Top = 24
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 344
    Top = 64
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 3
    Kind = bkCancel
  end
  object deStreet: TDBEdit
    Left = 17
    Top = 27
    Width = 305
    Height = 21
    DataField = 'STRNAME'
    DataSource = fmAddressPostStreet.dsShowAddressPostStreet
    ReadOnly = True
    TabOrder = 0
    OnDblClick = deStreetDblClick
    OnEnter = deStreetEnter
    OnExit = deStreetExit
  end
  object deBuild: TDBEdit
    Left = 18
    Top = 76
    Width = 257
    Height = 21
    DataField = 'BUILDNAME'
    DataSource = fmAddressPostStreet.dsShowAddressPostStreet
    ReadOnly = True
    TabOrder = 1
    OnDblClick = deBuildDblClick
    OnEnter = deBuildEnter
  end
end
