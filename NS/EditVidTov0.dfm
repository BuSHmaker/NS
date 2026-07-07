object fmEditVidTov: TfmEditVidTov
  Left = 192
  Top = 107
  ActiveControl = deVidName
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1042#1080#1076
  ClientHeight = 189
  ClientWidth = 334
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
    Width = 334
    Height = 148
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
      Width = 76
      Height = 13
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    end
    object Label3: TLabel
      Left = 24
      Top = 120
      Width = 67
      Height = 13
      Caption = #1050#1086#1076' '#1059#1050#1058#1047#1045#1044
      Visible = False
    end
    object deVidNo: TDBEdit
      Left = 16
      Top = 24
      Width = 49
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'VidNo'
      DataSource = dmDataModule.dsVidTov
      ReadOnly = True
      TabOrder = 0
    end
    object deVidName: TDBEdit
      Left = 80
      Top = 24
      Width = 233
      Height = 21
      AutoSelect = False
      DataField = 'VidName'
      DataSource = dmDataModule.dsVidTov
      TabOrder = 1
    end
    object cbPrintToPrice: TDBCheckBox
      Left = 16
      Top = 56
      Width = 113
      Height = 17
      Caption = #1055#1077#1095#1072#1090#1072#1090#1100' '#1074' '#1087#1088#1072#1081#1089
      DataField = 'PrintToPrice'
      DataSource = dmDataModule.dsVidTov
      TabOrder = 2
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object cbSpirt: TDBCheckBox
      Left = 168
      Top = 56
      Width = 97
      Height = 17
      Caption = #1057#1087#1080#1088#1090#1085#1086#1077
      DataField = 'Spirt'
      DataSource = dmDataModule.dsVidTov
      TabOrder = 3
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object cbPrintAkziz: TDBCheckBox
      Left = 168
      Top = 72
      Width = 137
      Height = 17
      Caption = #1040#1082#1094#1080#1079#1085#1099#1081' '#1090#1086#1074#1072#1088
      DataField = 'PrintAkziz'
      DataSource = dmDataModule.dsVidTov
      TabOrder = 5
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object cbPodval: TDBCheckBox
      Left = 16
      Top = 72
      Width = 97
      Height = 17
      Caption = #1055#1086#1076#1074#1072#1083
      DataField = 'Podval'
      DataSource = dmDataModule.dsVidTov
      TabOrder = 4
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object deCodeUKT: TDBEdit
      Left = 128
      Top = 112
      Width = 121
      Height = 21
      DataSource = dmDataModule.dsVidTov
      TabOrder = 6
      Visible = False
    end
    object DBCheckBox1: TDBCheckBox
      Left = 168
      Top = 88
      Width = 113
      Height = 17
      Caption = #1048#1084#1087#1086#1088#1090
      DataField = 'IsImport'
      DataSource = dmDataModule.dsVidTov
      TabOrder = 7
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 148
    Width = 334
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 136
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1050
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 234
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
