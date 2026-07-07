object fmEnterScheduleDemand: TfmEnterScheduleDemand
  Left = 203
  Top = 159
  BorderStyle = bsDialog
  Caption = #1044#1072#1090#1072' '#1088#1072#1089#1087#1080#1089#1072#1085#1080#1103
  ClientHeight = 146
  ClientWidth = 265
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DateTimePicker1: TDateTimePicker
    Left = 64
    Top = 32
    Width = 121
    Height = 21
    Date = 40179.000000000000000000
    Format = 'MMMM yyyy '#1075'.'
    Time = 40179.000000000000000000
    DateFormat = dfLong
    DateMode = dmUpDown
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 36
    Top = 97
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 1
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 150
    Top = 97
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 208
    Top = 40
  end
end
