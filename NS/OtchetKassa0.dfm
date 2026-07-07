object fmOtchetKassa: TfmOtchetKassa
  Left = 259
  Top = 154
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1086' '#1076#1072#1090#1099
  ClientHeight = 408
  ClientWidth = 318
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 8
    Width = 6
    Height = 13
    Caption = #1089
  end
  object Label2: TLabel
    Left = 112
    Top = 8
    Width = 12
    Height = 13
    Caption = #1087#1086
  end
  object Label3: TLabel
    Left = 16
    Top = 48
    Width = 58
    Height = 13
    Caption = #1060#1080#1085'. '#1094#1077#1085#1090#1088
  end
  object deDateBegin: TDateEdit
    Left = 16
    Top = 24
    Width = 89
    Height = 21
    AutoSelect = False
    NumGlyphs = 2
    TabOrder = 0
  end
  object deDateEnd: TDateEdit
    Left = 112
    Top = 24
    Width = 89
    Height = 21
    AutoSelect = False
    NumGlyphs = 2
    TabOrder = 1
  end
  object cbFinCentre: TComboBox
    Left = 16
    Top = 64
    Width = 185
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 2
  end
  object bbOk: TBitBtn
    Left = 224
    Top = 24
    Width = 75
    Height = 25
    TabOrder = 3
    OnClick = bbOkClick
    Kind = bkOK
  end
  object bbCancel: TBitBtn
    Left = 224
    Top = 64
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 4
    Kind = bkCancel
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.513180601900000000
    ReportOptions.LastChange = 39334.792146076390000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 16
    Top = 344
    Datasets = <
      item
        DataSet = frxDBPlatP
        DataSetName = 'frxDBPlatP'
      end
      item
        DataSet = frxDBPlatR
        DataSetName = 'frxDBPlatR'
      end
      item
        DataSet = frxDBLastPotr
        DataSetName = 'frxDBLastPotr'
      end
      item
        DataSet = frxDBSaleCash
        DataSetName = 'frxDBSaleCash'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBPlatP: TfrxDBDataset
    UserName = 'frxDBPlatP'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Summa=Summa'
      'Name=Name'
      'Spravka=Spravka'
      'DatePlat=DatePlat'
      'Nom=Nom'
      'NameBuh=NameBuh'
      'FinCentreNo=FinCentreNo'
      'FinCentreName=FinCentreName')
    DataSet = quPlatP
    Left = 8
    Top = 288
  end
  object dsPlatP: TDataSource
    DataSet = quPlatP
    Left = 8
    Top = 240
  end
  object quPlatR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        ' SELECT Summa, [Name], Spravka, DatePlat, Nom, TTT.FinCentreNo, ' +
        'FinCentre.FinCentreName'
      ' FROM ('
      ' SELECT PlatR.Summa, convert(varchar(50),Post.Name) [Name],'
      '        convert(varchar(250),PlatR.Spravka) Spravka,'
      '        PlatR.DatePlat,PlatR.Nom,PlatR.FinCentreNo'
      ' FROM   PlatR join Post on (Post.PostNo=PlatR.PostNo)'
      ' WHERE  (PlatR.DatePlat>=:DateBegin) and'
      '        (PlatR.DatePlat<=:DateEnd)   and'
      '        (PlatR.Buh=:Buh)'
      ' UNION ALL'
      
        ' SELECT PlatRKassa.Summa,convert(varchar(50),PostKassa.NamePost)' +
        ' [Name],'
      '        convert(varchar(250),PlatRKassa.Spravka) Spravka,'
      
        '        PlatRKassa.DatePlat, PlatRKassa.Nom,PlatRKassa.FinCentre' +
        'No'
      
        ' FROM   PlatRKassa join PostKassa on (PostKassa.PostNo=PlatRKass' +
        'a.PostNo)'
      ' WHERE  (PlatRKassa.DatePlat>=:DateBegin) and'
      '        (PlatRKassa.DatePlat<=:DateEnd)   and'
      '        (PlatRKassa.Buh=:Buh)'
      
        ' ) AS TTT JOIN FinCentre ON TTT.FinCentreNo=FinCentre.FinCentreN' +
        'o'
      'order by TTT.FinCentreNo,DatePlat,Nom'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 64
    Top = 176
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2001'
      end
      item
        DataType = ftDateTime
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2001'
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
      end>
    object quPlatRSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quPlatRName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 50
    end
    object quPlatRSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 250
    end
    object quPlatRDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object quPlatRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quPlatRFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
    end
    object quPlatRFinCentreName: TStringField
      FieldName = 'FinCentreName'
      FixedChar = True
      Size = 50
    end
  end
  object frxDBPlatR: TfrxDBDataset
    UserName = 'frxDBPlatR'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Summa=Summa'
      'Name=Name'
      'Spravka=Spravka'
      'DatePlat=DatePlat'
      'Nom=Nom'
      'FinCentreNo=FinCentreNo'
      'FinCentreName=FinCentreName')
    DataSet = quPlatR
    Left = 64
    Top = 288
  end
  object dsPlatR: TDataSource
    DataSet = quPlatR
    Left = 64
    Top = 240
  end
  object quPlatP: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OtchetKassaPlatP'
    Left = 8
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDate
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Buh'
        ParamType = ptInput
        Value = '1'
      end>
    object quPlatPSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quPlatPName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 50
    end
    object quPlatPSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 250
    end
    object quPlatPDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object quPlatPNom: TIntegerField
      FieldName = 'Nom'
    end
    object quPlatPNameBuh: TStringField
      FieldName = 'NameBuh'
      FixedChar = True
      Size = 6
    end
    object quPlatPFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
    end
    object quPlatPFinCentreName: TStringField
      FieldName = 'FinCentreName'
      FixedChar = True
      Size = 50
    end
  end
  object quSaleCash: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OtchetKassaSummaSaleCash'
    Left = 168
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDate
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = '@DateEnd'
        ParamType = ptInput
      end>
    object quSaleCashSumma: TBCDField
      FieldName = 'Summa'
      Precision = 10
      Size = 2
    end
  end
  object quLastPotr: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OtchetKassaSummaLast'
    Left = 112
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDate
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Buh'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@LastPostNo'
        ParamType = ptInput
      end>
  end
  object frxDBLastPotr: TfrxDBDataset
    UserName = 'frxDBLastPotr'
    CloseDataSource = False
    DataSet = quLastPotr
    Left = 112
    Top = 232
  end
  object frxDBSaleCash: TfrxDBDataset
    UserName = 'frxDBSaleCash'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Summa=Summa')
    DataSet = quSaleCash
    Left = 168
    Top = 224
  end
end
