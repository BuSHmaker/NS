object frmZakaz: TfrmZakaz
  Left = 147
  Top = 208
  Width = 372
  Height = 180
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Укажите диапазон дат для расчета заказа'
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
  object Label2: TLabel
    Left = 70
    Top = 225
    Width = 13
    Height = 13
    Caption = 'От'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Visible = False
  end
  object Label3: TLabel
    Left = 344
    Top = 224
    Width = 12
    Height = 13
    Caption = 'до'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Visible = False
  end
  object lbDiapazon: TLabel
    Left = 16
    Top = 80
    Width = 3
    Height = 13
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label1: TLabel
    Left = 16
    Top = 16
    Width = 212
    Height = 13
    Caption = 'Количество дней для расчетного периода'
  end
  object dtpBegin: TDateTimePicker
    Left = 176
    Top = 230
    Width = 137
    Height = 21
    CalAlignment = dtaLeft
    Date = 38216.5622612847
    Time = 38216.5622612847
    DateFormat = dfShort
    DateMode = dmComboBox
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Kind = dtkDate
    ParseInput = False
    ParentFont = False
    TabOrder = 0
    Visible = False
  end
  object dtpEnd: TDateTimePicker
    Left = 200
    Top = 222
    Width = 138
    Height = 21
    CalAlignment = dtaLeft
    Date = 38216.5622831597
    Time = 38216.5622831597
    DateFormat = dfShort
    DateMode = dmComboBox
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Kind = dtkDate
    ParseInput = False
    ParentFont = False
    TabOrder = 1
    Visible = False
  end
  object BitBtn1: TBitBtn
    Left = 72
    Top = 112
    Width = 80
    Height = 25
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 200
    Top = 111
    Width = 80
    Height = 25
    Caption = 'Отмена'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Kind = bkCancel
  end
  object cbPak: TCheckBox
    Left = 16
    Top = 48
    Width = 265
    Height = 17
    Caption = 'Количество в заказе указать в упаковках'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
  end
  object Button1: TButton
    Left = 120
    Top = 208
    Width = 201
    Height = 25
    Caption = 'Аналогичный период прошлого года'
    TabOrder = 5
    Visible = False
    OnClick = Button1Click
  end
  object seDays: TSpinEdit
    Left = 239
    Top = 12
    Width = 82
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 6
    Value = 0
  end
end
