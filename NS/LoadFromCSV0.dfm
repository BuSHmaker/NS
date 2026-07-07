object fmLoadFromCSV: TfmLoadFromCSV
  Left = 109
  Top = 177
  Width = 852
  Height = 588
  Caption = #1044#1072#1085#1085#1099#1077' '#1080#1079' '#1092#1072#1081#1083#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -10
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 836
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 91
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton3: TToolButton
      Left = 0
      Top = 0
      Action = acLoadOrders
    end
    object ToolButton1: TToolButton
      Left = 91
      Top = 0
      Action = acExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 38
    Width = 836
    Height = 511
    Align = alClient
    AutoFitColWidths = True
    DataSource = dsLine
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -10
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -10
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = 'csv'
    Filter = 'csv '#1092#1072#1081#1083#1099'|*.csv'
    Left = 96
    Top = 192
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 96
    Top = 136
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrintGrid: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1090#1072#1073#1083#1080#1094#1099
      ImageIndex = 0
    end
    object acLoadOrders: TAction
      Caption = #1047#1072#1075#1088#1091#1079#1082#1072' '#1079#1072#1082#1072#1079#1086#1074
      ImageIndex = 9
      ShortCut = 16460
      OnExecute = acLoadOrdersExecute
    end
  end
  object dsLine: TDataSource
    DataSet = quLine
    Left = 352
    Top = 200
  end
  object quLine: TRxMemoryData
    FieldDefs = <
      item
        Name = 'Date'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Nom'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PostName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PostNo'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PostGLN'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Address'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'AddressNo'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'AddressGLN'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'NameTovar'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Articul'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'BarCode'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Kol'
        DataType = ftString
        Size = 20
      end>
    Left = 352
    Top = 136
    object quLineDate: TStringField
      DisplayWidth = 35
      FieldName = 'Date'
      Size = 35
    end
    object quLineNom: TStringField
      DisplayWidth = 50
      FieldName = 'Nom'
      Size = 50
    end
    object quLinePostName: TStringField
      DisplayWidth = 100
      FieldName = 'PostName'
      Size = 200
    end
    object quLinePostNo: TStringField
      DisplayWidth = 50
      FieldName = 'PostNo'
      Size = 50
    end
    object quLinePostGLN: TStringField
      DisplayWidth = 50
      FieldName = 'PostGLN'
      Size = 50
    end
    object quLineAddress: TStringField
      DisplayWidth = 200
      FieldName = 'Address'
      Size = 200
    end
    object quLineAddressNo: TStringField
      DisplayWidth = 50
      FieldName = 'AddressNo'
      Size = 50
    end
    object quLineAddressGLN: TStringField
      DisplayWidth = 50
      FieldName = 'AddressGLN'
      Size = 50
    end
    object quLineNameTovar: TStringField
      DisplayWidth = 200
      FieldName = 'NameTovar'
      Size = 200
    end
    object quLineArticul: TStringField
      DisplayWidth = 40
      FieldName = 'Articul'
      Size = 40
    end
    object quLineBarCode: TStringField
      DisplayWidth = 50
      FieldName = 'BarCode'
      Size = 50
    end
    object quLineKol: TStringField
      DisplayWidth = 40
      FieldName = 'Kol'
      Size = 40
    end
  end
  object quWork: TADOQuery
    Connection = ADOConnection
    Parameters = <>
    Left = 240
    Top = 136
  end
  object ADOConnection: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=;Persist Security Info=True;User ID' +
      '=Test;Initial Catalog=beer_kh;Data Source=berloga;Use Procedure ' +
      'for Prepare=1;Auto Translate=True;Packet Size=4096;Workstation I' +
      'D=BERLOGA;Use Encryption for Data=False;Tag with column collatio' +
      'n when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 632
    Top = 128
  end
  object spOrderM: TADOStoredProc
    Connection = ADOConnection
    ProcedureName = 'Create_OrderM'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@DateInsert'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = Null
      end
      item
        Name = '@PostNo'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@AddressNo'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
        Value = Null
      end
      item
        Name = '@Buh'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
        Value = Null
      end
      item
        Name = '@Tara'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
        Value = Null
      end
      item
        Name = '@SotrudNo'
        Attributes = [paNullable]
        DataType = ftSmallint
        Precision = 5
        Value = Null
      end
      item
        Name = '@TipNo'
        Attributes = [paNullable]
        DataType = ftSmallint
        Precision = 5
        Value = Null
      end>
    Left = 448
    Top = 137
  end
end
