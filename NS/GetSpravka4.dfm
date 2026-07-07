object fmGetSpravka4: TfmGetSpravka4
  Left = 192
  Top = 103
  ActiveControl = edNom
  BorderStyle = bsDialog
  Caption = 'Тара'
  ClientHeight = 134
  ClientWidth = 371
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
  object Bevel1: TBevel
    Left = 16
    Top = 88
    Width = 345
    Height = 9
    Shape = bsBottomLine
  end
  object Label1: TLabel
    Left = 16
    Top = 0
    Width = 11
    Height = 13
    Caption = '№'
  end
  object Label2: TLabel
    Left = 88
    Top = 0
    Width = 26
    Height = 13
    Caption = 'Дата'
  end
  object Label3: TLabel
    Left = 16
    Top = 40
    Width = 56
    Height = 13
    Caption = 'Основание'
  end
  object edNom: TEdit
    Left = 16
    Top = 16
    Width = 49
    Height = 21
    TabOrder = 0
  end
  object edSpravka: TEdit
    Left = 16
    Top = 56
    Width = 345
    Height = 21
    TabOrder = 2
  end
  object bbOk: TBitBtn
    Left = 264
    Top = 104
    Width = 75
    Height = 25
    TabOrder = 3
    Kind = bkOK
  end
  object edDateNakl: TMaskEdit
    Left = 88
    Top = 16
    Width = 73
    Height = 21
    EditMask = '!99/99/0099;1;_'
    MaxLength = 10
    TabOrder = 1
    Text = '  .  .    '
  end
end
