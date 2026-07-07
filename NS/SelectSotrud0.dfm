object fmSelectSotrud: TfmSelectSotrud
  Left = 214
  Top = 240
  Width = 378
  Height = 421
  Caption = #1052#1077#1085#1077#1076#1078#1077#1088#1099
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
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 370
    Height = 338
    Align = alClient
    DataSource = dsSotrud
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    Columns = <
      item
        Expanded = False
        FieldName = 'SotrudName'
        Title.Caption = #1060#1072#1084#1080#1083#1080#1103
        Width = 274
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SotrudNo'
        Title.Caption = #1050#1086#1076
        Width = 59
        Visible = True
      end>
  end
  object Panel3: TPanel
    Left = 0
    Top = 338
    Width = 370
    Height = 50
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 90
      Top = 10
      Width = 100
      Height = 31
      Caption = #1054#1050
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 237
      Top = 10
      Width = 100
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo,SotrudName'
      'from Sotrud'
      'where %_where'
      'order by %_order')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'SotrudName'
      end>
    Left = 48
    Top = 40
    object quSotrudSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
      Origin = 'BASE.Sotrud.SotrudNo'
    end
    object quSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object dsSotrud: TDataSource
    DataSet = quSotrud
    Left = 48
    Top = 96
  end
end
