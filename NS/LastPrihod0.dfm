object fmLastPrihod: TfmLastPrihod
  Left = 138
  Top = 271
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1055#1086#1089#1083#1077#1076#1085#1080#1077' '#1087#1088#1080#1093#1086#1076#1099
  ClientHeight = 310
  ClientWidth = 669
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 669
    Height = 310
    Align = alClient
    DataSource = dsPrihod
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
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
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        Title.Caption = #1062#1077#1085#1072
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ExpDate'
        Title.Caption = #1043#1086#1076#1077#1085' '#1076#1086
        Width = 80
        Visible = True
      end>
  end
  object quPrihod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.Name,NaklP.DateNakl,Prihod.Kol,Prihod.Price,Prihod.E' +
        'xpDate'
      'from Prihod,NaklP,Post'
      'where (Prihod.TovarNo=:TovarNo) and'
      '      (NaklP.NaklNo=Prihod.NaklNo) and'
      '      (Post.PostNo=NaklP.PostNo)  and'
      '      NaklP.Buh <> 4'
      'order by DateNakl      '
      ' '
      ' ')
    Left = 184
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quPrihodName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quPrihodKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Prihod.Kol'
      DisplayFormat = '0.00#'
      Precision = 18
      Size = 3
    end
    object quPrihodPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.Prihod.Price'
      DisplayFormat = '0.00####'
      Precision = 18
      Size = 6
    end
    object quPrihodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklP.DateNakl'
    end
    object quPrihodExpDate: TDateTimeField
      FieldName = 'ExpDate'
      Origin = 'BASE.Prihod.ExpDate'
    end
  end
  object dsPrihod: TDataSource
    DataSet = quPrihod
    Left = 184
    Top = 64
  end
end
