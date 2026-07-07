object fmPrintNaklP: TfmPrintNaklP
  Left = 474
  Top = 168
  Width = 323
  Height = 302
  Caption = 'fmPrintNaklP'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quNaklP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklP.Nom,NaklP.DateNakl,NaklP.Summa,NaklP.TipTara,NaklP.' +
        'VidNaklNo,'
      
        '       NaklP.SummaTara,Post.NameLong,Contracts.DateContract,Cont' +
        'racts.NameContract,'
      '       Contracts.NomContract,NaklP.ContractNo'
      
        'from Post,NaklP left outer join Contracts on (Contracts.Contract' +
        'No=NaklP.ContractNo)'
      'where NaklP.NaklNo=:NaklNo and'
      '      (Post.PostNo=NaklP.PostNo)')
    Left = 48
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = 0
      end>
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklP.Nom'
    end
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklP.DateNakl'
    end
    object quNaklPSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklP.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklPTipTara: TSmallintField
      FieldName = 'TipTara'
      Origin = 'BASE.NaklP.TipTara'
    end
    object quNaklPVidNaklNo: TSmallintField
      FieldName = 'VidNaklNo'
      Origin = 'BASE.NaklP.VidNaklNo'
    end
    object quNaklPSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.NaklP.SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklPNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklPDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
    object quNaklPNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quNaklPNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object quNaklPContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.NaklP.ContractNo'
    end
  end
  object quPrihod: TQuery
    OnCalcFields = quPrihodCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NameTovar,VidName,EdIzm,Kol, KolIn,Price,Tip,PrihNo,Spirt' +
        ',TipNDSValue  '
      'from'
      '(SELECT Tovar.NameTovar, VidTov.VidName,Tovar.EdIzm, Prihod.Kol,'
      '        DemandD.KolIn, Prihod.Price,  cast(1 as SmallInt) Tip,'
      '        Prihod.PrihNo, VidTov.Spirt, Prihod.TipNDS'
      
        ' FROM Tovar left outer join VidTov ON (VidTov.VidNo = Tovar.VidN' +
        'o),'
      '      Prihod left outer join DemandD ON ('
      '               (DemandD.TovarNo  =  Prihod.TovarNo) AND'
      '               (DemandD.PrihNo= Prihod.PrihNo) and'
      
        '               (DemandD.NaklNo = (SELECT DemandM.NaklNo FROM Dem' +
        'andM WHERE NaklPNo =  :NaklNo) ))'
      ' WHERE Tovar.TovarNo  =  Prihod.TovarNo AND'
      '       Prihod.NaklNo  =  :NaklNo'
      ' UNION ALL'
      
        ' SELECT Tara.NameTara, convert(varchar(30),'#39#39'), Tara.EdIzm,Priho' +
        'dTara.Kol,'
      '        0 KolIn, PrihodTara.Price, (CASE WHEN NaklP.TipTara>=3'
      '                                THEN cast(3 as SmallInt)'
      '                                ELSE cast(2 as SmallInt)'
      
        '                           END) Tip, PrihodTara.PrihNo,  cast(0 ' +
        'as SmallInt), PrihodTara.TipNDS'
      ' FROM Tara, PrihodTara, NaklP'
      ' WHERE Tara.TaraNo       =  PrihodTara.TaraNo  AND'
      '       PrihodTara.NaklNo =  NaklP.NaklNo       AND'
      '       PrihodTara.NaklNo =  :NaklNo) NaklPTmp, TipNDS'
      'WHERE NaklPTmp.TipNDS = TipNDS.TipNDS'
      'order by Tip, PrihNo ')
    Left = 128
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPrihodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPrihodVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quPrihodEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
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
    object quPrihodTip: TSmallintField
      FieldName = 'Tip'
    end
    object quPrihodPrihNo: TSmallintField
      FieldName = 'PrihNo'
    end
    object quPrihodSpirt: TSmallintField
      FieldName = 'Spirt'
    end
    object quPrihodPriceWONDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'PriceWONDS'
      Calculated = True
    end
    object quPrihodSumWONDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SumWONDS'
      Calculated = True
    end
    object quPrihodNDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'NDS'
      Calculated = True
    end
    object quPrihodKolIn: TBCDField
      FieldName = 'KolIn'
      Precision = 18
      Size = 3
    end
    object quPrihodTipNDSValue: TBCDField
      FieldName = 'TipNDSValue'
      Precision = 5
      Size = 2
    end
  end
  object quPostContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts, NaklP'
      'where  Contracts.PostNo=NaklP.PostNo and'
      '       NaklP.NaklNo=:NaklNo'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 216
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPostContractsNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quPostContractsNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object quPostContractsDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38805.457896782400000000
    ReportOptions.LastChange = 40358.966430300930000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 80
    Top = 176
    Datasets = <
      item
        DataSet = frxDBdsNaklP
        DataSetName = 'frxDBdsNaklP'
      end
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBPrihod3'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBdsNaklP: TfrxDBDataset
    UserName = 'frxDBdsNaklP'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Nom=Nom'
      'DateNakl=DateNakl'
      'Summa=Summa'
      'TipTara=TipTara'
      'VidNaklNo=VidNaklNo'
      'SummaTara=SummaTara'
      'NameLong=NameLong'
      'DateContract=DateContract'
      'NameContract=NameContract'
      'NomContract=NomContract'
      'ContractNo=ContractNo')
    DataSet = quNaklP
    Left = 80
    Top = 96
  end
  object frxDBdsPrihod: TfrxDBDataset
    UserName = 'frxDBdsPrihod'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NameTovar=NameTovar'
      'VidName=VidName'
      'EdIzm=EdIzm'
      'Kol=Kol'
      'Price=Price'
      'Tip=Tip'
      'PrihNo=PrihNo'
      'Spirt=Spirt'
      'PriceWONDS=PriceWONDS'
      'SumWONDS=SumWONDS'
      'NDS=NDS'
      'KolIn=KolIn')
    DataSet = quPrihod
    Left = 192
    Top = 112
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 224
    Top = 80
  end
  object quPrihod3: TQuery
    OnCalcFields = quPrihodCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NameTovar,VidName,EdIzm,Kol, KolIn,Price,Tip,PrihNo,Spirt' +
        ',InventoryNumber,SeriesNumber'
      'from'
      '(SELECT Tovar.NameTovar, VidTov.VidName,Tovar.EdIzm, Prihod.Kol,'
      '        DemandD.KolIn, Prihod.Price,  cast(1 as SmallInt) Tip,'
      
        '        Prihod.PrihNo, VidTov.Spirt, Prihod.InventoryNumber, Pri' +
        'hod.SeriesNumber'
      
        'FROM Tovar left outer join VidTov ON (VidTov.VidNo = Tovar.VidNo' +
        '),'
      '     Prihod left outer join DemandD ON ('
      '               (DemandD.TovarNo  =  Prihod.TovarNo) AND'
      
        '               (DemandD.NaklNo = (SELECT DemandM.NaklNo FROM Dem' +
        'andM WHERE NaklPNo =  :NaklNo) ))'
      'WHERE Tovar.TovarNo  =  Prihod.TovarNo AND'
      '      Prihod.NaklNo  =  :NaklNo'
      'UNION ALL'
      
        'SELECT Tara.NameTara, convert(varchar(30),'#39#39'), Tara.EdIzm,Prihod' +
        'Tara.Kol,'
      '       0 KolIn, PrihodTara.Price, (CASE WHEN NaklP.TipTara>=3'
      '                               THEN cast(3 as SmallInt)'
      '                               ELSE cast(2 as SmallInt)'
      
        '                          END) Tip, PrihodTara.PrihNo,  cast(0 a' +
        's SmallInt),'
      
        '       CONVERT(varchar(20),null) InventoryNumber,CONVERT(varchar' +
        '(20),null) SeriesNumber                   '
      'FROM Tara, PrihodTara, NaklP'
      'WHERE Tara.TaraNo       =  PrihodTara.TaraNo  AND'
      '      PrihodTara.NaklNo =  NaklP.NaklNo       AND'
      '      PrihodTara.NaklNo =  :NaklNo) NaklPTmp'
      'order by Tip, PrihNo ')
    Left = 176
    Top = 192
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPrihod3NameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPrihod3VidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quPrihod3EdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quPrihod3Kol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quPrihod3KolIn: TBCDField
      FieldName = 'KolIn'
      Precision = 18
      Size = 3
    end
    object quPrihod3Price: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quPrihod3Tip: TSmallintField
      FieldName = 'Tip'
    end
    object quPrihod3PrihNo: TSmallintField
      FieldName = 'PrihNo'
    end
    object quPrihod3Spirt: TSmallintField
      FieldName = 'Spirt'
    end
    object quPrihod3InventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      FixedChar = True
    end
    object quPrihod3SeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      FixedChar = True
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBPrihod3'
    CloseDataSource = False
    DataSet = quPrihod3
    Left = 232
    Top = 200
  end
end
