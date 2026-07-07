object Form1: TForm1
  Left = 259
  Top = 177
  Width = 284
  Height = 107
  Caption = 'Новые реквизиты'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 12
    Top = 12
    Width = 26
    Height = 13
    Caption = 'Дата'
  end
  object Label2: TLabel
    Left = 16
    Top = 48
    Width = 11
    Height = 13
    Caption = '№'
  end
  object DateTimePicker1: TDateTimePicker
    Left = 56
    Top = 8
    Width = 105
    Height = 21
    CalAlignment = dtaLeft
    Date = 38257.6444637847
    Time = 38257.6444637847
    DateFormat = dfShort
    DateMode = dmComboBox
    Kind = dtkDate
    ParseInput = False
    TabOrder = 0
  end
  object Edit1: TEdit
    Left = 40
    Top = 45
    Width = 121
    Height = 21
    TabOrder = 1
  end
  object BitBtn1: TBitBtn
    Left = 192
    Top = 8
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 192
    Top = 40
    Width = 75
    Height = 25
    Caption = 'Отмена'
    TabOrder = 3
    Kind = bkCancel
  end
end
