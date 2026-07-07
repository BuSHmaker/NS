object fmHistoryKoreshok: TfmHistoryKoreshok
  Left = 392
  Top = 218
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = #1048#1089#1090#1086#1088#1080#1103' '#1082#1086#1088#1077#1096#1082#1072
  ClientHeight = 154
  ClientWidth = 442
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
    Left = 32
    Top = 24
    Width = 37
    Height = 13
    Caption = #1057#1086#1079#1076#1072#1085
  end
  object DBText1: TDBText
    Left = 96
    Top = 24
    Width = 153
    Height = 17
    DataField = 'DateInsert'
    DataSource = fmKoreshok.dsKoreshok
  end
  object Label2: TLabel
    Left = 32
    Top = 56
    Width = 50
    Height = 13
    Caption = #1054#1073#1085#1086#1074#1083#1077#1085
  end
  object DBText2: TDBText
    Left = 96
    Top = 55
    Width = 153
    Height = 17
    DataField = 'DateTimeLastUpdate'
    DataSource = fmKoreshok.dsKoreshok
  end
  object DBText3: TDBText
    Left = 264
    Top = 24
    Width = 153
    Height = 17
    DataField = 'CreateUserName'
    DataSource = fmKoreshok.dsKoreshok
  end
  object DBText4: TDBText
    Left = 264
    Top = 55
    Width = 153
    Height = 17
    DataField = 'UpdateUserName'
    DataSource = fmKoreshok.dsKoreshok
  end
  object BitBtn1: TBitBtn
    Left = 192
    Top = 104
    Width = 75
    Height = 25
    TabOrder = 0
    Kind = bkOK
  end
end
