object fmPrintNaklPList: TfmPrintNaklPList
  Left = 221
  Top = 192
  Width = 561
  Height = 336
  Caption = 'fmPrintNaklPList'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quPrihod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tovar.NameTovar,Prihod.TovarNo,Sum(Prihod.Kol) Kol,'
      '      Sum(Prihod.Kol*Prihod.Price) Summa,Company.CompanyName'
      
        'from Prihod,Tovar left outer join Company on (Company.CompanyNo=' +
        'Tovar.CompanyNo)'
      'where (Prihod.TovarNo=Tovar.TovarNo) and'
      '      (Prihod.NaklNo in %_NaklS)'
      'group by Company.CompanyName,Prihod.TovarNo,Tovar.NameTovar'
      'order by Company.CompanyName,Tovar.NameTovar'
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_NaklS'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 144
    Top = 56
    object quPrihodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
    object quPrihodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quPrihodKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrihodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quPrihodCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
  end
  object dsPrihod: TDataSource
    DataSet = quPrihod
    Left = 144
    Top = 104
  end
  object frxDBPrihod: TfrxDBDataset
    UserName = 'frxDBPrihod'
    CloseDataSource = False
    DataSource = dsPrihod
    Left = 144
    Top = 152
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438433240700000000
    ReportOptions.LastChange = 41957.570073541670000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 144
    Top = 208
    Datasets = <
      item
        DataSet = frxDBRashodByAddress
        DataSetName = 'frxDBRashodByAddress'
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
      VGuides.Strings = (
        '623,62245')
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 98.267780000000000000
          Width = 336.378170000000000000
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
        object Memo2: TfrxMemoView
          Left = 434.645950000000000000
          Width = 94.488250000000000000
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
        object Memo3: TfrxMemoView
          Left = 529.134199999999900000
          Width = 94.488250000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 623.622450000000000000
          Width = 94.488250000000000000
          Height = 37.795300000000000000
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
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Width = 98.267780000000000000
          Height = 37.795300000000000000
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
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 117.165430000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBRashodByAddress."Address"'
        object Memo4: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Color = 13421772
          DataSet = frxDBRashod
          DataSetName = 'frxDBRashod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNone
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[<frxDBRashodByAddress."Name">+'#39'  '#39'+<frxDBRashodByAddress."Addre' +
              'ss">]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 158.740260000000000000
        Width = 718.110700000000000000
        DataSet = frxDBRashodByAddress
        DataSetName = 'frxDBRashodByAddress'
        RowCount = 0
        object Memo5: TfrxMemoView
          Left = 98.267780000000000000
          Width = 336.378170000000000000
          Height = 18.897650000000000000
          DataField = 'NameTovar'
          DataSet = frxDBRashodByAddress
          DataSetName = 'frxDBRashodByAddress'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodByAddress."NameTovar"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 434.645950000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'Kol'
          DataSet = frxDBRashodByAddress
          DataSetName = 'frxDBRashodByAddress'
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
            '[frxDBRashodByAddress."Kol"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 529.134199999999900000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'Summa'
          DataSet = frxDBRashodByAddress
          DataSetName = 'frxDBRashodByAddress'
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
            '[frxDBRashodByAddress."Summa"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 623.622450000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBRashodByAddress."Kol"> <> 0,<frxDBRashodByAddress."Su' +
              'mma">/<frxDBRashodByAddress."Kol">,'#39#39')]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'BarCode'
          DataSet = frxDBRashodByAddress
          DataSetName = 'frxDBRashodByAddress'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodByAddress."BarCode"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 200.315090000000000000
        Width = 718.110700000000000000
        object Memo8: TfrxMemoView
          Width = 434.645950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 434.645950000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodByAddress."Kol">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          Left = 529.134199999999900000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodByAddress."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 623.622450000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 279.685220000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Width = 434.645950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object SysMemo3: TfrxSysMemoView
          Left = 434.645950000000000000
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
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodByAddress."Kol">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo4: TfrxSysMemoView
          Left = 529.134199999999900000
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
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodByAddress."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 623.622450000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object quPrihodTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tara.NameTara,PrihodTara.TaraNo,Sum(PrihodTara.Kol) Kol,'
      '      Sum(PrihodTara.Kol*PrihodTara.Price) Summa'
      'from PrihodTara,Tara'
      'where (PrihodTara.TaraNo=Tara.TaraNo) and'
      '      (PrihodTara.NaklNo in %_NaklS)'
      'group by PrihodTara.TaraNo,Tara.NameTara'
      'order by Tara.NameTara      '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_NaklS'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 248
    Top = 56
    object quPrihodTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quPrihodTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quPrihodTaraKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrihodTaraSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object dsPrihodTara: TDataSource
    DataSet = quPrihodTara
    Left = 248
    Top = 104
  end
  object frxDBPrihodTara: TfrxDBDataset
    UserName = 'frxDBfrxDBPrihodTara'
    CloseDataSource = False
    DataSource = dsPrihodTara
    Left = 248
    Top = 160
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tovar.NameTovar,Rashod.TovarNo,Tovar.BarCode,'
      
        '       Sum(Rashod.Kol-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)-ISNULL' +
        '(KolSub,0)) Kol,'
      
        '       Sum((Rashod.Kol-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)-ISNUL' +
        'L(KolSub,0))*Rashod.PriceOut) Summa,Company.CompanyName'
      
        'from Rashod,Tovar left outer join Company on (Company.CompanyNo=' +
        'Tovar.CompanyNo)'
      'where (Rashod.TovarNo=Tovar.TovarNo) and'
      '      (Rashod.NaklNo in %_NaklS)'
      
        'group by Company.CompanyName,Rashod.TovarNo,Tovar.NameTovar,Tova' +
        'r.BarCode'
      'order by Company.CompanyName,Tovar.NameTovar'
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_NaklS'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 344
    Top = 64
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quRashodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
    object quRashodBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 344
    Top = 112
  end
  object frxDBRashod: TfrxDBDataset
    UserName = 'frxDBRashod'
    CloseDataSource = False
    DataSource = dsRashod
    Left = 344
    Top = 168
  end
  object quRashodTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tara.NameTara,RashodTara.TaraNo,'
      
        '  Sum(RashodTara.Kol-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)-ISNULL(' +
        'KolSub,0)) Kol,'
      
        '  Sum((RashodTara.Kol-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)-ISNULL' +
        '(KolSub,0))*RashodTara.Price) Summa'
      'from RashodTara,Tara'
      'where (RashodTara.TaraNo=Tara.TaraNo) and'
      '      (RashodTara.NaklNo in %_NaklS)'
      'group by RashodTara.TaraNo, Tara.NameTara'
      'order by Tara.NameTara      '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_NaklS'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 456
    Top = 64
    object quRashodTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quRashodTaraKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodTaraSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
  end
  object dsRashodTara: TDataSource
    DataSet = quRashodTara
    Left = 456
    Top = 112
  end
  object frxDBRashodTara: TfrxDBDataset
    UserName = 'frxDBRashodTara'
    CloseDataSource = False
    DataSource = dsRashodTara
    Left = 456
    Top = 168
  end
  object quRashodByAddress: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.Name,AddressPost.Address,Tovar.NameTovar,Rashod.Tova' +
        'rNo,Tovar.BarCode,'
      
        '       Sum(Rashod.Kol-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)-ISNULL' +
        '(KolSub,0)) Kol,'
      
        '       Sum((Rashod.Kol-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)-ISNUL' +
        'L(KolSub,0))*Rashod.PriceOut) Summa'
      'from  NaklR,Post,AddressPost,Rashod,Tovar'
      'where Rashod.TovarNo=Tovar.TovarNo and'
      '           NaklR.NaklNo = Rashod.NaklNo     and'
      '           NaklR.PostNo = Post.PostNo         and'
      '           NaklR.AddressNo = AddressPost.AddressNo and'
      '           Post.PostNo = AddressPost.PostNo and'
      '           Rashod.NaklNo in %_NaklS'
      
        'group by Post.Name,AddressPost.Address,Tovar.NameTovar,Rashod.To' +
        'varNo,Tovar.BarCode'
      'order by Post.Name,AddressPost.Address,Tovar.NameTovar'
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_NaklS'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 40
    Top = 56
    object quRashodByAddressName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quRashodByAddressAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quRashodByAddressNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodByAddressTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodByAddressBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashodByAddressKol: TBCDField
      FieldName = 'Kol'
      Precision = 38
      Size = 3
    end
    object quRashodByAddressSumma: TBCDField
      FieldName = 'Summa'
      Precision = 38
      Size = 7
    end
  end
  object dsRashodByAddress: TDataSource
    DataSet = quRashodByAddress
    Left = 48
    Top = 112
  end
  object frxDBRashodByAddress: TfrxDBDataset
    UserName = 'frxDBRashodByAddress'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Name=Name'
      'Address=Address'
      'NameTovar=NameTovar'
      'TovarNo=TovarNo'
      'BarCode=BarCode'
      'Kol=Kol'
      'Summa=Summa')
    DataSource = dsRashodByAddress
    Left = 48
    Top = 176
  end
end
