object fmSelectTara: TfmSelectTara
  Left = 333
  Top = 206
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1090#1072#1088#1091
  ClientHeight = 293
  ClientWidth = 291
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
  object Panel1: TPanel
    Left = 186
    Top = 0
    Width = 105
    Height = 293
    Align = alRight
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 8
      Top = 24
      Width = 89
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 8
      Top = 72
      Width = 89
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 186
    Height = 293
    Align = alClient
    BevelInner = bvRaised
    TabOrder = 0
    object RxCheckListBox1: TRxCheckListBox
      Left = 2
      Top = 2
      Width = 182
      Height = 289
      CheckKind = ckCheckMarks
      Align = alClient
      AutoScroll = False
      Columns = 1
      ItemHeight = 13
      TabOrder = 0
      InternalVersion = 202
    end
  end
  object quTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TaraNo, NameTara'
      'from Tara'
      'WHERE TipTaraNo in (1,2,3,4)'
      'order by NameTara')
    Left = 64
    Top = 64
    object quTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
  end
end
