object fmCalcPrice: TfmCalcPrice
  Left = 397
  Top = 171
  BorderStyle = bsSingle
  Caption = #1056#1072#1089#1095#1077#1090' '#1094#1077#1085
  ClientHeight = 565
  ClientWidth = 494
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 16
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 494
    Height = 41
    AutoSize = True
    ButtonHeight = 39
    ButtonWidth = 83
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = acCalc
    end
    object ToolButton2: TToolButton
      Left = 83
      Top = 0
      Action = acExit
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 494
    Height = 82
    Align = alTop
    TabOrder = 1
    object RadioButton1: TRadioButton
      Left = 20
      Top = 20
      Width = 237
      Height = 21
      Caption = #1057' '#1091#1089#1090#1072#1085#1086#1074#1082#1086#1081' '#1087#1088#1086#1094#1077#1085#1090#1072' '#1085#1072#1094#1077#1085#1082#1080
      TabOrder = 0
      OnClick = RadioButton1Click
    end
    object RadioButton2: TRadioButton
      Left = 20
      Top = 49
      Width = 227
      Height = 21
      Caption = #1055#1086' '#1090#1077#1082#1091#1097#1080#1084' '#1087#1088#1086#1094#1077#1085#1090#1072#1084
      TabOrder = 1
      OnClick = RadioButton1Click
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 276
      Top = 49
      Width = 178
      Height = 24
      KeyField = 'ColnPriceNo'
      ListField = 'ColnPriceName'
      ListSource = dsColnPrice2
      TabOrder = 2
      OnExit = DBLookupComboBox1Exit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 123
    Width = 494
    Height = 442
    Align = alClient
    ColumnDefValues.AlwaysShowEditButton = True
    DataSource = dsSetColnPrice
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'ColnPriceName'
        Footers = <>
        Title.Caption = #1056#1072#1089#1089#1095#1077#1090#1085#1072#1103' '#1082#1086#1083#1086#1085#1082#1072' '#1094#1077#1085#1099
        Width = 172
      end
      item
        EditButtons = <>
        FieldName = 'Percent0'
        Footers = <>
        Title.Caption = #1055#1088#1086#1094#1077#1085#1090
        Width = 100
      end
      item
        DropDownRows = 20
        EditButtons = <>
        FieldName = 'BasePriceName'
        Footers = <>
        Title.Caption = #1041#1072#1079#1086#1074#1072#1103' '#1082#1086#1083#1086#1085#1082#1072' '#1094#1077#1085#1099
        Width = 177
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 192
    Top = 168
    object acCalc: TAction
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Hint = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' '#1094#1077#1085#1099
      ImageIndex = 1
      OnExecute = acCalcExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
  end
  object quSetColnPrice: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SPCP.ColnPrice ColnPriceNo, '
      
        '           ColnPrice.ColnPriceName,convert(decimal(10,2),0)  Per' +
        'cent0,'
      '           CONVERT(int,-100) KeyFields'
      '           '
      
        'from SetPriceColnPrice  SPCP join ColnPrice on SPCP.ColnPrice = ' +
        'ColnPrice.ColnPriceNo'
      'where Docno= :DocNo'
      ' and ColnPrice >=0'
      'order by ColnPrice.Order_')
    UpdateObject = UpdateSQL1
    Macros = <>
    Left = 72
    Top = 320
    ParamData = <
      item
        DataType = ftInteger
        Name = 'DocNo'
        ParamType = ptInput
      end>
    object quSetColnPriceColnPriceNo: TSmallintField
      FieldName = 'ColnPriceNo'
    end
    object quSetColnPriceColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      FixedChar = True
    end
    object quSetColnPricePercent0: TBCDField
      FieldName = 'Percent0'
      Precision = 10
      Size = 2
    end
    object quSetColnPriceKeyFields: TIntegerField
      FieldName = 'KeyFields'
    end
    object quSetColnPriceBasePriceName: TStringField
      FieldKind = fkLookup
      FieldName = 'BasePriceName'
      LookupDataSet = quColnPrice
      LookupKeyFields = 'ColnPriceNo'
      LookupResultField = 'ColnPriceName'
      KeyFields = 'KeyFields'
      Lookup = True
    end
  end
  object dsSetColnPrice: TDataSource
    DataSet = quSetColnPrice
    Left = 64
    Top = 384
  end
  object UpdateSQL1: TUpdateSQL
    Left = 56
    Top = 464
  end
  object dsSetPrice: TDataSource
    Left = 48
    Top = 208
  end
  object quColnPrice: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select  ColnPrice.*'
      'from ColnPrice'
      
        'where ColnPriceNo in (select ColnPriceNo from SetPriceD where Do' +
        'cNo=:DocNo) '
      '  and %where'
      'order by ColnPriceNo'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 56
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'DocNo'
        ParamType = ptInput
      end>
  end
  object quColnPrice2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from ColnPrice'
      'where ColnPriceNo >=0'
      'order by Order_')
    Left = 280
    Top = 232
    object quColnPrice2ColnPriceNo: TSmallintField
      FieldName = 'ColnPriceNo'
      Origin = 'BASE.ColnPrice.ColnPriceNo'
    end
    object quColnPrice2ColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      Origin = 'BASE.ColnPrice.ColnPriceName'
      FixedChar = True
    end
    object quColnPrice2ColnPriceNameShort: TStringField
      FieldName = 'ColnPriceNameShort'
      Origin = 'BASE.ColnPrice.ColnPriceNameShort'
      FixedChar = True
      Size = 10
    end
    object quColnPrice2Formula: TStringField
      FieldName = 'Formula'
      Origin = 'BASE.ColnPrice.Formula'
      FixedChar = True
      Size = 150
    end
    object quColnPrice2Order_: TSmallintField
      FieldName = 'Order_'
      Origin = 'BASE.ColnPrice.Order_'
    end
    object quColnPrice2Enabled: TBooleanField
      FieldName = 'Enabled'
      Origin = 'BASE.ColnPrice.Enabled'
    end
  end
  object dsColnPrice2: TDataSource
    DataSet = quColnPrice2
    Left = 280
    Top = 304
  end
  object quPercentColnPrice: TQuery
    DatabaseName = 'Base'
    Left = 232
    Top = 488
  end
end
