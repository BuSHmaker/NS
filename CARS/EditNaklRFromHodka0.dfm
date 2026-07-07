object fmEditNaklRFromHodka: TfmEditNaklRFromHodka
  Left = 62
  Top = 185
  Width = 890
  Height = 480
  Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1085#1080#1077' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 882
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 84
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton7: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton5: TToolButton
      Left = 8
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 16
      Top = 0
      Action = acEdit
    end
    object ToolButton3: TToolButton
      Left = 100
      Top = 0
      Action = acExit
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 312
    Width = 882
    Height = 141
    Align = alBottom
    TabOrder = 1
    object Memo1: TMemo
      Left = 1
      Top = 1
      Width = 880
      Height = 139
      Align = alClient
      Lines.Strings = (
        '')
      TabOrder = 0
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 38
    Width = 882
    Height = 274
    Align = alClient
    DataSource = dsDataEditNaklRFromHodka
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PointName'
        Title.Caption = #1041#1072#1079#1072' '#1076#1072#1085#1085#1099#1093
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PostName'
        Title.Caption = #1050#1083#1080#1077#1085#1090
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Address'
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Caption = #1058#1086#1074#1072#1088
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolNakl'
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1074' '#1088'/'#1085
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolFact'
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1089#1086#1073#1088#1072#1085#1086
        Width = 100
        Visible = True
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 392
    Top = 96
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acEdit: TAction
      Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1090#1100
      ImageIndex = 7
      OnExecute = acEditExecute
    end
  end
  object spDataEditNaklRFromHodka: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DataForEditNaklRFromHodka'
    Left = 232
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@HodkaNo'
        ParamType = ptInput
      end>
    object spDataEditNaklRFromHodkaPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spDataEditNaklRFromHodkaPostName: TStringField
      FieldName = 'PostName'
      FixedChar = True
      Size = 30
    end
    object spDataEditNaklRFromHodkaAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spDataEditNaklRFromHodkaNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spDataEditNaklRFromHodkaKolNakl: TBCDField
      FieldName = 'KolNakl'
      Precision = 18
      Size = 3
    end
    object spDataEditNaklRFromHodkaKolFact: TBCDField
      FieldName = 'KolFact'
      Precision = 18
      Size = 3
    end
    object spDataEditNaklRFromHodkaPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spDataEditNaklRFromHodkaPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spDataEditNaklRFromHodkaTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spDataEditNaklRFromHodkaAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
  end
  object dsDataEditNaklRFromHodka: TDataSource
    DataSet = spDataEditNaklRFromHodka
    Left = 240
    Top = 192
  end
  object spEditNaklRFromHodka: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.EditNaklRFromHodka'
    Left = 464
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@HodkaNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@PointNo'
        ParamType = ptInput
        Value = '8'
      end
      item
        DataType = ftSmallint
        Name = '@PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@AddressNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftBCD
        Name = '@KolFact'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@UserNo'
        ParamType = ptInput
      end>
    object spEditNaklRFromHodkaMessage: TStringField
      FieldName = 'Message'
      FixedChar = True
      Size = 255
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 600
    Top = 112
  end
end
