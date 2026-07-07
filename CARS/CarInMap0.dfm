object fmCarInMap: TfmCarInMap
  Left = 389
  Top = 230
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1054#1087#1080#1089#1072#1085#1080#1077' '#1072#1074#1090#1086#1084#1086#1073#1080#1083#1103' '#1074' '#1082#1072#1088#1090#1077
  ClientHeight = 329
  ClientWidth = 523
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
  object Label3: TLabel
    Left = 16
    Top = 72
    Width = 19
    Height = 13
    Caption = #1050#1086#1076
  end
  object Label4: TLabel
    Left = 120
    Top = 72
    Width = 19
    Height = 13
    Caption = #1058#1080#1087
  end
  object Label5: TLabel
    Left = 256
    Top = 72
    Width = 50
    Height = 13
    Caption = #1043#1086#1089#1085#1086#1084#1077#1088
  end
  object Label6: TLabel
    Left = 16
    Top = 112
    Width = 48
    Height = 13
    Caption = #1042#1086#1076#1080#1090#1077#1083#1100
  end
  object Label7: TLabel
    Left = 392
    Top = 72
    Width = 33
    Height = 13
    Caption = #1058#1086#1085#1072#1078
  end
  object Label8: TLabel
    Left = 280
    Top = 112
    Width = 25
    Height = 13
    Caption = #1062#1074#1077#1090
  end
  object Label9: TLabel
    Left = 16
    Top = 157
    Width = 70
    Height = 13
    Caption = #1050#1086#1084#1084#1077#1085#1090#1072#1088#1080#1081
  end
  object Label10: TLabel
    Left = 16
    Top = 203
    Width = 97
    Height = 13
    Caption = #1052#1072#1082#1089'. '#1082#1086#1083'-'#1074#1086' '#1090#1086#1095#1077#1082
  end
  object Label11: TLabel
    Left = 128
    Top = 203
    Width = 43
    Height = 13
    Caption = #1058#1086#1087#1083#1080#1074#1086
  end
  object Label12: TLabel
    Left = 240
    Top = 203
    Width = 71
    Height = 13
    Caption = #1052#1080#1085'.'#1089#1082#1086#1088#1086#1089#1090#1100
  end
  object Label13: TLabel
    Left = 360
    Top = 203
    Width = 111
    Height = 13
    Caption = #1044#1072#1090#1072' '#1080' '#1074#1088#1077#1084#1103' '#1074#1099#1077#1079#1076#1072
  end
  object BitBtn1: TBitBtn
    Left = 176
    Top = 288
    Width = 75
    Height = 25
    Caption = #1054#1050
    TabOrder = 15
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 296
    Top = 288
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 16
    Kind = bkCancel
  end
  object gbCarsHodka: TGroupBox
    Left = 8
    Top = 8
    Width = 505
    Height = 55
    Caption = ' '#1040#1074#1090#1086#1084#1086#1073#1080#1083#1100' '#1074' '#1075#1083#1086#1073#1072#1083#1100#1085#1099#1093' '#1093#1086#1076#1082#1072#1093' '
    TabOrder = 0
    OnDblClick = gbCarsHodkaDblClick
    object Label1: TLabel
      Left = 12
      Top = 21
      Width = 66
      Height = 13
      Caption = #1053#1086#1084#1077#1088' '#1093#1086#1076#1082#1080
    end
    object Label2: TLabel
      Left = 140
      Top = 21
      Width = 50
      Height = 13
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077
    end
    object deCarName: TDBEdit
      Left = 196
      Top = 19
      Width = 297
      Height = 21
      DataField = 'CarName'
      DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
      ReadOnly = True
      TabOrder = 0
    end
    object deNomHodka: TDBEdit
      Left = 87
      Top = 18
      Width = 41
      Height = 21
      DataField = 'NomHodka'
      DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
      ReadOnly = True
      TabOrder = 1
    end
  end
  object deCarId: TDBEdit
    Left = 15
    Top = 88
    Width = 90
    Height = 21
    DataField = 'CarId'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    ReadOnly = True
    TabOrder = 1
  end
  object deType: TDBEdit
    Left = 120
    Top = 88
    Width = 121
    Height = 21
    DataField = 'Type'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    TabOrder = 2
  end
  object deNumber: TDBEdit
    Left = 256
    Top = 88
    Width = 121
    Height = 21
    DataField = 'Number'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    TabOrder = 3
  end
  object deDriver: TDBEdit
    Left = 16
    Top = 128
    Width = 249
    Height = 21
    DataField = 'Driver'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    TabOrder = 5
  end
  object deCapacity: TRxDBCalcEdit
    Left = 392
    Top = 88
    Width = 121
    Height = 21
    DataField = 'Capacity'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    DecimalPlaces = 0
    DisplayFormat = ',0'
    NumGlyphs = 2
    TabOrder = 4
  end
  object cxDBColorComboBox2: TcxDBColorComboBox
    Left = 280
    Top = 128
    DataBinding.DataField = 'Colour'
    DataBinding.DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    Properties.ColorDialogType = cxcdtCustom
    Properties.ColorValueFormat = cxcvInteger
    Properties.CustomColors = <>
    Properties.DefaultColorStyle = cxdcCustom
    Properties.DefaultDescription = #1062#1074#1077#1090' '#1085#1077' '#1074#1099#1073#1088#1072#1085
    Properties.PostPopupValueOnTab = True
    Properties.ShowDescriptions = False
    Style.BorderStyle = ebs3D
    TabOrder = 6
    Width = 121
  end
  object deComment: TDBEdit
    Left = 16
    Top = 173
    Width = 497
    Height = 21
    DataField = 'Comment'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    TabOrder = 7
  end
  object cbReturn: TDBCheckBox
    Left = 16
    Top = 256
    Width = 113
    Height = 17
    Caption = #1042#1086#1079#1074#1088#1072#1090' '#1085#1072' '#1073#1072#1079#1091
    DataField = 'bReturn'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    TabOrder = 12
    ValueChecked = 'True'
    ValueUnchecked = 'False'
  end
  object cbUseInDst: TDBCheckBox
    Left = 144
    Top = 256
    Width = 105
    Height = 17
    Caption = #1048#1089#1087#1086#1083#1100#1079#1086#1074#1072#1090#1100
    DataField = 'UseInDst'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    TabOrder = 13
    ValueChecked = 'True'
    ValueUnchecked = 'False'
  end
  object deMaxPoint: TRxDBCalcEdit
    Left = 16
    Top = 219
    Width = 105
    Height = 21
    DataField = 'MaxPoint'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    DecimalPlaces = 0
    DisplayFormat = ',0'
    NumGlyphs = 2
    TabOrder = 8
  end
  object deFuelCons: TRxDBCalcEdit
    Left = 128
    Top = 219
    Width = 105
    Height = 21
    DataField = 'FuelCons'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    DecimalPlaces = 0
    DisplayFormat = ',0'
    NumGlyphs = 2
    TabOrder = 9
  end
  object deMidSpeed: TRxDBCalcEdit
    Left = 240
    Top = 219
    Width = 105
    Height = 21
    DataField = 'MidSpeed'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    DecimalPlaces = 0
    DisplayFormat = ',0'
    NumGlyphs = 2
    TabOrder = 10
  end
  object cbCarOptim: TDBCheckBox
    Left = 264
    Top = 256
    Width = 105
    Height = 17
    Caption = #1054#1087#1090#1080#1084#1080#1079#1080#1088#1086#1074#1072#1085#1072
    DataField = 'CarOptim'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    TabOrder = 14
    ValueChecked = 'True'
    ValueUnchecked = 'False'
  end
  object deRaceDate: TDBEdit
    Left = 360
    Top = 217
    Width = 121
    Height = 21
    AutoSelect = False
    DataField = 'RaceDate'
    DataSource = fmShowCarsForLogistic.dsShowCarsForLogistic
    TabOrder = 11
  end
end
