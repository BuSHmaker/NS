object fmLastPrihod: TfmLastPrihod
  Left = 133
  Top = 146
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1055#1086#1089#1083#1077#1076#1085#1080#1077' '#1087#1088#1080#1093#1086#1076#1099
  ClientHeight = 158
  ClientWidth = 476
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 476
    Height = 139
    Align = alClient
    DataSource = dsPrihod
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        Title.Caption = #1062#1077#1085#1072
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ExpDate'
        Title.Caption = #1043#1086#1076#1077#1085' '#1076#1086
        Width = 58
        Visible = True
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 139
    Width = 476
    Height = 19
    Panels = <
      item
        Width = 300
      end
      item
        Width = 50
      end>
  end
  object dsPrihod: TDataSource
    DataSet = quPrihod
    Left = 184
    Top = 64
  end
  object quPrihod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.Name,NaklP.DateNakl,Prihod.Kol,Prihod.Price,Prihod.E' +
        'xpDate'
      
        'from %Base.dbo.Prihod Prihod,%Base.dbo.NaklP NaklP,%Base.dbo.Pos' +
        't Post'
      'where (Prihod.TovarNo=:TovarNo) and'
      '      (NaklP.NaklNo=Prihod.NaklNo) and'
      '      (Post.PostNo=NaklP.PostNo)'
      'order by DateNakl     ')
    Macros = <
      item
        DataType = ftString
        Name = 'Base'
        ParamType = ptInput
        Value = 'NSLTD'
      end>
    Left = 192
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quPrihodName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPrihodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quPrihodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quPrihodPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quPrihodExpDate: TDateTimeField
      FieldName = 'ExpDate'
    end
  end
end
