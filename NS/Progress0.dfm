object fmProgress: TfmProgress
  Left = 204
  Top = 183
  ActiveControl = ProgressBar1
  BorderStyle = bsDialog
  Caption = 'Индикатор'
  ClientHeight = 39
  ClientWidth = 536
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ProgressBar1: TProgressBar
    Left = 16
    Top = 8
    Width = 505
    Height = 16
    Min = 0
    Max = 100
    TabOrder = 0
  end
end
