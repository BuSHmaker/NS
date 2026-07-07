object fmEditContractAppedixTovar: TfmEditContractAppedixTovar
  Left = 281
  Top = 100
  ActiveControl = dePriceIn
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1057#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1103
  ClientHeight = 377
  ClientWidth = 359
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
    Width = 359
    Height = 336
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
      Left = 17
      Top = 54
      Width = 42
      Height = 13
      Caption = #1042#1093'. '#1094#1077#1085#1072
    end
    object Label4: TLabel
      Left = 24
      Top = 99
      Width = 32
      Height = 13
      Caption = 'Label4'
    end
    object Label5: TLabel
      Left = 24
      Top = 123
      Width = 32
      Height = 13
      Caption = 'Label5'
    end
    object Label6: TLabel
      Left = 24
      Top = 149
      Width = 32
      Height = 13
      Caption = 'Label6'
    end
    object Label7: TLabel
      Left = 24
      Top = 171
      Width = 32
      Height = 13
      Caption = 'Label7'
    end
    object Label8: TLabel
      Left = 24
      Top = 195
      Width = 32
      Height = 13
      Caption = 'Label8'
    end
    object Label9: TLabel
      Left = 24
      Top = 218
      Width = 32
      Height = 13
      Caption = 'Label9'
    end
    object Label10: TLabel
      Left = 24
      Top = 243
      Width = 38
      Height = 13
      Caption = 'Label10'
    end
    object Label11: TLabel
      Left = 24
      Top = 269
      Width = 38
      Height = 13
      Caption = 'Label11'
    end
    object Label12: TLabel
      Left = 24
      Top = 296
      Width = 38
      Height = 13
      Caption = 'Label12'
    end
    object Label13: TLabel
      Left = 122
      Top = 78
      Width = 43
      Height = 13
      Caption = #1055#1088#1086#1094#1077#1085#1090
    end
    object Label14: TLabel
      Left = 210
      Top = 78
      Width = 26
      Height = 13
      Caption = #1062#1077#1085#1072
    end
    object deTovarNo: TDBEdit
      Left = 16
      Top = 24
      Width = 49
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'TovarNo'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      ReadOnly = True
      TabOrder = 0
    end
    object deNameTovar: TDBEdit
      Left = 80
      Top = 24
      Width = 249
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'NameTovar'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      ReadOnly = True
      TabOrder = 1
    end
    object dePriceOut0: TDBEdit
      Left = 192
      Top = 96
      Width = 121
      Height = 21
      DataField = 'PriceOut0'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 3
    end
    object dePriceOut1: TDBEdit
      Left = 192
      Top = 120
      Width = 121
      Height = 21
      DataField = 'PriceOut1'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 4
    end
    object dePriceOut2: TDBEdit
      Left = 192
      Top = 144
      Width = 121
      Height = 21
      DataField = 'PriceOut2'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 5
    end
    object dePriceOut3: TDBEdit
      Left = 192
      Top = 168
      Width = 121
      Height = 21
      DataField = 'PriceOut3'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 6
    end
    object dePriceOut4: TDBEdit
      Left = 192
      Top = 192
      Width = 121
      Height = 21
      DataField = 'PriceOut4'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 7
    end
    object dePriceOut5: TDBEdit
      Left = 192
      Top = 216
      Width = 121
      Height = 21
      DataField = 'PriceOut5'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 8
    end
    object dePriceOut6: TDBEdit
      Left = 192
      Top = 240
      Width = 121
      Height = 21
      DataField = 'PriceOut6'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 9
    end
    object dePriceIn: TDBEdit
      Left = 80
      Top = 51
      Width = 121
      Height = 21
      DataField = 'PriceIn'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 2
    end
    object dePriceOut7: TDBEdit
      Left = 192
      Top = 264
      Width = 121
      Height = 21
      DataField = 'PriceOut7'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 10
    end
    object dePriceOut8: TDBEdit
      Left = 192
      Top = 288
      Width = 121
      Height = 21
      DataField = 'PriceOut8'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 11
    end
    object dePercent0: TDBEdit
      Left = 104
      Top = 96
      Width = 81
      Height = 21
      DataField = 'Percent0'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 12
    end
    object dePercent1: TDBEdit
      Left = 104
      Top = 120
      Width = 81
      Height = 21
      DataField = 'Percent1'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 13
    end
    object dePercent2: TDBEdit
      Left = 104
      Top = 144
      Width = 81
      Height = 21
      DataField = 'Percent2'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 14
    end
    object dePercent3: TDBEdit
      Left = 104
      Top = 168
      Width = 81
      Height = 21
      DataField = 'Percent3'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 15
    end
    object dePercent4: TDBEdit
      Left = 104
      Top = 192
      Width = 81
      Height = 21
      DataField = 'Percent4'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 16
    end
    object dePercent5: TDBEdit
      Left = 104
      Top = 216
      Width = 81
      Height = 21
      DataField = 'Percent5'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 17
    end
    object dePercent6: TDBEdit
      Left = 104
      Top = 240
      Width = 81
      Height = 21
      DataField = 'Percent6'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 18
    end
    object dePercent7: TDBEdit
      Left = 104
      Top = 264
      Width = 81
      Height = 21
      DataField = 'Percent7'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 19
    end
    object dePercent8: TDBEdit
      Left = 104
      Top = 288
      Width = 81
      Height = 21
      DataField = 'Percent8'
      DataSource = fmEditContractAppendix.dsContractAppendixTovar
      TabOrder = 20
    end
    object BitBtn1: TBitBtn
      Left = 240
      Top = 48
      Width = 89
      Height = 25
      Caption = #1055#1077#1088#1077#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 21
      OnClick = BitBtn1Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 336
    Width = 359
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      359
      41)
    object bbOk: TBitBtn
      Left = 182
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 269
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object spCountPriceContractAppendixTovar: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CountPriceContractAppendixTovar'
    Left = 312
    Top = 64
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@TovarNo'
        ParamType = ptInput
        Value = 0
      end>
  end
end
