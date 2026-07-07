object fmPrintNaklRasTara: TfmPrintNaklRasTara
  Left = 399
  Top = 361
  Width = 603
  Height = 321
  Caption = 'fmPrintNaklRasTara'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.443074629600000000
    ReportOptions.LastChange = 41459.476579328700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 64
    Top = 16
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
        Height = 347.716760000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        AllowSplit = True
        RowCount = 1
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Top = 6.338590000000011000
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
          Top = 29.015770000000000000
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
          Top = 86.929190000000010000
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
          Top = 177.637910000000000000
          Width = 438.425480000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '['#1056#1115#1057#8218#1056#1111#1057#1107#1057#1027#1057#8218#1056#1105#1056#187'] ['#1056#8221#1056#1109#1056#187#1056#182#1056#1029#1056#1109#1057#1027#1057#8218#1057#1034'] ['#1056#164#1056#152#1056#1115'2]')
        end
        object Memo13: TfrxMemoView
          Left = 445.984540000000000000
          Top = 177.637910000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '['#1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187']')
        end
        object Memo14: TfrxMemoView
          Left = 517.795610000000000000
          Top = 196.535560000000000000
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
          Top = 238.110390000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1106#1056#1108#1057#8218' '#1074#8222#8211'_______ '#1056#1109#1057#8218' ')
        end
        object Memo16: TfrxMemoView
          Left = 41.574830000000000000
          Top = 257.008040000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#177#1056#1109#1056#8470'__________'#1057#8364#1057#8218'.')
        end
        object Memo17: TfrxMemoView
          Left = 41.574830000000000000
          Top = 275.905690000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1029#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183'__________'#1057#8364#1057#8218'. ')
        end
        object Memo18: TfrxMemoView
          Left = 362.834880000000000000
          Top = 238.110390000000000000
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
          Top = 317.480520000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034'__________'#1056#1114'.'#1056#1119'.')
        end
        object Memo20: TfrxMemoView
          Left = 362.834880000000000000
          Top = 309.921460000000000000
          Width = 321.260050000000000000
          Height = 26.456710000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
        object Memo21: TfrxMemoView
          Left = 37.795300000000000000
          Top = 132.283550000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            
              #1056#1114#1056#181#1057#1027#1057#8218#1056#1109' '#1057#1027#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1056#181#1056#1029#1056#1105#1057#1039': ['#1056#1114#1056#181#1057#1027#1057#8218#1056#1109#1056#1038#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1056#181#1056#1029 +
              #1056#1105#1057#1039']')
          ParentFont = False
        end
      end
    end
  end
  object quRasTara: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tara.NameTara,RasTara.Kol,RasTara.KolBreak,RasTara.Price'
      'from RasTara,Tara'
      'where (NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RasTara.TaraNo)'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 16
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end>
    object quRasTaraNameTara: TStringField
      FieldName = 'NameTara'
      Size = 30
    end
    object quRasTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RasTara.Kol'
      Precision = 18
      Size = 3
    end
    object quRasTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RasTara.Price'
      Precision = 18
      Size = 6
    end
    object quRasTaraKolBreak: TBCDField
      FieldName = 'KolBreak'
      Origin = 'BASE.RasTara.KolBreak'
      Precision = 18
      Size = 3
    end
  end
  object dsRasTara: TDataSource
    DataSet = quRasTara
    Left = 16
    Top = 120
  end
  object frxDBRasTara: TfrxDBDataset
    UserName = 'frxDBRasTara'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = quRasTara
    Left = 16
    Top = 168
  end
  object quNaklRasTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.NameLong,NaklRasTara.DateNakl,NaklRasTara.Nom,'
      '       NaklRasTara.PostNo,NaklRasTara.Summa,AddressPost.Address'
      'from NaklRasTara,Post,AddressPost'
      'where (NaklRasTara.NaklNo=:NaklNo) and'
      '      (NaklRasTara.PostNo=Post.PostNo) and'
      '      (AddressPost.AddressNo=NaklRasTara.AddressNo) and'
      '      (AddressPost.PostNo=NaklRasTara.PostNo)'
      ''
      ' '
      ' '
      ' '
      ' ')
    Left = 112
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRasTaraNom: TStringField
      FieldName = 'Nom'
      Size = 10
    end
    object quNaklRasTaraPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quNaklRasTaraNameLong: TStringField
      FieldName = 'NameLong'
      Size = 40
    end
    object quNaklRasTaraDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklRasTara.DateNakl'
    end
    object quNaklRasTaraSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklRasTara.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRasTaraAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 544
  end
  object quPostContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts, NaklRasTara'
      'where  Contracts.PostNo=NaklRasTara.PostNo and'
      'NaklRasTara.NaklNo=:NaklNo'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 536
    Top = 72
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
  object quNaklRTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CASE WHEN NaklR.Buh = 3 and :ReceiverName <> '#39#39' THEN :Rec' +
        'eiverName ELSE Post.NameLong END NameLong,'
      '          NaklR.DateNakl,NaklR.Nom,'
      
        '          NaklR.PostNo,NaklR.SummaTara,AddressPost.Address, Nakl' +
        'R.Buh'
      'from NaklR,Post,AddressPost'
      'where (NaklR.NaklNo=:NaklNo) and'
      '      (NaklR.PostNo=Post.PostNo) and'
      '      (AddressPost.AddressNo=NaklR.AddressNo) and'
      '      (AddressPost.PostNo=NaklR.PostNo)'
      ''
      ' '
      ' '
      ' '
      ' ')
    Left = 288
    Top = 72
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
    object quNaklRTaraNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklRTaraDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRTaraNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklRTaraPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklR.PostNo'
    end
    object quNaklRTaraAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRTaraSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.NaklR.SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklRTaraBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.NaklR.Buh'
    end
  end
  object quRashodTara: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Tara.NameTara,RashodTara.Kol,RashodTara.KolBreak,RashodTa' +
        'ra.Price'
      'from RashodTara,Tara'
      'where (NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo)'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 200
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end>
    object quRashodTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodTara.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTaraKolBreak: TBCDField
      FieldName = 'KolBreak'
      Origin = 'BASE.RashodTara.KolBreak'
      Precision = 18
      Size = 3
    end
    object quRashodTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RashodTara.Price'
      Precision = 18
      Size = 6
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
    ReportOptions.CreateDate = 38727.439442719900000000
    ReportOptions.LastChange = 40854.663732372680000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 168
    Top = 16
    Datasets = <
      item
        DataSet = frDBTaraPak
        DataSetName = 'frDBTaraPak'
      end
      item
        DataSet = frxDBNaklRTara
        DataSetName = 'frxDBNaklRTara'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Top = 3.779530000000001000
          Width = 326.627657340000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            
              #1056#1116#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1057#1039' '#1056#1029#1056#176' '#1056#1030#1056#1109#1056#183#1056#1030#1057#1026#1056#176#1057#8218' '#1057#8218#1056#176#1057#1026#1057#8249' '#1074#8222#8211'__________ '#1056#1109 +
              #1057#8218)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 264.143046610000000000
          Top = 3.779530000000001000
          Width = 147.777775480000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBNaklRTara."DateNakl"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 26.456710000000000000
          Width = 76.625513209682910000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1115#1057#8218' '#1056#1108#1056#1109#1056#1110#1056#1109':')
        end
        object Memo4: TfrxMemoView
          Top = 52.913420000000000000
          Width = 76.625513210000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1112#1057#1107':')
        end
        object Memo5: TfrxMemoView
          Top = 75.590599999999990000
          Width = 76.625513210000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027':')
        end
        object Memo6: TfrxMemoView
          Left = 82.098764150000000000
          Top = 26.456710000000000000
          Width = 430.619425270000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBNaklRTara."NameLong"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 82.098764150000000000
          Top = 52.913420000000000000
          Width = 430.619425270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 82.098764150000000000
          Top = 75.590599999999990000
          Width = 430.619425270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBNaklRTara."Address"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 5.473250940000000000
          Top = 98.267780000000000000
          Width = 43.786007550000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 94.613618489999990000
          Top = 98.267780000000000000
          Width = 194.559136800000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 289.172755290000000000
          Top = 98.267780000000000000
          Width = 76.625513210000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 365.798268500000000000
          Top = 98.267780000000000000
          Width = 63.201114150000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 428.999382650000000000
          Top = 98.267780000000000000
          Width = 82.098764150000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Line2: TfrxLineView
          Left = 519.958839640000000000
          Height = 117.165430000000000000
          Frame.Typ = [ftLeft]
        end
        object Memo30: TfrxMemoView
          Left = 525.432090580000000000
          Top = 3.779530000000001000
          Width = 266.155177340000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            
              #1056#1116#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1057#1039' '#1056#1029#1056#176' '#1056#1030#1056#1109#1056#183#1056#1030#1057#1026#1056#176#1057#8218' '#1057#8218#1056#176#1057#1026#1057#8249' '#1074#8222#8211'__________ '#1056#1109 +
              #1057#8218)
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 800.913727190000000000
          Top = 3.779530000000001000
          Width = 147.777775480000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBNaklRTara."DateNakl"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 525.432090580683000000
          Top = 26.456710000000000000
          Width = 76.625513209682910000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1115#1057#8218' '#1056#1108#1056#1109#1056#1110#1056#1109':')
        end
        object Memo33: TfrxMemoView
          Left = 525.432090580000000000
          Top = 52.913420000000000000
          Width = 76.625513210000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1112#1057#1107':')
        end
        object Memo34: TfrxMemoView
          Left = 525.432090580000000000
          Top = 75.590599999999990000
          Width = 76.625513210000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027':')
        end
        object Memo35: TfrxMemoView
          Left = 607.530854730000000000
          Top = 26.456710000000000000
          Width = 430.619425270000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBNaklRTara."NameLong"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 607.530854730000000000
          Top = 52.913420000000000000
          Width = 430.619425270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 607.530854730000000000
          Top = 75.590599999999990000
          Width = 430.619425270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBNaklRTara."Address"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 530.905341520000000000
          Top = 98.267780000000000000
          Width = 43.786007550000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 620.045709070000000000
          Top = 98.267780000000000000
          Width = 194.559136800000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 814.604845870000000000
          Top = 98.267780000000000000
          Width = 76.625513210000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 891.230359080000000000
          Top = 98.267780000000000000
          Width = 63.201114150000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 954.431473230000000000
          Top = 98.267780000000000000
          Width = 82.098764150000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          Left = 49.133890000000000000
          Top = 98.267780000000000000
          Width = 45.354360000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo61: TfrxMemoView
          Left = 574.488560000000000000
          Top = 98.267780000000000000
          Width = 45.354360000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 200.315090000000000000
        Width = 1046.929810000000000000
        DataSet = frDBTaraPak
        DataSetName = 'frDBTaraPak'
        RowCount = 0
        object Memo14: TfrxMemoView
          Left = 5.473250940000000000
          Width = 43.786007550000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 94.613618489999990000
          Width = 194.559136800000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBTaraPak."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 289.172755290000000000
          Width = 76.625513210000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 365.798268500000000000
          Width = 63.201114150000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBTaraPak."Price"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 428.999382650000000000
          Width = 82.098764150000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Line1: TfrxLineView
          Left = 519.958839637134000000
          Height = 15.118120000000000000
          Frame.Typ = [ftLeft]
        end
        object Memo43: TfrxMemoView
          Left = 530.905341524232000000
          Width = 43.786007548390200000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 620.045709070000000000
          Width = 194.559136800000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBTaraPak."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 814.604845870000000000
          Width = 76.625513210000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 891.230359080000000000
          Width = 63.201114150000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBTaraPak."Price"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 954.431473230000000000
          Width = 82.098764150000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          Left = 49.133890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'Dolg'
          DataSet = frDBTaraPak
          DataSetName = 'frDBTaraPak'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBTaraPak."Dolg"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          Left = 574.488560000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'Dolg'
          DataSet = frDBTaraPak
          DataSetName = 'frDBTaraPak'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBTaraPak."Dolg"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 185.196970000000000000
        Top = 275.905690000000000000
        Width = 1046.929810000000000000
        object Memo19: TfrxMemoView
          Left = 273.662547177439000000
          Top = 3.779530000000022000
          Width = 142.304524532268000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038':')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo20: TfrxMemoView
          Left = 273.662547177439000000
          Top = 22.677180000000020000
          Width = 142.304524532268000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1116#1056#8221#1056#1038':')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo21: TfrxMemoView
          Left = 169.670779250012000000
          Top = 41.574830000000020000
          Width = 246.296292459695000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107':')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo22: TfrxMemoView
          Left = 415.967071709707000000
          Top = 3.779530000000022000
          Width = 93.045266040329200000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo23: TfrxMemoView
          Left = 415.967071709707000000
          Top = 22.677180000000020000
          Width = 93.045266040329200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '0,00')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 415.967071709707000000
          Top = 41.574830000000020000
          Width = 93.045266040329200000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo25: TfrxMemoView
          Left = 142.304524532268000000
          Top = 64.252009999999980000
          Width = 366.707813217768000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo26: TfrxMemoView
          Left = 5.473250943548780000
          Top = 90.708720000000030000
          Width = 318.315604380252000000
          Height = 17.179681818181800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109' '#1056#181#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224':________________')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 5.473250943548780000
          Top = 111.324338181818000000
          Width = 245.971148839285000000
          Height = 17.179681818181800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1111#1057#1107#1057#1027#1057#8218#1056#1105#1056#187'_________________')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 256.267363485565000000
          Top = 111.324338181818000000
          Width = 236.325221433823000000
          Height = 17.179681818181800000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187'_________________')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 328.395056612927000000
          Top = 124.724490000000000000
          Width = 98.518516983878000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '/'#1056#164#1056#176#1056#1112#1056#1105#1056#187#1056#1105#1057#1039'.'#1056#152'.'#1056#1115'/')
          ParentFont = False
        end
        object Line3: TfrxLineView
          Left = 519.958839637134000000
          Height = 139.842610000000000000
          Frame.Typ = [ftLeft]
        end
        object Memo48: TfrxMemoView
          Left = 799.094637758122000000
          Top = 3.779529999999966000
          Width = 142.304524532268000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038':')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo49: TfrxMemoView
          Left = 799.094637758122000000
          Top = 22.677180000000020000
          Width = 142.304524532268000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1116#1056#8221#1056#1038':')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo50: TfrxMemoView
          Left = 695.102869830695000000
          Top = 41.574830000000020000
          Width = 246.296292459695000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107':')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo51: TfrxMemoView
          Left = 941.399162290390000000
          Top = 3.779529999999966000
          Width = 93.045266040329200000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo52: TfrxMemoView
          Left = 941.399162290390000000
          Top = 22.677180000000020000
          Width = 93.045266040329200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '0,00')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 941.399162290390000000
          Top = 41.574830000000020000
          Width = 93.045266040329200000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo54: TfrxMemoView
          Left = 667.736615112951000000
          Top = 64.252009999999980000
          Width = 366.707813217768000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo55: TfrxMemoView
          Left = 530.905341524232000000
          Top = 90.708720000000030000
          Width = 318.315604386418000000
          Height = 17.179681820000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109' '#1056#181#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224':________________')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 530.905341524232000000
          Top = 111.324338180000000000
          Width = 245.971148846025000000
          Height = 17.179681820000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1111#1057#1107#1057#1027#1057#8218#1056#1105#1056#187'_________________')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 781.699454071984000000
          Top = 111.324338180000000000
          Width = 236.325221428089000000
          Height = 17.179681820000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187'_________________')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 853.827147193610000000
          Top = 124.724490000000000000
          Width = 98.518516983878000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '/'#1056#164#1056#176#1056#1112#1056#1105#1056#187#1056#1105#1057#1039'.'#1056#152'.'#1056#1115'/')
          ParentFont = False
        end
      end
    end
  end
  object frxDBRashodTara: TfrxDBDataset
    UserName = 'frxDBRashodTara'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = quRashodTara
    Left = 200
    Top = 168
  end
  object dsRashodTara: TDataSource
    DataSet = quRashodTara
    Left = 200
    Top = 120
  end
  object quTaraPak_OLD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Tara.TaraNo,  Tara.Price,  Tara.NameTara, Tara.TipNo'
      'from Tara'
      'where Tara.TipNo =2 or (Tara.TipNo =1 and (3=:Buh) )'
      'GROUP BY Tara.TaraNo, Tara.Price, Tara.NameTara, Tara.TipNo'
      'order by Tara.Price'
      ''
      ' ')
    Left = 368
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Buh'
        ParamType = ptInput
      end>
    object quTaraPak_OLDTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.Tara.TaraNo'
    end
    object quTaraPak_OLDNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quTaraPak_OLDPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.Tara.Price'
      Precision = 18
      Size = 6
    end
    object quTaraPak_OLDTipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'BASE.Tara.TipNo'
    end
  end
  object frDBTaraPak: TfrxDBDataset
    UserName = 'frDBTaraPak'
    CloseDataSource = False
    DataSet = quTaraPak
    Left = 456
    Top = 168
  end
  object dsTaraPak: TDataSource
    DataSet = quTaraPak
    Left = 456
    Top = 120
  end
  object quTaraPak: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ReturnNaklTara'
    Left = 456
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@NaklNo'
        ParamType = ptInput
      end>
    object quTaraPakTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quTaraPakPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quTaraPakNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quTaraPakTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object quTaraPakDolg: TBCDField
      FieldName = 'Dolg'
      Precision = 32
      Size = 0
    end
  end
  object frxDBNaklRTara: TfrxDBDataset
    UserName = 'frxDBNaklRTara'
    CloseDataSource = False
    DataSet = quNaklRTara
    Left = 288
    Top = 168
  end
  object frxDBNaklRasTara: TfrxDBDataset
    UserName = 'frxDBNaklRasTara'
    CloseDataSource = False
    DataSet = quNaklRasTara
    Left = 112
    Top = 168
  end
end
