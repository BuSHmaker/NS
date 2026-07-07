object fmPrintNaklR: TfmPrintNaklR
  Left = 46
  Top = 187
  Width = 1218
  Height = 360
  Caption = 'fmPrintNaklR'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.443074444400000000
    ReportOptions.LastChange = 41326.470337060200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 24
    Top = 176
    Datasets = <
      item
        DataSet = frxDBRashod
        DataSetName = 'frxDBRashod'
      end
      item
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBRashod: TfrxDBDataset
    UserName = 'frxDBRashod'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = quRashod
    Left = 24
    Top = 128
  end
  object quRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,1) Tip,MAX(Rashod.RasNo) RN,Rashod.Tovar' +
        'No,'
      '       CONVERT(Decimal(18,3),SUM(Kol)) Kol,'
      
        '       PriceOut,cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as fl' +
        'oat) PriceWithOutNDS,NameTovar,EdIzm,VidName,'
      
        '       CONVERT(SmallInt,PrintAkziz) PrintAkziz,Tovar.Sertificat,' +
        ' Tovar.BarCode'
      
        'from Rashod,Tovar left outer join VidTov on (VidTov.VidNo=Tovar.' +
        'VidNo), TipNDS'
      'where (NaklNo=:NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Rashod.TipNDS = TipNDS.TipNDS)'
      
        'group by Rashod.TovarNo,PriceOut,NameTovar,EdIzm,VidName,CONVERT' +
        '(SmallInt,VidTov.PrintAkziz),Tovar.Sertificat, Tovar.BarCode, Ti' +
        'pNDSValue'
      'UNION ALL'
      
        'select CONVERT(SmallInt,2) Tip,RashodTara.RasNo RN, RashodTara.T' +
        'araNo TovarNo,'
      '       CONVERT(Decimal(18,3),SUM(Kol)) Kol,'
      '       RashodTara.Price PriceOut,'
      '       CASE'
      
        '        WHEN  RashodTara.TipTara=3  THEN cast(RashodTara.Price/(' +
        '100+TipNDS.TipNDSValue)*100 as float)'
      '       ELSE'
      '        cast(RashodTara.Price as float)'
      '       END PriceWithOutNDS,'
      '       Tara.NameTara NameTovar,'#39#39'  EdIzm,'#39#39' VidName,'
      '       CONVERT(SmallInt,0) PrintAkziz, '#39#39' Sertificat, '#39#39' BarCode'
      'from RashodTara,NaklR,Tara,TipNDS'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (RashodTara.NaklNo=NaklR.NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara=3) and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS)'
      
        'group by RashodTara.RasNo,RashodTara.TaraNo,RashodTara.TipTara,R' +
        'ashodTara.Price,NameTara, TipNDSValue'
      'order by Tip, RN'
      ''
      ''
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 24
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '18942'
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      Size = 5
    end
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Rashod.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Rashod.PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodPrintAkziz: TSmallintField
      FieldName = 'PrintAkziz'
    end
    object quRashodSertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quRashodTip: TIntegerField
      FieldName = 'Tip'
    end
    object quRashodRN: TSmallintField
      FieldName = 'RN'
    end
    object quRashodBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 24
    Top = 80
  end
  object quRashodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select (RashodTara.Kol) Kol,RashodTara.Price,Tara.NameTara,'
      
        '       CONVERT(FLOAT,RashodTara.Price/ (:PercentNDS /100+1)) Pri' +
        'ceWithOutNDS,'
      '       RashodTara.TaraNo,Tara.EdIzm'
      'from RashodTara,Tara'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara <> 3 )'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 288
    Top = 32
    ParamData = <
      item
        DataType = ftFloat
        Name = 'PercentNDS'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTaraNameTara: TStringField
      FieldName = 'NameTara'
      Size = 30
    end
    object quRashodTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodTara.Kol'
      Precision = 19
      Size = 3
    end
    object quRashodTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RashodTara.Price'
      Precision = 18
      Size = 6
    end
    object quRashodTaraPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quRashodTaraEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
  end
  object dsRashodTara: TDataSource
    DataSet = quRashodTara
    Left = 280
    Top = 80
  end
  object frxDBRashodTara: TfrxDBDataset
    UserName = 'frxDBRashodTara'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = quRashodTara
    Left = 272
    Top = 128
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438766354160000000
    ReportOptions.LastChange = 38727.438766354160000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport2GetValue
    Left = 88
    Top = 176
    Datasets = <>
    Variables = <>
    Style = <>
  end
  object quSelfPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.NameLong,AddressPost.LicenseNo,Post.OKPO,'
      '       Post.Phone,Post.RS,Post.NameBank ,Post.Address,Post.MFO'
      
        'from Post left outer join AddressPost on Post.PostNo=AddressPost' +
        '.PostNo'
      'where (Post.PostNo=:PostNo) '
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 112
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quSelfPostNameLong: TStringField
      FieldName = 'NameLong'
      Size = 40
    end
    object quSelfPostLicenseNo: TStringField
      FieldName = 'LicenseNo'
      Size = 15
    end
    object quSelfPostOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object quSelfPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quSelfPostRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object quSelfPostNameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object quSelfPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quSelfPostMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select DateNakl,Nom,NaklR.Summa,SummaTara,SummaBreak,Buh,NameLon' +
        'g,'
      '       Service.ServiceName,NaklR.NaklNo,'
      '       Post.OKPO, AddressPost.Address,Post.Phone,Post.NameBank,'
      '       Post.RS,Post.MFO,NaklR.SummaRetTara,NaklR.SummaSaleTara ,'
      
        '       Reestr.NalogNom, Reestr.DateReestr, Reestr.ReestrNo   ,Po' +
        'st.Address Address2'
      
        'from NaklR left outer join Post              on (Post.PostNo=Nak' +
        'lR.PostNo)'
      
        '                   left outer join AddressPost on ((AddressPost.' +
        'PostNo=NaklR.PostNo)  and (AddressPost.AddressNo=NaklR.AddressNo' +
        '))'
      
        '                   left outer join Service         on (Service.S' +
        'erviceNo=NaklR.ServiceNo)'
      
        '                   left outer join (select M.*,D.DocNo from Rees' +
        'trNalogNaklM M, ReestrNalogNaklD D'
      
        '                                             where M.ReestrNo = ' +
        'D.ReestrNo and M.TipReestr = 1) as Reestr on (NaklR.NaklNo = Ree' +
        'str.DocNo)'
      ''
      'where NaklNo=:NaklNo'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 192
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRNameLong: TStringField
      FieldName = 'NameLong'
      Size = 100
    end
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.NaklR.SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Origin = 'BASE.NaklR.SummaBreak'
      Precision = 18
      Size = 2
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRServiceName: TStringField
      FieldName = 'ServiceName'
      FixedChar = True
      Size = 15
    end
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklROKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRPhone: TStringField
      FieldName = 'Phone'
      FixedChar = True
      Size = 15
    end
    object quNaklRNameBank: TStringField
      FieldName = 'NameBank'
      FixedChar = True
      Size = 40
    end
    object quNaklRRS: TStringField
      FieldName = 'RS'
      FixedChar = True
      Size = 14
    end
    object quNaklRMFO: TStringField
      FieldName = 'MFO'
      FixedChar = True
      Size = 10
    end
    object quNaklRSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Precision = 18
      Size = 2
    end
    object quNaklRNalogNom: TStringField
      FieldName = 'NalogNom'
      FixedChar = True
      Size = 10
    end
    object quNaklRDateReestr: TDateTimeField
      FieldName = 'DateReestr'
    end
    object quNaklRReestrNo: TIntegerField
      FieldName = 'ReestrNo'
    end
    object quNaklRAddress2: TStringField
      FieldName = 'Address2'
      FixedChar = True
      Size = 250
    end
  end
  object quNaklR2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sum((Kol-KolBreak)*PriceOutFirst) SummaDo,'
      '          Sum((Kol-KolBreak)*PriceOut)        SummaPosle'
      'from Rashod'
      'where NaklNo=:NaklNo'
      ' ')
    Left = 1136
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklR2SummaDo: TBCDField
      FieldName = 'SummaDo'
      Precision = 32
      Size = 9
    end
    object quNaklR2SummaPosle: TBCDField
      FieldName = 'SummaPosle'
      Precision = 32
      Size = 9
    end
  end
  object quRashod2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Rashod.RasNo,'
      '       Rashod.TovarNo,'
      '       (Rashod.Kol-Rashod.KolBreak) Kol,'
      '       Rashod.KolBreak,'
      '       Rashod.PriceOut,'
      '       Rashod.PriceOutFirst,'
      '       Rashod.SurPrice,'
      '       Tovar.NameTovar,'
      '       TovarTip,'
      '       Tovar.EdIzm,'
      '       VidTov.VidName'
      
        'from Rashod,Tovar left outer join VidTov on (VidTov.VidNo=Tovar.' +
        'VidNo)'
      'where (NaklNo=:NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo)'
      'order by RasNo'
      ''
      ''
      ' '
      ' '
      ' ')
    Left = 392
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '24935'
      end>
    object quRashod2RasNo: TSmallintField
      FieldName = 'RasNo'
      Origin = 'BASE.Rashod.RasNo'
    end
    object quRashod2TovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.Rashod.TovarNo'
    end
    object quRashod2Kol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Rashod.Kol'
      Precision = 18
      Size = 3
    end
    object quRashod2PriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Rashod.PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashod2PriceOutFirst: TBCDField
      FieldName = 'PriceOutFirst'
      Origin = 'BASE.Rashod.PriceOutFirst'
      Precision = 18
      Size = 6
    end
    object quRashod2NameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashod2EdIzm: TStringField
      FieldName = 'EdIzm'
      Origin = 'BASE.Tovar.EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashod2VidName: TStringField
      FieldName = 'VidName'
      Origin = 'BASE.VidTov.VidName'
      FixedChar = True
      Size = 30
    end
    object quRashod2SurPrice: TBCDField
      FieldName = 'SurPrice'
      Origin = 'BASE.Rashod.SurPrice'
      Precision = 18
      Size = 6
    end
    object quRashod2KolBreak: TBCDField
      FieldName = 'KolBreak'
      Origin = 'BASE.Rashod.KolBreak'
      Precision = 18
      Size = 3
    end
    object quRashod2TovarTip: TSmallintField
      FieldName = 'TovarTip'
      Origin = 'BASE.Rashod.TovarTip'
    end
  end
  object dsRashod2: TDataSource
    DataSet = quRashod2
    Left = 376
    Top = 80
  end
  object frxDBRashod2: TfrxDBDataset
    UserName = 'frxDBRashod2'
    CloseDataSource = False
    DataSet = quRashod2
    Left = 376
    Top = 128
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438766354160000000
    ReportOptions.LastChange = 38729.488432627320000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport4GetValue
    Left = 208
    Top = 176
    Datasets = <
      item
        DataSet = frxDBRashod2
        DataSetName = 'frxDBRashod2'
      end>
    Variables = <>
    Style = <>
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 1065
    Top = 32
  end
  object quNaklR3: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.NameLong,NaklR.DateNakl'
      'from NaklR,Post'
      'where NaklR.NaklNo=:NaklNo and'
      '      NaklR.PostNo=Post.PostNo')
    Left = 472
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklR3NameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklR3DateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
  end
  object frxReport5: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438766354200000000
    ReportOptions.LastChange = 38741.592209872680000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport5GetValue
    Left = 292
    Top = 176
    Datasets = <
      item
        DataSet = frxDBRashod
        DataSetName = 'frxDBRashod'
      end
      item
        DataSet = frxDBSelfPost
        DataSetName = 'frxDBSelfPost'
      end
      item
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
      end>
    Variables = <>
    Style = <>
  end
  object quPostContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts, NaklR'
      'where  Contracts.PostNo=NaklR.PostNo '
      ' and     NaklR.NaklNo=:NaklNo'
      ' and     Contracts.TipContract = 2'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 1096
    Top = 128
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
  object frxReport6: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.439442719900000000
    ReportOptions.LastChange = 38741.600177812500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport6GetValue
    Left = 368
    Top = 208
    Datasets = <
      item
      end
      item
      end>
    Variables = <>
    Style = <>
  end
  object frxDBNaklR3: TfrxDBDataset
    UserName = 'frxDBNaklR3'
    CloseDataSource = False
    DataSet = quNaklR3
    Left = 464
    Top = 128
  end
  object frxDBSelfPost: TfrxDBDataset
    UserName = 'frxDBSelfPost'
    CloseDataSource = False
    DataSet = quSelfPost
    Left = 112
    Top = 128
  end
  object frxDBNaklR: TfrxDBDataset
    UserName = 'frxDBNaklR'
    CloseDataSource = False
    DataSet = quNaklR
    Left = 184
    Top = 128
  end
  object frxReport7: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38747.380749594900000000
    ReportOptions.LastChange = 40686.464586157410000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 440
    Top = 208
    Datasets = <
      item
        DataSet = frxDBPost
        DataSetName = 'frxDBPost'
      end
      item
        DataSet = frxDBSchet
        DataSetName = 'frxDBSchet'
      end
      item
        DataSet = frxDBMSchet
        DataSetName = 'frxDBMSchet'
      end
      item
        DataSet = frxDBPost2
        DataSetName = 'frxDBPost2'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 287.244280000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        Stretched = True
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Width = 536.693260000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -24
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBPost."NameLong"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 340.157700000000000000
          Top = 30.236240000000000000
          Width = 370.393940000000000000
          Height = 15.118120000000000000
          Memo.UTF8 = (
            '[dogovor]')
        end
        object Memo3: TfrxMemoView
          Top = 86.929190000000010000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108':')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 56.692950000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#160#1056#176#1057#8230#1057#1107#1056#1029#1056#1109#1056#1108' '#1074#8222#8211)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Top = 139.842610000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#187#1056#181#1057#8222#1056#1109#1056#1029)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Top = 158.740260000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#160'/'#1057#1026)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Top = 177.637910000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#8216#1056#176#1056#1029#1056#1108)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Top = 196.535560000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#1114#1056#164#1056#1115)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Top = 215.433210000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#1108#1056#1109#1056#1169' '#1056#183#1056#176' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 98.267780000000000000
          Top = 56.692950000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBMSchet."Nom"]')
        end
        object Memo11: TfrxMemoView
          Left = 113.385900000000000000
          Top = 86.929190000000010000
          Width = 226.771800000000000000
          Height = 56.692950000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBPost."NameLong"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 64.252010000000000000
          Top = 139.842610000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost."Phone"]')
        end
        object Memo13: TfrxMemoView
          Left = 26.456710000000000000
          Top = 158.740260000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost."RS"]')
        end
        object Memo14: TfrxMemoView
          Left = 37.795300000000000000
          Top = 177.637910000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost."NameBank"]')
        end
        object Memo15: TfrxMemoView
          Left = 37.795300000000000000
          Top = 196.535560000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost."MFO"]')
        end
        object Memo16: TfrxMemoView
          Left = 113.385900000000000000
          Top = 215.433210000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost."OKPO"]')
        end
        object Memo17: TfrxMemoView
          Left = 381.732530000000000000
          Top = 86.929190000000010000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034':')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 381.732530000000000000
          Top = 139.842610000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#187#1056#181#1057#8222#1056#1109#1056#1029)
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 381.732530000000000000
          Top = 158.740260000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#160'/'#1057#1026)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 381.732530000000000000
          Top = 177.637910000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#8216#1056#176#1056#1029#1056#1108)
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 381.732530000000000000
          Top = 196.535560000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#1114#1056#164#1056#1115)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 381.732530000000000000
          Top = 215.433210000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            #1056#1108#1056#1109#1056#1169' '#1056#183#1056#176' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 461.102660000000000000
          Top = 86.929190000000010000
          Width = 249.448980000000000000
          Height = 45.354360000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBPost2."NameLong"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 445.984540000000000000
          Top = 139.842610000000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost2."Phone"]')
        end
        object Memo25: TfrxMemoView
          Left = 408.189240000000000000
          Top = 158.740260000000000000
          Width = 306.141930000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost2."RS"]')
        end
        object Memo26: TfrxMemoView
          Left = 419.527830000000000000
          Top = 177.637910000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost2."NameBank"]')
        end
        object Memo27: TfrxMemoView
          Left = 419.527830000000000000
          Top = 196.535560000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost2."MFO"]')
        end
        object Memo28: TfrxMemoView
          Left = 498.897960000000000000
          Top = 215.433210000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBPost2."OKPO"]')
        end
        object Memo29: TfrxMemoView
          Left = 192.756030000000000000
          Top = 56.692950000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Memo.UTF8 = (
            #1056#1030#1057#8211#1056#1169'  [frxDBMSchet."DateNakl"] '#1057#1026'.')
        end
        object Memo30: TfrxMemoView
          Left = 7.559060000000000000
          Top = 253.228510000000000000
          Width = 30.236240000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 37.795300000000000000
          Top = 253.228510000000000000
          Width = 351.496290000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#8470#1056#1112#1056#181#1056#1029#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 389.291590000000000000
          Top = 253.228510000000000000
          Width = 56.692950000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#1169'. '#1056#1030#1056#1105#1056#1112'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 445.984540000000000000
          Top = 253.228510000000000000
          Width = 83.149660000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#8211#1056#187#1057#1034#1056#1108#1057#8211#1057#1027#1057#8218#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 529.134200000000000000
          Top = 253.228510000000000000
          Width = 83.149660000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1057#8211#1056#1029#1056#176' '#1056#177#1056#181#1056#183' '
            #1056#1119#1056#8221#1056#8217)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 612.283860000000000000
          Top = 253.228510000000000000
          Width = 83.149660000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#176' '#1056#177#1056#181#1056#183' '#1056#1119#1056#8221#1056#8217)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 366.614410000000000000
        Width = 718.110700000000000000
        DataSet = frxDBSchet
        DataSetName = 'frxDBSchet'
        RowCount = 0
        object Memo36: TfrxMemoView
          Left = 7.559060000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 37.795300000000000000
          Width = 351.496290000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSchet."NameTovar"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 389.291590000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBSchet."EdIzm"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 445.984540000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSchet."Kol"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 529.134200000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<frxDBSchet."PriceOut">/1.2]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 612.283860000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[(<frxDBSchet."Kol">*<frxDBSchet."PriceOut">)/1.2]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 136.063080000000000000
        Top = 445.984540000000000000
        Width = 718.110700000000000000
        object Memo42: TfrxMemoView
          Left = 502.677490000000000000
          Top = 3.779530000000022000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1056#1109#1056#1112' '#1056#177#1056#181#1056#183' '#1056#1119#1056#8221#1056#8217':')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 502.677490000000000000
          Top = 22.677180000000020000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#8221#1056#8217':')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 502.677490000000000000
          Top = 41.574830000000020000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1056#1109#1056#1112' '#1056#183' '#1056#1119#1056#8221#1056#8217':')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 612.283860000000000000
          Top = 3.779530000000022000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM((<frxDBSchet."Kol">*<frxDBSchet."PriceOut">)/1.2,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 143.622140000000000000
          Top = 60.472480000000030000
          Width = 551.811380000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[sumstr]')
        end
        object Memo47: TfrxMemoView
          Left = 15.118120000000000000
          Top = 60.472480000000030000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#1169#1056#1109' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218#1056#1105':')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 612.283860000000000000
          Top = 22.677180000000020000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            
              '[<frxDBMSchet."SummaAll">-<SUM((<frxDBSchet."Kol">*<frxDBSchet."' +
              'PriceOut">)/1.2,MasterData1)>]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 612.283860000000000000
          Top = 41.574830000000020000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBMSchet."SummaAll"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 15.118120000000000000
          Top = 98.267779999999960000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8217#1056#1105#1056#1111#1056#1105#1057#1027#1056#176#1056#1030'('#1056#187#1056#176')______________________')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 423.307360000000000000
          Top = 98.267780000000060000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114'.'#1056#1119'.')
          ParentFont = False
        end
      end
    end
  end
  object quSchet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,1) Tip,Rashod.KolFull as Kol,Rashod.Pric' +
        'eOut, cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float) Price' +
        'WithOutNDS,'
      '         Tovar.NameTovar,Tovar.EdIzm'
      'from Rashod,Tovar,TipNDS'
      'where (Tovar.TovarNo=Rashod.TovarNo) and'
      '           (NaklNo=:NaklNo)  and'
      '           (Rashod.TipNDS = TipNDS.TipNDS)'
      'union all'
      
        'select CONVERT(SmallInt,2) Tip,RashodTara.KolFull,RashodTara.Pri' +
        'ce PriceOut, '
      
        '           cast(RashodTara.Price/(100+TipNDS.TipNDSValue)*100 as' +
        ' float) PriceWithOutNDS,'
      '          Tara.NameTara NameTovar,CONVERT(VarChar(10),'#39#39') EdIzm'
      'from RashodTara,Tara,TipNDS'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '          (RashodTara.TipTara=3) and'
      '          (RashodTara.TaraNo=Tara.TaraNo) and'
      '          (RashodTara.TipNDS = TipNDS.TipNDS)'
      'order by Tip,NameTovar'
      ''
      ' '
      ' '
      ' '
      ' ')
    Left = 768
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end>
    object quSchetKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Rashod.Kol'
      Precision = 18
      Size = 3
    end
    object quSchetPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Rashod.PriceOut'
      Precision = 18
      Size = 6
    end
    object quSchetNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quSchetEdIzm: TStringField
      FieldName = 'EdIzm'
      Origin = 'BASE.Tovar.EdIzm'
      FixedChar = True
      Size = 5
    end
    object quSchetPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
  end
  object quMSchet: TQuery
    OnCalcFields = quMSchetCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,NaklR.Nom,NaklR.PostNo,NaklR.DateNakl,'
      
        '       NaklR.Summa,Post.Name,NaklR.SummaTara ,NaklR.SummaSaleTar' +
        'a'
      'from NaklR left outer join  Post on (Post.PostNo=NaklR.PostNo)'
      'where NaklNo=:NaklNo'
      ' '
      ' '
      ' ')
    Left = 688
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = 0
      end>
    object quMSchetNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'MSchet.NaklNo'
    end
    object quMSchetNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'MSchet.Nom'
    end
    object quMSchetPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'MSchet.PostNo'
    end
    object quMSchetName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      Size = 30
    end
    object quMSchetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quMSchetSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      Precision = 18
      Size = 2
    end
    object quMSchetSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.NaklR.SummaTara'
      Precision = 18
      Size = 2
    end
    object quMSchetSummaAll: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaAll'
      Size = 2
      Calculated = True
    end
    object quMSchetSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Origin = 'BASE.NaklR.SummaSaleTara'
      Precision = 18
      Size = 2
    end
  end
  object quPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from Post'
      'where PostNo=:PostNo')
    Left = 536
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
        Value = 0
      end>
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPostNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quPostNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 8
    end
    object quPostCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quPostAddressFact: TStringField
      FieldName = 'AddressFact'
      Origin = 'BASE.Post.AddressFact'
      FixedChar = True
      Size = 30
    end
    object quPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quPostRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object quPostMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object quPostNameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object quPostAddressBank: TStringField
      FieldName = 'AddressBank'
      Origin = 'BASE.Post.AddressBank'
      FixedChar = True
      Size = 30
    end
    object quPostOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object quPostSotrud: TBooleanField
      FieldName = 'Sotrud'
      Origin = 'BASE.Post.Sotrud'
    end
    object quPostDogovorName: TStringField
      FieldName = 'DogovorName'
      Origin = 'BASE.Post.DogovorName'
      FixedChar = True
      Size = 50
    end
    object quPostDogovorNo: TStringField
      FieldName = 'DogovorNo'
      Origin = 'BASE.Post.DogovorNo'
      FixedChar = True
      Size = 10
    end
    object quPostDateDogovor: TDateTimeField
      FieldName = 'DateDogovor'
      Origin = 'BASE.Post.DateDogovor'
    end
    object quPostDopNo: TStringField
      FieldName = 'DopNo'
      Origin = 'BASE.Post.DopNo'
      FixedChar = True
      Size = 10
    end
    object quPostDateDop: TDateTimeField
      FieldName = 'DateDop'
      Origin = 'BASE.Post.DateDop'
    end
    object quPostLicenseNo: TStringField
      FieldName = 'LicenseNo'
      Origin = 'BASE.Post.LicenseNo'
      FixedChar = True
      Size = 15
    end
    object quPostLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
      Origin = 'BASE.Post.LicenseDate'
    end
    object quPostLicenseVidNo: TSmallintField
      FieldName = 'LicenseVidNo'
      Origin = 'BASE.Post.LicenseVidNo'
    end
    object quPostLicenseEndDate: TDateTimeField
      FieldName = 'LicenseEndDate'
      Origin = 'BASE.Post.LicenseEndDate'
    end
    object quPostSaldo: TBooleanField
      FieldName = 'Saldo'
      Origin = 'BASE.Post.Saldo'
    end
    object quPostNotShowMonopol: TBooleanField
      FieldName = 'NotShowMonopol'
      Origin = 'BASE.Post.NotShowMonopol'
    end
    object quPostArhiv: TBooleanField
      FieldName = 'Arhiv'
      Origin = 'BASE.Post.Arhiv'
    end
    object quPostTipPost: TSmallintField
      FieldName = 'TipPost'
      Origin = 'BASE.Post.TipPost'
    end
    object quPostNotCountDolg: TBooleanField
      FieldName = 'NotCountDolg'
      Origin = 'BASE.Post.NotCountDolg'
    end
    object quPostTobacoLicenseNo: TStringField
      FieldName = 'TobacoLicenseNo'
      Origin = 'BASE.Post.TobacoLicenseNo'
      FixedChar = True
      Size = 15
    end
    object quPostTobacoLicenseDate: TDateTimeField
      FieldName = 'TobacoLicenseDate'
      Origin = 'BASE.Post.TobacoLicenseDate'
    end
    object quPostTobacoLicenseVidNo: TSmallintField
      FieldName = 'TobacoLicenseVidNo'
      Origin = 'BASE.Post.TobacoLicenseVidNo'
    end
    object quPostTobacoLicenseEndDate: TDateTimeField
      FieldName = 'TobacoLicenseEndDate'
      Origin = 'BASE.Post.TobacoLicenseEndDate'
    end
    object quPostNotPlatNDS: TBooleanField
      FieldName = 'NotPlatNDS'
      Origin = 'BASE.Post.NotPlatNDS'
    end
    object quPostCategorNo: TSmallintField
      FieldName = 'CategorNo'
      Origin = 'BASE.Post.CategorNo'
    end
    object quPostPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.Post.PointNo'
    end
    object quPostWorkTime: TStringField
      FieldName = 'WorkTime'
      Origin = 'BASE.Post.WorkTime'
      FixedChar = True
      Size = 50
    end
    object quPostDayDelay: TSmallintField
      FieldName = 'DayDelay'
      Origin = 'BASE.Post.DayDelay'
    end
    object quPostTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      Origin = 'BASE.Post.TovarKredit'
      Precision = 18
      Size = 2
    end
    object quPostAsk: TBooleanField
      FieldName = 'Ask'
      Origin = 'BASE.Post.Ask'
    end
    object quPostCommentAsk: TStringField
      FieldName = 'CommentAsk'
      Origin = 'BASE.Post.CommentAsk'
      FixedChar = True
      Size = 50
    end
    object quPostUserNoAdd: TSmallintField
      FieldName = 'UserNoAdd'
      Origin = 'BASE.Post.UserNoAdd'
    end
    object quPostDayDelayKASSA: TSmallintField
      FieldName = 'DayDelayKASSA'
      Origin = 'BASE.Post.DayDelayKASSA'
    end
    object quPostDayDelayBank: TSmallintField
      FieldName = 'DayDelayBank'
      Origin = 'BASE.Post.DayDelayBank'
    end
    object quPostTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.Post.TipNDS'
    end
    object quPostTitul: TStringField
      FieldName = 'Titul'
      Origin = 'BASE.Post.Titul'
      FixedChar = True
      Size = 40
    end
    object quPostSurname: TStringField
      FieldName = 'Surname'
      Origin = 'BASE.Post.Surname'
      FixedChar = True
      Size = 50
    end
    object quPostFirstname: TStringField
      FieldName = 'Firstname'
      Origin = 'BASE.Post.Firstname'
      FixedChar = True
      Size = 30
    end
    object quPostPatronymic: TStringField
      FieldName = 'Patronymic'
      Origin = 'BASE.Post.Patronymic'
      FixedChar = True
      Size = 40
    end
    object quPostFoundation: TStringField
      FieldName = 'Foundation'
      Origin = 'BASE.Post.Foundation'
      FixedChar = True
      Size = 250
    end
    object quPostRateProfit: TBCDField
      FieldName = 'RateProfit'
      Origin = 'BASE.Post.RateProfit'
      Precision = 18
      Size = 9
    end
    object quPostFoundationProfit: TStringField
      FieldName = 'FoundationProfit'
      Origin = 'BASE.Post.FoundationProfit'
      FixedChar = True
      Size = 100
    end
    object quPostTTN: TBooleanField
      FieldName = 'TTN'
      Origin = 'BASE.Post.TTN'
    end
    object quPostEMail: TStringField
      FieldName = 'EMail'
      Origin = 'BASE.Post.EMail'
      FixedChar = True
      Size = 100
    end
    object quPostDefaultTipTaraNo: TSmallintField
      FieldName = 'DefaultTipTaraNo'
      Origin = 'BASE.Post.DefaultTipTaraNo'
    end
  end
  object frxDBPost: TfrxDBDataset
    UserName = 'frxDBPost'
    CloseDataSource = False
    DataSet = quPost
    Left = 536
    Top = 128
  end
  object frxDBSchet: TfrxDBDataset
    UserName = 'frxDBSchet'
    CloseDataSource = False
    DataSet = quSchet
    Left = 768
    Top = 128
  end
  object frxDBMSchet: TfrxDBDataset
    UserName = 'frxDBMSchet'
    CloseDataSource = False
    DataSet = quMSchet
    Left = 688
    Top = 128
  end
  object quPost2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from Post'
      'where PostNo=:PostNo')
    Left = 608
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
        Value = 0
      end>
    object SmallintField1: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object StringField1: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object StringField2: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object StringField3: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 8
    end
    object StringField4: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object StringField5: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object StringField6: TStringField
      FieldName = 'AddressFact'
      Origin = 'BASE.Post.AddressFact'
      FixedChar = True
      Size = 30
    end
    object StringField7: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object StringField8: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object StringField9: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object StringField10: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object StringField11: TStringField
      FieldName = 'AddressBank'
      Origin = 'BASE.Post.AddressBank'
      FixedChar = True
      Size = 30
    end
    object StringField12: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object BooleanField1: TBooleanField
      FieldName = 'Sotrud'
      Origin = 'BASE.Post.Sotrud'
    end
    object StringField13: TStringField
      FieldName = 'DogovorName'
      Origin = 'BASE.Post.DogovorName'
      FixedChar = True
      Size = 50
    end
    object StringField14: TStringField
      FieldName = 'DogovorNo'
      Origin = 'BASE.Post.DogovorNo'
      FixedChar = True
      Size = 10
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DateDogovor'
      Origin = 'BASE.Post.DateDogovor'
    end
    object StringField15: TStringField
      FieldName = 'DopNo'
      Origin = 'BASE.Post.DopNo'
      FixedChar = True
      Size = 10
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DateDop'
      Origin = 'BASE.Post.DateDop'
    end
    object StringField16: TStringField
      FieldName = 'LicenseNo'
      Origin = 'BASE.Post.LicenseNo'
      FixedChar = True
      Size = 15
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'LicenseDate'
      Origin = 'BASE.Post.LicenseDate'
    end
    object SmallintField2: TSmallintField
      FieldName = 'LicenseVidNo'
      Origin = 'BASE.Post.LicenseVidNo'
    end
    object DateTimeField4: TDateTimeField
      FieldName = 'LicenseEndDate'
      Origin = 'BASE.Post.LicenseEndDate'
    end
    object BooleanField2: TBooleanField
      FieldName = 'Saldo'
      Origin = 'BASE.Post.Saldo'
    end
    object BooleanField3: TBooleanField
      FieldName = 'NotShowMonopol'
      Origin = 'BASE.Post.NotShowMonopol'
    end
    object BooleanField4: TBooleanField
      FieldName = 'Arhiv'
      Origin = 'BASE.Post.Arhiv'
    end
    object SmallintField3: TSmallintField
      FieldName = 'TipPost'
      Origin = 'BASE.Post.TipPost'
    end
    object BooleanField5: TBooleanField
      FieldName = 'NotCountDolg'
      Origin = 'BASE.Post.NotCountDolg'
    end
    object StringField17: TStringField
      FieldName = 'TobacoLicenseNo'
      Origin = 'BASE.Post.TobacoLicenseNo'
      FixedChar = True
      Size = 15
    end
    object DateTimeField5: TDateTimeField
      FieldName = 'TobacoLicenseDate'
      Origin = 'BASE.Post.TobacoLicenseDate'
    end
    object SmallintField4: TSmallintField
      FieldName = 'TobacoLicenseVidNo'
      Origin = 'BASE.Post.TobacoLicenseVidNo'
    end
    object DateTimeField6: TDateTimeField
      FieldName = 'TobacoLicenseEndDate'
      Origin = 'BASE.Post.TobacoLicenseEndDate'
    end
    object BooleanField6: TBooleanField
      FieldName = 'NotPlatNDS'
      Origin = 'BASE.Post.NotPlatNDS'
    end
    object SmallintField5: TSmallintField
      FieldName = 'CategorNo'
      Origin = 'BASE.Post.CategorNo'
    end
    object SmallintField6: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.Post.PointNo'
    end
    object StringField18: TStringField
      FieldName = 'WorkTime'
      Origin = 'BASE.Post.WorkTime'
      FixedChar = True
      Size = 50
    end
    object SmallintField7: TSmallintField
      FieldName = 'DayDelay'
      Origin = 'BASE.Post.DayDelay'
    end
    object BCDField1: TBCDField
      FieldName = 'TovarKredit'
      Origin = 'BASE.Post.TovarKredit'
      Precision = 18
      Size = 2
    end
    object BooleanField7: TBooleanField
      FieldName = 'Ask'
      Origin = 'BASE.Post.Ask'
    end
    object StringField19: TStringField
      FieldName = 'CommentAsk'
      Origin = 'BASE.Post.CommentAsk'
      FixedChar = True
      Size = 50
    end
    object SmallintField8: TSmallintField
      FieldName = 'UserNoAdd'
      Origin = 'BASE.Post.UserNoAdd'
    end
    object SmallintField9: TSmallintField
      FieldName = 'DayDelayKASSA'
      Origin = 'BASE.Post.DayDelayKASSA'
    end
    object SmallintField10: TSmallintField
      FieldName = 'DayDelayBank'
      Origin = 'BASE.Post.DayDelayBank'
    end
    object SmallintField11: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.Post.TipNDS'
    end
    object StringField20: TStringField
      FieldName = 'Titul'
      Origin = 'BASE.Post.Titul'
      FixedChar = True
      Size = 40
    end
    object StringField21: TStringField
      FieldName = 'Surname'
      Origin = 'BASE.Post.Surname'
      FixedChar = True
      Size = 50
    end
    object StringField22: TStringField
      FieldName = 'Firstname'
      Origin = 'BASE.Post.Firstname'
      FixedChar = True
      Size = 30
    end
    object StringField23: TStringField
      FieldName = 'Patronymic'
      Origin = 'BASE.Post.Patronymic'
      FixedChar = True
      Size = 40
    end
    object StringField24: TStringField
      FieldName = 'Foundation'
      Origin = 'BASE.Post.Foundation'
      FixedChar = True
      Size = 250
    end
    object BCDField2: TBCDField
      FieldName = 'RateProfit'
      Origin = 'BASE.Post.RateProfit'
      Precision = 18
      Size = 9
    end
    object StringField25: TStringField
      FieldName = 'FoundationProfit'
      Origin = 'BASE.Post.FoundationProfit'
      FixedChar = True
      Size = 100
    end
    object BooleanField8: TBooleanField
      FieldName = 'TTN'
      Origin = 'BASE.Post.TTN'
    end
    object StringField26: TStringField
      FieldName = 'EMail'
      Origin = 'BASE.Post.EMail'
      FixedChar = True
      Size = 100
    end
    object SmallintField12: TSmallintField
      FieldName = 'DefaultTipTaraNo'
      Origin = 'BASE.Post.DefaultTipTaraNo'
    end
  end
  object frxDBPost2: TfrxDBDataset
    UserName = 'frxDBPost2'
    CloseDataSource = False
    DataSet = quPost2
    Left = 608
    Top = 128
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.443074629600000000
    ReportOptions.LastChange = 41019.582295138890000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 136
    Top = 176
    Datasets = <>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintOnPreviousPage = True
      object MasterData2: TfrxMasterData
        Height = 362.834880000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        RowCount = 1
        object Memo22: TfrxMemoView
          Left = 18.897650000000000000
          Width = 362.834880000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[SummaBreak]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 18.897650000000000000
          Top = 26.456710000000000000
          Width = 362.834880000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[SummaTara]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 404.409710000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038':')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 566.929500000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaWithOutNDS] ')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 400.630180000000000000
          Top = 22.677180000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1116#1056#8221#1056#1038':')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 555.590910000000000000
          Top = 22.677180000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            '[NDS] ')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 291.023810000000000000
          Top = 52.913420000000000000
          Width = 257.008040000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107':')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 559.370440000000000000
          Top = 56.692949999999990000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa] ')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 238.110390000000000000
          Top = 75.590600000000000000
          Width = 480.000310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[SummaString]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 18.897650000000000000
          Top = 90.708720000000000000
          Width = 699.213050000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109' '#1056#181#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224': [KolString]')
        end
        object Memo31: TfrxMemoView
          Left = 18.897650000000000000
          Top = 109.606370000000000000
          Width = 699.213050000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[Akciz]')
        end
        object Memo32: TfrxMemoView
          Left = 18.897650000000000000
          Top = 162.519790000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '['#1056#1115#1057#8218#1056#1111#1057#1107#1057#1027#1057#8218#1056#1105#1056#187']')
        end
        object Memo33: TfrxMemoView
          Left = 427.086890000000000000
          Top = 162.519790000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '['#1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187']')
        end
        object Memo34: TfrxMemoView
          Left = 510.236550000000000000
          Top = 181.417440000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            '['#1057#8222#1056#1105#1056#1109']')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 377.953000000000000000
          Top = 219.212740000000000000
          Width = 306.141930000000000000
          Height = 60.472480000000000000
          Memo.UTF8 = (
            
              #1056#1032#1056#1030#1056#176#1056#182#1056#176#1056#181#1056#1112#1057#8249#1056#8470' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034'! '#1056#8226#1057#1027#1056#187#1056#1105' '#1057#1107' '#1056#8217#1056#176#1057#1027' '#1056#1105#1056#1112 +
              #1056#181#1057#1035#1057#8218#1057#1027#1057#1039' '#1056#1111#1057#1026#1056#181#1057#8218#1056#181#1056#1029#1056#183#1056#1105#1056#1105' '#1056#1108' '#1057#1026#1056#176#1056#177#1056#1109#1057#8218#1056#181' '#1056#1029#1056#176#1057#8364#1056#181#1056#8470' '#1057#1027#1056#187#1057#1107#1056 +
              #182#1056#177#1057#8249' '#1057#1036#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8224#1056#1105#1056#1105', '#1056#1111#1057#1026#1056#1109#1057#1027#1056#1105#1056#1112' '#1056#8217#1056#176#1057#1027' '#1056#1105#1056#183#1056#187#1056#1109#1056#182#1056#1105#1057#8218#1057#1034 +
              ' '#1056#1105#1057#8230' '#1056#1029#1056#1105#1056#182#1056#181'.')
        end
        object Memo36: TfrxMemoView
          Left = 377.953000000000000000
          Top = 306.141930000000000000
          Width = 332.598640000000000000
          Height = 26.456710000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
        object Memo37: TfrxMemoView
          Left = 22.677180000000000000
          Top = 219.212740000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1106#1056#1108#1057#8218' '#1074#8222#8211'_______ '#1056#1109#1057#8218' ')
        end
        object Memo38: TfrxMemoView
          Left = 22.677180000000000000
          Top = 241.889920000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#177#1056#1109#1056#8470'__________'#1057#8364#1057#8218'.')
        end
        object Memo39: TfrxMemoView
          Left = 22.677180000000000000
          Top = 268.346630000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1029#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183'__________'#1057#8364#1057#8218'. ')
        end
        object Memo40: TfrxMemoView
          Left = 113.385900000000000000
          Top = 313.700990000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034'__________'#1056#1114'.'#1056#1119'.')
        end
        object Memo1: TfrxMemoView
          Left = 94.488249999999990000
          Top = 162.519790000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '['#1056#8221#1056#1109#1056#187#1056#182#1056#1029#1056#1109#1057#1027#1057#8218#1057#1034']')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 173.858380000000000000
          Top = 162.519790000000000000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '['#1056#164#1056#152#1056#1115'2]')
          ParentFont = False
        end
      end
    end
  end
  object quRashod3: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,1) Tip,Rashod.TovarNo,SUM(Rashod.Kol) Ko' +
        'l,'
      '       PriceOut,'
      
        '      cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float) Price' +
        'WithOutNDS,'
      '      NameTovar,EdIzm,VidName,'
      
        '       CONVERT(SmallInt,PrintAkziz) PrintAkziz,Tovar.Sertificat,' +
        ' Tovar.BarCode,'
      '       InfoParty.SeriesNumber,InfoParty.InventoryNumber'
      
        'from Rashod,InfoParty, TipNDS,Tovar left outer join VidTov on (V' +
        'idTov.VidNo=Tovar.VidNo)'
      'where (NaklNo=:NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Rashod.TovarNo=InfoParty.TovarNo) and'
      '      (Rashod.PartyNo=InfoParty.PartyNo)  and'
      '      (Rashod.TipNDS = TipNDS.TipNDS)'
      
        'group by Rashod.TovarNo,PriceOut,NameTovar,EdIzm,VidName, PrintA' +
        'kziz,Tovar.Sertificat, Tovar.BarCode, TipNDSValue,'
      '         InfoParty.SeriesNumber,InfoParty.InventoryNumber'
      'UNION ALL'
      'select CONVERT(SmallInt,2) Tip,RashodTara.TaraNo TovarNo,'
      '       RashodTara.Kol,'
      '       RashodTara.Price PriceOut,'
      '       CASE'
      
        '        WHEN  RashodTara.TipTara=3  THEN cast(RashodTara.Price/(' +
        '100+TipNDS.TipNDSValue)*100 as float)'
      '       ELSE'
      '        cast(RashodTara.Price as float)'
      '       END PriceWithOutNDS,'
      '       Tara.NameTara NameTovar,'#39#39'  EdIzm,'#39#39' VidName,'
      
        '       CONVERT(SmallInt,0) PrintAkziz, '#39#39' Sertificat, '#39#39' BarCode' +
        ','
      
        '       CONVERT(varchar(20),null) SeriesNumber,CONVERT(varchar(20' +
        '),null) InventoryNumber'
      'from RashodTara,NaklR,Tara,TipNDS'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (RashodTara.NaklNo=NaklR.NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS)  and'
      '      (RashodTara.TipTara=3)'
      'order by Tip'
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL1
    Left = 976
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '18942'
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashod3Tip: TSmallintField
      FieldName = 'Tip'
    end
    object quRashod3TovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashod3Kol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashod3PriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashod3PriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashod3NameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashod3EdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashod3VidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quRashod3PrintAkziz: TSmallintField
      FieldName = 'PrintAkziz'
    end
    object quRashod3Sertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quRashod3BarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashod3SeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      FixedChar = True
    end
    object quRashod3InventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      FixedChar = True
    end
  end
  object frxReport8: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42797.465064872700000000
    ReportOptions.LastChange = 43110.619475069400000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 520
    Top = 208
    Datasets = <
      item
        DataSet = frxDBContracts_
        DataSetName = 'frxDBContracts_'
      end
      item
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
      end
      item
        DataSet = frxDBRashodCarl
        DataSetName = 'frxDBRashodCarl'
      end
      item
        DataSet = frxDBSelfPost
        DataSetName = 'frxDBSelfPost'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 5.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 506.457020000000000000
        Top = 18.897650000000000000
        Width = 737.008350000000000000
        object Picture1: TfrxPictureView
          Width = 109.606370000000000000
          Height = 56.692950000000000000
          Frame.Typ = [ftLeft, ftTop]
          Frame.Width = 0.500000000000000000
          Picture.Data = {
            0A544A504547496D61676585260000FFD8FFE000104A46494600010101006000
            600000FFE1006645786966000049492A000800000004001A010500010000003E
            0000001B01050001000000460000002801030001000000030000003101020010
            0000004E00000000000000A3930000E8030000A3930000E80300005061696E74
            2E4E45542076332E333500FFDB00430001010101010101010101010101010101
            0101010101010101010101010101010101010101010101010101010101010101
            01010101010101010101010101010101FFDB0043010101010101010101010101
            0101010101010101010101010101010101010101010101010101010101010101
            010101010101010101010101010101010101010101FFC00011080053009E0301
            2200021101031101FFC4001F0000010501010101010100000000000000000102
            030405060708090A0BFFC400B5100002010303020403050504040000017D0102
            0300041105122131410613516107227114328191A1082342B1C11552D1F02433
            627282090A161718191A25262728292A3435363738393A434445464748494A53
            5455565758595A636465666768696A737475767778797A838485868788898A92
            939495969798999AA2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7
            C8C9CAD2D3D4D5D6D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FA
            FFC4001F0100030101010101010101010000000000000102030405060708090A
            0BFFC400B5110002010204040304070504040001027700010203110405213106
            1241510761711322328108144291A1B1C109233352F0156272D10A162434E125
            F11718191A262728292A35363738393A434445464748494A535455565758595A
            636465666768696A737475767778797A82838485868788898A92939495969798
            999AA2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4
            D5D6D7D8D9DAE2E3E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002
            110311003F00FEFE28A2BE0CFF008283FEDF1F0C7F602F82B75F11BC64B1EBFE
            34D71AE74AF865F0EE0BC4B6D4BC63E214895BE77F9E4B4D0B4B32C371AD6A5E
            591040C90441AE2E2215139C69C2539B518C55E4DF45FAB7B24B56F4479D9B66
            D9764596E3337CDB174B039760284F118AC55695A14A9C3C92729CE726A14E9C
            14AA55A928D3A7194E518BFBCE8AFE0EAEFF00E0E32FF82824F777535ADB7C13
            B1B59AE2696DAC87806E6EBEC76EF233436DF69975C596E0C11958CCD22ABCA5
            4BB004E2ABFF00C445DFF050BF5F829FF86EA5FF00E5ED79FF00DAD84EF57FF0
            5BFF003F3FCFB33F077F49FF000C53697FAC2D276BACAA959EAB557C727677BE
            A93B27749A3FBCDA2BF8A3FD9C7FE0B51FF0555FDA9BE31F837E08FC28D23E0C
            EADE2CF186A31DB097FE15B5CB58E85A523A9D53C45ACCC9ADB2DAE93A45B16B
            9BA9E42AAC424084CB2C6ADFD9EF856D3C4361E19D06CBC5BABDA6BFE28B5D22
            C20F10EB761A72E9363AA6B31DB46BA8DF59698B24C2C2D2E2E84B25BDAF9B21
            861288CECC093D587C553C4A94A929F2C5D9CA51E54DD93E5577AB49A6F4D2E8
            FD2B813C47C8FC44A18DC5F0FE17388E0B0352142AE3331C153C261EA62271E7
            787C3CE389ACEB55A50719D68C62A34A33A7CF24EA414B7E8A28AE93EFC28A28
            A0028A28A0028AFC79FF0082AFFED83FB66FEC89A77C2AD67F660F84FE17F89D
            A2F8EEE3C41E1CD79EFB44F11F88FC43A17896D6D5353D2AEA0D2B45961B71A3
            7F6641A84B73757D22C4B730A46ECA849AF88FF63AFF0082B37EDBBFB5D7ED61
            E00F87DE07F827E195FD9E7C63AA3BEA1E3FF13F863C43A2DC695A2F83342B71
            F1222B4D6AC2F6F3449B58875E4BA5D22C2E4F9E5A6B5B475DA59C724F19469D
            6F612553DA3942292A7269B9DACD34B54AE949EC9B573F3ACCFC50E1ACA78963
            C278AA59CBCE6A6330182A54A865388AD46BCF318539D1AB46BC7DDA986A4EB6
            1E9E2AB4538D0A95E9427AC9DBFA62A28A2BACFD1428A28A0028A28A006B32A2
            B3BB2A22296776215555412CCCC480AAA012492000092715FE6EBFF055CFDAE7
            58FDAF7F6C9F89DE2BFED59EEBE1FF0080759D53E1CFC30D3CCADF61B2F0CF87
            2FA5B1B8D4ADA0CF971CFE21D42DA6D52EE6003CC1E0572442807FA257C5C92F
            E2F853F1365D2BCCFED48BE1EF8D24D37CACF99F6F4F0DEA6D67E5E3077FDA04
            7B3041DD8C1AFF0030AFD9EFE1CDBFC65FDA63E117C2DD7A668AD3E227C63F0D
            785F5D964628E6D357F13C516AE8CC79124D6E6E61CF50D267AD78B9BCE76C3D
            18DED52526F5DE51708C22FCAF36F5D2E93E87F257D29B32CCAB61B82F84B052
            9468E7D9962AB578A93843115F0B3C161B0346A4B670854C754AB28C935CEA95
            4B5E9A3F623FE09A1FF0432F1BFED7FE12D1BE38FC76F13EADF09BE0A6B3219F
            C2DA4691690BF8F3C7FA7432147D4AD4DFA35B787740B97468AD351B886E6F2F
            5774F6B6BE48591BF657E26FFC1B75FB147883C1F73A77C2FF00157C5EF875E3
            48EDDBFB37C4DA9F8AA0F1969D2DD2C4DE50D5F42BFD36CE39A096508276B1B9
            B39638F79854B6D1573FE0B3BFB7E78EFF0060DF875F04FF0066EFD9663B0F09
            7C44F88FA37D8746D660D3EDAEA5F04F80FC3EF69E1AD2E0F0F595C46D649ABE
            A9A815B1B3BB9E1916D23B2B8982195D4D7C2FF1E6C7FE0B2DFB057EC8979FB4
            7F8C3F6D1B0F1AD878D62F0E69DE2BF076AFA7FF006F78B7E1A5DF8C658A4D37
            52F0CEBDABD81B07D52DE62965A8476D025ADB099FCA827F2F789F6782A1CF45
            E1A789951A6A588AA945F2371BE8E538B8F74A1AC56BAB52671D3E1EF09B82A8
            673C2F89E02CD38DF15C2F9450C6F1BF1250A186AAB2FAD89C2BC42546A62B31
            C1D5C3F342F38D2CB546787A094AACEB54A35EA43F65BFE0969FF04BFF0007FF
            00C13D3E1FEB93EB1A9693E3BF8E7E38B8993C63F106CAC64B6B5B7D02DAE98E
            91E18F0EC7761AEED34B48D22BED45A46592F751918B8F2ADA1CFEB057F363FB
            2F7C42FDAA7F683FF823E7C4FF00DA0BC45FB5CFC5BD1FE2D89BE2178AFF00E1
            30D36C3C20FA8D968FF0DAD6FC5BF83B433FD8D6E9A469FE21912DE5D6355844
            9AAA796C9672C28EC0FE547817F6D5FF0082A77ED15FB0CF89BC6BE01F8E5F11
            353D4FE00FC54F07782A6B6F86BE0E9F5AF8B3F1021F1BDBDF5FDBEA7E2FF116
            9B0CF3AE85E154B24B5812DB4C692FA5BA886A32BA468D5D31C5D1C3D2A30A74
            2AF24E83AD4D4791B714B9A57BCF9B9B97DE93776F6D59F7F97F899C2DC1190F
            0C65392F07E7D4B2DCC784EAF1264783C1BCB6BD6AD84A09E27171C4B798CAAB
            C62C3B9E3B1156A3A92AD272A74FDAD67183FA83FE0BB5F14BE2FF00C0AFDB63
            E095BFC24F8CFF00177C0BA57C47F0B787B5EF15787F41F889E25B1F0EDCEA76
            BE355D1565B3D1A0BE8ECB4F8A7D3A18E2BBB7B78D62B970D248BB9DF3FD75F8
            6E4926F0EE8134AEF2CB2E8BA5C92C9231679247B1819DDD8E4B3BB12CCC7924
            927935FC137FC151F5AFDA0BC45E27FF0082776B3FB51D84FA77C6FBFF00825A
            04FE3282FAD22B0D59E43F13A71A75CEBB6102C71596B973A70B79B55B648E2F
            2AE9DC3C51C85D17F687FE0B65FB67FED89FB3058FECCBE1AFD9FF00C4379F0A
            3E1DF8E7C3F6D278C3E30DA6876FAA259EBB14DA7D941A1DEEA377A7EA56FA3D
            8D8E9929D66E425B8BBBE85A45858880AD634712A9D5C7D79AA8E09E1DAA7BCA
            3ED23AAE56ED17CD2F7B54AFBBD0F99E15E3EC2F0F677E3371566386CEE79561
            F19C1F8AA1942A2DE3B06F38C2559FB19616BD7861F055157C529635CEB53A74
            E6A6E53949454BF5EBFE0A2FA74F75FB157ED11AB587883C57E17D6BC1DF0D7C
            4DE36F0EEBBE0CF126A9E15D6F4EF1078634ABAD47499E3D4F489EDEE5AD96E9
            14DD593BB5BDE4598A642A411F949FF06E7FC60F8ADF183E08FED01A9FC56F88
            FE34F88DA8E95F13341B2D32FBC69E22D4BC4575A7DA4BE1B13CB6D673EA7717
            12410493132BC51B04693E62335C068FF0DBF6E2BBFD987F6AEF8B3F1AFF006F
            EF06FED61FB3FDE7EC97F11E4F0B59FC389F479F4BD43C5FABE81281FDBC9068
            B6D776B1E8766B7125BAADF4734B77228B9B588C4D1D7E787FC133B59FDA6FC3
            7FF04B6FDB63C47FB22CDE25B7F8D1A0FC62F875ABD84DE11B5D3EFB5F8FC316
            1A424FE2B7B1B1D4ADEEA0BA31692B24B3451C12DCB40921810B03553AEDE328
            55F67520BEAF5E6E9FBAE53504ECD284E51936BE1F7BEE37CDF8C7113F13B83B
            88E592E7F80C34383B8B31D5B24E7C26231B9A51CB70B8DAD42AE1E865D8FC56
            0716EB2E758293C4372694938C25193FEE068AFE4DBC3FFF000597F89FF07BFE
            0949E0CF89BADFC42D27E2D7ED79E3BF897E32F87B652F889F49B9D43C210E9F
            3C978DAFF8A7C3FA5A59B42BA5692211A3DB5E59C106A573709BA4748255AF9D
            F55F8F1FF0521F81BFB387C16FDBA7C5FF00B776A1E22F8A7F1CBC71A027C38F
            D932FF004CD3759B2F1CF84358BE921433E8764886D52458E2736DA7E9F6C6D6
            D2EAD163BF376EA0743CC292B38C2A4D7B28D6A8D72254A12B5949CA4939EABD
            C8B6DF4EC7DAE23C73E1B8430B3C16579C666BFD5FC1F1366FF54FECE8FF0061
            6598DF62A8C3192C463E8D3AF98B788A518E5D829D7AF56738D3A4A751F21FD7
            C7C74F841E19F8F9F08BC7FF0007BC613EAD6BE1CF1FF872FF0040D4AEB43D56
            FB44D56D63BA8F315CDA6A5A74D05D40F04E91C8CA8FE5CF1ABC132490C92237
            E48FEC31F003E157FC123BC35E11F86FE39F17788BC75A8FED25F14351F0CCFF
            0019B483733FC27F0F789C4CF17807C0DAB5836A13AF85F56D6AD165B4FEDB6B
            430EADADAB5B5D5CC08B6E8BF90BFF00051EFDA53FE0AA5FB1B7C55F807E37F1
            FF00ED4DA55CEA5F1A3C2BA9788A2F84DE07F0CFF63FC37F0481358699A87847
            56D3350592EBC48218F5B855F569EE22BD1756D2B42D11485D9BF103FE09A3FB
            4BFEC85F0EA7FDA63E22FED483C75FB2C78063F09FED31AEFC374D53C596979E
            29F8A825B4D4FC37E1A83C2D77717BA3C027F146AB63667C41FDA2B22E9CCF2B
            59FDAA3529CF5712A559CE1859BAB86569549BA6BD9D39A8CF9A494DDE0E2A57
            7F1435B2BC9A7F259E78814731E27C4E699578799ACB88F81683C3E659BE695F
            2EA1FD85946674F0F98C31389C251C6623DBE171581A58EF6F38CE38BCAA954A
            8E1FBFC44E82FED0E8AFE403F62FBBFF0082C67FC143B4EF19FED6FE0FFDB1AC
            3E11786740F126AD61E12F05EA3A619BC15E21D474745BDBCF0D5AF8674EB236
            B6BE1EB612C3A74FA9EAB25E5DCF2C92B61991A41D9FFC1213F6D0FDB47F6B6F
            DBB3E21F82BE3FFED03E28BBF0DFC3ED07C55E25BAF87BE1BB0F0DE9BE0DBCD7
            34AD7E0F0E49A4154D1DB521E1FB5796E27B58A2BD59E4923859E5DA596BA218
            F84E5457B1AD158895A8CA4A094A2AD79B4A6DA5AADD5DDD357BE9F6596F8CF9
            7E638BE18C3BE15E28C150E33C74F0DC378FC652CAE9E131F87A5CBED31B2E5C
            CA55E85284651A8A9CE8BA95694E15287B552D3FACCA28A2BBCFD9C28A28A006
            4B1C73472433224B14A8F1CB1C8A19248E452AE8EAC086475255948208241183
            5FE743FF000517FD9AFC75FF0004F0FDBCB51D6BC3DA6DE58F8526F8870FC68F
            821AEB47247A6EA1A5C7E2087C42BA2C578A0C6F73A05FB368FA94018CB1C0D0
            CAC8127427FD186BE55FDAF7F636F81FFB6CFC2BBCF857F1B3C3BFDA366A66BC
            F0CF89B4F31DAF8A7C17AE3C2638B5AF0EEA66377B799488FED7672092CB5286
            316F790C8810A7163B0AF154D28B51AB4E5CD4E4EE95F4BA6D6AAF64D3D6D249
            9F9278C1E1BCFC44E1FC353CBB114F07C4591E25E6191E2AAB71A4EB35055B09
            5AA4632952A58954E949558C5BA55E850934E9F3A7FCFE7FC144BE0BEB1FF057
            2FD99FF673FDB87F63736BE33F8A1F0BF479748F1AFC35D3AF6D17C4964F25C5
            AEB5A8E8F6F6D733478D73C2BE2482EAE2D74E98C72EADA65FACF69E710AB5C7
            7C69F177FC156BFE0A3BFB22EA5FB32EB5FB131F8652782F4DD0BC41E37F887E
            33BFD47C3173E3ABBF00C626B0D17C19A16AF6E81FC43AF5C42B2CB1452DC5A3
            48AF1C7716A92A571BA7FF00C12A7FE0AABFF04E3F887AB78FFF0060EF89DA4F
            C52F09DEDC2BDF787A1D434FD2AF3C43A7DBBEEB5B6F187C3EF13CB0F87758BB
            8E2FDD0BDD27516BA53BBECE6DD4AA8FD08F873FB76FFC1677598ADFC35AFF00
            FC1303499BC4A891DACBE2AD4FC6D2781BC2D24E0047BEBA8F53D46F22113366
            4912C2F88DB9108C600E151E79CFDBC31787A9560A15E34A9FB4A55ACB954A32
            50A8E2DDECD26B57A37ADFF1CA5849E638ECE5F19E5DE24F06E75C4B96E1B29E
            32C1F0F70FCF3CE1FE2A9E0F0CF074B1B81C760B2CCDA783A95E93FF00688D1E
            58A539D38622D3A927F9CFFB26FECB1FF0546F18FEC19F113F673F1169BA87EC
            D5FB3FF83345F887E24834BFEC44D37E377C6FF10EA105C5EDBFC3F43A85DEDD
            17C1D75A92F97A9EA524564DA841E5D9C6D3A11227DA3FF06FA7C11F8FBFB32E
            8FF1EFE1CFC77F813F13BE1ADE78E759F0D78CBC39E22F106896F0F85EEECF46
            D36E74BBBD35B538AF6478F56796F22B8B6B6FB3B473DB24B279CAC9B4FD59E2
            4F857FB4578E3489BE2DFF00C151FF0068EF869F05BF67EF0CBC3ADDEFECF3F0
            675ABDF0C782751B8B471776B69F12FE276A53C1E26F17DB452C48E7C2FA2B8B
            5D4A58CC5BE788947F807F6A9FF83927C03E1237FE0CFD8F7E1649E39934F47D
            32C7E23FC436BAD13C2A8B6E9F678AEB45F0B5B3AEB7A9DB46101B59353BAD31
            2645477B664600DC6387C2BA55AAD5AB07460E14E351C6552A41AE5B7B18A6E1
            18AB28A567AB7357B37E8E1B01C13E1D63F86B8A789388388728AFC3596D5CB3
            25C1F106270F8CCEB3CC056C3D5C34A31E1BC253C455C972FC3529C696052A98
            5AAEACAB4F30A54AAA552BF7FF00F05DBFF827FF00ED27FB447C48F817FB427E
            CF7E09B9F8A67E1F690DE18F14781F479A08FC4700B4F10C7E24D3355B1B6B89
            A1FED0B1BA6371617896A64BAB490433794D13B15C6B1FDAD7FE0A8BABDCFC5B
            F0DFC62FF825BF8D3E2EFC1EF1E69BA5DA7823E1A78AE3D2593C07258F8720D1
            2EACDEEEE34E9A3D7348D4EF627D59D64B58753B49E675B5BE8F20AFF3EBF173
            FE0AFBFF00050FF8C9757726BDFB4778ABC2F6174EE4689F0E21B2F036976F1B
            E408625D1A18EF0AA21D81E5BB795B019E466E6BE48FF8685FDA6BC51A8978FE
            387C79F106AACDBFFD17E247C41D46F03B1FBCB15A6B12BC796E8111541E8001
            8AE2A98DA2AB54AB47EB1075651735CD4A31972C7957BB28D46D34DDE2DD9B77
            D2C8FC973CF17785A5C519D67FC26B8EB013E20AF86AD9B61A9D5E1EA783C756
            C2E0EBE029CE783C6E5B9CBA946787C4D573C257A93A0EBCA359538D4A745D2F
            E8F3FE0971FF0004D0FDB5B4EB6FDB1ADBE2B784F5CFD9DFE1B7C6CF825E3FF8
            75A0F803C4379E5D9DEF8BFC5F2349A25F41E1C4BAB892D74CF0B43BED1354B8
            8E3B89609FCA8CCB86155FF60AF0D7FC146FFE09B3E08FDA17E04DE7FC13F7C7
            FF00199FE265F4D2683E2FF0978A348B6D06C7545D1EE7C3B0DEC97691EA10EA
            9A1DCC52A5F208A4D3EF230364CD11DC13F0F3C23FB50FFC145FE1C797A97867
            E2EFED57A4C10059565BDD4BE20EAD64157952E9AEC5A840D1E3390EA50A8F4A
            FB97E0C7FC1C09FF000501F8417D6D65F10F55F08FC67D1ED9956E748F889E18
            5D135E75CA86C7883421A56A4B3150429BA82E1039DC50F20AA55F0B07475C4D
            19D2538C67FBBA89C6A3574E2D6914F45CB0BEAF7BDC5C39C6BE1CE5AB86E2E7
            E21709665914336A186CF3D964B9CC27433C949E36957C3627051A50A50552A3
            A0B0797F352E79CF96A549292FD26F147FC10BFC63E39FF826B780344FF843FC
            19E18FDB7FC29ACF883E215D4904D6915CF88F4BF10EA17B7D2FC2FF00117886
            290D9DD5FDA58CF6AFA75E5C4B25B586A50359F9E2292471E65FB03F873E28FE
            CD92E81E1DF1D7FC11DFE2A7C52FDA9BC16CDA37843E346BBE2195BC3166B1C9
            2269B39BCF18AEA9E1BF06DA69FB95A5D43C35218E482212DAADB4AC59BEB7F8
            21FF00072D7ECDBE2A16563F1D7E127C42F8517D2F971DD6B1E1A7B4F1F78722
            91B68695A283FB2F5C8ADF7127F77637B2AA8C1563CD7EB3FC32FF00829C7EC1
            1F172CEDAEBC1BFB51FC2879EE555BFB275FF10C3E13D72DCBF44BAD23C4ABA5
            DEC2E0FCA4988A16042B1AF429D3C14E74E74311184E308C1A6A9394D46D6938
            D585D54DBDF8A5AF4D0FD9B22C83C1DCDF31C9B39E0AE38CBB2BCC72ECAF0595
            54A75E8E435F158DA582852A7431D532FE23CB9CE8673154E17CCF0F8652725A
            4359A97E187FC16D3F651FDB63F692BBFD8D3C43A37C17D43E2478E3C2BE07F1
            63FC544F84D672EA1E18F0CEBFA9788740D4A0D16CE7D42E56E67486D6DA6B68
            EEDCEDBD92D65B84548DD547EE57C5CF8127F6C9FF00827EEA7F03B5AD2F5FF8
            79ABFC48F831A168F069DE30D3869DAF784BC59A35869D71A50D774D8A7B9581
            ECF5ED26DDAE2349A506D8F98B92428F77BDFDAAFF00666D36C9F51BEF8FFF00
            076D6C913CC7B997E2278556354C6EDC4FF6A138C73D3A57E77FC79FF82B57C2
            DD63519FE037EC396B79FB58FED27E2E826D13C3D6BF0E6DEE751F875E05BBBF
            0F663C51E3AF1BC710D2AD74BD08BB5FDCC36535CB388364B342A4EEE870C352
            957A93ABCDF59846128734652928C396D051F7A5292BDED7BB7D0FBBAB947037
            0D663C639DE65C4BFDA0B8E70182CB31F9354C4E13198BC7BC2E01659468E5B4
            3050798E2F198DA32A919D3A50AB29D6ADCF054E3056FC7FFD873C6BFF000558
            FF008274F86FC77FB235A7EC2DE20F8BBA6EA3E24D7756F06789BCEB8B3F0B68
            BAAEAB00B7BED5078AEC84DA26A1E16BC36F0EA623B9BAB2B98184A8D2C66478
            D7CA7FE0DE597589FF00E0A13F1FA7F115BC367E209BE1D78E26D7AD2D995EDE
            D35A97C7D66FAADADBBAB3AB416F7ED710C4CAEEAD1A290EC0E4FE9DE9CFFF00
            058FFD877E156B1F063C35F08BC3BFB6FC3E255D5B58F09FC6883C6977178A3C
            09AEF8C236BDD6B44F12F86F5DBE17BACE95E1CD66EEE9BC3D3C377158FD9122
            864956D42DB47AFF00F045AFF8260FC62FD93BC45F133F692FDA5A5D3F4DF8BB
            F1534C9348D3BC0FA65F5BEA4FE1AD3352D61FC41AE6A5AFDFE9F249A73EB5AB
            DF981134FB296E2DF4FB78640D319A5DA9C34E8D5F6F838C7EB0E141CA5355A0
            9468C6D16A0AA462A351B6AD7529696B5ACD2FCA324E13CE65C61E1765F81A7C
            6F5701C218ACC3198FC1F14659470B97F0B60E54697B2C061B39A182C3E1F3AA
            D56A4254E956C3E27174A5463423461878C6AC57F423451457B87F5F05145140
            05145140051451401F979FF0525FF82627827FE0A1DE19D162D67E26F8EFE1EF
            8C7C1967791F83A7D3B519B52F027DB2E9BCD33788BC132BC765A84B23AAC4DA
            A5BCB6FAA5BDBFEEE098A031B7F179FB59FF00C126FF006D0FD91B5C82DFC53F
            0CB52F883E10D5356B7D1FC3FF00103E17D9DF78AF41D4EF6FA61069D6977696
            76CDABE857D7B232C70DB6AB6502B4876473C98DC7FD21A9080460804641C100
            8C82083CF704020F62011D2B831397D0C4B7377A755DAF38EBCD6B25CD17A3B2
            564D59ABEE7E2FE227819C21E20E22AE6959E2B26CFEAA829E6D8197B5588508
            C69C1633055A5EC2BF2538A84274A586AC928A9559462A07F255FF0004F7FF00
            8378B4CBDD1748F8A5FB73DC6A1F6DD423B6BFD2BE04787EFCD8AD85BC8A9327
            FC27DE20B4737325E383B26D07487852DBE74BABF924CC49FD307C28FD983F67
            7F81BA1D9F877E12FC16F86FE04D2EC536409A1F8534986F08C052D71AA4B6D3
            6A97723019692EAF267624B16CB127DDA8ADE8616861E2953A71BDACE6D27397
            7BC9ABD9F6565D91F59C1DE1AF0770360A8E1723C9F0B1C4429C635F35C551A5
            88CD7173497354AF8C9C3DA454E4B9BD8D0F658783D29D18A47CE9AC7C6BF86F
            A5FED13E14FD982EFC39712F8D7C63F0C75FF8A5A6DE2E93A7BF8763F0FF0087
            359B6D12F6D6EA766F393507B9BA8DE0856D5E2688316955B0A7CCFF006BDF00
            FEC91E0FF823F11BE2DFC78FD9FBE1EF8FFC1FE03D02E3C41E21B51F0FFC31A8
            6BD75631CB0C12A58CF35B5A4EF3B35C290A6FA104066DE180CF8A78BE4DFF00
            F057AF8391305221FD8B7E23BC671F3032FC47D283F3EE17181DBAE78AF46FF8
            2A5FFCA3E7F6ABFF00B25BA8FF00E9C34EA25272A7886D45FB3751454A29AF76
            0A4AE9EFABD7B9963B319E2787F8FB1389C3603152C86AE7B4B014B1383A35E8
            7260325C3E368471146AA9C2BFFB4549B9F324A706A0D2B5DFE747C5DFF826EF
            FC12675DF885FB39F8025FD9E7C49E08F107ED51A46B7ACF80EF3E1CEBDAC685
            A66970E8BE1AB3F155C8D76DA4D62E60B191EC3508A38A3B4B49E3FB42B47F2A
            28635758FF00836C3F620BFBA33E9BE3AF8E7A2C1BF77D961F12E837C8AB9CEC
            596FFC3D34C001C06DE580CF39E6BB0FDA9FE2B784FE0A7C6DFF0082467C46F1
            B2EBEFE1CD0BC05E3C37EBE19F0DEB3E2CD67FD23E0EF86A288DB685A05A5EEA
            976A1C8F35ADEDA410C79964C22935F5DFEC49F14BE2EFED5F75E34FDB0758F1
            CDDE83F023C5116B5E16FD9FFE07E94F6063B3F0EE837D756977F10FE244F146
            F77FF09CEB97904820F0F493227876C9162B888DC30AE48D1C254A92A73C3D29
            4F9A36508463683A5467294AD6D39E6D27BB6D257B36BF3DC1F0EF8719DF10E6
            592665C15C398CCD6398615E1E865D9661303570B94BE1BC8732C6665984B0F3
            C37FB34730CCA787A6D73D6AD56BD1A34A94E34EB54A5F26F827FE0DD7FF0082
            7E785EEA1BAF10C3F15BC7EB0B2B9B4F1178E1ACEC66DA73B278342B0D30BC6D
            8C3289172A48C8EB5FADFF00027F664F805FB32F8657C23F023E14F83BE1A68A
            706E53C39A54305FEA3261419B55D5E6F3B55D4E562A1CB5EDE4E0392502648A
            FC94FD9BBE22FC7683F642D4FF00E0A0DF1BFF0069CF89DE3C8BE197873E36EB
            DA7FC19D3AC7C33E1AF006AD67E12D77C57A0E8361E2E3A7699FDB1E26BE13D8
            DA3FF695CDEC0F08F2D5633E512DD459FC2CFDB01BF653F10FED7BE21FDB83E2
            D691F19759F837ACFC5E87C09A3689E0DB8F825E15377E18B9F1269DE11D37C1
            3A868F70F736BA65AC90D98D665D413507BA56BC5C10036B4BD853E5951C2A83
            953F6978AA6A4A9BB3BB9737DA77B479B5E5BBB1EC70DD6E0FC928E1730E18F0
            E1602BE2B267C41CD85A39052CC68E413A54E547175B1753307253C64E55A961
            B04B172AB3FAB579E23D845439BF507E257C716F873F123E12FC3B1F0BFE2778
            C87C55D52FF4C3E30F0778746ABE0FF017D85227FB6F8F35537111D16CAEBCD0
            B6B308A732B238DA315EEF5F8ABA5FED21F1B66B9FF8236097C7DAA30FDA2AC3
            C4B37C695F2AD3678EE5B6F84BA76BF6EDA90F23F7461D62796FA3FB2793B646
            DBCA002B53E1D7867F683FDAC3E3AFEDB3E16D63F6BAF8C5F0B3E1D7C18FDA04
            782FC09E17F8516DE14D0356B4B2B8F07689ABC8B7DE2FBCD1B50D62EB4D86E6
            E9DADB48F960476964795B7851AAC426ECA339394A318C6D15CB7A31ACEF2725
            A72BBB7ABBE8935A9F5185E3655F135296130398E675B1B98E0F0980C146396E
            0D617EB1C2780E276AA626B6329C6A51585C4C9D4AB3E6AD1C54A5429529D08C
            2ABFD96A2BF08ACBF6DDF8D3FB37FECB9FB79B78F7C5D17C60F1F7EC91F16E1F
            84DF0D3E22F8BECACF4FBDF12C5E32B5D19FC23A8F8F62D352DACEEEE7C3536B
            0D36AB790C508D4E0B30260A199879C7C5BF8CFE29F801F0B7E1E7C66F861FF0
            519D4BF68BFDA435EF13FC3CB4BEF8109E28F01F8EBC0DF156E7C57ABE9B69E2
            6F08F847E1AF85ED66D5BC270E9F697D7B2E95ABD95C24DA64362B3DF4992EB4
            9E2A095F95E91E7927282714A528DACE4B99DE32B28B774BBB8A7957F13328A1
            8755DE0B18DE1F2E96679A509D7CB286232FA10CC31B95CE8C29D6C7416638CF
            AE65B8F853C3E5D2C47B68E1D3A7373C46129D7FE8928AA3A65C5CDDE9BA7DD5
            E5B1B2BCB9B2B5B8BAB363B9AD2E66823927B566FE236F2B3C24F7299ABD5D47
            E8E9A925257B349ABA69D9ABABA7AA7E4F54145145030A28A2800A28A2800A28
            A2803F3CBF6B2FD9C7E39EBDF1BBE0BFED5DFB2F6B5E058BE307C22D07C53E05
            D73C0FF129B52B4F077C4BF871E2E921BAD4340B8D67488A7BED1356B1D4608E
            FF004AD444324314E14CCA514A3F867ED29E00FF008295FED61F00FE247C11BA
            F86FFB317C16B1F1EF8724D1356D5750F889E2EF881AADDDBB5C5B5C4B67A345
            A5681A569FA5497260D8BA8EA2F7A2DD091F63663BD7F6028AC654232E7F7A71
            8D4F8E31924A4DC545BD9B4DC524F95A4ED76AEDDFE4730E0EC0E3E59C47FB47
            39C16173F8D4FED7C0607194A9613193AB83A780AD5BF7B85AD89C2D4AD84A34
            A956FA96230D0ABECD4E7095494E72FCF4F187ECAFF10F5EF8D7FB027C45B0D4
            BC3D168DFB307867C57A278FE09AEAE92FEFE7D77E1EE93E15B76F0FAA5B18EE
            A15BFB199A7FB4C96FFE8CCAC15892A23F865FB2B7C4AFD9E3F69FF1E789BE0B
            6AFE1D4FD95BE3ADA6A9E25F887F093539EE6CEEFE1C7C60941F37C69F0D6086
            DE4B04D1FC5E1B7789B4267B48D2F47DB2D959F6E3F43E8A7EC609F36BCCA6A6
            9DDDD350853697F765182524EE9EAF7B35D0B84F288E2963611C4D3C64733C3E
            6D4F134EBB8D5A588A395E0F269D284B96DF54C5E5D81A34319859A9D2AEEF55
            A8D58D29D2FCF7FD9E7F637D47C2FF00B08EA3FB21FC63BCD2AFA5F12E8BF163
            C3BE21BEF0E4D2DCD8A5878FFC4DE26D56C6EACA4BA86091AE6C6D759B499964
            89556EE06404A80C7E7FD27E127FC14934DFD9B75AFD90EF340FD9C3C45A5D9F
            C36D63E147873F680D57C67E2CB59F56F0AB68F73A168BA8EB9F0EACF4496EE3
            F13A694D6F05D9B7D5E1D29AEA3FB481B4B46DFB11452742168A4E71E5A7ECBD
            D6BDE85924A574D3B5B46926AEECECD9CF3E0CCAFEAD97E1B0D89CCB011CBF26
            5C3D1A983C5421571593A853847078C956A15A35147D9A9D3C453851C5D19CEB
            3A15E9AAF5633FCA9B0FD89FE2ADACDFF04BB91F55F0A32FEC6569AE5B7C50DB
            79799D55B52F86F63E1181FC2D9B5C5DA8D4AD5E5905E7D948B6646197CAD7D1
            FF00B31FC01F197C1CF8A7FB6078CFC4F79A2DD695F1EBE39C5F12BC1F16973C
            F2DDD9E849E12D1F426B7D6526862482FF00ED7612B88E079A330B236FDD903E
            C7A288D0A716A493BC5A92D7AAA4A8AFFC92297AEA7460784B27CBF154317868
            62156C3E268E2E9B9D794A2AB50E1FC3F0CD3728D9271FECBC3528B8F5AE9D6D
            DD8FCA0D57FE09E3ABFC49F087FC1433E1E7C47D7F4AD3B42FDAD3E275878EBE
            1EEB3A27997F7FE169747F0F6956FA2EA1ACD95DC11C0F7165AFE950CD71651B
            4B1DD69E65884A8F20655F817F08BF6A1F851A9F84B4DD43F63EFD8B4EBFA1FF
            006468FAE7C79F03EAB67E11D4B5DD36C0436579E23B7F0E5BF80E5F1069DAED
            FD8C6F77369E9AAFD8DB5091E3FB4A5B9057F57A8A5F5782929479A3257D559D
            D39B9D9F326B4949D9AB349D93B1C91E07C9E8E2B0F8DC1D4C660B178755A0EB
            D19616B4EBD2AD9963336F6359637098B825471998632542B50851C4D2A75EA5
            28D7E4760A28A2B73EC428A28A0028A28A0028A28A0028A28A0028A28A0028A2
            8A0028A28A0028A28A0028A28A0028A28A00FFD9}
        end
        object Memo2: TfrxMemoView
          Left = 109.606370000000000000
          Width = 219.212740000000000000
          Height = 56.692950000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            ' '#1056#1119#1057#1026#1056#1106#1056#1118' "'#1056#1113#1056#176#1057#1026#1056#187#1057#1027#1056#177#1056#181#1057#1026#1056#1110' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#176'"'
            '    +38(044)490-29-29')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 328.819110000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1039)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 423.307360000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
        end
        object Memo5: TfrxMemoView
          Left = 328.819110000000000000
          Top = 18.897650000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#1026#1057#8364#1057#1026#1057#1107#1057#8218)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 423.307360000000000000
          Top = 18.897650000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
        end
        object Memo7: TfrxMemoView
          Left = 328.819110000000000000
          Top = 37.795300000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8221#1056#1106#1056#1118#1056#1106' '#1056#1119#1056#8224#1056#8221#1056#1119#1056#152#1056#1038#1056#1106#1056#1116#1056#1116#1056#1031' '#1056#1106#1056#1113#1056#1118#1056#1032'  [frxDBNaklR."DateNakl"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 559.370440000000000000
          Width = 177.637910000000000000
          Height = 37.795300000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBContracts_."NomContract"]')
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 559.370440000000000000
          Top = 37.795300000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1115#1056#1114#1056#8226#1056#160' '#1056#8221#1056#1115#1056#8220#1056#1115#1056#8217#1056#1115#1056#160#1056#1032' '#1056#1119#1056#1115#1056#1038#1056#1118#1056#1106#1056#8217#1056#1113#1056#152)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Top = 56.692950000000000000
          Width = 737.008350000000000000
          Height = 18.897650000000000000
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1106#1056#1108#1057#8218' '#1056#1111#1057#1026#1056#1105#1056#8470#1056#1112#1056#176#1056#1029#1056#1029#1057#1039'-'#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8225#1057#8211' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' ' +
              #1056#1030' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1074#8222#8211' [frxDBNaklR."Nom"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Top = 83.149660000000000000
          Width = 188.976500000000000000
          Height = 34.015770000000000000
          Color = clBtnFace
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1115#1056#1113#1056#1032#1056#1119#1056#8226#1056#166#1056#172)
        end
        object Memo12: TfrxMemoView
          Top = 117.165430000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Color = clBtnFace
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1114#1056#8224#1056#1038#1056#166#1056#8226#1056#8212#1056#1116#1056#1106#1056#1168#1056#1115#1056#8221#1056#8211#1056#8226#1056#1116#1056#1116#1056#1031
            #9#9)
        end
        object Memo13: TfrxMemoView
          Top = 136.063080000000000000
          Width = 188.976500000000000000
          Height = 34.015770000000000000
          Color = clBtnFace
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1106#1056#8221#1056#160#1056#8226#1056#1038#1056#1106' '#1056#8217#1056#1038#1056#1118#1056#1106#1056#1116#1056#1115#1056#8217#1056#8250#1056#8226#1056#1116#1056#1116#1056#1031' '#1056#1115#1056#8216#1056#8250#1056#1106#1056#8221#1056#1116#1056#1106#1056#1116#1056#1116#1056#1031)
        end
        object Memo14: TfrxMemoView
          Top = 170.078850000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Color = clBtnFace
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1118#1056#8226#1056#8250#1056#8226#1056#164#1056#1115#1056#1116)
        end
        object Memo15: TfrxMemoView
          Top = 188.976500000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Color = clBtnFace
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1115#1056#1116#1056#1118#1056#1106#1056#1113#1056#1118#1056#1116#1056#1106' '#1056#1115#1056#1038#1056#1115#1056#8216#1056#1106)
        end
        object Memo16: TfrxMemoView
          Top = 207.874150000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Color = clBtnFace
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1115#1056#1114#1056#8226#1056#1116#1056#1118#1056#1106#1056#160#1056#8224)
        end
        object Memo17: TfrxMemoView
          Left = 188.976500000000000000
          Top = 83.149660000000000000
          Width = 548.031850000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklR."NameLong"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 188.976500000000000000
          Top = 117.165430000000000000
          Width = 548.031850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklR."Address2"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 188.976500000000000000
          Top = 136.063080000000000000
          Width = 548.031850000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklR."Address"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 188.976500000000000000
          Top = 170.078850000000000000
          Width = 548.031850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklR."Phone"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 188.976500000000000000
          Top = 188.976500000000000000
          Width = 548.031850000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
        end
        object Memo22: TfrxMemoView
          Left = 188.976500000000000000
          Top = 207.874150000000000000
          Width = 548.031850000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
        end
        object Memo23: TfrxMemoView
          Top = 234.330860000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1038#1057#8230#1056#181#1056#1112#1056#176' '#1057#1026#1056#1109#1056#183#1056#1112#1057#8211#1057#8240#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039)
        end
        object Memo24: TfrxMemoView
          Top = 257.008040000000000000
          Width = 302.362400000000000000
          Height = 166.299320000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
        end
        object Memo25: TfrxMemoView
          Left = 340.157700000000000000
          Top = 257.008040000000000000
          Width = 377.953000000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#160#1056#181#1056#182#1056#1105#1056#1112' '#1057#1026#1056#1109#1056#177#1056#1109#1057#8218#1056#1105' '#1056#183'____________ '#1056#1169#1056#1109'______________')
        end
        object Memo26: TfrxMemoView
          Left = 340.157700000000000000
          Top = 279.685220000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#1029#1056#1105#1056#1108' '#1056#183' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107)
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 340.157700000000000000
          Top = 298.582870000000000000
          Width = 253.228510000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              '('#1056#1111#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#1029#1056#1105#1056#1108' '#1056#1119#1057#1026#1056#1106#1056#1118' "'#1056#1113#1056#176#1057#1026#1056#187#1057#1027#1056#177#1056#181#1057#1026#1056#1110' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056 +
              #1029#1056#176'")')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 340.157700000000000000
          Top = 313.700990000000000000
          Width = 396.850650000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
        end
        object Memo29: TfrxMemoView
          Left = 340.157700000000000000
          Top = 332.598640000000000000
          Width = 396.850650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1119'.'#1056#8224'.'#1056#8216'.                                                       ' +
              '                                                  '#1056#1119#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027)
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 340.157700000000000000
          Top = 351.496290000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#1029#1056#1105#1056#1108' '#1056#1119#1056#1115#1056#1113#1056#1032#1056#1119#1056#166#1056#1031)
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 340.157700000000000000
          Top = 370.393940000000000000
          Width = 253.228510000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '('#1056#1111#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#1029#1056#1105#1056#1108' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#1109#1057#8212' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#1105')')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 340.157700000000000000
          Top = 385.512060000000000000
          Width = 396.850650000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
        end
        object Memo33: TfrxMemoView
          Left = 340.157700000000000000
          Top = 404.409710000000000000
          Width = 396.850650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1119'.'#1056#8224'.'#1056#8216'.                                                       ' +
              '                                                  '#1056#1119#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027)
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Top = 423.307360000000000000
          Width = 737.008350000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1119#1056#1115#1056#1038#1056#1118#1056#1106#1056#167#1056#1106#1056#8250#1056#172#1056#1116#1056#152#1056#1113' '#1056#1116#1056#1106#1056#8221#1056#1106#1056#8222' '#1056#8217' '#1056#1113#1056#1115#1056#160#1056#152#1056#1038#1056#1118#1056#1032#1056#8217#1056#1106#1056#1116#1056#1116#1056#1031',' +
              ' '#1056#1106' '#1056#1119#1056#1115#1056#1113#1056#1032#1056#1119#1056#8226#1056#166#1056#172' '#1056#1119#1056#160#1056#152#1056#8482#1056#1114#1056#1106#1056#8222' '#1056#8217' '#1056#1113#1056#1115#1056#160#1056#152#1056#1038#1056#1118#1056#1032#1056#8217#1056#1106#1056#1116#1056#1116#1056#1031' ' +
              #1056#8217#1056#1113#1056#1106#1056#8212#1056#1106#1056#1116#1056#8226' '#1056#1115#1056#8216#1056#8250#1056#1106#1056#8221#1056#1116#1056#1106#1056#1116#1056#1116#1056#1031' '#1056#1116#1056#1106' '#1056#1032#1056#1114#1056#1115#1056#8217#1056#1106#1056#1168' '#1056#1032#1056#8220#1056#1115#1056#8221#1056#152 +
              ' '#1056#8221#1056#1115' '#1056#8221#1056#1115#1056#8220#1056#1115#1056#8217#1056#1115#1056#160#1056#1032' '#1056#1119#1056#1115#1056#1038#1056#1118#1056#1106#1056#8217#1056#1113#1056#152)
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Top = 453.543600000000000000
          Width = 737.008350000000000000
          Height = 15.118120000000000000
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1119#1056#8226#1056#160#1056#8226#1056#8250#1056#8224#1056#1113' '#1056#1118#1056#1106' '#1056#1116#1056#1106#1056#8482#1056#1114#1056#8226#1056#1116#1056#1032#1056#8217#1056#1106#1056#1116#1056#1116#1056#1031' '#1056#1115#1056#8216#1056#8250#1056#1106#1056#8221#1056#1116#1056#1106#1056#1116#1056#1116#1056 +
              #1031)
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Top = 472.441250000000000000
          Width = 737.008350000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              '('#1056#8212#1056#176#1056#1111#1056#1109#1056#1030#1056#1029#1057#1035#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1111#1057#8211#1056#1169' '#1057#8225#1056#176#1057#1027' '#1057#1107#1056#1108#1056#187#1056#176#1056#1169#1056#176#1056#1029#1056#1029#1057#1039' '#1057#1107#1056#1110#1056 +
              #1109#1056#1169#1056#1105' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#1105#1056#1112' '#1056#1111#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108 +
              #1056#176')')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Top = 483.779840000000000000
          Width = 317.480520000000000000
          Height = 22.677180000000000000
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 317.480520000000000000
          Top = 483.779840000000000000
          Width = 90.708720000000000000
          Height = 22.677180000000000000
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#1109#1056#1169#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 408.189240000000000000
          Top = 483.779840000000000000
          Width = 68.031540000000000000
          Height = 22.677180000000000000
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#177#1057#1026#1056#181#1056#1030#1057#8211#1056#176#1057#8218#1057#1107#1057#1026#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 476.220780000000000000
          Top = 483.779840000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8224#1056#1029#1056#1030'. '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 551.811380000000000000
          Top = 483.779840000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#181#1057#1026'. '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 631.181510000000000000
          Top = 483.779840000000000000
          Width = 105.826840000000000000
          Height = 22.677180000000000000
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1112#1056#1111#1056#181#1056#1029#1057#1027#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1056#176' '#1056#1030#1056#176#1057#1026#1057#8218#1057#8211#1057#1027#1057#8218#1057#1034', '#1056#1110#1057#1026#1056#1029'. '#1056#183' '#1056#1119#1056#8221#1056#8217)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 585.827150000000000000
        Width = 737.008350000000000000
        DataSet = frxDBRashodCarl
        DataSetName = 'frxDBRashodCarl'
        RowCount = 0
        Stretched = True
        object Memo43: TfrxMemoView
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Color = clWhite
          DataField = 'NameTovar'
          DataSet = frxDBRashodCarl
          DataSetName = 'frxDBRashodCarl'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBRashodCarl."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 317.480520000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 408.189240000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 476.220780000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Color = clWhite
          DataField = 'InventoryNumber'
          DataSet = frxDBRashodCarl
          DataSetName = 'frxDBRashodCarl'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBRashodCarl."InventoryNumber"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 551.811380000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Color = clWhite
          DataField = 'SeriesNumber'
          DataSet = frxDBRashodCarl
          DataSetName = 'frxDBRashodCarl'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBRashodCarl."SeriesNumber"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 631.181510000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Color = clWhite
          DataField = 'PriceOut'
          DataSet = frxDBRashodCarl
          DataSetName = 'frxDBRashodCarl'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodCarl."PriceOut"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        Height = 49.133890000000000000
        Top = 627.401980000000000000
        Width = 737.008350000000000000
        object Memo1: TfrxMemoView
          Top = 11.338590000000000000
          Width = 737.008350000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108' '#1057#8218#1056#176' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#1111#1057#8211#1056#1169#1057#8218#1056#1030#1056#181#1057#1026#1056#1169#1056 +
              #182#1057#1107#1057#1035#1057#8218#1057#1034', '#1057#8240#1056#1109' '#1056#1111#1056#187#1056#176#1057#8218#1056#176' '#1056#183#1056#176' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056 +
              #176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039#1056#1112', '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1056#1029#1056#1105#1056#1112' '#1056#183#1056#176' '#1057#8224#1056#1105#1056#1112' '#1056#176#1056#1108#1057#8218#1056#1109#1056#1112', '#1056#1030#1056#1108 +
              #1056#187#1057#1035#1057#8225#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1169#1056#1109' '#1057#8224#1057#8211#1056#1029#1056#1105' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1057#8240#1056#1109' '#1056#1111#1056#1109#1057#1027 +
              #1057#8218#1056#176#1056#1030#1056#187#1057#1039#1057#8218#1056#1105#1056#1112#1056#181#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112' '#1056#1119#1056#1109#1056#1108#1057#1107 +
              #1056#1111#1057#8224#1057#1035' '#1056#183#1056#176' '#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1056#1109#1056#1112' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105' '#1074#8222#8211' [IIF(<frxDBC' +
              'ontracts_."NomContract"> <> '#39#39',<frxDBContracts_."NomContract">,'#39 +
              '________'#39')] '#1056#1030#1057#8211#1056#1169' [IIF(<frxDBContracts_."NomContract"> <> '#39#39',<f' +
              'rxDBContracts_."DateContract">,'#39'________'#39')] '#1057#1026'. '#1056#1111#1057#1026#1056#1109#1057#8218#1057#1039#1056#1110#1056#1109#1056#1112 +
              ' '#1056#1111#1056#181#1057#1026#1057#8211#1056#1109#1056#1169#1057#1107' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039#1056#1112',' +
              ' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1056#1029#1056#1105#1056#1112' '#1056#183#1056#176' '#1057#8224#1056#1105#1056#1112' '#1056#1106#1056#1108#1057#8218#1056#1109#1056#1112', '#1057#8218#1056#176' '#1057#1027#1056#1111#1056#187#1056#176#1057#8225#1057#1107#1056#1030#1056 +
              #176#1057#8218#1056#1105#1056#1112#1056#181#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109' '#1056#1169#1056#1109' '#1057#1107#1056#1112#1056#1109#1056#1030' '#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1056 +
              #1109#1057#1026#1057#1107' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105'.')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 230.551330000000000000
        Top = 737.008350000000000000
        Width = 737.008350000000000000
        object Memo50: TfrxMemoView
          Top = 170.078850000000000000
          Width = 211.653680000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1032#1056#8212#1056#8220#1056#1115#1056#8221#1056#8211#1056#8226#1056#1116#1056#1115' '#1056#8217#1056#8250#1056#1106#1056#1038#1056#1116#1056#152#1056#1113#1056#1115#1056#1114':'
            #1056#1119#1057#1026#1056#1106#1056#1118' "'#1056#1113#1056#176#1057#1026#1056#187#1057#1027#1056#177#1056#181#1057#1026#1056#1110' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#176'"'
            
              #1056#8217' '#1056#1109#1057#1027#1056#1109#1056#177#1057#8211' '#1057#1026#1056#181#1056#1110#1057#8211#1056#1109#1056#1029#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1112#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026#1056#176' '#1056#183' '#1056 +
              #1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107'  ')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 211.653680000000000000
          Top = 204.094620000000000000
          Width = 517.795610000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            
              '                          '#1056#1119#1057#1026#1057#8211#1056#183#1056#1030#1056#1105#1057#8240#1056#181', '#1056#8224#1056#1112#39#1057#1039',            ' +
              '                                                                ' +
              '                                 '#1056#1114'.'#1056#1119'.')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo52: TfrxMemoView
          Top = 211.653680000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1119#1056#181#1057#1026#1056#181#1056#1169#1056#176#1056#1029#1056#181' '#1056#1030' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057 +
              #1039' '#1057#8221' '#1056#1030#1056#187#1056#176#1057#1027#1056#1029#1057#8211#1057#1027#1057#8218#1057#1035' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo53: TfrxMemoView
          Width = 737.008350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#8226#1056#1113#1056#8217#1056#8224#1056#8212#1056#152#1056#1118#1056#152' '#1056#1038#1056#1118#1056#1115#1056#160#1056#8224#1056#1116)
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Top = 18.897650000000000000
          Width = 366.614410000000000000
          Height = 143.622140000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#8224#1056#8221' '#1056#1119#1056#1115#1056#1113#1056#1032#1056#1119#1056#166#1056#1031)
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Top = 49.133889999999900000
          Width = 366.614410000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[<frxDBNaklR."NameLong"> + chr(13) +'
            '<frxDBNaklR."Address2">]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Top = 90.708720000000000000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1057#1026'/'#1057#1026)
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 71.811070000000000000
          Top = 90.708720000000000000
          Width = 294.803340000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklR."RS"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Top = 102.047310000000000000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1114#1056#164#1056#1115)
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 71.811070000000000000
          Top = 102.047310000000000000
          Width = 294.803340000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklR."MFO"]')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Top = 113.385900000000000000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1115#1056#8221' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032)
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Left = 71.811070000000000000
          Top = 113.385900000000000000
          Width = 294.803340000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklR."OKPO"]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Top = 147.401670000000000000
          Width = 366.614410000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            
              #1056#1119#1056#1109#1057#1027#1056#176#1056#1169#1056#176'                                           '#1056#1119#1056#8224#1056#8216'   ' +
              '                                                           '#1056#1114'.'#1056#1119 +
              '.')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Top = 34.015770000000000000
          Width = 136.063080000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#176#1056#1169#1057#1026#1056#181#1057#1027#1056#176' '#1057#8218#1056#176' '#1056#177#1056#176#1056#1029#1056#1108#1057#8211#1056#1030#1057#1027#1057#1034#1056#1108#1057#8211' '#1057#1026#1056#181#1056#1108#1056#1030#1057#8211#1056#183#1056#1105#1057#8218#1056#1105)
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo49: TfrxMemoView
          Left = 370.393940000000000000
          Top = 18.897650000000000000
          Width = 366.614410000000000000
          Height = 143.622140000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#8224#1056#8221' '#1056#1119#1056#1115#1056#1038#1056#1118#1056#1106#1056#167#1056#1106#1056#8250#1056#172#1056#1116#1056#152#1056#1113#1056#1106)
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 370.393940000000000000
          Top = 49.133889999999900000
          Width = 366.614410000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[<frxDBSelfPost."NameLong"> + chr(13) +'
            '<frxDBSelfPost."Address">]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 370.393940000000000000
          Top = 90.708720000000000000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1057#1026'/'#1057#1026)
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 442.205010000000000000
          Top = 90.708720000000000000
          Width = 294.803340000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBSelfPost."RS"]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 370.393940000000000000
          Top = 102.047310000000000000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1114#1056#164#1056#1115)
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 442.205010000000000000
          Top = 102.047310000000000000
          Width = 294.803340000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBSelfPost."MFO"]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 370.393940000000000000
          Top = 113.385900000000000000
          Width = 71.811070000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1115#1056#8221' '#1056#8222#1056#8221#1056#160#1056#1119#1056#1115#1056#1032)
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 442.205010000000000000
          Top = 113.385900000000000000
          Width = 294.803340000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBSelfPost."OKPO"]')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 370.393940000000000000
          Top = 147.401670000000000000
          Width = 366.614410000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            
              #1056#1119#1056#1109#1057#1027#1056#176#1056#1169#1056#176'                                           '#1056#1119#1056#8224#1056#8216'   ' +
              '                                                           '#1056#1114'.'#1056#1119 +
              '.')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 370.393940000000000000
          Top = 34.015770000000000000
          Width = 136.063080000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            #1056#176#1056#1169#1057#1026#1056#181#1057#1027#1056#176' '#1057#8218#1056#176' '#1056#177#1056#176#1056#1029#1056#1108#1057#8211#1056#1030#1057#1027#1057#1034#1056#1108#1057#8211' '#1057#1026#1056#181#1056#1108#1056#1030#1057#8211#1056#183#1056#1105#1057#8218#1056#1105)
          ParentFont = False
          VAlign = vaBottom
        end
      end
    end
  end
  object quContracts_: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts_ Contracts, NaklR'
      'where  Contracts.PostNo=NaklR.PostNo '
      ' and     NaklR.NaklNo=:NaklNo'
      ' and     Contracts.TipContract = 2'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 864
    Top = 32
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
  object frxDBContracts_: TfrxDBDataset
    UserName = 'frxDBContracts_'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NameContract=NameContract'
      'NomContract=NomContract'
      'DateContract=DateContract')
    DataSet = quContracts_
    Left = 864
    Top = 128
  end
  object frxReport9: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42801.444282627320000000
    ReportOptions.LastChange = 42801.539010011580000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 592
    Top = 208
    Datasets = <
      item
        DataSet = frxDBContracts_
        DataSetName = 'frxDBContracts_'
      end
      item
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
      end
      item
        DataSet = frxDBSelfPost
        DataSetName = 'frxDBSelfPost'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 64.252010000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Width = 718.110700000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            '     '#1056#8221#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1056#176' '#1057#1107#1056#1110#1056#1109#1056#1169#1056#176' '#1074#8222#8211' 1'
            
              #1056#1169#1056#1109' '#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1057#1107' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105' '#1074#8222#8211' [IIF(<frxDBContracts_' +
              '."NomContract"> <> '#39#39',<frxDBContracts_."NomContract">,'#39'_________' +
              '_'#39')] '#1056#1030#1057#8211#1056#1169' [IIF(<frxDBContracts_."NomContract"> <> '#39#39',<frxDBCon' +
              'tracts_."DateContract">,'#39'________'#39')] '#1057#1026#1056#1109#1056#1108#1057#1107
            
              #1057#8240#1056#1109#1056#1169#1056#1109' '#1056#1029#1056#176#1056#1169#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029 +
              #1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Top = 37.795300000000000000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1112'. '#1056#1168#1056#176#1057#1026#1056#1108'i'#1056#1030)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 566.929500000000000000
          Top = 37.795300000000000000
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBNaklR."DateNakl"] '#1057#1026'.')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 990.236860000000000000
        Top = 105.826840000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Width = 718.110700000000000000
          Height = 986.457330000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              '[frxDBSelfPost."NameLong"], '#1057#8240#1056#1109' '#1057#8221' '#1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112' '#1056#1111#1056#1109#1056#1169#1056#176#1057 +
              #8218#1056#1108#1057#8211#1056#1030' '#1056#1029#1056#176' '#1056#183#1056#176#1056#1110#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1057#8230' '#1056#1111#1057#8211#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#176#1057#8230' , '#1056#1029#1056#176#1056#1169#1056#176#1056#187#1057 +
              #8211' - '#1042#171#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1042#187', '#1056#1030' '#1056#1109#1057#1027#1056#1109#1056#177#1057#8211' ________________' +
              '____________, '#1057#8240#1056#1109' '#1056#1169#1057#8211#1057#8221' '#1056#1029#1056#176' '#1056#1111#1057#8211#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1057#8211' ________________' +
              '__, '#1056#183' '#1056#1109#1056#1169#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#177#1056#1109#1056#1108#1057#1107', '#1057#8211' [frxDBNaklR."NameLong"] , '#1057#8240#1056#1109' ' +
              #1057#8221' '#1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#8211#1056#1030' _________________________' +
              '___  , '#1056#1029#1056#176#1056#1169#1056#176#1056#187#1057#8211' - '#1042#171#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034#1042#187', '#1056#1030' '#1056#1109#1057#1027#1056#1109#1056#177#1057#8211' ______' +
              '__________________ , '#1057#8240#1056#1109' '#1056#1169#1057#8211#1057#8221' '#1056#1029#1056#176' '#1056#1111#1057#8211#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1057#8211' _________' +
              '_________________ , '#1056#183' '#1057#8211#1056#1029#1057#8364#1056#1109#1056#1110#1056#1109' '#1056#177#1056#1109#1056#1108#1057#1107', '#1056#1029#1056#176#1056#1169#1056#176#1056#187#1057#8211', '#1056#1111#1057#1026 +
              #1056#1105' '#1057#1027#1056#1111#1057#8211#1056#187#1057#1034#1056#1029#1056#1109#1056#1112#1057#1107' '#1056#183#1056#1110#1056#176#1056#1169#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#8211' - '#1042#171#1056#1038#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1056#1105#1042#187',' +
              ' '#1056#176' '#1056#1109#1056#1108#1057#1026#1056#181#1056#1112#1056#1109' - '#1042#171#1056#1038#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1056#176#1042#187', '#1056#183#1056#176' '#1056#1111#1056#1109#1056#1110#1056#1109#1056#1169#1056#182#1056#181#1056#1029#1056#1029#1057#1039 +
              #1056#1112' '#1056#183' '#1056#1030#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112' '#1057#8218#1056#1109#1057#1026#1056#1110#1057#8211#1056#1030#1056#181#1056#187#1057#1034#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029 +
              #1056#176#1056#1029#1056#1029#1057#1039', '#1057#8240#1056#1109' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1057#1107' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057 +
              #1039', '#1056#1119#1057#1107#1056#177#1056#187#1057#8211#1057#8225#1056#1029#1056#1105#1056#1112' '#1056#176#1056#1108#1057#8224#1057#8211#1056#1109#1056#1029#1056#181#1057#1026#1056#1029#1056#1105#1056#1112' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#1105#1057#1027#1057#8218#1056#1030#1056 +
              #1109#1056#1112'  '#1042#171#1056#1113#1056#176#1057#1026#1056#187#1057#1027#1056#177#1056#181#1057#1026#1056#1110' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#176#1042#187' ('#1056#1029#1056#176#1056#1169#1056#176#1056#187#1057#8211' '#1057#8211#1056#1112#1056#181#1056 +
              #1029#1057#1107#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1074#1026#8220' '#1042#171#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1042#187'), '#1057#1107#1056#1108#1056#187#1056#176#1056#187#1056#1105' '#1057#8224#1057#1035' '#1056#8221#1056#1109#1056#1169#1056 +
              #176#1057#8218#1056#1108#1056#1109#1056#1030#1057#1107' '#1057#1107#1056#1110#1056#1109#1056#1169#1057#1107' '#1056#1169#1056#1109' '#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1057#1107' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105' '#1074#8222 +
              #8211'  [IIF(<frxDBContracts_."NomContract"> <> '#39#39',<frxDBContracts_."' +
              'NomContract">,'#39'__________'#39')] '#1056#1030#1057#8211#1056#1169' [IIF(<frxDBContracts_."NomCo' +
              'ntract"> <> '#39#39',<frxDBContracts_."DateContract">,'#39'________'#39')] '#1057#1026#1056 +
              #1109#1056#1108#1057#1107' ('#1056#1029#1056#176#1056#1169#1056#176#1056#187#1057#8211' '#1056#1111#1056#1109' '#1057#8218#1056#181#1056#1108#1057#1027#1057#8218#1057#1107' '#1074#1026#8220' '#1042#171#1056#1032#1056#1110#1056#1109#1056#1169#1056#176#1042#187' '#1057#8218#1056#176' '#1042#171 +
              #1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1057#8211#1057#1026' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105#1042#187' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109') '#1056#1111#1057#1026#1056#1109' '#1056 +
              #1029#1056#176#1057#1027#1057#8218#1057#1107#1056#1111#1056#1029#1056#181':'
            #1056#8217#1057#1026#1056#176#1057#8230#1056#1109#1056#1030#1057#1107#1057#1035#1057#8225#1056#1105', '#1057#8240#1056#1109
            
              '-       '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108' '#1057#8218#1056#176' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108' '#1056#1112#1056#176#1057#1035#1057#8218#1057#1034' ' +
              #1056#1029#1056#176' '#1056#1112#1056#181#1057#8218#1057#8211' '#1056#183#1056#177#1057#8211#1056#187#1057#1034#1057#8364#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1109#1056#177#1057#1027#1057#1039#1056#1110#1057#8211#1056#1030' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107 +
              ' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1057#1026#1056#1109#1056#183#1057#8364#1056#1105#1057#1026#1056#181#1056#1029#1056#1029#1057#1039' '#1057#1026#1056#1105#1056#1029#1056#1108#1057#1107' '#1056#183#1056#177#1057#1107#1057#8218#1057#1107' ' +
              #1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1030#1056#1105#1057#1027#1056#1109#1056#1108#1056#1105#1057#8230' '#1057#1027#1057#8218 +
              #1056#176#1056#1029#1056#1169#1056#176#1057#1026#1057#8218#1057#8211#1056#1030' '#1056#1109#1056#177#1057#1027#1056#187#1057#1107#1056#1110#1056#1109#1056#1030#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1057#1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030#1056#176#1057#8225#1057#8211 +
              #1056#1030' '#1056#1111#1057#1026#1056#1105' '#1056#1111#1057#1026#1056#1105#1056#1169#1056#177#1056#176#1056#1029#1056#1029#1057#8211' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1057#8218#1056#176' '#1056#1109#1057#8218#1057#1026#1056#1105#1056#1112#1056 +
              #176#1056#1029#1056#1029#1057#1039' '#1056#1030#1056#1029#1056#176#1057#1027#1056#187#1057#8211#1056#1169#1056#1109#1056#1108' '#1057#8224#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#177#1057#8211#1056#187#1057#1034#1057#8364#1056#181#1056#1029#1056#1029#1057#1039' '#1057#1027#1056#1030#1056 +
              #1109#1057#8212#1057#8230' '#1056#1169#1056#1109#1057#8230#1056#1109#1056#1169#1057#8211#1056#1030','
            
              '-       '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108' '#1056#183#1056#1169#1057#8211#1056#8470#1057#1027#1056#1029#1057#1035#1057#8221' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182' '#1056 +
              #1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1056#176' '#1057#8225#1056#181#1057#1026#1056#181#1056#183' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1039' '#1056#1169#1056 +
              #187#1057#1039' '#1056#1029#1056#176#1057#1027#1057#8218#1057#1107#1056#1111#1056#1029#1056#1109#1057#8212' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1056#176#1057#8224#1057#8211#1057#8212' '#1056#1108#1057#8211#1056#1029#1057#8224#1056#181#1056#1030#1056#1109#1056#1112#1057#1107' '#1057 +
              #1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030#1056#176#1057#8225#1057#1107','
            
              '-       '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1057#1107#1057#8221' '#1056#183#1056#177#1057#1107#1057#8218' '#1056 +
              #1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1056#1029#1056#176' '#1057#1026#1056#1105#1056#1029#1056#1108#1057#1107' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#1105', '#1057#8218#1056#1105#1056#1112' '#1057#1027#1056#176#1056#1112#1056 +
              #1105#1056#1112' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1057#1107#1057#8221' '#1056#183#1057#1026#1056#1109#1057#1027#1057#8218#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1109#1056#177#1057#1027#1057#1039#1056#1110#1057#8211#1056#1030' '#1057#8212#1057#8212' ' +
              #1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107','
            
              '-       '#1056#1118#1056#1109#1057#1026#1056#1110#1057#8211#1056#1030#1056#181#1056#187#1057#1034#1056#1029#1056#181' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105 +
              #1056#1108#1056#176' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1057#1107#1057#8221' '#1056#1029#1056#176#1056#8470#1057#1027#1056#1111#1057#1026#1056#1105#1057#1039#1057#8218#1056#187#1056#1105#1056#1030#1057#8211#1057#8364#1057#8211' '#1057#8218#1056#181#1056#1112#1056 +
              #1111#1056#181#1057#1026#1056#176#1057#8218#1057#1107#1057#1026#1056#1029#1057#8211' '#1057#1107#1056#1112#1056#1109#1056#1030#1056#1105' '#1056#1169#1056#187#1057#1039' '#1056#183#1056#177#1056#181#1057#1026#1057#8211#1056#1110#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1119#1057#1026#1056#1109#1056 +
              #1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1057#8218#1056#176' '#1056#1029#1056#176#1056#8470#1056#1108#1057#1026#1056#176#1057#8240#1057#8211' '#1057#8211' '#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1056#1029#1057#8211' '#1057#1107#1056#1112#1056#1109#1056#1030#1056#1105 +
              ' '#1057#1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1057#8240#1056#1109' '#1056#1030#1056#1111#1056#187#1056#1105#1056#1030#1056#176#1057#8221' '#1056#1029 +
              #1056#176' '#1056#1109#1056#177#1057#1027#1057#1039#1056#1110#1056#1105' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1056#1108#1057#8211#1056#1029#1057#8224#1056#181#1056#1030#1056#1109 +
              #1056#1112#1057#1107' '#1057#1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030#1056#176#1057#8225#1057#1107','
            
              '-       '#1056#8217#1056#1105#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#1109#1057#1026#1056#1110#1057#8211#1056#1030#1056#181#1056#187#1057#1034#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177 +
              #1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1111#1057#1026#1056#1105' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107' '#1056#1111#1056#1105#1056#1030#1056#176' '#1057#8218#1056#176' '#1056#1029#1056#176#1056#1111#1056#1109#1057#8212#1056 +
              #1030' '#1056#177#1056#181#1056#183#1056#1111#1056#1109#1057#1027#1056#181#1057#1026#1056#181#1056#1169#1056#1029#1057#1034#1056#1109' '#1056#1030#1056#1111#1056#187#1056#1105#1056#1030#1056#176#1057#8221' '#1056#1029#1056#176' '#1056#1109#1056#177#1074#1026#8482#1057#8221#1056#1112#1056#1105' '#1056 +
              #1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1057#8218#1056#176' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#176#1057#8221' '#1057#1027#1057#1107#1057 +
              #8225#1056#176#1057#1027#1056#1029#1056#1105#1056#1112' '#1057#1027#1056#1030#1057#8211#1057#8218#1056#1109#1056#1030#1056#1105#1056#1112' '#1056#1111#1057#8211#1056#1169#1057#8230#1056#1109#1056#1169#1056#176#1056#1112' '#1057#8240#1056#1109#1056#1169#1056#1109' '#1056#1111#1057#1026#1056#1109#1057#1027#1057 +
              #1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#183#1056#177#1057#1107#1057#8218#1057#1107' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1056#1029#1056#176' '#1057#1026#1056#1105#1056#1029#1056#1108#1057#1107' '#1057 +
              #1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030#1056#176#1057#8225#1057#8211#1056#1030' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1056#1030' '#1057#1026#1057#8211#1056#183#1056#1029#1056#1105#1057#8230' '#1056#1108#1056#176#1056#1029#1056#176#1056 +
              #187#1056#176#1057#8230' '#1056#183#1056#177#1057#1107#1057#8218#1057#1107','
            #1056#1038#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1056#1105' '#1056#1169#1057#8211#1056#8470#1057#8364#1056#187#1056#1105' '#1056#183#1056#1110#1056#1109#1056#1169#1056#1105' '#1056#1111#1057#1026#1056#1109' '#1056#1029#1056#176#1057#1027#1057#8218#1057#1107#1056#1111#1056#1029#1056#181':'
            
              '1.    '#1056#1038#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1056#1105' '#1057#1107#1056#183#1056#1110#1056#1109#1056#1169#1056#1105#1056#187#1056#1105', '#1057#8240#1056#1109#1056#1169#1056#1109' '#1057#8218#1056#1109#1057#1026#1056#1110#1057#8211#1056#1030#1056#181#1056#187 +
              #1057#1034#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' ('#1056#1029#1056#176#1056#1169#1056#176#1056#187#1057#8211' - '#1042#171#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176 +
              #1056#1029#1056#1029#1057#1039#1042#187'), '#1057#8240#1056#1109' '#1057#8221' '#1056#1111#1057#1026#1056#181#1056#1169#1056#1112#1056#181#1057#8218#1056#1109#1056#1112' '#1056#1169#1056#176#1056#1029#1056#1109#1057#8212' '#1056#1032#1056#1110#1056#1109#1056#1169#1056#1105', '#1056#1030#1057 +
              #8230#1056#1109#1056#1169#1056#1105#1057#8218#1057#1034' '#1056#1029#1056#176#1057#1027#1057#8218#1057#1107#1056#1111#1056#1029#1056#181' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1056#176#1056#187#1056#181' '#1056#1029#1056#181' '#1056 +
              #1030#1056#1105#1056#1108#1056#187#1057#1035#1057#8225#1056#1029#1056#1109': '#1057#8230#1056#1109#1056#187#1056#1109#1056#1169#1056#1105#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#1105' '#1057#8218#1056#176' '#1057#8230#1056#1109#1056#187#1056#1109#1056#1169#1056#1105#1056#187#1057#1034#1056 +
              #1029#1057#8211' '#1057#8364#1056#176#1057#8222#1056#1105', '#1056#1029#1056#181#1057#1027#1057#8218#1056#176#1056#1029#1056#1169#1056#176#1057#1026#1057#8218#1056#1029#1057#8211' '#1057#8218#1056#181#1056#1029#1057#8218#1056#1109#1056#1030#1057#8211' '#1056#1108#1056#1109#1056#1029#1057#1027#1057#8218 +
              #1057#1026#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1056#1030#1057#1107#1056#1110#1056#187#1056#181#1056#1108#1056#1105#1057#1027#1056#187#1056#1109#1057#8218#1056#1029#1057#8211' '#1056#177#1056#176#1056#187#1056#1109#1056#1029#1056#1105', '#1056#181#1056#1108#1057#1027#1056#1108#1056 +
              #187#1057#1035#1056#183#1056#1105#1056#1030#1056#1029#1057#8211' '#1057#8211#1056#1029#1057#8222#1056#1109#1057#1026#1056#1112#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1057#8211' '#1056#1112#1056#176#1057#8218#1056#181#1057#1026#1057#8211#1056#176#1056#187#1056#1105', '#1056#1108#1056#1109#1056 +
              #1112#1056#1111#1056#187#1056#181#1056#1108#1057#8218#1056#1029#1057#8211' '#1057#8225#1056#176#1057#1027#1057#8218#1056#1105#1056#1029#1056#1105' '#1056#1169#1056#1109' '#1057#1026#1056#1109#1056#183#1056#187#1056#1105#1056#1030#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177#1056#187#1056 +
              #176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1056#1112#1056#181#1056#177#1056#187#1057#8211', '#1056#1109#1057#8230#1056#1109#1056#187#1056#1109#1056#1169#1056#182#1057#1107#1056#1030#1056#176#1057#8225#1057#8211', '#1056#1111#1056#176#1056#1030#1057#8211#1056#187#1057 +
              #1034#1056#8470#1056#1109#1056#1029#1056#1105', '#1056#1111#1056#176#1057#1026#1056#176#1057#1027#1056#1109#1056#187#1057#8211', '#1056#1112#1056#176#1057#1026#1056#1108#1057#8211#1056#183#1056#1105', '#1057#8364#1056#176#1057#8218#1057#1026#1056#1105', '#1056#1111#1056#187#1056#176#1056 +
              #183#1056#1112#1056#1109#1056#1030#1057#8211' '#1056#1111#1056#176#1056#1029#1056#181#1056#187#1057#8211', '#1057#1026#1056#1109#1056#183#1056#187#1056#1105#1056#1030#1056#1029#1057#8211' '#1056#1108#1056#1109#1056#187#1056#1109#1056#1029#1056#1105', '#1057#1026#1056#1109#1056#187'-'#1056#177 +
              #1056#176#1057#1026#1056#1105', '#1056#177#1056#176#1057#1026#1056#1029#1057#8211' '#1057#1027#1057#8218#1057#8211#1056#8470#1056#1108#1056#1105', '#1056#1030#1056#1105#1056#1030#1057#8211#1057#1027#1056#1108#1056#1105', '#1056#177#1056#176#1056#1029#1056#181#1057#1026#1056#1105', '#1057 +
              #8218#1056#181#1056#1029#1056#1169#1056#181#1057#1026#1056#1105', '#1056#176#1056#1029#1057#8218#1056#1105#1056#1030#1056#176#1056#1029#1056#1169#1056#176#1056#187#1057#1034#1056#1029#1056#181' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1057 +
              #8218#1056#1109#1057#8240#1056#1109'.'
            
              '2.    '#1056#1038#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1056#1105' '#1057#1107#1056#183#1056#1110#1056#1109#1056#1169#1056#1105#1056#187#1056#1105', '#1057#8240#1056#1109' '#1056#1111#1057#8211#1056#1169' '#1056#1111#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057 +
              #8224#1057#8211#1057#8221#1057#1035' '#1056#1030' '#1057#8224#1057#8211#1056#8470' '#1056#1032#1056#1110#1056#1109#1056#1169#1057#8211' '#1057#1027#1056#187#1057#8211#1056#1169' '#1057#1026#1056#1109#1056#183#1057#1107#1056#1112#1057#8211#1057#8218#1056#1105' '#1056#1111#1056#1105#1056#1030#1056#1109',' +
              ' '#1057#1027#1056#1105#1056#1169#1057#1026', '#1056#177#1056#181#1056#183#1056#176#1056#187#1056#1108#1056#1109#1056#1110#1056#1109#1056#187#1057#1034#1056#1029#1057#8211' '#1056#1029#1056#176#1056#1111#1056#1109#1057#8212', '#1057#8211#1056#1029#1057#8364#1057#8211' '#1057#8218#1056#1109#1056 +
              #1030#1056#176#1057#1026#1056#1105', '#1057#8240#1056#1109' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1057#1035#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056 +
              #1108#1056#1109#1056#1112' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1035' '#1056#183#1056#176' '#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1056#1109#1056#1112' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105' '#1057#8218 +
              #1056#176' '#1057#1039#1056#1108#1057#8211' '#1056#177#1057#1107#1056#187#1056#1105' '#1056#1111#1057#1026#1056#1105#1056#1169#1056#177#1056#176#1056#1029#1057#8211' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112 +
              ' '#1056#1030#1056#1105#1056#1108#1056#187#1057#1035#1057#8225#1056#1029#1056#1109' '#1057#1107' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1056#176' ('#1056#1029#1056#176#1056#1169#1056#176#1056#187#1057#8211' '#1074#1026#8220' '#1042#171#1056#1119#1057#1026#1056#1109 +
              #1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#1039#1042#187'). '
            
              '3.    '#1056#8217' '#1056#1111#1056#1109#1057#1026#1057#1039#1056#1169#1056#1108#1057#1107' '#1057#8218#1056#176' '#1056#1029#1056#176' '#1057#1107#1056#1112#1056#1109#1056#1030#1056#176#1057#8230', '#1056#1030#1056#1105#1056#183#1056#1029#1056#176#1057#8225#1056#181#1056#1029 +
              #1056#1105#1057#8230' '#1057#8224#1057#8211#1057#8221#1057#1035' '#1056#1032#1056#1110#1056#1109#1056#1169#1056#1109#1057#1035', '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108' '#1056#1112#1056#176#1057#8221' '#1056#1111#1057#1026 +
              #1056#176#1056#1030#1056#1109' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1056#1030#1056#176#1057#8218#1056#1105', '#1056#176' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#1111#1057#1026#1056#1105#1056#8470#1056#1112#1056#176#1057#8218#1056 +
              #1105' '#1057#1107' '#1057#8218#1056#1105#1056#1112#1057#8225#1056#176#1057#1027#1056#1109#1056#1030#1056#181' '#1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#181' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115 +
              #1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1169#1056#187#1057#1039' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057 +
              #1107' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1056#1111#1057#1026#1056#1105' '#1057#8224#1057#1034#1056#1109#1056#1112#1057#1107' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#183#1056#1109#1056#177#1056 +
              #1109#1056#1030#39#1057#1039#1056#183#1057#1107#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1056#1105#1057#8218#1056#1105' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218#1056#176#1057#8224 +
              #1057#8211#1057#1035' '#1056#1109#1057#8218#1057#1026#1056#1105#1056#1112#1056#176#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056 +
              #1029#1056#1109' '#1056#1169#1056#1109' '#1057#8224#1057#8211#1056#187#1057#1034#1056#1109#1056#1030#1056#1109#1056#1110#1056#1109' '#1056#1111#1057#1026#1056#1105#1056#183#1056#1029#1056#176#1057#8225#1056#181#1056#1029#1056#1029#1057#1039', '#1056#1030#1056#1105#1056#183#1056#1029#1056#176#1057#8225 +
              #1056#181#1056#1029#1056#1109#1056#1110#1056#1109' '#1057#8224#1057#8211#1057#8221#1057#1035' '#1056#1032#1056#1110#1056#1109#1056#1169#1056#1109#1057#1035', '#1056#183#1056#177#1056#181#1057#1026#1056#181#1056#182#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056 +
              #1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#1030#1057#8225#1056#176#1057#1027#1056#1029#1056#181' '#1056#8470#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109#1056#1030#1056#181#1057#1026#1056#1029#1056#181#1056#1029#1056#1029#1057#1039' '#1056#183#1056#1110 +
              #1057#8211#1056#1169#1056#1029#1056#1109' '#1056#183' '#1057#1107#1056#1112#1056#1109#1056#1030#1056#176#1056#1112#1056#1105' '#1056#1032#1056#1110#1056#1109#1056#1169#1056#1105' '#1056#1030' '#1057#1027#1057#8218#1056#176#1056#1029#1057#8211', '#1056#1030' '#1057#1039#1056#1108#1056#1109#1056#1112 +
              #1057#1107' '#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1030', '#1056#183' '#1057#1107#1057#1026#1056#176#1057#8230#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039#1056#1112' '#1056#1029#1056#1109#1057#1026#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1056 +
              #1110#1056#1109' '#1056#183#1056#1029#1056#1109#1057#1027#1057#1107'. '#1056#1119#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8225#1056#176' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030#1057#8211#1056#1169' '#1056#1119#1056 +
              #1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#176' '#1056#1169#1056#1109' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1039' '#1056#183#1056#1169#1057#8211#1056#8470#1057#1027#1056#1029#1057#1035#1057#8221#1057#8218#1057#1034 +
              #1057#1027#1057#1039' '#1056#183#1056#176' '#1057#8211#1056#1029#1057#8211#1057#8224#1057#8211#1056#176#1057#8218#1056#1105#1056#1030#1056#1109#1057#1035' '#1056#1109#1056#1169#1056#1029#1057#8211#1057#8221#1057#8212' '#1057#8211#1056#183' '#1057#1027#1057#8218#1056#1109#1057#1026#1057#8211#1056#1029' ' +
              #1056#183' '#1056#1109#1056#1110#1056#187#1057#1039#1056#1169#1057#1107' '#1056#1029#1056#176' '#1056#1110#1056#1109#1057#1027#1056#1111#1056#1109#1056#1169#1056#176#1057#1026#1057#1027#1057#1034#1056#1108#1057#1107' '#1056#1169#1056#1109#1057#8224#1057#8211#1056#187#1057#1034#1056#1029#1057#8211#1057#1027 +
              #1057#8218#1057#1034'.'
            
              '4.    '#1056#1119#1057#1026#1056#176#1056#1030#1056#1109' '#1056#1030#1056#187#1056#176#1057#1027#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#1029#1056#176' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1029 +
              #1056#176#1056#187#1056#181#1056#182#1056#1105#1057#8218#1057#1034' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1057#1107'. '#1056#1119#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8225#1056#176' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176 +
              #1056#1029#1056#1029#1057#1039' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1035' '#1056#1030#1057#8211#1056#1169#1056#177#1057#1107#1056#1030#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#183' '#1056#1112#1056#181#1057#8218#1056#1109#1057#1035' '#1056#8470#1056 +
              #1109#1056#1110#1056#1109' '#1056#1030#1056#1105#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1111#1057#1026#1056#1105' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056 +
              #1108#1057#8224#1057#8211#1057#8212' '#1056#1108#1057#8211#1056#1029#1057#8224#1056#181#1056#1030#1056#1109#1056#1112#1057#1107' '#1057#1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030#1056#176#1057#8225#1057#1107' '#1057#8218#1056#176' '#1056#1029#1056#181' '#1056#183#1057#1107#1056#1112#1056#1109 +
              #1056#1030#1056#187#1057#1035#1057#8221' '#1056#1111#1056#181#1057#1026#1056#181#1057#8230#1057#8211#1056#1169' '#1056#1111#1057#1026#1056#176#1056#1030#1056#176' '#1056#1030#1056#187#1056#176#1057#1027#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#1029#1056#176' '#1056#1115#1056#177#1056 +
              #187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030#1057#8211#1056#1169' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1056#176' '#1056#1169#1056#1109' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1039' '#1056#176#1056#177 +
              #1056#1109' '#1056#1169#1056#1109' '#1056#177#1057#1107#1056#1169#1057#1034'-'#1057#1039#1056#1108#1056#1105#1057#8230' '#1057#8218#1057#1026#1056#181#1057#8218#1057#8211#1057#8230' '#1056#1109#1057#1027#1057#8211#1056#177'.'
            
              '5.    '#1056#1038#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1056#1105' '#1056#1030#1057#1027#1057#8218#1056#176#1056#1029#1056#1109#1056#1030#1056#1105#1056#187#1056#1105', '#1057#8240#1056#1109' '#1056#1111#1056#187#1056#176#1057#8218#1056#176' '#1056#183#1056#176' ' +
              #1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039#1056#1112' '#1056#1111#1057#1026#1056#1109#1057#8218#1057#1039#1056#1110#1056#1109#1056#1112 +
              ' '#1056#1108#1056#176#1056#187#1056#181#1056#1029#1056#1169#1056#176#1057#1026#1056#1029#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#1109#1056#1108#1057#1107' '#1056#1030#1056#1108#1056#187#1057#1035#1057#8225#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1169#1056#1109' '#1057 +
              #8224#1057#8211#1056#1029#1056#1105' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1057#8240#1056#1109' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1119#1056#1109 +
              #1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1035' '#1056#1029#1056#176' '#1056#1111#1057#8211#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1057#8211' '#1056#8221 +
              #1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1057#1107' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105' '#1056#1111#1057#1026#1056#1109#1057#8218#1057#1039#1056#1110#1056#1109#1056#1112' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056 +
              #1169#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1108#1056#176#1056#187#1056#181#1056#1029#1056#1169#1056#176#1057#1026#1056#1029#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#1109#1056#1108#1057#1107' '#1057#8218#1056#176' '#1057#1027#1056#1111#1056#187#1056#176#1057#8225#1057#1107#1057#8221#1057 +
              #8218#1057#1034#1057#1027#1057#1039' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109' '#1056#1169#1056#1109' '#1057#1107#1056#1112#1056#1109#1056#1030' '#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1057#1107' '#1056#1111#1056#1109 +
              #1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105'. '#1056#1119#1056#187#1056#176#1057#8218#1056#176' '#1056#183#1056#176' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056 +
              #1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039#1056#1112' '#1056#1030#1057#1027#1057#8218#1056#176#1056#1029#1056#1109#1056#1030#1056#187#1056#181#1056#1029#1056#176' '#1056#183' '#1057#1107#1057#1026#1056#176#1057#8230#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039#1056#1112' '#1056 +
              #1029#1056#176#1057#1039#1056#1030#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#1112#1057#8211#1057#1027#1057#1039#1057#8225#1056#1029#1056#1105#1057#8230'/'#1057#1027#1056#181#1056#183#1056#1109#1056#1029#1056#1029#1056#1105#1057#8230' '#1056#1108#1056#1109#1056#187#1056#1105#1056#1030#1056#176 +
              #1056#1029#1057#1034' '#1057#8240#1056#1109#1056#1169#1056#1109' '#1056#1109#1056#177#1057#1027#1057#1039#1056#1110#1057#8211#1056#1030' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212', '#1057#8240#1056#1109' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176 +
              #1057#8225#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1030' '#1057#1026#1056#176#1056#1112#1056#1108#1056#176#1057#8230' '#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1057#1107' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105 +
              ', '#1056#176' '#1057#8218#1056#1109#1056#1112#1057#1107' '#1056#1109#1057#8224#1057#8211#1056#1029#1057#1035#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1038#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1056#176#1056#1112#1056#1105' '#1056#1030#1056#1105#1057#8230#1056#1109#1056#1169 +
              #1057#1039#1057#8225#1056#1105' '#1057#8211#1056#183' '#1056#183#1056#176#1056#1110#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1057#8212' '#1057#1027#1057#1107#1056#1112#1056#1105' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#8211#1056#1030' '#1056#1119#1057#1026#1056#1109#1056 +
              #1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1035' '#1056#183#1056#176' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1105#1056#8470' '#1056#1108#1056#176#1056#187#1056#181#1056 +
              #1029#1056#1169#1056#176#1057#1026#1056#1029#1056#1105#1056#8470' '#1057#1026#1057#8211#1056#1108' '#1056#1030' '#1057#1026#1056#176#1056#1112#1056#1108#1056#176#1057#8230' '#1057#8218#1056#181#1057#1026#1056#1112#1057#8211#1056#1029#1057#1107' '#1056#1169#1057#8211#1057#8212' '#1056#8221#1056#1109#1056 +
              #1110#1056#1109#1056#1030#1056#1109#1057#1026#1057#1107' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105'. '#1056#160#1056#1109#1056#183#1057#1026#1056#176#1057#8230#1057#1107#1056#1029#1056#1108#1056#1105' '#1056#1038#1057#8218#1056#1109#1057#1026#1057#8211#1056#1029' ' +
              #1056#183#1056#176' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039#1056#1112' '#1056#183#1056#1169#1057#8211#1056#8470#1057#1027#1056 +
              #1029#1057#1035#1057#1035#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1030' '#1057#1026#1056#176#1056#1112#1056#1108#1056#176#1057#8230' '#1057#1026#1056#1109#1056#183#1057#1026#1056#176#1057#8230#1057#1107#1056#1029#1056#1108#1057#8211#1056#1030' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057 +
              #8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#176' '#1057#8211' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1039' '#1056#183#1056#176' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1056#181#1056#1029#1057#1107' '#1056#1119#1057#1026 +
              #1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#1035'. '#1056#1115#1056#177#1056#1109#1056#1030#39#1057#1039#1056#183#1056#1108#1056#1105' '#1056#1108#1056#1109#1056#182#1056#1029#1056#1109#1057#8212' '#1057#8211#1056#183' '#1056#1038#1057#8218#1056#1109#1057#1026#1057#8211#1056#1029 +
              ', '#1057#8240#1056#1109' '#1056#1030#1056#1105#1056#1029#1056#1105#1056#1108#1056#176#1057#1035#1057#8218#1057#1034' '#1056#1030' '#1057#1026#1056#176#1056#1112#1056#1108#1056#176#1057#8230' '#1056#1111#1057#1026#1056#176#1056#1030#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109#1057#1027 +
              #1056#1105#1056#1029' '#1056#183' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8225#1057#8211' '#1057#1107' '#1057#8218#1056#1105#1056#1112#1057#8225#1056#176#1057#1027#1056#1109#1056#1030#1056#181' '#1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#181' '#1056#1108#1056#1109 +
              #1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1056#1030#1056#1030#1056#176#1056#182#1056#176#1057#1035#1057#8218#1057#1034#1057#1027#1057#1039' ' +
              #1056#1030#1056#1105#1056#1108#1056#1109#1056#1029#1056#176#1056#1029#1056#1105#1056#1112#1056#1105' '#1056#1029#1056#176#1056#187#1056#181#1056#182#1056#1029#1056#1105#1056#1112' '#1057#8225#1056#1105#1056#1029#1056#1109#1056#1112', '#1057#1039#1056#1108#1057#8240#1056#1109' '#1056#1111#1057#1026#1056 +
              #1109#1057#8218#1057#1039#1056#1110#1056#1109#1056#1112' 25 ('#1056#1169#1056#1030#1056#176#1056#1169#1057#8224#1057#1039#1057#8218#1056#1105' '#1056#1111#1074#1026#8482#1057#1039#1057#8218#1056#1105') '#1056#1108#1056#176#1056#187#1056#181#1056#1029#1056#1169#1056#176#1057#1026#1056#1029 +
              #1056#1105#1057#8230' '#1056#1169#1056#1029#1057#8211#1056#1030' '#1056#1169#1056#1109' '#1056#183#1056#176#1056#1108#1057#8211#1056#1029#1057#8225#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109#1056#1110#1056#1109 +
              ' '#1056#1108#1056#176#1056#187#1056#181#1056#1029#1056#1169#1056#176#1057#1026#1056#1029#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#1109#1056#1108#1057#1107' '#1056#182#1056#1109#1056#1169#1056#1029#1056#176' '#1057#8211#1056#183' '#1056#1038#1057#8218#1056#1109#1057#1026#1057#8211#1056#1029' ' +
              #1056#176#1056#177#1056#1109' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108' '#1056#1029#1056#181' '#1056#1029#1056#176#1056#1111#1057#1026#1056#176#1056#1030#1056#1105#1057#8218#1057#1034' '#1056#1111#1057#1026#1056#181#1057#8218#1056#181#1056#1029#1056#183#1057#8211#1057#1035 +
              ' '#1057#8211#1056#1029#1057#8364#1057#8211#1056#8470' '#1056#1038#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1057#8211'.'
            
              '6.    '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1030' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057 +
              #8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030#1057#8211#1056#1169' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#176' '#1056#1169#1056#1109' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057 +
              #8224#1057#1039' '#1056#1029#1056#176' '#1056#1111#1057#8211#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1057#8211' '#1056#1106#1056#1108#1057#8218#1057#1107' '#1056#1111#1057#1026#1056#1105#1056#8470#1056#1112#1056#176#1056#1029#1056#1029#1057#1039'-'#1056#1111#1056#181#1057#1026#1056#181#1056#1169 +
              #1056#176#1057#8225#1057#8211' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183#1056#176' '#1056#183#1057 +
              #1026#1056#176#1056#183#1056#1108#1056#1109#1056#1112' '#1056#183#1056#1110#1057#8211#1056#1169#1056#1029#1056#1109' '#1056#183' '#1056#8221#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1112' '#1074#8222#8211' 1 '#1056#1169#1056#1109' '#1057#8224#1057#8211#1057#8221#1057#8212 +
              ' '#1056#1032#1056#1110#1056#1109#1056#1169#1056#1105', '#1056#1030' '#1057#1039#1056#1108#1056#1109#1056#1112#1057#1107' '#1056#1109#1056#177#1056#1109#1056#1030#1074#1026#8482#1057#1039#1056#183#1056#1108#1056#1109#1056#1030#1056#1109' '#1056#183#1056#176#1056#183#1056#1029#1056#176#1057#8225#1056 +
              #176#1057#1035#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1029#1056#176#1056#183#1056#1030#1056#176' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1056#1112#1056#1109#1056#1169#1056#181#1056#187#1057#1034', '#1056#176#1056#177#1057 +
              #1026#1056#181#1056#1030#1057#8211#1056#176#1057#8218#1057#1107#1057#1026#1056#176',  '#1057#8211#1056#1029#1056#1030#1056#181#1056#1029#1057#8218#1056#176#1057#1026#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026' '#1056#1115#1056#177#1056#187#1056#176#1056#1169 +
              #1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1057#1027#1056#181#1057#1026#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026', '#1056#1108#1056#1109#1056#1112#1056#1111#1056#181#1056#1029#1057#1027#1056#176#1057#8224#1057#8211#1056#8470#1056 +
              #1029#1056#176' '#1056#1030#1056#176#1057#1026#1057#8218#1057#8211#1057#1027#1057#8218#1057#1034' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183' '#1057#1107#1057#1026#1056#176#1057#8230#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057 +
              #1039#1056#1112' '#1056#1119#1056#8221#1056#8217'. '#1056#1119#1056#1109#1056#1030#1056#181#1057#1026#1056#1029#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183' '#1056#1108#1056#1109#1057#1026#1056 +
              #1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1109#1057#8222#1056#1109#1057#1026#1056#1112#1056#187#1057#1035#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1106#1056#1108#1057#8218#1056#1109#1056#1112' '#1056#1111#1056#1109#1056#1030#1056#181#1057#1026 +
              #1056#1029#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183#1056#176 +
              ' '#1056#183#1057#1026#1056#176#1056#183#1056#1108#1056#1109#1056#1112' '#1056#183#1056#1110#1057#8211#1056#1169#1056#1029#1056#1109' '#1056#183' '#1056#8221#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1112' '#1074#8222#8211' 2 '#1056#1169#1056#1109' '#1057#8224#1057#8211 +
              #1057#8221#1057#8212' '#1056#1032#1056#1110#1056#1109#1056#1169#1056#1105', '#1056#1030' '#1057#1039#1056#1108#1056#1109#1056#1112#1057#1107' '#1056#1109#1056#177#1056#1109#1056#1030#1074#1026#8482#1057#1039#1056#183#1056#1108#1056#1109#1056#1030#1056#1109' '#1056#183#1056#176#1056#183#1056#1029#1056 +
              #176#1057#8225#1056#176#1057#1035#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1029#1056#176#1056#183#1056#1030#1056#176' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1056#1112#1056#1109#1056#1169#1056#181#1056#187#1057#1034', '#1056 +
              #176#1056#177#1057#1026#1056#181#1056#1030#1057#8211#1056#176#1057#8218#1057#1107#1057#1026#1056#176',  '#1057#8211#1056#1029#1056#1030#1056#181#1056#1029#1057#8218#1056#176#1057#1026#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026' '#1056#1115#1056#177#1056#187 +
              #1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1057#1027#1056#181#1057#1026#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026',  '#1056#1108#1056#1109#1056#1112#1056#1111#1056#181#1056#1029#1057#1027#1056#176#1057#8224 +
              #1057#8211#1056#8470#1056#1029#1056#176' '#1056#1030#1056#176#1057#1026#1057#8218#1057#8211#1057#1027#1057#8218#1057#1034' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183' '#1057#1107#1057#1026#1056#176#1057#8230#1057#1107#1056#1030#1056#176 +
              #1056#1029#1056#1029#1057#1039#1056#1112' '#1056#1119#1056#8221#1056#8217'. '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1029#1056#176#1056#1169#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1057#1107' '#1056#1108#1056#1109 +
              #1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1035' '#1056#1029#1056#176' '#1056#1111#1056#181#1057#1026#1057#8211#1056#1109#1056#1169' '#1056#1111#1056#1109#1057#8225#1056#1105#1056#1029 +
              #1056#176#1057#1035#1057#8225#1056#1105' '#1056#183' '#1056#1169#1056#176#1057#8218#1056#1105' '#1056#8470#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8225#1057#8211' '#1056#1029#1056#176' '#1056#1111#1057#8211#1056#1169#1057#1027#1057#8218#1056#176 +
              #1056#1030#1057#8211' '#1056#176#1056#1108#1057#8218#1057#8211#1056#1030' '#1056#1111#1057#1026#1056#1105#1056#8470#1056#1112#1056#176#1056#1029#1056#1029#1057#1039'-'#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8225#1057#8211' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029 +
              #1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#183#1056#176#1056#1108#1057#8211#1056#1029#1057#8225#1057#1107#1057#1035#1057#8225#1056#1105' '#1056 +
              #1169#1056#176#1057#8218#1056#1109#1057#1035' '#1056#1111#1056#1109#1056#1030#1056#181#1057#1026#1056#1029#1056#181#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176#1056#1108#1056#1109#1056#1110#1056#1109' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039 +
              ' '#1056#1029#1056#176' '#1056#1111#1057#8211#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1057#8211' '#1056#176#1056#1108#1057#8218#1057#8211#1056#1030' '#1056#1111#1056#1109#1056#1030#1056#181#1057#1026#1056#1029#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1109#1056#177#1056#187#1056#176#1056 +
              #1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039'.'
            
              '7.    '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1029#1056#176' '#1056#1112#1056#1109#1056#1112#1056#181#1056#1029#1057#8218' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1056#1029#1056#1029#1057#1039' ' +
              #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1035' '#1056#1112#1056#176#1057#8221' '#1056#177#1057#1107#1057#8218#1056#1105' '#1056#1030' '#1056#1169#1057#8211#1057#1035#1057#8225#1056#1109#1056#1112#1057#1107' '#1057#1027#1057#8218#1056#176#1056#1029#1057#8211', '#1057#8218#1056 +
              #181#1057#8230#1056#1029#1057#8211#1057#8225#1056#1029#1056#1109' '#1057#1027#1056#1111#1057#1026#1056#176#1056#1030#1056#1029#1056#1105#1056#1112', '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#176#1057#8218#1056#1105' '#1057#8218#1056#181#1057#8230#1056#1029#1057 +
              #8211#1057#8225#1056#1029#1056#1105#1056#1112' '#1056#1029#1056#1109#1057#1026#1056#1112#1056#176#1056#1112' '#1057#8218#1056#176' '#1056#1111#1057#1026#1056#1105#1056#1169#1056#176#1057#8218#1056#1029#1056#1105#1056#1112' '#1056#1169#1056#187#1057#1039' '#1056#1030#1056#1105#1056#1108#1056#1109#1057#1026 +
              #1056#1105#1057#1027#1057#8218#1056#176#1056#1029#1056#1029#1057#1039' '#1057#1107' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#1169#1056#1109' '#1056#1112#1056#181#1057#8218#1056#1105', '#1056#1030#1056#1108 +
              #1056#176#1056#183#1056#176#1056#1029#1056#1109#1057#8212' '#1056#1030' '#1057#8224#1057#8211#1056#8470' '#1056#1032#1056#1110#1056#1109#1056#1169#1057#8211'.'
            
              '8.    '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1057#8240#1056#1109' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#183#1056#176' '#1056#1169#1056 +
              #176#1056#1029#1056#1109#1057#1035' '#1056#1032#1056#1110#1056#1109#1056#1169#1056#1109#1057#1035', '#1056#1029#1056#176#1056#1169#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1057#8224#1057#1035' '#1056#1030#1056#1105#1056#1108#1056#187 +
              #1057#1035#1057#8225#1056#1029#1056#1109' '#1056#183' '#1056#1112#1056#181#1057#8218#1056#1109#1057#1035' '#1057#1026#1056#1109#1056#183#1056#1112#1057#8211#1057#8240#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1057 +
              #8218#1056#176' '#1057#8211#1056#1029#1057#8222#1056#1109#1057#1026#1056#1112#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1111#1056#1109#1057#8218#1056#181#1056#1029#1057#8224#1057#8211#1056#8470#1056#1029#1056#1105#1057#8230' '#1057#1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030 +
              #1056#176#1057#8225#1057#8211#1056#1030' '#1057#8240#1056#1109#1056#1169#1056#1109' '#1056#1029#1056#176#1056#8470#1056#1112#1056#181#1056#1029#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1108#1056#1109#1056#1112#1056#1111#1056#176#1056#1029#1057#8211#1057#8212'-'#1056#1030#1056#1105 +
              #1057#1026#1056#1109#1056#177#1056#1029#1056#1105#1056#1108#1056#176' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212'; '#1057#8218#1056#176'/'#1056#176#1056#177#1056#1109' '#1057#8211#1056#1029#1057#8222#1056#1109#1057#1026#1056#1112#1057#1107#1056#1030#1056 +
              #176#1056#1029#1056#1029#1057#1039' '#1056#1111#1057#1026#1056#1109' '#1057#1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030#1057#8225#1057#8211' '#1057#1039#1056#1108#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212',' +
              ' '#1056#1111#1057#1026#1056#1109' '#1057#8218#1056#181#1057#8230#1056#1029#1057#8211#1057#8225#1056#1029#1057#8211' '#1057#1107#1056#1112#1056#1109#1056#1030#1056#1105', '#1056#1029#1056#176' '#1056#1111#1057#8211#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1057#8211' '#1057#1039#1056#1108#1056 +
              #1105#1057#8230' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#1039' '#1056#1030#1056#1105#1057#1026#1056#1109#1056#177#1056#187#1057#1039#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039', '#1056#1111#1057#1026#1056#1109' '#1056#177#1056#181#1056#183#1056#1111 +
              #1056#181#1057#8225#1056#1029#1057#8211' '#1057#1107#1056#1112#1056#1109#1056#1030#1056#1105' '#1057#8212#1057#8212' '#1056#1030#1056#182#1056#1105#1056#1030#1056#176#1056#1029#1056#1029#1057#1039'; '#1057#8218#1056#176'/'#1056#176#1056#177#1056#1109' '#1057#8211#1056#1029#1057#8222#1056#1109#1057 +
              #1026#1056#1112#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8240#1056#1109#1056#1169#1056#1109' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#1105#1057#8230' '#1056#1112#1056#176#1057#1026#1056#1109#1056#1108', '#1056#1111#1057#8211#1056#1169' '#1057#1039#1056 +
              #1108#1056#1105#1056#1112#1056#1105' '#1056#1030#1056#1105#1057#1026#1056#1109#1056#177#1056#187#1057#1039#1057#1035#1057#8218#1057#1034#1057#1027#1057#1039' ('#1056#1030#1056#1105#1056#1110#1056#1109#1057#8218#1056#1109#1056#1030#1056#187#1057#1039#1057#1035#1057#8218#1057#1034#1057#1027#1057#1039') ' +
              #1057#8218#1056#176' '#1057#1026#1056#181#1056#176#1056#187#1057#8211#1056#183#1057#1107#1057#1035#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#177#1056#181#1056#183#1056#176#1056#187#1056#1108#1056#1109#1056#1110#1056#1109#1056#187#1057#1034#1056#1029#1057#8211' '#1056#1029#1056#176#1056#1111#1056 +
              #1109#1057#8212'; '#1057#8218#1056#176'/'#1056#176#1056#177#1056#1109' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1029#1056#176#1056#8470#1057#1027#1056#1111#1057#1026#1056#1105#1057#1039#1057#8218#1056#187#1056#1105 +
              #1056#1030#1057#8211#1057#8364#1056#1105#1057#8230' '#1057#8218#1056#181#1056#1112#1056#1111#1056#181#1057#1026#1056#176#1057#8218#1057#1107#1057#1026#1056#1029#1056#1105#1057#8230' '#1057#1107#1056#1112#1056#1109#1056#1030' '#1056#1169#1056#187#1057#1039' '#1056#183#1056#177#1056#181#1057#1026#1057#8211 +
              #1056#1110#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212'; '#1057#8218#1056#176'/'#1056#176#1056#177#1056#1109' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1056#181#1056#1029#1056 +
              #1029#1057#1039' '#1056#1029#1056#176#1056#8470#1056#1108#1057#1026#1056#176#1057#8240#1056#1105#1057#8230' '#1057#1107#1056#1112#1056#1109#1056#1030' '#1057#1027#1056#1111#1056#1109#1056#182#1056#1105#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056 +
              #1108#1057#8224#1057#8211#1057#8212'.'
            
              '9.    '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#183#1056#1109#1056#177#1056#1109#1056#1030#1074#1026#8482#1057#1039#1056#183#1056#176#1056#1029#1056#1105#1056#8470' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057 +
              #8225#1056#1105#1057#8218#1056#1105' '#1056#1030#1056#1105#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030' '#1057#8224#1057#8211#1056#187#1057 +
              #1039#1057#8230', '#1056#1030#1056#1105#1056#183#1056#1029#1056#176#1057#8225#1056#181#1056#1029#1056#1105#1057#8230' '#1057#8224#1057#8211#1057#8221#1057#1035' '#1056#1032#1056#1110#1056#1109#1056#1169#1056#1109#1057#1035', '#1056#176' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225 +
              #1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108' '#1057#8218#1056#176' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108' '#1056#1112#1056#176#1057#1035#1057#8218#1057#1034' '#1056#1111#1057#1026#1056#176#1056#1030#1056#1109' '#1056#1108#1056#1109#1056#1029#1057#8218#1057 +
              #1026#1056#1109#1056#187#1057#1035#1056#1030#1056#176#1057#8218#1056#1105' '#1056#1029#1056#176#1057#1039#1056#1030#1056#1029#1057#8211#1057#1027#1057#8218#1057#1034', '#1057#1027#1057#8218#1056#176#1056#1029', '#1056#1029#1056#176#1056#187#1056#181#1056#182#1056#1029#1057#8211#1057#1027#1057#8218 +
              #1057#1034' '#1056#1030#1056#1105#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039'. '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224 +
              #1057#1034' '#1056#183#1056#1109#1056#177#1056#1109#1056#1030#1074#1026#8482#1057#1039#1056#183#1056#176#1056#1029#1056#1105#1056#8470' '#1056#1111#1057#8211#1056#1169#1057#8218#1057#1026#1056#1105#1056#1112#1057#1107#1056#1030#1056#176#1057#8218#1056#1105' '#1056#1029#1056#176#1057#1039#1056#1030#1056#1029 +
              #1057#8211#1057#1027#1057#8218#1057#1034' '#1056#1119#1057#1026#1056#1109#1056#1169#1057#1107#1056#1108#1057#8224#1057#8211#1057#8212' '#1056#1111#1057#1026#1056#1105' '#1056#1030#1056#1105#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1056#176#1056#1029#1056#1029#1057#8211' '#1056#1115#1056#177 +
              #1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183#1056#1110#1057#8211#1056#1169#1056#1029#1056#1109' '#1056#183' '#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1056#1109#1057#1026#1056#1109#1056#1112' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030 +
              #1056#1108#1056#1105'.'
            
              '10.  '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#1112#1056#1109#1056#182#1056#181' '#1056#183#1056#1169#1057#8211#1056#8470#1057#1027#1056#1029#1057#1035#1056#1030#1056#176#1057#8218#1056#1105' '#1056#1111#1056#181#1057#1026#1056#181#1056#1112 +
              #1057#8211#1057#8240#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1029#1056#176' '#1056#1029#1056#1109#1056#1030#1056#181' '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176 +
              #1057#8230#1056#1109#1056#1169#1056#182#1056#181#1056#1029#1056#1029#1057#1039' '#1057#8218#1057#8211#1056#187#1057#1034#1056#1108#1056#1105' '#1056#183#1056#176' '#1057#1107#1057#8225#1056#176#1057#1027#1057#8218#1057#1035' '#1056#1111#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030 +
              #1056#1029#1056#1105#1056#1108#1057#8211#1056#1030' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#176' '#1057#8218#1056#176' '#1056#1111#1056#1109#1056#1110#1056#1109#1056#1169#1056#182#1056#181#1056#1029#1056#1029#1057#1039#1056 +
              #1112' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1056#176'. '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#183#1056#1109#1056#177#1056#1109#1056#1030#1074#1026#8482#1057#1039#1056#183#1056#176#1056#1029#1056#1105#1056#8470' '#1056 +
              #1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1109#1056#1112#1056#187#1057#1039#1057#8218#1056#1105' '#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#1108#1056#176' '#1057#8218#1056#176' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029 +
              #1056#1105#1056#1108#1056#176' '#1056#1111#1057#1026#1056#1109' '#1056#183#1056#1112#1057#8211#1056#1029#1057#1107' '#1057#1027#1056#1030#1056#1109#1056#1110#1056#1109' '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#182#1056#181#1056#1029 +
              #1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#1112#1057#8211#1057#1027#1057#8224#1056#181#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#182#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' ' +
              #1056#1029#1056#181' '#1056#1112#1056#181#1056#1029#1057#8364' '#1056#1029#1057#8211#1056#182' '#1056#183#1056#176' '#1057#8218#1057#1026#1056#1105' '#1056#1108#1056#176#1056#187#1056#181#1056#1029#1056#1169#1056#176#1057#1026#1056#1029#1057#8211' '#1056#1169#1056#1029#1057#8211' '#1056#1169#1056 +
              #1109' '#1057#8218#1056#176#1056#1108#1056#1109#1057#8212' '#1056#183#1056#1112#1057#8211#1056#1029#1056#1105'.'
            
              '11.  '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#183#1056#1109#1056#177#1056#1109#1056#1030#1074#1026#8482#1057#1039#1056#183#1056#176#1056#1029#1056#1105#1056#8470' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225 +
              #1056#1105#1057#8218#1056#1105' '#1057#1107#1057#8218#1057#1026#1056#1105#1056#1112#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218#1056#176#1057#8224#1057#8211#1057#1035' '#1056#1115#1056#177#1056#187#1056#176 +
              #1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183#1056#1110#1057#8211#1056#1169#1056#1029#1056#1109' '#1056#183' '#1056#1111#1057#1026#1056#176#1056#1030#1056#1105#1056#187#1056#176#1056#1112#1056#1105' '#1056#8470#1056#1109#1056#1110#1056#1109' '#1057#1107#1057#8218#1057#1026#1056 +
              #1105#1056#1112#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218#1056#176#1057#8224#1057#8211#1057#8212', '#1057#1039#1056#1108#1057#8211' '#1056#1030#1056#1108#1056#176#1056#183#1056#176#1056#1029#1057#8211 +
              ' '#1056#1030' '#1057#8218#1056#181#1057#8230#1056#1029#1057#8211#1057#8225#1056#1029#1056#1109#1056#1112#1057#1107' '#1056#1111#1056#176#1057#1027#1056#1111#1056#1109#1057#1026#1057#8218#1057#8211' '#1056#1029#1056#176' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056 +
              #1029#1057#1039' '#1056#176#1056#177#1056#1109' '#1057#8211#1056#1029#1057#8364#1057#8211#1056#8470' '#1057#1027#1057#1107#1056#1111#1057#1026#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1057#8211#1056#8470' '#1056#1169#1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057#8218#1056#176#1057 +
              #8224#1057#8211#1057#8212'. '#1056#1119#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027#1056#176#1056#1029#1056#1029#1057#1039#1056#1112' '#1056#1106#1056#1108#1057#8218#1057#8211#1056#1030' '#1056#1111#1057#1026#1056#1105#1056#8470#1056#1112#1056#176#1056#1029#1056#1029#1057#1039'-'#1056#1111#1056#181 +
              #1057#1026#1056#181#1056#1169#1056#176#1057#8225#1057#8211' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#1111#1057#8211#1056#1169#1057#8218#1056#1030#1056#181#1057 +
              #1026#1056#1169#1056#182#1057#1107#1057#8221', '#1057#8240#1056#1109' '#1056#8470#1056#1109#1056#1112#1057#1107' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1056#1029#1056#176' '#1056#1030#1057#1027#1057#1039' '#1056#1169#1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057 +
              #8218#1056#176#1057#8224#1057#8211#1057#1039' '#1056#1029#1056#176' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1057#1039#1056#1108#1056#176' '#1056#1029#1056#181#1056#1109#1056#177#1057#8230#1057#8211#1056#1169#1056#1029#1056#176' '#1056 +
              #1169#1056#187#1057#1039' '#1056#8470#1056#1109#1056#1110#1056#1109' '#1056#1029#1056#176#1056#187#1056#181#1056#182#1056#1029#1056#1109#1057#8212' '#1057#8218#1056#176' '#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1056#1029#1056#1109#1057#8212' '#1056#181#1056#1108#1057#1027#1056#1111 +
              #1056#187#1057#1107#1056#176#1057#8218#1056#176#1057#8224#1057#8211#1057#8212'. '#1056#1032' '#1056#177#1057#1107#1056#1169#1057#1034'-'#1057#1039#1056#1108#1056#1109#1056#1112#1057#1107' '#1056#1030#1056#1105#1056#1111#1056#176#1056#1169#1056#1108#1057#1107' '#1056#1119#1056#1109#1056#1108#1057#1107 +
              #1056#1111#1056#181#1057#8224#1057#1034' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1057#1107#1057#8221' '#1057#1107#1057#8218#1057#1026#1056#1105#1056#1112#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187 +
              #1057#1107#1056#176#1057#8218#1056#176#1057#8224#1057#8211#1057#1035' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109' '#1056#1169#1056#1109' '#1056#1030 +
              #1056#1105#1056#1112#1056#1109#1056#1110', '#1057#8240#1056#1109' '#1056#183#1056#1030#1056#1105#1057#8225#1056#176#1056#8470#1056#1029#1056#1109' '#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1169#1056#187#1057#1039' '#1057#1107#1057#8218 +
              #1057#1026#1056#1105#1056#1112#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218#1056#176#1057#8224#1057#8211#1057#8212' '#1056#176#1056#1029#1056#176#1056#187#1056#1109#1056#1110#1057#8211#1057#8225#1056#1029#1056 +
              #1109#1056#1110#1056#1109' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039'.'
            
              '12.  '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#183#1056#1109#1056#177#1056#1109#1056#1030#1074#1026#8482#1057#1039#1056#183#1056#176#1056#1029#1056#1105#1056#8470' '#1056#183#1056#176#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225 +
              #1057#1107#1056#1030#1056#176#1057#8218#1056#1105' '#1056#183#1056#177#1056#181#1057#1026#1056#181#1056#182#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1029#1056#176#1056#1029#1056#181#1057#1027#1056#181#1056#1029#1056#1105#1057#8230' '#1056#1029#1056#176' '#1056#1115#1056#177#1056#187#1056#176 +
              #1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1112#1056#176#1057#1026#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1057#1034', '#1056#1030#1056#1108#1056#187#1057#1035#1057#8225#1056#176#1057#1035#1057#8225#1056#1105' '#1056#1029#1056#176#1056#8470#1056#1112#1056#181#1056#1029 +
              #1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#1109#1057#1026#1056#1110#1057#8211#1056#1030#1056#181#1056#187#1057#1034#1056#1029#1056#1109#1057#8212' '#1056#1112#1056#176#1057#1026#1056#1108#1056#1105' '#1057#8218#1056#176'/'#1056#176#1056#177#1056#1109' '#1057#8218#1056 +
              #176#1056#177#1056#187#1056#1105#1057#8225#1056#1108#1056#1105' '#1057#8218#1056#176'/'#1056#176#1056#177#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#181#1056#8470#1056#1108#1056#1105' '#1057#8218#1056#176' '#1057#8211#1056#1029#1057#8364#1057#8211' '#1056#1111#1056#1109#1056#183#1056 +
              #1029#1056#176#1057#8225#1056#181#1056#1029#1056#1029#1057#1039', '#1057#8240#1056#1109' '#1056#1112#1057#8211#1057#1027#1057#8218#1057#1039#1057#8218#1057#1034' '#1056#183#1056#176#1056#1030#1056#1109#1056#1169#1057#1027#1057#1034#1056#1108#1057#8211', '#1057#8211#1056#1029#1056#1030#1056#181#1056 +
              #1029#1057#8218#1056#176#1057#1026#1056#1029#1057#8211', '#1057#8211#1056#1029#1056#1030#1056#181#1056#1029#1057#8218#1056#176#1057#1026#1056#1105#1056#183#1056#176#1057#8224#1057#8211#1056#8470#1056#1029#1057#8211' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026#1056#1105', '#1056#1029#1056#1109 +
              #1056#1112#1056#181#1057#1026#1056#1105' '#1056#176#1056#1110#1057#1026#1056#181#1056#1110#1056#176#1057#8218#1057#8211#1056#1030' '#1057#8218#1056#176'/'#1056#176#1056#177#1056#1109' '#1057#8211#1056#1029#1057#8364#1057#1107' '#1057#8211#1056#1029#1057#8222#1056#1109#1057#1026#1056#1112#1056#176#1057 +
              #8224#1057#8211#1057#1035', '#1056#1029#1056#176#1056#1029#1056#181#1057#1027#1056#181#1056#1029#1057#1107' '#1056#1030#1056#1105#1057#1026#1056#1109#1056#177#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057 +
              #1039' '#1057#8225#1056#1105' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1056#1109#1056#1112'.'
            
              '13.  '#1056#1119#1057#1026#1056#1109#1057#8218#1057#1039#1056#1110#1056#1109#1056#1112' '#1056#1030#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#181#1057#1026#1057#8211#1056#1109#1056#1169#1057#1107' '#1056#1108#1056#1109#1057#1026#1056#1105#1057#1027#1057#8218#1057#1107 +
              #1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1110#1056#176#1057#1026#1056#176#1056#1029#1057#8218#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1111#1056#176#1057#1027#1056#1111#1056 +
              #1109#1057#1026#1057#8218' ('#1057#8218#1056#176#1056#187#1056#1109#1056#1029') '#1056#1029#1056#176' '#1056#1029#1057#1034#1056#1109#1056#1110#1056#1109' '#1056#183#1056#1029#1056#176#1057#8230#1056#1109#1056#1169#1056#1105#1057#8218#1057#1034#1057#1027#1057#1039' '#1057#1107' '#1056#8217#1056 +
              #187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108#1056#176'. '#1056#1119#1057#1026#1056#1105' '#1056#1111#1057#1026#1056#1109#1056#1030#1056#181#1056#1169#1056#181#1056#1029#1056#1029#1057#8211' '#1056#1110#1056#176#1057#1026#1056#176#1056#1029#1057#8218#1057#8211#1056#8470#1056#1029#1056#1109#1056 +
              #1110#1056#1109' '#1057#1026#1056#181#1056#1112#1056#1109#1056#1029#1057#8218#1057#1107' '#1056#1110#1056#176#1057#1026#1056#176#1056#1029#1057#8218#1057#8211#1056#8470#1056#1029#1056#1105#1056#8470' '#1056#1111#1056#176#1057#1027#1056#1111#1056#1109#1057#1026#1057#8218' ('#1057#8218#1056#176#1056#187 +
              #1056#1109#1056#1029') '#1056#1112#1056#1109#1056#182#1056#181' '#1056#1111#1056#181#1057#1026#1056#181#1056#1169#1056#176#1056#1030#1056#176#1057#8218#1056#1105#1057#1027#1057#1034' '#1056#1111#1057#8211#1056#1169' '#1056#1111#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027' '#1056#1119#1056#1109 +
              #1056#1108#1057#1107#1056#1111#1057#8224#1057#1035', '#1056#176' '#1056#1111#1057#8211#1057#1027#1056#187#1057#1039' '#1056#1111#1057#1026#1056#1109#1056#1030#1056#181#1056#1169#1056#181#1056#1029#1056#1029#1057#1039' '#1057#1026#1056#181#1056#1112#1056#1109#1056#1029#1057#8218#1057#1107' '#1056#1030 +
              #1057#8211#1056#1029' '#1056#1111#1056#1109#1056#1030#1056#1105#1056#1029#1056#181#1056#1029' '#1056#177#1057#1107#1057#8218#1056#1105' '#1056#1111#1056#1109#1056#1030#1056#181#1057#1026#1056#1029#1057#1107#1057#8218#1056#1105#1056#8470' '#1056#8217#1056#187#1056#176#1057#1027#1056#1029#1056#1105#1056#1108 +
              #1057#1107' '#1056#1111#1057#1026#1056#1109#1057#8218#1057#1039#1056#1110#1056#1109#1056#1112' 5 ('#1056#1111#1074#1026#8482#1057#1039#1057#8218#1056#1105') '#1056#1169#1056#1029#1057#8211#1056#1030' '#1056#1030#1057#8211#1056#1169' '#1056#1169#1056#1029#1057#1039' '#1056#183#1056#176#1056 +
              #1108#1057#8211#1056#1029#1057#8225#1056#181#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176#1056#1108#1056#1109#1056#1110#1056#1109' '#1057#1026#1056#181#1056#1112#1056#1109#1056#1029#1057#8218#1057#1107'.'
            
              #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034' '#1056#1111#1057#8211#1056#1169#1057#8218#1056#1030#1056#181#1057#1026#1056#1169#1056#182#1057#1107#1057#8221', '#1057#8240#1056#1109' '#1056#1030#1057#8211#1056#1029' '#1057#8218#1056#176' '#1056#8470#1056#1109#1056#1110 +
              #1056#1109' '#1056#1111#1057#1026#1056#176#1057#8224#1057#8211#1056#1030#1056#1029#1056#1105#1056#1108#1056#1105' '#1057#8218#1056#176'/'#1056#176#1056#177#1056#1109' '#1056#1111#1057#1026#1056#181#1056#1169#1057#1027#1057#8218#1056#176#1056#1030#1056#1029#1056#1105#1056#1108#1056#1105' '#1056#1030#1056 +
              #1105#1057#1107#1057#8225#1056#181#1056#1029#1057#8211' '#1056#1111#1057#1026#1056#176#1056#1030#1056#1105#1056#187#1056#176#1056#1112' '#1057#1107#1057#8218#1057#1026#1056#1105#1056#1112#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029 +
              #1056#1029#1057#1039', '#1057#1026#1056#1109#1056#177#1056#1109#1057#8218#1057#8211' '#1056#1029#1056#176' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#8211', '#1057#1107' '#1057#8218#1056#1109#1056#1112#1057#1107' '#1057#8225#1056#1105#1057#1027 +
              #1056#187#1057#8211' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218#1056#176#1057#8224#1057#8211#1057#8212' '#1057#8230#1056#1109#1056#187#1056#1109#1056#1169#1056#1105#1056#187#1057#1034#1056#1029#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177#1056#187#1056#176#1056 +
              #1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1057#8218#1056#176' '#1056#1109#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1169#1056#187#1057#1039' '#1057#1026#1056#1109#1056#183#1056#187#1056#1105#1056#1030#1057#1107', '#1056#1029#1056 +
              #176#1056#1030#1057#8225#1056#181#1056#1029#1057#8211' '#1056#1111#1057#1026#1056#176#1056#1030#1056#1105#1056#187#1056#176#1056#1112' '#1056#177#1056#181#1056#183#1056#1111#1056#181#1057#8225#1056#1029#1056#1109#1057#8212' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218 +
              #1056#176#1057#8224#1057#8211#1057#8212' '#1057#8218#1056#176' '#1056#1109#1057#8230#1056#1109#1057#1026#1056#1109#1056#1029#1056#1105' '#1056#1111#1057#1026#1056#176#1057#8224#1057#8211' '#1056#1111#1057#1026#1056#1105' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218#1056 +
              #176#1057#8224#1057#8211#1057#8212' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039', '#1057#8212#1056#1112' '#1056#1030#1057#8211#1056#1169#1056#1109#1056#1112#1057#8211' '#1057#1107#1057#1027#1057#8211' '#1056#1109#1057#1027#1056#1109#1056#177#1056 +
              #187#1056#1105#1056#1030#1056#1109#1057#1027#1057#8218#1057#8211' '#1057#8218#1056#176' '#1056#1111#1057#1026#1056#176#1056#1030#1056#1105#1056#187#1056#176' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218#1056#176#1057#8224#1057#8211#1057#8212' '#1056#1115#1056#177#1056 +
              #187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039'. '#1056#1115#1056#177#1056#1109#1056#1030#1074#1026#8482#1057#1039#1056#183#1056#1109#1056#1108' '#1056#1111#1057#1026#1056#1109#1056#1030#1056#181#1056#1169#1056#181#1056#1029#1056#1029#1057#1039' '#1057#8211#1056#1029#1057#1027 +
              #1057#8218#1057#1026#1057#1107#1056#1108#1057#8218#1056#176#1056#182#1057#8211#1056#1030' '#1056#183' '#1056#1109#1057#8230#1056#1109#1057#1026#1056#1109#1056#1029#1056#1105' '#1056#1111#1057#1026#1056#176#1057#8224#1057#8211' '#1057#8218#1056#176' '#1057#8211#1056#1029#1057#8222#1056#1109#1057#1026#1056 +
              #1112#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1111#1057#1026#1056#1109' '#1056#1109#1057#1027#1056#1109#1056#177#1056#187#1056#1105#1056#1030#1056#1109#1057#1027#1057#8218#1057#8211' '#1056#181#1056#1108#1057#1027#1056#1111#1056#187#1057#1107#1056#176#1057#8218#1056#176#1057#8224 +
              #1057#8211#1057#8212' '#1056#1115#1056#177#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1111#1056#1109#1056#1108#1056#187#1056#176#1056#1169#1056#176#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#1029#1056#176' '#1056#1119#1056#1109#1056#1108#1057#1107 +
              #1056#1111#1057#8224#1057#1039', '#1057#1039#1056#1108' '#1056#1029#1056#176' '#1057#1026#1056#1109#1056#177#1056#1109#1057#8218#1056#1109#1056#1169#1056#176#1056#1030#1057#8224#1057#1039', '#1056#1030#1057#8211#1056#1169#1056#1111#1056#1109#1056#1030#1057#8211#1056#1169#1056#1029#1056#1109' '#1056 +
              #1169#1056#1109' '#1056#183#1056#176#1056#1108#1056#1109#1056#1029#1056#1109#1056#1169#1056#176#1056#1030#1057#1027#1057#8218#1056#1030#1056#176' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#1105' '#1056#1111#1057#1026#1056#1109' '#1056#1109#1057#8230#1056#1109#1057#1026#1056#1109#1056 +
              #1029#1057#1107' '#1056#1111#1057#1026#1056#176#1057#8224#1057#8211'.')
          ParentFont = False
        end
      end
    end
  end
  object quPostInfo: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select      Post.OKPO, AddressPost.Address, Post.Phone, Post.Nam' +
        'eBank, Post.NameLong,'
      '                 Post.RS, Post.MFO, Post.Address Address2,'
      
        '                CONVERT(varchar(10), :PostNo)+'#39'/'#39'+CONVERT(varcha' +
        'r(10), :AddressNo)  as Nom,'
      '             GETDATE() as DateNakl'
      
        'from        Post  left outer join AddressPost on Post.PostNo = A' +
        'ddressPost.PostNo'
      'where Post.PostNo = :PostNo'
      '   and AddressPost.AddressNo = :AddressNo'
      ''
      ' ')
    Left = 1104
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AddressNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AddressNo'
        ParamType = ptInput
      end>
    object quPostInfoOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object quPostInfoAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 200
    end
    object quPostInfoPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quPostInfoNameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object quPostInfoRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object quPostInfoMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object quPostInfoAddress2: TStringField
      FieldName = 'Address2'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quPostInfoNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 150
    end
    object quPostInfoNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 21
    end
    object quPostInfoDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
  end
  object frxDBRashodCarl: TfrxDBDataset
    UserName = 'frxDBRashodCarl'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Tip=Tip'
      'TovarNo=TovarNo'
      'Kol=Kol'
      'PriceOut=PriceOut'
      'PriceWithOutNDS=PriceWithOutNDS'
      'NameTovar=NameTovar'
      'EdIzm=EdIzm'
      'VidName=VidName'
      'PrintAkziz=PrintAkziz'
      'Sertificat=Sertificat'
      'BarCode=BarCode'
      'SeriesNumber=SeriesNumber'
      'InventoryNumber=InventoryNumber'
      'IsPrint=IsPrint'
      'PartyNo=PartyNo')
    DataSet = quRashod3
    Left = 976
    Top = 216
  end
  object UpdateSQL1: TUpdateSQL
    Left = 976
    Top = 96
  end
  object quContractActCarl: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts_ Contracts'
      'where  Contracts.PostNo= :PostNo '
      ' and     Contracts.TipContract = 2'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 1104
    Top = 264
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quContractActCarlNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts_.NameContract'
      FixedChar = True
      Size = 50
    end
    object quContractActCarlNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts_.NomContract'
      FixedChar = True
    end
    object quContractActCarlDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts_.DateContract'
    end
  end
end
