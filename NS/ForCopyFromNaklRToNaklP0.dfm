object fmForCopyFromNaklRToNaklP: TfmForCopyFromNaklRToNaklP
  Left = 100
  Top = 253
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = #1044#1072#1085#1085#1099#1077' '#1086' '#1082#1086#1087#1080#1088#1091#1077#1084#1086#1081' '#1085#1072#1082#1083#1072#1076#1085#1086#1081
  ClientHeight = 194
  ClientWidth = 521
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 16
  object Label1: TLabel
    Left = 59
    Top = 25
    Width = 83
    Height = 16
    Caption = #1041#1072#1079#1072' '#1076#1072#1085#1085#1099#1093
  end
  object Label2: TLabel
    Left = 59
    Top = 69
    Width = 98
    Height = 16
    Caption = #1050#1086#1076' '#1085#1072#1082#1083#1072#1076#1085#1086#1081
  end
  object edNameDataBase: TEdit
    Left = 167
    Top = 20
    Width = 149
    Height = 21
    TabOrder = 0
    Text = 'B2_'
  end
  object cedNaklNo: TCurrencyEdit
    Left = 167
    Top = 62
    Width = 149
    Height = 25
    AutoSize = False
    DisplayFormat = ',0;-,0'
    TabOrder = 1
  end
  object BitBtn1: TBitBtn
    Left = 404
    Top = 20
    Width = 92
    Height = 30
    TabOrder = 2
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 404
    Top = 69
    Width = 92
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 3
    Kind = bkCancel
  end
end
