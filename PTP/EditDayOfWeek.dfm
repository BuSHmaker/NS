object fmEditDayOfWeek: TfmEditDayOfWeek
  Left = 303
  Top = 198
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1044#1077#1085#1100' '#1085#1077#1076#1077#1083#1080
  ClientHeight = 239
  ClientWidth = 432
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 120
  TextHeight = 16
  object Label1: TLabel
    Left = 20
    Top = 79
    Width = 100
    Height = 20
    Caption = #1044#1077#1085#1100' '#1085#1077#1076#1077#1083#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 20
    Top = 30
    Width = 30
    Height = 20
    Caption = #1050#1086#1076
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 128
    Top = 30
    Width = 80
    Height = 20
    DataField = 'DayofWeekNo'
    DataSource = DataProject.dsDayOfWeek
  end
  object Label2: TLabel
    Left = 20
    Top = 138
    Width = 17
    Height = 20
    Caption = 'ID'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBEdit1: TDBEdit
    Left = 128
    Top = 75
    Width = 273
    Height = 24
    DataField = 'DayofWeekName'
    DataSource = DataProject.dsDayOfWeek
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 108
    Top = 187
    Width = 93
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 3
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 246
    Top = 187
    Width = 92
    Height = 31
    TabOrder = 2
    Kind = bkOK
  end
  object RxDBCalcEdit1: TRxDBCalcEdit
    Left = 128
    Top = 128
    Width = 149
    Height = 26
    DataField = 'DayofWeekID'
    DataSource = DataProject.dsDayOfWeek
    DecimalPlaces = 0
    DisplayFormat = '0'
    GlyphKind = gkCustom
    Glyph.Data = {
      4E000000424D4E000000000000003E000000280000000E000000040000000100
      010000000000100000000000000000000000020000000200000000000000FFFF
      FF00FFFC00009CE400009CE40000FFFC0000}
    ButtonWidth = 25
    NumGlyphs = 1
    TabOrder = 1
  end
end
