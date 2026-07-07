object fmSelectVidNaklP: TfmSelectVidNaklP
  Left = 253
  Top = 131
  Width = 267
  Height = 192
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = #1058#1080#1087
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 112
    Width = 259
    Height = 47
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 41
      Top = 7
      Width = 93
      Height = 31
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 142
      Top = 7
      Width = 91
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 259
    Height = 112
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 2
    TabOrder = 1
    object ScrollBox1: TScrollBox
      Left = 4
      Top = 4
      Width = 251
      Height = 104
      Align = alClient
      BorderStyle = bsNone
      TabOrder = 0
    end
  end
  object quVidNakl: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select VidNaklNo,VidNaklName'
      'from VidNaklP'
      'order by VidNaklNo'
      ' ')
    Left = 12
    Top = 76
    object quVidNaklVidNaklNo: TSmallintField
      FieldName = 'VidNaklNo'
      Origin = 'BASE.VidNaklP.VidNaklNo'
    end
    object quVidNaklVidNaklName: TStringField
      FieldName = 'VidNaklName'
      Origin = 'BASE.VidNaklP.VidNaklName'
      FixedChar = True
    end
  end
end
