object fmGetSpravkaTT: TfmGetSpravkaTT
  Left = 227
  Top = 228
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Товаро-транспортная накладная'
  ClientHeight = 253
  ClientWidth = 442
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
    Top = 214
    Width = 442
    Height = 39
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 250
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Enabled = False
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 338
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 442
    Height = 214
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 8
      Width = 62
      Height = 13
      Caption = 'Автомобиль'
    end
    object Label2: TLabel
      Left = 248
      Top = 8
      Width = 48
      Height = 13
      Caption = 'Водитель'
    end
    object Label3: TLabel
      Left = 24
      Top = 88
      Width = 88
      Height = 13
      Caption = 'Грузоперевозчик'
    end
    object lbFirstNom: TLabel
      Left = 24
      Top = 128
      Width = 314
      Height = 13
      Caption = 'Серия и № первого листа накладной (вводится через пробел)'
    end
    object lbDopNoms: TLabel
      Left = 24
      Top = 168
      Width = 147
      Height = 13
      Caption = '№№ дополнительных листов'
    end
    object lbDateInsert: TLabel
      Left = 247
      Top = 147
      Width = 3
      Height = 13
    end
    object Label4: TLabel
      Left = 24
      Top = 48
      Width = 38
      Height = 13
      Caption = 'Прицеп'
    end
    object Label5: TLabel
      Left = 248
      Top = 48
      Width = 60
      Height = 13
      Caption = 'Экспедитор'
    end
    object edCar: TEdit
      Left = 24
      Top = 24
      Width = 209
      Height = 21
      AutoSelect = False
      TabOrder = 0
    end
    object edDriver: TEdit
      Left = 248
      Top = 24
      Width = 169
      Height = 21
      AutoSelect = False
      TabOrder = 1
    end
    object edSpedition: TEdit
      Left = 24
      Top = 104
      Width = 393
      Height = 21
      AutoSelect = False
      TabOrder = 4
    end
    object EdPricep: TEdit
      Left = 24
      Top = 64
      Width = 209
      Height = 21
      AutoSelect = False
      TabOrder = 2
    end
    object edExpeditor: TEdit
      Left = 248
      Top = 64
      Width = 172
      Height = 21
      AutoSelect = False
      TabOrder = 3
    end
    object edDopNoms: TEdit
      Left = 24
      Top = 184
      Width = 393
      Height = 21
      AutoSelect = False
      TabOrder = 6
    end
    object edFirstNom: TEdit
      Left = 24
      Top = 144
      Width = 216
      Height = 21
      AutoSelect = False
      TabOrder = 5
      OnChange = edFirstNomChange
    end
  end
end
