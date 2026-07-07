object fmPrintNakl2: TfmPrintNakl2
  Left = 182
  Top = 161
  Width = 781
  Height = 492
  Caption = 'fmPrintNakl2'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 16
    Top = 256
    Width = 393
    Height = 185
    Caption = #1055#1077#1095#1072#1090#1100' '#1074#1086#1079#1074#1088#1072#1090#1085#1099#1093' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 416
    Top = 256
    Width = 329
    Height = 188
    Caption = #1050#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1080' '#1053#1044#1057' '#1082' '#1074#1086#1079#1074#1088#1072#1090#1085#1099#1084' '#1085#1072#1082#1083#1072#1076#1085#1099#1084
    TabOrder = 1
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38733.507689548600000000
    ReportOptions.LastChange = 38764.404245775460000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 96
    Top = 200
    Datasets = <
      item
        DataSet = frxDBNaklP
        DataSetName = 'frxDBNaklP'
      end
      item
        DataSet = frxDBPrihodTovar
        DataSetName = 'frxDBPrihodTovar'
      end>
    Variables = <
      item
        Name = ' SummaOut'
        Value = Null
      end
      item
        Name = ' SummaWithOutNDS'
        Value = Null
      end>
    Style = <>
  end
  object quPrihodTara: TQuery
    OnCalcFields = quPrihodTaraCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PrihodTara.Kol,PrihodTara.Price,Tara.NameTara,'
      '       CONVERT(FLOAT,PrihodTara.Price/1.2) PriceWithOutNDS'
      'from PrihodTara,Tara'
      'where PrihodTara.NaklNo=:NaklNo and'
      '      PrihodTara.TaraNo=Tara.TaraNo'
      'order by PrihNo         '
      ' ')
    Left = 112
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPrihodTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.PrihodTara.Kol'
      Precision = 18
      Size = 3
    end
    object quPrihodTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.PrihodTara.Price'
      Precision = 18
      Size = 6
    end
    object quPrihodTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quPrihodTaraPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quPrihodTaraSummaWithOutNDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaWithOutNDS'
      Calculated = True
    end
  end
  object dsPrihodTara: TDataSource
    DataSet = quPrihodTara
    Left = 112
    Top = 88
  end
  object frxDBPrihodTara: TfrxDBDataset
    UserName = 'frxDBPrihodTara'
    CloseDataSource = False
    DataSource = dsPrihodTara
    Left = 104
    Top = 144
  end
  object quNaklP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklP.DateNakl,NaklP.Nom,Post.NameLong,Post.CodeNDS,Post.' +
        'NoSvidNDS,'
      '       Post.Address,Post.Phone,NaklP.SummaTara, NaklP.Summa'
      'from NaklP,Post'
      'where NaklP.NaklNo=:NaklNo and'
      '      NaklP.PostNo=Post.PostNo'
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 224
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklP.DateNakl'
    end
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklP.Nom'
    end
    object quNaklPNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklPSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.NaklP.SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklPCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quNaklPNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 8
    end
    object quNaklPAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 30
    end
    object quNaklPPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quNaklPSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklP.Summa'
      Precision = 18
      Size = 2
    end
  end
  object quMyPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.NameLong,Post.OKPO,Post.CodeNDS,Post.NoSvidNDS,'
      '       Post.Address,Post.Phone,MFO,RS'
      'from Post'
      'where PostNo=:PostNo       ')
    Left = 296
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptUnknown
      end>
    object quMyPostNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'Post.NameLong'
      Size = 40
    end
    object quMyPostOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'Post.OKPO'
      Size = 10
    end
    object quMyPostCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'Post.CodeNDS'
      Size = 12
    end
    object quMyPostNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'Post.NoSvidNDS'
      Size = 8
    end
    object quMyPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'Post.Address'
      Size = 100
    end
    object quMyPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'Post.Phone'
      Size = 15
    end
    object quMyPostMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object quMyPostRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438487129600000000
    ReportOptions.LastChange = 38741.633138877320000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport2GetValue
    Left = 160
    Top = 200
    Datasets = <
      item
        DataSet = frxDBPrihodTara
        DataSetName = 'frxDBPrihodTara'
      end
      item
        DataSet = frxDBNaklP
        DataSetName = 'frxDBNaklP'
      end
      item
        DataSet = frxDBMyPost
        DataSetName = 'frxDBMyPost'
      end>
    Variables = <>
    Style = <>
  end
  object quLimitDolgTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select LimitDolgTara.PostNo,Post.Name,Tara.NameTara,'
      
        '       LimitDolgTara.Kol,AddressPost.Address, AddressPost.Addres' +
        'sNo'
      'from LimitDolgTara,Tara,Post,AddressPost'
      'where LimitDolgTara.PostNo=Post.PostNo and'
      '      LimitDolgTara.PostNo=AddressPost.PostNo and'
      '      LimitDolgTara.AddressNo=AddressPost.AddressNo and'
      '      LimitDolgTara.TaraNo=Tara.TaraNo'
      'order by Post.Name, AddressPost.Address, Tara.NameTara')
    Left = 456
    Top = 32
    object quLimitDolgTaraPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.LimitDolgTara.PostNo'
    end
    object quLimitDolgTaraName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quLimitDolgTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quLimitDolgTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.LimitDolgTara.Kol'
      Precision = 10
      Size = 0
    end
    object quLimitDolgTaraAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quLimitDolgTaraAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.AddressPost.AddressNo'
    end
  end
  object dsLimitDolgTara: TDataSource
    DataSet = quLimitDolgTara
    Left = 456
    Top = 88
  end
  object frxDBLimitDolgTara: TfrxDBDataset
    UserName = 'frxDBLimitDolgTara'
    CloseDataSource = False
    DataSource = dsLimitDolgTara
    Left = 456
    Top = 144
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438487129600000000
    ReportOptions.LastChange = 38875.566283460650000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    Left = 456
    Top = 200
    Datasets = <
      item
        DataSet = frxDBLimitDolgTara
        DataSetName = 'frxDBLimitDolgTara'
      end>
    Variables = <>
    Style = <>
  end
  object quRashodBreak: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Rashod.TovarNo,KolBreak,KolSub,KolAdd,PriceOut Price,Tova' +
        'r.NameTovar,Tovar.EdIzm,'
      
        '           cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float) ' +
        'PriceWithOutNDS'
      'from Rashod,Tovar, TipNDS'
      'where (Rashod.NaklNo=:NaklNo)      and'
      
        '      (ISNULL(KolBreak,0)<>0 or ISNULL(KolSub,0)<>0 or ISNULL(Ko' +
        'lAdd,0)<>0) and'
      '      (Rashod.TovarNo=Tovar.TovarNo)  and'
      '       (Rashod.TipNDS = TipNDS.TipNDS)'
      'union all'
      
        'select RashodTara.TaraNo TovarNo,KolBreak,KolSub,KolAdd,RashodTa' +
        'ra.Price,Tara.NameTara NameTovar,'
      '       CONVERT(VarChar(5),'#39#39') EdIzm,'
      '       CASE'
      
        '        WHEN  RashodTara.TipTara=3  THEN cast(RashodTara.Price/(' +
        '100+TipNDS.TipNDSValue)*100 as float)'
      '       ELSE'
      '        cast(RashodTara.Price as float)'
      '       END PriceWithOutNDS'
      ''
      'from RashodTara,Tara,NaklR,TipNDS'
      'where (RashodTara.TipTara=3) and'
      '      (RashodTara.NaklNo=:NaklNo)      and'
      '      (RashodTara.NaklNo=NaklR.NaklNo) and'
      '      (RashodTara.TaraNo=Tara.TaraNo)  and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS)  and'
      
        '      ( ISNULL(KolBreak,0)<>0 or ISNULL(KolSub,0)<>0 or ISNULL(K' +
        'olAdd,0)<>0 )'
      '      '
      ' '
      ' '
      ' '
      ' ')
    Left = 544
    Top = 33
    ParamData = <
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
    object quRashodBreakKolBreak: TBCDField
      FieldName = 'KolBreak'
      Precision = 18
      Size = 3
    end
    object quRashodBreakKolSub: TBCDField
      FieldName = 'KolSub'
      Precision = 18
      Size = 3
    end
    object quRashodBreakKolAdd: TBCDField
      FieldName = 'KolAdd'
      Precision = 18
      Size = 3
    end
    object quRashodBreakPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quRashodBreakNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodBreakEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodBreakTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodBreakPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438487129600000000
    ReportOptions.LastChange = 41955.522662303240000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport4GetValue
    Left = 544
    Top = 200
    Datasets = <
      item
        DataSet = frxDBNaklRBreak
        DataSetName = 'frxDBNaklRBreak'
      end
      item
        DataSet = frxDBDataset4
        DataSetName = 'frxDBRashodBreak'
      end>
    Variables = <>
    Style = <>
  end
  object dsRashodBreak: TDataSource
    DataSet = quRashodBreak
    Left = 544
    Top = 88
  end
  object quNaklRBreak: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.Nom,NaklR.DateNakl,Post.NameLong,AddressPost.Addres' +
        's'
      
        'from NaklR left outer join AddressPost on (AddressPost.PostNo=Na' +
        'klR.PostNo and AddressPost.AddressNo=NaklR.AddressNo),'
      '     Post'
      'where NaklR.NaklNo=:NaklNo and'
      '      NaklR.PostNo=Post.PostNo'
      ' '
      ' '
      ' ')
    Left = 632
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRBreakNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklRBreakDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRBreakNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklRBreakAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
  object quPostContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts, NaklP'
      'where  Contracts.PostNo=NaklP.PostNo and'
      'NaklP.NaklNo=:NaklNo'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 368
    Top = 32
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
  object frxDBNaklP: TfrxDBDataset
    UserName = 'frxDBNaklP'
    CloseDataSource = False
    DataSet = quNaklP
    Left = 216
    Top = 152
  end
  object frxDBMyPost: TfrxDBDataset
    UserName = 'frxDBMyPost'
    CloseDataSource = False
    DataSet = quMyPost
    Left = 296
    Top = 144
  end
  object frxDBNaklRBreak: TfrxDBDataset
    UserName = 'frxDBNaklRBreak'
    CloseDataSource = False
    DataSet = quNaklRBreak
    Left = 640
    Top = 144
  end
  object quPrihod: TQuery
    OnCalcFields = quPrihodCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Prihod.Kol,Prihod.Price,Tovar.NameTovar,'
      '       CONVERT(FLOAT,Prihod.Price/1.2) PriceWithOutNDS'
      'from Prihod,Tovar'
      'where Prihod.NaklNo=:NaklNo and'
      '      Prihod.TovarNo=Tovar.TovarNo'
      'order by PrihNo         '
      ' ')
    Left = 32
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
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
    object quPrihodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPrihodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quPrihodSummaWithOutNDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaWithOutNDS'
      Calculated = True
    end
  end
  object dsPrihod: TDataSource
    DataSet = quPrihod
    Left = 32
    Top = 88
  end
  object frxDBPrihodTovar: TfrxDBDataset
    UserName = 'frxDBPrihodTovar'
    CloseDataSource = False
    DataSource = dsPrihod
    Left = 32
    Top = 144
  end
  object quNaklRRet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklRRet.Nom,NaklRRet.DateNakl,Post.NameLong,NaklRRet.Sum' +
        'maOut,NaklRRet.SummaRetTara,'
      
        '       NaklRRet.SummaSaleTara,NaklRRet.PostNo, AddressPost.Addre' +
        'ss,'
      
        '       Post.Address Address2, Post.Phone, Post.MFO, Post.OKPO, P' +
        'ost.RS'
      'from NaklRRet,Post, AddressPost'
      'where NaklRRet.NaklNo=:NaklNo and'
      '      NaklRRet.PostNo=Post.PostNo and'
      '      NaklRRet.AddressNo = AddressPost.AddressNo and'
      '      Post.PostNo = AddressPost.PostNo'
      '  ')
    Left = 48
    Top = 280
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRRetNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklRRet.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklRRetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklRRet.DateNakl'
    end
    object quNaklRRetNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklRRetSummaOut: TBCDField
      FieldName = 'SummaOut'
      Origin = 'BASE.NaklRRet.SummaOut'
      Precision = 18
      Size = 2
    end
    object quNaklRRetSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Origin = 'BASE.NaklRRet.SummaRetTara'
      Precision = 18
      Size = 2
    end
    object quNaklRRetSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Origin = 'BASE.NaklRRet.SummaSaleTara'
      Precision = 18
      Size = 2
    end
    object quNaklRRetPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklRRet.PostNo'
    end
    object quNaklRRetAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 200
    end
    object quNaklRRetAddress2: TStringField
      FieldName = 'Address2'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quNaklRRetPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quNaklRRetMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object quNaklRRetOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object quNaklRRetRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
  end
  object quRashodRet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  CONVERT(tinyint,0) Tip, RashodRet.RasNo,Tovar.NameTovar,' +
        ' RashodRet.Kol, RashodRet.PriceOut, VidTov.VidName,Tovar.EdIzm,'
      
        '           cast(RashodRet.PriceOut/(100+TipNDS.TipNDSValue)*100 ' +
        'as float) PriceWithOutNDS,'
      '           InfoParty.SeriesNumber, InfoParty.InventoryNumber'
      
        'from Tovar          left outer join VidTov on Tovar.VidNo=VidTov' +
        '.VidNo ,'
      
        '        RashodRet left outer join InfoParty on (InfoParty.TovarN' +
        'o = RashodRet.TovarNo and    InfoParty.PartyNo = RashodRet.Party' +
        'No), TipNDS'
      'where RashodRet.NaklNo=:NaklNo                  and'
      '      RashodRet.TovarNo=Tovar.TovarNo         and'
      '      RashodRet.TipNDS = TipNDS.TipNDS      '
      'UNION ALL'
      
        'select CONVERT(tinyint,1) Tip, RashodTaraRet.RasNo,Tara.NameTara' +
        ',RashodTaraRet.Kol,RashodTaraRet.Price,'#39#39',Tara.EdIzm,'
      
        '         cast(RashodTaraRet.Price/(100+TipNDS.TipNDSValue)*100 a' +
        's float) PriceWithOutNDS,'#39#39','#39#39
      '  from RashodTaraRet,Tara, TipNDS'
      'where RashodTaraRet.NaklNo=:NaklNo and'
      '      RashodTaraRet.TaraNo=Tara.TaraNo and'
      '      RashodTaraRet.TipNDS=TipNDS.TipNDS and'
      '      RashodTaraRet.TipTara=3'
      ''
      'order by Tip,RasNo       ')
    Left = 120
    Top = 280
    ParamData = <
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
    object quRashodRetNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodRetKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodRet.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodRetPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.RashodRet.PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashodRetVidName: TStringField
      FieldName = 'VidName'
      Origin = 'BASE.VidTov.VidName'
      FixedChar = True
      Size = 30
    end
    object quRashodRetEdIzm: TStringField
      FieldName = 'EdIzm'
      Origin = 'BASE.Tovar.EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodRetPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodRetSeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      FixedChar = True
    end
    object quRashodRetInventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      FixedChar = True
    end
  end
  object quRashodTaraRet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Tara.NameTara,RashodTaraRet.Kol,RashodTaraRet.Price,Tara.' +
        'EdIzm,'
      '       RashodTaraRet.TipTara ,'
      
        '       cast(RashodTaraRet.Price/(100+TipNDS.TipNDSValue)*100 as ' +
        'float) PriceWithOutNDS'
      'from RashodTaraRet,Tara, TipNDS'
      'where RashodTaraRet.NaklNo=:NaklNo and'
      '      RashodTaraRet.TaraNo=Tara.TaraNo and'
      '      RashodTaraRet.TipNDS=TipNDS.TipNDS and'
      '      RashodTaraRet.TipTara <> 3'
      'order by RashodTaraRet.RasNo      ')
    Left = 216
    Top = 280
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTaraRetNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodTaraRetKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodTaraRet.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTaraRetPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RashodTaraRet.Price'
      Precision = 18
      Size = 2
    end
    object quRashodTaraRetEdIzm: TStringField
      FieldName = 'EdIzm'
      Origin = 'BASE.Tara.EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodTaraRetTipTara: TSmallintField
      FieldName = 'TipTara'
      Origin = 'BASE.RashodTaraRet.TipTara'
    end
    object quRashodTaraRetPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
  end
  object frxReport5: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39041.719636493100000000
    ReportOptions.LastChange = 42560.566341053200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport5GetValue
    Left = 48
    Top = 392
    Datasets = <
      item
        DataSet = frxDBMyPost
        DataSetName = 'frxDBMyPost'
      end
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxNaklRRet'
      end
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxRashodRet'
      end
      item
        DataSet = frxDBDataset3
        DataSetName = 'frxRashodTaraRet'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxNaklRRet'
    CloseDataSource = False
    DataSet = quNaklRRet
    Left = 48
    Top = 344
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxRashodRet'
    CloseDataSource = False
    DataSet = quRashodRet
    Left = 120
    Top = 344
  end
  object frxDBDataset3: TfrxDBDataset
    UserName = 'frxRashodTaraRet'
    CloseDataSource = False
    DataSet = quRashodTaraRet
    Left = 216
    Top = 344
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.Address, Post.Phone, Post.CodeNDS, Post.NoSvidNDS, P' +
        'ost.NameLong,'
      
        '       NaklR.Nom, NaklR.DateNakl, NaklRRet.DateNakl DateNaklRet,' +
        ' NaklRRet.Nom NomRet'
      'from NaklR,Post,NaklRRet'
      'where (NaklR.NaklNo=:NaklR_NaklNo) and'
      '      (NaklR.PostNo=Post.PostNo) and'
      '      (NaklRRet.NaklNo=:NaklRRet_NaklNo)'
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 438
    Top = 286
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklRRet_NaklNo'
        ParamType = ptInput
      end>
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      Size = 30
    end
    object quNaklRPhone: TStringField
      FieldName = 'Phone'
      Size = 15
    end
    object quNaklRCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Size = 12
    end
    object quNaklRNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Size = 8
    end
    object quNaklRNameLong: TStringField
      FieldName = 'NameLong'
      Size = 40
    end
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRDateNaklRet: TDateTimeField
      FieldName = 'DateNaklRet'
      Origin = 'BASE.NaklRRet.DateNakl'
    end
    object quNaklRNomRet: TStringField
      FieldName = 'NomRet'
      Origin = 'BASE.NaklRRet.Nom'
      FixedChar = True
      Size = 10
    end
  end
  object quSelfPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.Address,Post.Phone,Post.CodeNDS,Post.NoSvidNDS,Post.' +
        'NameLong'
      'from Post'
      'where (PostNo=:PostNo)'
      '')
    Left = 486
    Top = 286
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quSelfPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quSelfPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quSelfPostCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quSelfPostNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 9
    end
    object quSelfPostNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
  end
  object quRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklRRet.DateNakl, -RashodRet.Kol Kol,'
      
        '       PriceOut Price, cast(PriceOut/(100+TipNDS.TipNDSValue)*10' +
        '0 as float) PriceWithOutNDS,'
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovar + CASE WHEN VidTov.PrintAkziz=1 ' +
        'and RTRIM(LTRIM(ISNULL(VidTov.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+VidTov.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovar'
      '           END     NameTovar, '
      
        '           CASE WHEN (VidTov.PrintAkziz=1 or VidTov.IsImport=1) ' +
        'and RTRIM(LTRIM(ISNULL(VidTov.CodeUKT,'#39#39')))<> '#39#39
      '                     THEN VidTov.CodeUKT ELSE '#39#39' '
      '           END CodeUKT,'
      '       Tovar.EdIzm,'
      '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason,'
      '       CONVERT(SmallInt,1) Tip,RasNo, RashodRet.TipNDS'
      
        'from RashodRet,NaklRRet,TipNDS,Tovar left outer join VidTov on (' +
        'Tovar.VidNo = VidTov.VidNo)'
      'where (RashodRet.NaklNo=:NaklRRet_NaklNo)     and'
      '      (RashodRet.Rashod_NaklNo=:NaklR_NaklNo) and'
      '      (NaklRRet.NaklNo=RashodRet.NaklNo)      and'
      '      (RashodRet.TovarNo=Tovar.TovarNo)        and'
      '      (RashodRet.TipNDS = TipNDS.TipNDS)      '
      'union all'
      'select NaklRRet.DateNakl,-RashodTaraRet.Kol Kol,'
      
        '       RashodTaraRet.Price Price, cast(RashodTaraRet.Price/(100+' +
        'TipNDS.TipNDSValue)*100 as float) PriceWithOutNDS,'
      '       Tara.NameTara NameTovar, '#39#39' CodeUKT, Tara.EdIzm,'
      '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason,'
      '       CONVERT(SmallInt,2) Tip,RasNo, RashodTaraRet.TipNDS'
      'from RashodTaraRet,Tara,NaklRRet,TipNDS'
      'where (RashodTaraRet.NaklNo=:NaklRRet_NaklNo)    and'
      '      (RashodTaraRet.RashodTara_NaklNo=:NaklR_NaklNo) and'
      '      (NaklRRet.NaklNo=RashodTaraRet.NaklNo)     and'
      '      (RashodTaraRet.TaraNo=Tara.TaraNo)         and'
      '      (RashodTaraRet.TipTara=3)  and'
      '      (RashodTaraRet.TipNDS = TipNDS.TipNDS)'
      'order by Tip,RasNo')
    Left = 560
    Top = 288
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
        Value = 2012
      end
      item
        DataType = ftInteger
        Name = 'NaklRRet_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklRRet_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end>
    object quRashodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodPrice: TBCDField
      FieldName = 'Price'
      Precision = 22
      Size = 6
    end
    object quRashodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodReason: TStringField
      FieldName = 'Reason'
      FixedChar = True
      Size = 10
    end
    object quRashodTip: TSmallintField
      FieldName = 'Tip'
    end
    object quRashodRasNo: TSmallintField
      FieldName = 'RasNo'
    end
    object quRashodTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object quRashodCodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
  end
  object quPostContracts2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract,'
      
        '           (NameContract+'#39' '#8470' '#39'+ NomContract + '#39' '#1086#1090' '#39'+Convert(var' +
        'char(10), DateContract,104)) FullNameContract'
      'from Contracts, NaklR'
      'where  Contracts.PostNo=NaklR.PostNo and'
      'NaklR.NaklNo=:NaklNo'
      'order by Contracts.TipContract, Contracts.DateContract DESC'
      '')
    Left = 656
    Top = 288
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPostContracts2NameContract: TStringField
      FieldName = 'NameContract'
      FixedChar = True
      Size = 50
    end
    object quPostContracts2NomContract: TStringField
      FieldName = 'NomContract'
      FixedChar = True
      Size = 10
    end
    object quPostContracts2DateContract: TDateTimeField
      FieldName = 'DateContract'
    end
    object quPostContracts2FullNameContract: TStringField
      FieldName = 'FullNameContract'
      FixedChar = True
      Size = 77
    end
  end
  object quContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts'
      'where  Contracts.PostNo=:PostNo'
      'order by Contracts.TipContract, Contracts.DateContract DESC'
      '')
    Left = 288
    Top = 280
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quContractsNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quContractsNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts.NomContract'
      FixedChar = True
      Size = 10
    end
    object quContractsDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 472
    Top = 392
  end
  object quNaklR2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.Address, Post.Phone, Post.CodeNDS, Post.NoSvidNDS, P' +
        'ost.NameLong,'
      
        '          NaklR.Nom,  NaklR.DateNakl, NaklR.DateNakl DateNaklRet' +
        ', convert(varchar,NaklR.Nom) NomRet'
      'from NaklR, Post'
      'where (NaklR.NaklNo =:NaklR_NaklNo) and'
      '           (NaklR.PostNo = Post.PostNo)')
    Left = 592
    Top = 376
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end>
    object quNaklR2Address: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quNaklR2Phone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quNaklR2CodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quNaklR2NoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 9
    end
    object quNaklR2NameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklR2Nom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklR2DateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklR2DateNaklRet: TStringField
      FieldName = 'DateNaklRet'
      FixedChar = True
      Size = 10
    end
    object quNaklR2NomRet: TStringField
      FieldName = 'NomRet'
      FixedChar = True
      Size = 1
    end
  end
  object quRashod2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT NaklR.DateNakl, CONVERT(varchar(10),'#39#1073#1110#1081#39') Reason,'
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovar + CASE WHEN VidTov.PrintAkziz=1 ' +
        'and RTRIM(LTRIM(ISNULL(VidTov.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+VidTov.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovar'
      '           END     NameTovar, '
      
        '           CASE WHEN (VidTov.PrintAkziz=1 or VidTov.IsImport=1) ' +
        'and RTRIM(LTRIM(ISNULL(VidTov.CodeUKT,'#39#39')))<> '#39#39
      '                     THEN VidTov.CodeUKT ELSE '#39#39' '
      '           END CodeUKT,'
      '       Tovar.EdIzm,'
      '       -Rashod.KolBreak Kol, Rashod.PriceOut Price,'
      
        '       CAST(Rashod.PriceOut/(100+TipNDS.TipNDSValue)*100 as floa' +
        't) PriceWithOutNDS,'
      '       CONVERT(SmallInt,1) Tip,RasNo, Rashod.TipNDS'
      
        'FROM NaklR, Rashod, TipNDS, Tovar left outer join VidTov on (Tov' +
        'ar.VidNo = VidTov.VidNo)'
      'WHERE NaklR.NaklNo  = Rashod.NaklNo'
      '  and Tovar.TovarNo = Rashod.TovarNo'
      '  and NaklR.NaklNo = :NaklR_NaklNo'
      '  and ISNULL(KolBreak,0) <> 0 '
      '  and (Rashod.TipNDS = TipNDS.TipNDS)'
      'UNION ALL'
      'SELECT NaklR.DateNakl, CONVERT(varchar(10),'#39#1085#1077#1076#1086#1074#1086#1079#39') Reason,'
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovar + CASE WHEN VidTov.PrintAkziz=1 ' +
        'and RTRIM(LTRIM(ISNULL(VidTov.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+VidTov.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovar'
      '           END     NameTovar, '
      
        '           CASE WHEN (VidTov.PrintAkziz=1 or VidTov.IsImport=1) ' +
        'and RTRIM(LTRIM(ISNULL(VidTov.CodeUKT,'#39#39')))<> '#39#39
      '                     THEN VidTov.CodeUKT ELSE '#39#39' '
      '           END CodeUKT,'
      '       Tovar.EdIzm,'
      '       -Rashod.KolSub Kol, Rashod.PriceOut Price,'
      
        '       CAST(Rashod.PriceOut/(100+TipNDS.TipNDSValue)*100 as floa' +
        't) PriceWithOutNDS,'
      '       CONVERT(SmallInt,1) Tip,RasNo, Rashod.TipNDS'
      
        'FROM NaklR, Rashod, TipNDS,Tovar left outer join VidTov on (Tova' +
        'r.VidNo = VidTov.VidNo)'
      'WHERE NaklR.NaklNo = Rashod.NaklNo'
      '  and Tovar.TovarNo = Rashod.TovarNo'
      '  and NaklR.NaklNo = :NaklR_NaklNo'
      '  and ISNULL(KolSub,0) <> 0'
      '  and (Rashod.TipNDS = TipNDS.TipNDS)'
      'UNION ALL'
      'SELECT NaklR.DateNakl, CONVERT(varchar(10),'#39#1085#1072#1076#1083#1080#1096#1086#1082#39') Reason,'
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovar + CASE WHEN VidTov.PrintAkziz=1 ' +
        'and RTRIM(LTRIM(ISNULL(VidTov.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+VidTov.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovar'
      '           END     NameTovar, '
      
        '           CASE WHEN (VidTov.PrintAkziz=1 or VidTov.IsImport=1) ' +
        'and RTRIM(LTRIM(ISNULL(VidTov.CodeUKT,'#39#39')))<> '#39#39
      '                     THEN VidTov.CodeUKT ELSE '#39#39' '
      '           END CodeUKT,'
      '       Tovar.EdIzm,'
      '       Rashod.KolAdd Kol, Rashod.PriceOut Price,'
      
        '       CAST(Rashod.PriceOut/(100+TipNDS.TipNDSValue)*100 as floa' +
        't) PriceWithOutNDS,'
      '       CONVERT(SmallInt,1) Tip,RasNo, Rashod.TipNDS'
      
        'FROM NaklR, Rashod, TipNDS,Tovar left outer join VidTov on (Tova' +
        'r.VidNo = VidTov.VidNo)'
      'WHERE NaklR.NaklNo = Rashod.NaklNo'
      '  and Tovar.TovarNo = Rashod.TovarNo'
      '  and NaklR.NaklNo = :NaklR_NaklNo'
      '  and ISNULL(KolAdd,0) <> 0'
      '  and (Rashod.TipNDS = TipNDS.TipNDS)'
      'UNION All'
      'SELECT NaklR.DateNakl, CONVERT(varchar(10),'#39#1073#1110#1081#39') Reason,'
      '       Tara.NameTara, '#39#39' CodeUKT,Tara.EdIzm,'
      '       -RashodTara.KolBreak, RashodTara.Price,'
      
        '       CAST(RashodTara.Price/(100+TipNDS.TipNDSValue)*100 as flo' +
        'at) PriceWithOutNDS,'
      '       CONVERT(SmallInt,2) Tip,RasNo, RashodTara.TipNDS'
      'FROM NaklR, RashodTara, Tara, TipNDS'
      'WHERE NaklR.NaklNo = RashodTara.NaklNo'
      '  and Tara.TaraNo = RashodTara.TaraNo'
      '  and NaklR.NaklNo = :NaklR_NaklNo'
      '  and RashodTara.TipTara = 3'
      '  and ISNULL(KolBreak,0) <> 0'
      '  and (RashodTara.TipNDS = TipNDS.TipNDS)'
      'UNION All'
      'SELECT NaklR.DateNakl, CONVERT(varchar(10),'#39#1085#1077#1076#1086#1074#1086#1079#39') Reason,'
      '       Tara.NameTara, '#39#39' CodeUKT,Tara.EdIzm,'
      '       -RashodTara.KolSub, RashodTara.Price,'
      
        '       CAST(RashodTara.Price/(100+TipNDS.TipNDSValue)*100 as flo' +
        'at) PriceWithOutNDS,'
      '       CONVERT(SmallInt,2) Tip,RasNo, RashodTara.TipNDS'
      'FROM NaklR, RashodTara, Tara, TipNDS'
      'WHERE NaklR.NaklNo = RashodTara.NaklNo'
      '  and Tara.TaraNo = RashodTara.TaraNo'
      '  and NaklR.NaklNo = :NaklR_NaklNo'
      '  and RashodTara.TipTara = 3'
      '  and ISNULL(KolSub,0) <> 0'
      '  and (RashodTara.TipNDS = TipNDS.TipNDS)'
      'UNION All'
      'SELECT NaklR.DateNakl, CONVERT(varchar(10),'#39#1085#1072#1076#1083#1080#1096#1086#1082#39') Reason,'
      '       Tara.NameTara, '#39#39' CodeUKT,Tara.EdIzm, '
      '       RashodTara.KolAdd, RashodTara.Price,'
      
        '       CAST(RashodTara.Price/(100+TipNDS.TipNDSValue)*100 as flo' +
        'at) PriceWithOutNDS,'
      '       CONVERT(SmallInt,2) Tip,RasNo, RashodTara.TipNDS'
      'FROM NaklR, RashodTara, Tara, TipNDS'
      'WHERE NaklR.NaklNo = RashodTara.NaklNo'
      '  and Tara.TaraNo = RashodTara.TaraNo'
      '  and NaklR.NaklNo = :NaklR_NaklNo'
      '  and RashodTara.TipTara = 3'
      '  and ISNULL(KolAdd,0) <> 0'
      '  and (RashodTara.TipNDS = TipNDS.TipNDS)'
      ''
      'order by Tip,RasNo')
    Left = 656
    Top = 384
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
        Value = 2012
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end>
    object quRashod2DateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quRashod2Reason: TStringField
      FieldName = 'Reason'
      FixedChar = True
      Size = 10
    end
    object quRashod2NameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashod2EdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashod2Kol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashod2Price: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quRashod2PriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashod2Tip: TSmallintField
      FieldName = 'Tip'
    end
    object quRashod2RasNo: TSmallintField
      FieldName = 'RasNo'
    end
    object quRashod2TipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object quRashod2CodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
  end
  object frxDBDataset4: TfrxDBDataset
    UserName = 'frxDBRashodBreak'
    CloseDataSource = False
    DataSource = dsRashodBreak
    Left = 544
    Top = 144
  end
  object frxReport6: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42797.465064872700000000
    ReportOptions.LastChange = 42801.683457268520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport5GetValue
    Left = 104
    Top = 392
    Datasets = <
      item
        DataSet = frxContracts_
        DataSetName = 'frxContracts_'
      end
      item
        DataSet = frxDBMyPost
        DataSetName = 'frxDBMyPost'
      end
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxNaklRRet'
      end
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxRashodRet'
      end>
    Variables = <>
    Style = <>
  end
  object quContracts_: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts_ Contracts, NaklRRet'
      'where  Contracts.PostNo=NaklRRet.PostNo '
      ' and     NaklRRet.NaklNo=:NaklNo'
      ' and     Contracts.TipContract = 2'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 352
    Top = 280
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quContracts_NameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts_.NameContract'
      FixedChar = True
      Size = 50
    end
    object quContracts_NomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts_.NomContract'
      FixedChar = True
    end
    object quContracts_DateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts_.DateContract'
    end
  end
  object frxContracts_: TfrxDBDataset
    UserName = 'frxContracts_'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NameContract=NameContract'
      'NomContract=NomContract'
      'DateContract=DateContract')
    DataSet = quContracts_
    Left = 352
    Top = 344
  end
end
