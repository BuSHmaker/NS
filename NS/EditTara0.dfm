object fmEditTara: TfmEditTara
  Left = 138
  Top = 189
  ActiveControl = deNameTara
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1058#1072#1088#1072
  ClientHeight = 303
  ClientWidth = 455
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 455
    Height = 252
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 5
    TabOrder = 0
    object Label1: TLabel
      Left = 30
      Top = 10
      Width = 24
      Height = 16
      Caption = #1050#1086#1076
    end
    object Label2: TLabel
      Left = 108
      Top = 10
      Width = 99
      Height = 16
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    end
    object Label3: TLabel
      Left = 30
      Top = 69
      Width = 83
      Height = 16
      Caption = #1058#1080#1087' '#1074#1099#1087#1080#1089#1082#1080
    end
    object Label4: TLabel
      Left = 128
      Top = 69
      Width = 60
      Height = 16
      Caption = #1058#1080#1087' '#1090#1072#1088#1099
    end
    object Label5: TLabel
      Left = 30
      Top = 128
      Width = 141
      Height = 16
      Caption = #1047#1072#1083#1086#1075#1086#1074#1072#1103' '#1089#1090#1086#1080#1084#1086#1089#1090#1100
    end
    object Label6: TLabel
      Left = 207
      Top = 69
      Width = 135
      Height = 16
      Caption = #1045#1076#1080#1085#1080#1094#1099' '#1080#1079#1084#1077#1088#1077#1085#1080#1103
    end
    object Label7: TLabel
      Left = 177
      Top = 128
      Width = 177
      Height = 16
      Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076'('#1076#1083#1103' '#1089#1073#1088#1086#1089#1072' '#1074' 1'#1057')'
    end
    object Label8: TLabel
      Left = 30
      Top = 187
      Width = 28
      Height = 16
      Caption = #1053#1044#1057
    end
    object deNameTara: TDBEdit
      Left = 108
      Top = 30
      Width = 317
      Height = 21
      AutoSelect = False
      DataField = 'NameTara'
      DataSource = dmDataModule.dsTara
      TabOrder = 1
    end
    object deTaraNo: TDBEdit
      Left = 30
      Top = 30
      Width = 70
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'TaraNo'
      DataSource = dmDataModule.dsTara
      ReadOnly = True
      TabOrder = 0
    end
    object deTipNo: TDBEdit
      Left = 30
      Top = 89
      Width = 89
      Height = 21
      AutoSelect = False
      DataField = 'TipNo'
      DataSource = dmDataModule.dsTara
      TabOrder = 2
    end
    object deTipTara: TDBEdit
      Left = 128
      Top = 89
      Width = 70
      Height = 21
      AutoSelect = False
      DataField = 'TipTaraNo'
      DataSource = dmDataModule.dsTara
      TabOrder = 3
    end
    object dePrice: TDBEdit
      Left = 30
      Top = 148
      Width = 139
      Height = 21
      AutoSelect = False
      DataField = 'Price'
      DataSource = dmDataModule.dsTara
      TabOrder = 5
    end
    object deEdIzm: TDBEdit
      Left = 207
      Top = 89
      Width = 129
      Height = 21
      AutoSelect = False
      DataField = 'EdIzm'
      DataSource = dmDataModule.dsTara
      TabOrder = 4
    end
    object deBarCode: TDBEdit
      Left = 177
      Top = 148
      Width = 159
      Height = 21
      DataField = 'BarCode'
      DataSource = dmDataModule.dsTara
      TabOrder = 6
    end
    object lcNameTipNDS: TDBLookupComboBox
      Left = 30
      Top = 207
      Width = 139
      Height = 24
      DataField = 'NameTipNDS'
      DataSource = dmDataModule.dsTara
      TabOrder = 7
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 252
    Width = 455
    Height = 51
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 239
      Top = 10
      Width = 92
      Height = 31
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 341
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
