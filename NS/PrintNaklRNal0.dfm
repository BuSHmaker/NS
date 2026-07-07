object fmPrintNaklRNal: TfmPrintNaklRNal
  Left = 256
  Top = 195
  Width = 544
  Height = 375
  Caption = 'fmPrintNaklRNal'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,1) Tip,MAX(RasNo) RN,Rashod.TovarNo,CONV' +
        'ERT(Decimal(18,3),SUM(Kol)) Kol,'
      '       CASE  Rashod.TovarTip'
      '        WHEN 2 THEN BasePrice'
      '       ELSE'
      '          PriceOut'
      '       END PriceOut,'
      '       CASE  Rashod.TovarTip'
      
        '        WHEN 2 THEN cast(BasePrice/(100+TipNDS.TipNDSValue)*100 ' +
        'as float)'
      '       ELSE'
      '        cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float)'
      '       END PriceWithOutNDS,NameTovar,EdIzm,VidName,'
      
        '       CONVERT(SmallInt,VidTov.PrintAkziz) PrintAkziz, Tovar.Ser' +
        'tificat, '
      '       Tovar.BarCode'
      
        'from Rashod,Tovar left outer join VidTov on (VidTov.VidNo=Tovar.' +
        'VidNo), TipNDS'
      'where (NaklNo= :NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Rashod.TipNDS = TipNDS.TipNDS)'
      
        'group by Rashod.TovarNo,Rashod.TovarTip,BasePrice,PriceOut,NameT' +
        'ovar,EdIzm,VidName,CONVERT(SmallInt,VidTov.PrintAkziz), Tovar.Se' +
        'rtificat,'
      '       Tovar.BarCode, TipNDSValue'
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
      'from RashodTara,NaklR,Tara,TipNDS '
      'where (RashodTara.NaklNo= :NaklNo) and'
      '      (RashodTara.NaklNo=NaklR.NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara=3) and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS)'
      
        'group by RashodTara.RasNo,RashodTara.TaraNo,RashodTara.TipTara,R' +
        'ashodTara.Price,NameTara, TipNDSValue'
      'order by Tip, RN')
    Left = 96
    Top = 24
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
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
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
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quRashodPrintAkziz: TSmallintField
      FieldName = 'PrintAkziz'
    end
    object quRashodSertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quRashodTip: TSmallintField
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
    Left = 96
    Top = 80
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.443074629600000000
    ReportOptions.LastChange = 39370.390094108800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 104
    Top = 248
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
      object MasterData1: TfrxMasterData
        Height = 321.260050000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        AllowSplit = True
        RowCount = 1
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Top = 6.338590000000000000
          Width = 355.275820000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[SummaBreak]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 26.456710000000000000
          Top = 29.015770000000010000
          Width = 355.275820000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[SummaTara]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 405.800729670000000000
          Top = 3.779530000000019000
          Width = 142.323380390000000000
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
        object Memo4: TfrxMemoView
          Left = 405.800729670000000000
          Top = 26.456710000000000000
          Width = 142.323380390000000000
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
        object Memo5: TfrxMemoView
          Left = 291.023810000000000000
          Top = 49.133889999999990000
          Width = 257.100300050000000000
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
        object Memo6: TfrxMemoView
          Left = 554.949510880000000000
          Top = 3.779530000000001000
          Width = 142.323380390000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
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
        object Memo7: TfrxMemoView
          Left = 554.949510880000000000
          Top = 26.456710000000000000
          Width = 142.323380390000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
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
        object Memo8: TfrxMemoView
          Left = 554.949510880000000000
          Top = 49.133889999999990000
          Width = 142.323380390000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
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
        object Memo9: TfrxMemoView
          Left = 238.110390000000000000
          Top = 68.031540000000010000
          Width = 442.205010000000000000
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
        object Memo10: TfrxMemoView
          Left = 37.795300000000000000
          Top = 86.929190000000000000
          Width = 544.252320000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109' '#1056#181#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224': [KolString]')
        end
        object Memo11: TfrxMemoView
          Left = 37.795300000000000000
          Top = 105.826840000000000000
          Width = 544.252320000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[Akciz]')
        end
        object Memo12: TfrxMemoView
          Left = 37.795300000000000000
          Top = 158.740260000000000000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '['#1056#1115#1057#8218#1056#1111#1057#1107#1057#1027#1057#8218#1056#1105#1056#187']')
        end
        object Memo13: TfrxMemoView
          Left = 396.850650000000000000
          Top = 158.740260000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '['#1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187']')
        end
        object Memo14: TfrxMemoView
          Left = 423.307360000000000000
          Top = 177.637910000000000000
          Width = 128.504020000000000000
          Height = 15.118120000000000000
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
        object Memo15: TfrxMemoView
          Left = 41.574830000000000000
          Top = 219.212740000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1106#1056#1108#1057#8218' '#1074#8222#8211'_______ '#1056#1109#1057#8218' ')
        end
        object Memo16: TfrxMemoView
          Left = 41.574830000000000000
          Top = 238.110390000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#177#1056#1109#1056#8470'__________'#1057#8364#1057#8218'.')
        end
        object Memo17: TfrxMemoView
          Left = 41.574830000000000000
          Top = 257.008040000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1029#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183'__________'#1057#8364#1057#8218'. ')
        end
        object Memo18: TfrxMemoView
          Left = 362.834880000000000000
          Top = 219.212740000000000000
          Width = 298.582870000000000000
          Height = 49.133890000000000000
          Memo.UTF8 = (
            
              #1056#1032#1056#1030#1056#176#1056#182#1056#176#1056#181#1056#1112#1057#8249#1056#8470' '#1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034'! '#1056#8226#1057#1027#1056#187#1056#1105' '#1057#1107' '#1056#8217#1056#176#1057#1027' '#1056#1105#1056#1112 +
              #1056#181#1057#1035#1057#8218#1057#1027#1057#1039' '#1056#1111#1057#1026#1056#181#1057#8218#1056#181#1056#1029#1056#183#1056#1105#1056#1105' '#1056#1108' '#1057#1026#1056#176#1056#177#1056#1109#1057#8218#1056#181' '#1056#1029#1056#176#1057#8364#1056#181#1056#8470' '#1057#1027#1056#187#1057#1107#1056 +
              #182#1056#177#1057#8249' '#1057#1036#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8224#1056#1105#1056#1105', '#1056#1111#1057#1026#1056#1109#1057#1027#1056#1105#1056#1112' '#1056#8217#1056#176#1057#1027' '#1056#1105#1056#183#1056#187#1056#1109#1056#182#1056#1105#1057#8218#1057#1034 +
              ' '#1056#1105#1057#8230' '#1056#1029#1056#1105#1056#182#1056#181'.')
        end
        object Memo19: TfrxMemoView
          Left = 120.944960000000000000
          Top = 298.582870000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034'__________'#1056#1114'.'#1056#1119'.')
        end
        object Memo20: TfrxMemoView
          Left = 362.834880000000000000
          Top = 291.023810000000000000
          Width = 321.260050000000000000
          Height = 26.456710000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
      end
    end
  end
  object frxDBRashod: TfrxDBDataset
    UserName = 'frxDBRashod'
    CloseDataSource = False
    FieldAliases.Strings = (
      'TovarNo=TovarNo'
      'Kol=Kol'
      'PriceOut=PriceOut'
      'PriceWithOutNDS=PriceWithOutNDS'
      'NameTovar=NameTovar'
      'EdIzm=EdIzm'
      'VidName=VidName'
      'PrintAkziz=PrintAkziz'
      'Sertificat=Sertificat'
      'Tip=Tip'
      'RN=RN'
      'BarCode=BarCode')
    DataSet = quRashod
    Left = 96
    Top = 128
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DateNakl,Nom,Summa,SummaTara,SummaBreak,Buh,'
      
        '          CASE :ReceiverName WHEN '#39#39' THEN  NameLong  ELSE :Recei' +
        'verName END NameLong,'
      '       Service.ServiceName,NaklR.NaklNo,'
      '       Post.OKPO, AddressPost.Address, SummaSaleTara'
      'from NaklR left outer join Post on (Post.PostNo=NaklR.PostNo)'
      
        '           left outer join Service on (Service.ServiceNo=NaklR.S' +
        'erviceNo)'
      
        '           left outer join AddressPost on (AddressPost.PostNo=Na' +
        'klR.PostNo and '
      '            NaklR.AddressNo = AddressPost.AddressNo)'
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
      ' ')
    Left = 24
    Top = 32
    ParamData = <
      item
        DataType = ftString
        Name = 'ReceiverName'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'ReceiverName'
        ParamType = ptInput
      end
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
      Size = 40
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
    object quNaklRSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Precision = 18
      Size = 2
    end
  end
  object quSelfPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.NameLong,AddressPost.LicenseNo, Post.Address'
      
        'from Post left outer join AddressPost on Post.PostNo=AddressPost' +
        '.PostNo'
      'where (Post.PostNo=:PostNo)'
      ' '
      ' '
      ' '
      ' ')
    Left = 24
    Top = 88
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
    object quSelfPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 24
    Top = 160
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.496519363400000000
    ReportOptions.LastChange = 38741.579901759260000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 192
    Top = 248
    Datasets = <
      item
        DataSet = fmOtchet8.frDBdsRashod
        DataSetName = 'frDBdsRashod'
      end
      item
        DataSet = fmOtchet8.frDBdsRashodTara
        DataSetName = 'frDBdsRashodTara'
      end
      item
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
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
        Height = 124.724490000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Width = 45.354360000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -37
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Stars]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 60.472480000000000000
          Top = 15.118120000000000000
          Width = 472.441250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#167#1056#181#1056#1108' '#1056#1029#1056#176' '#1057#1027#1056#1108#1056#187#1056#176#1056#1169' '#1074#8222#8211' [frxDBNaklR."Nom"]  '#1056#1109#1057#8218' [frxDBNaklR.' +
              '"DateNakl"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 570.709030000000000000
          Top = 11.338590000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[CurrentDateTime]')
        end
        object Memo4: TfrxMemoView
          Left = 536.693260000000000000
          Top = 41.574830000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBNaklR."ServiceName"]')
        end
        object Memo5: TfrxMemoView
          Left = 60.472480000000000000
          Top = 45.354360000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 60.472480000000000000
          Top = 83.149660000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027':')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 170.078850000000000000
          Top = 45.354360000000000000
          Width = 362.834880000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBNaklR."NameLong"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 170.078850000000000000
          Top = 83.149660000000000000
          Width = 362.834880000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBNaklR."Address"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 166.299320000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Width = 26.456710000000000000
          Height = 18.897650000000000000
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
        end
        object Memo10: TfrxMemoView
          Left = 26.456710000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 64.252010000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1105#1056#1169)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 120.944960000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176'/'#1057#8218#1056#176#1057#1026#1057#8249)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 321.260050000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183'-'#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 396.850650000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169#1056#181#1056#1029#1056#1105#1057#8224)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 461.102660000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 514.016080000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1032#1056#1111#1056#176#1056#1108#1056#1109#1056#1030#1056#1109#1056#1108)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 582.047620000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1025#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 676.535870000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1026#1056#1109#1056#1108)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 245.669450000000000000
        Width = 718.110700000000000000
        Condition = 'frDBdsRashod."SkladNo"'
        Stretched = True
        object Memo19: TfrxMemoView
          Left = 7.559060000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Frame.Typ = [ftLeft, ftTop]
          Memo.UTF8 = (
            '[frDBdsRashod."SkladName"]')
        end
        object Memo20: TfrxMemoView
          Left = 139.842610000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 162.519790000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Frame.Typ = [ftTop]
          Memo.UTF8 = (
            '[frxDBNaklR."Nom"]')
        end
        object Memo22: TfrxMemoView
          Left = 222.992270000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 245.669450000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Frame.Typ = [ftTop]
          Memo.UTF8 = (
            '[frxDBNaklR."DateNakl"]')
        end
        object Memo24: TfrxMemoView
          Left = 343.937230000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Frame.Typ = [ftTop]
          Memo.UTF8 = (
            '[frxDBNaklR."NameLong"]')
        end
        object Memo25: TfrxMemoView
          Left = 510.236550000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Frame.Typ = [ftRight, ftTop]
          Memo.UTF8 = (
            '[frxDBNaklR."Address"]')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 287.244280000000000000
        Width = 718.110700000000000000
        DataSet = fmOtchet8.frDBdsRashod
        DataSetName = 'frDBdsRashod'
        RowCount = 0
        Stretched = True
        object Memo26: TfrxMemoView
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 26.456710000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashod."TovarNo"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 64.252010000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashod."VidName"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo29: TfrxMemoView
          Left = 120.944960000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[TovarTara]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 321.260050000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashod."CompanyName"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo31: TfrxMemoView
          Left = 396.850650000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashod."Kol"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 461.102660000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashod."PriceOut"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 514.016080000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KolPak]   ')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 582.047620000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashod."BarCode"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 676.535870000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashod."ExpDate"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 328.819110000000000000
        Width = 718.110700000000000000
        object Memo36: TfrxMemoView
          Width = 396.850650000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 396.850650000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frDBdsRashod."Kol">*<frDBdsRashod."PriceOut">,MasterData1)' +
              ']')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 147.401670000000000000
        Top = 408.189240000000000000
        Width = 718.110700000000000000
        object Memo38: TfrxMemoView
          Left = 294.803340000000000000
          Top = 15.118120000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#181#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224':')
        end
        object Memo39: TfrxMemoView
          Left = 294.803340000000000000
          Top = 37.795300000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176':')
        end
        object Memo40: TfrxMemoView
          Left = 294.803340000000000000
          Top = 60.472480000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1113' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218#1056#181':')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 404.409710000000000000
          Top = 15.118120000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frDBdsRashod."Kol">,MasterData1)]')
        end
        object Memo42: TfrxMemoView
          Left = 404.409710000000000000
          Top = 37.795300000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklR."Summa"]')
        end
        object Memo43: TfrxMemoView
          Left = 404.409710000000000000
          Top = 60.472480000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklR."SummaDolg"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 566.929500000000000000
          Top = 15.118120000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
        end
        object Memo45: TfrxMemoView
          Left = 604.724800000000000000
          Top = 15.118120000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[AllWeight]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 604.724800000000000000
          Top = 45.354360000000000000
          Width = 79.370130000000000000
          Height = 45.354360000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 2.000000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            '[AllKolPak]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 15.118120000000000000
          Top = 98.267780000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1057#1026#1056#181#1057#8364#1056#1105#1056#187' ___________________')
        end
        object Memo48: TfrxMemoView
          Left = 332.598640000000000000
          Top = 98.267780000000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#1029#1057#1039#1056#187' '#1056#1108' '#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#181' ___________________')
        end
        object Memo49: TfrxMemoView
          Left = 15.118120000000000000
          Top = 124.724490000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1038#1056#1169#1056#176#1056#187' ___________________')
        end
        object Memo50: TfrxMemoView
          Left = 332.598640000000000000
          Top = 124.724490000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#1029#1057#1039#1056#187' ___________________')
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintOnPreviousPage = True
      object GroupHeader2: TfrxGroupHeader
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        Condition = 'frDBdsRashodTara."GR"'
        object Memo51: TfrxMemoView
          Left = 56.692950000000000000
          Top = 7.559060000000000000
          Width = 585.827150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBNaklR."NameLong"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 11.338590000000000000
          Top = 49.133890000000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 260.787570000000000000
          Top = 49.133890000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 366.614410000000000000
          Top = 49.133890000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 109.606370000000000000
        Width = 718.110700000000000000
        DataSet = fmOtchet8.frDBdsRashodTara
        DataSetName = 'frDBdsRashodTara'
        RowCount = 0
        object Memo55: TfrxMemoView
          Left = 11.338590000000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashodTara."NameTara"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 260.787570000000000000
          Width = 105.826840000000000000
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
            '[frDBdsRashodTara."Kol"]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 366.614410000000000000
          Width = 105.826840000000000000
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
            '[frDBdsRashodTara."Price"]')
          ParentFont = False
        end
      end
    end
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.443099942100000000
    ReportOptions.LastChange = 38737.457979351850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 272
    Top = 248
    Datasets = <
      item
        DataSet = frxDBRashodTara
        DataSetName = 'frxDBRashodTara'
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
      PrintOnPreviousPage = True
      object PageHeader1: TfrxPageHeader
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Top = 11.338590000000000000
          Width = 30.236240000000000000
          Height = 37.795300000000000000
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
        object Memo2: TfrxMemoView
          Left = 34.015770000000000000
          Top = 11.338590000000000000
          Width = 272.126160000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 306.141930000000000000
          Top = 11.338590000000000000
          Width = 52.913420000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169'. '#1056#1105#1056#183#1056#1112'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 359.055350000000000000
          Top = 11.338590000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 434.645950000000000000
          Top = 11.338590000000000000
          Width = 60.472480000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 495.118430000000000000
          Top = 11.338590000000000000
          Width = 71.811070000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NamePriceWithNDS]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 566.929500000000000000
          Top = 11.338590000000000000
          Width = 79.370130000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 128.504020000000000000
        Width = 718.110700000000000000
        DataSet = frxDBRashodTara
        DataSetName = 'frxDBRashodTara'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[<Line#>+<linfin>]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 34.015770000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodTara."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 306.141930000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 359.055350000000000000
          Width = 75.590600000000000000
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
            '[frxDBRashodTara."Kol"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 434.645950000000000000
          Width = 60.472480000000000000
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
            '[frxDBRashodTara."PriceWithOutNDS"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 495.118430000000000000
          Width = 71.811070000000000000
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
            '[frxDBRashodTara."Price"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 566.929500000000000000
          Width = 79.370130000000000000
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
            '[<frxDBRashodTara."PriceWithOutNDS">*<frxDBRashodTara."Kol">]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object quRashodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select (RashodTara.Kol-RashodTara.KolBreak) Kol,RashodTara.Price' +
        ',Tara.NameTara,'
      
        '       CONVERT(FLOAT,RashodTara.Price/ (:PercentNDS /100+1)) Pri' +
        'ceWithOutNDS,'
      '       RashodTara.TaraNo, Tara.EdIzm'
      'from RashodTara,Tara'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara<> 3) '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 184
    Top = 24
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
    Left = 184
    Top = 72
  end
  object frxDBRashodTara: TfrxDBDataset
    UserName = 'frxDBRashodTara'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NameTara=NameTara'
      'Kol=Kol'
      'Price=Price'
      'PriceWithOutNDS=PriceWithOutNDS'
      'TaraNo=TaraNo'
      'EdIzm=EdIzm')
    DataSet = quRashodTara
    Left = 184
    Top = 128
  end
  object quPostContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts, NaklR'
      'where  Contracts.PostNo=NaklR.PostNo and'
      'NaklR.NaklNo=:NaklNo'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 264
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
  object frxDBNaklR: TfrxDBDataset
    UserName = 'frxDBNaklR'
    CloseDataSource = False
    DataSet = quNaklR
    Left = 24
    Top = 216
  end
end
