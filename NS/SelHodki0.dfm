object fmSelHodki0: TfmSelHodki0
  Left = 230
  Top = 219
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1061#1086#1076#1082#1080
  ClientHeight = 268
  ClientWidth = 518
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
    Top = 0
    Width = 518
    Height = 201
    Align = alClient
    TabOrder = 0
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 516
      Height = 199
      Align = alClient
      DataSource = dsHodki
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -14
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          EditButtons = <>
          FieldName = 'Nom'
          Footers = <>
          Title.Caption = #8470
          Width = 60
        end
        item
          EditButtons = <>
          FieldName = 'DateHodka'
          Footers = <>
          Title.Caption = #1044#1072#1090#1072
          Width = 80
        end
        item
          EditButtons = <>
          FieldName = 'CarName'
          Footers = <>
          Title.Caption = #1040#1074#1090#1086#1084#1086#1073#1080#1083#1100
          Width = 330
        end>
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 201
    Width = 518
    Height = 67
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 140
      Top = 20
      Width = 93
      Height = 30
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 294
      Top = 20
      Width = 92
      Height = 30
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quHodki: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select HodkaM.HodkaNo, HodkaM.Nom, HodkaM.DateHodka, Cars.CarNam' +
        'e'
      'from HodkaM, Cars'
      'where HodkaM.CarNo = Cars.CarNo and'
      '           HodkaM.ExpeditorNo  = :ExpeditorNo and'
      '          HodkaM.DateHodka >= :DateBegin and'
      '          HodkaM.DateHodka <= :DateEnd'
      '')
    Left = 144
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ExpeditorNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quHodkiNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.HodkaM.Nom'
    end
    object quHodkiCarName: TStringField
      FieldName = 'CarName'
      Origin = 'BASE.Cars.CarName'
      FixedChar = True
      Size = 50
    end
    object quHodkiHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
      Origin = 'BASE.HodkaM.HodkaNo'
    end
    object quHodkiDateHodka: TDateTimeField
      FieldName = 'DateHodka'
      Origin = 'BASE.HodkaM.DateHodka'
    end
  end
  object dsHodki: TDataSource
    DataSet = quHodki
    Left = 224
    Top = 56
  end
end
