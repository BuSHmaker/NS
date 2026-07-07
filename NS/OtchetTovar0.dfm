object fmOtchetTovar: TfmOtchetTovar
  Left = 15
  Top = 112
  Width = 757
  Height = 309
  Caption = 'fmOtchetTovar'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 488
    Top = 0
    Width = 82
    Height = 13
    Caption = #1054#1090#1095#1077#1090' '#1087#1086' '#1089#1082#1083#1072#1076#1091
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Sum((Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rashod' +
        '.KolSub,0)+'
      '      ISNULL(Rashod.KolAdd,0))*Rashod.PriceOut) Summa,'
      ''
      
        '(Case When (InfoParty.SurPriceIn is Null) or(InfoParty.SurPriceI' +
        'n = 0)'
      '          Then '
      
        '       SUM((Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rashod' +
        '.KolSub,0)+'
      '      ISNULL(Rashod.KolAdd,0))*InfoParty.PriceIn) '
      '          else'
      
        '           SUM((Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Ra' +
        'shod.KolSub,0)+'
      '           ISNULL(Rashod.KolAdd,0))*InfoParty.SurPriceIn ) '
      '         end )SummaIn,'
      ''
      
        '      /* SUM((Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rash' +
        'od.KolSub,0)+'
      '      ISNULL(Rashod.KolAdd,0))*Rashod.PriceIn) SummaIn, */'
      ''
      
        '      Sum(Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rashod.K' +
        'olSub,0)+'
      '      ISNULL(Rashod.KolAdd,0)) Kol,'
      '       Rashod.TovarNo     ,'
      '       Tovar.NameTovar,'
      '       Company.CompanyName,'
      '       VidTov.VidName'
      
        'from  InfoParty,Rashod,NaklR,Tovar left outer join Company on Co' +
        'mpany.CompanyNo=Tovar.CompanyNo'
      
        '                        left outer join VidTov  on VidTov.VidNo=' +
        'Tovar.VidNo'
      'where (Rashod.NaklNo=NaklR.NaklNo) and'
      '      (NaklR.DateNakl>=:DateBegin) and'
      '      (NaklR.DateNakl<=:DateEnd)   and'
      '      (NaklR.Buh In %Tip )         and'
      '      (NaklR.VidNaklNo in %Vidnakl)  and'
      '      (NaklR.ServiceNo in %Service) and'
      '      (InfoParty.TovarNo = Rashod.TovarNo  ) and'
      '      (InfoParty.PartyNo = Rashod.PartyNo ) and'
      '      (Rashod.TovarNo=Tovar.TovarNo)'
      
        'group by Rashod.TovarNo,Tovar.NameTovar,Company.CompanyName,VidT' +
        'ov.VidName,InfoParty.SurPriceIn'
      'order by Company.CompanyName,VidTov.VidName,NameTovar'
      ''
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = 'Vidnakl'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = 'Service'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 88
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quRashodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
    object quRashodSummaIn: TBCDField
      FieldName = 'SummaIn'
      Precision = 32
      Size = 6
    end
    object quRashodCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
  end
  object quPrihod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sum(Prihod.Kol*Prihod.Price) Summa,'
      '       Sum(Prihod.Kol) Kol,'
      '       Prihod.TovarNo,'
      '       Tovar.NameTovar'
      'from Prihod,NaklP,Tovar'
      'where (Prihod.NaklNo=NaklP.NaklNo) and'
      '      (NaklP.DateNakl>=:DateBegin) and'
      '      (DateNakl<=:DateEnd)         and'
      '      (NaklP.Buh In %Tip)          and'
      '      (Prihod.TovarNo=Tovar.TovarNo)'
      'group by Prihod.TovarNo,Tovar.NameTovar'
      'order by Tovar.NameTovar'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 24
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quPrihodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quPrihodKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrihodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quPrihodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
  end
  object dsPrihod: TDataSource
    DataSet = quPrihod
    Left = 24
    Top = 72
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 88
    Top = 72
  end
  object frxDBPrihod: TfrxDBDataset
    UserName = 'frxDBPrihod'
    CloseDataSource = False
    DataSource = dsPrihod
    Left = 24
    Top = 128
  end
  object frxDBRashod: TfrxDBDataset
    UserName = 'frxDBRashod'
    CloseDataSource = False
    DataSource = dsRashod
    Left = 88
    Top = 128
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.514297858800000000
    ReportOptions.LastChange = 38754.650710057890000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 56
    Top = 192
    Datasets = <
      item
        DataSet = frxDBRashod
        DataSetName = 'frxDBRashod'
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
        Height = 52.913420000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 3.779530000000001000
          Width = 578.268090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 173.858380000000000000
          Top = 30.236240000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#160#1056#1106#1056#1038#1056#1168#1056#1115#1056#8221)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 94.488250000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Width = 306.141930000000000000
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
        object Memo4: TfrxMemoView
          Left = 309.921460000000000000
          Width = 98.267780000000000000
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
        object Memo5: TfrxMemoView
          Left = 408.189240000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1111#1057#1026#1056#1109#1056#1169'.')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 506.457020000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1030#1057#8230'.')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 215.433210000000000000
        Width = 718.110700000000000000
        DataSet = frxDBRashod
        DataSetName = 'frxDBRashod'
        RowCount = 0
        object Memo6: TfrxMemoView
          Left = 3.779530000000000000
          Width = 306.141930000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashod."NameTovar"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 309.921460000000000000
          Width = 98.267780000000000000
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
            '[frxDBRashod."Kol"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 408.189240000000000000
          Width = 98.267780000000000000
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
            '[frxDBRashod."Summa"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 506.457020000000000000
          Width = 98.267780000000000000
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
            '[frxDBRashod."SummaIn"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 336.378170000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000022000
          Width = 404.409710000000000000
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
        object SysMemo1: TfrxSysMemoView
          Left = 408.189240000000000000
          Top = 3.779530000000022000
          Width = 98.267780000000000000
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
            '[SUM(<frxDBRashod."Summa">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          Left = 506.457020000000000000
          Top = 3.779530000000022000
          Width = 98.267780000000000000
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
            '[SUM(<frxDBRashod."SummaIn">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 173.858380000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBRashod."CompanyName"'
        object Memo12: TfrxMemoView
          Left = 3.779530000000000000
          Width = 600.945270000000100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashod."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        object Memo13: TfrxMemoView
          Left = 3.779530000000000000
          Width = 404.409710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object SysMemo3: TfrxSysMemoView
          Left = 408.189240000000000000
          Width = 98.267780000000000000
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
            '[SUM(<frxDBRashod."Summa">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo4: TfrxSysMemoView
          Left = 506.457020000000000000
          Width = 98.267780000000000000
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
            '[SUM(<frxDBRashod."SummaIn">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object spSelNaklRForOleg: TStoredProc
    OnCalcFields = spSelNaklRForOlegCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelNaklRForOleg'
    Left = 216
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
      end>
    object spSelNaklRForOlegDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spSelNaklRForOlegNom: TIntegerField
      FieldName = 'Nom'
    end
    object spSelNaklRForOlegName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spSelNaklRForOlegSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object spSelNaklRForOlegNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spSelNaklRForOlegSummaReal: TBCDField
      FieldName = 'SummaReal'
      Precision = 32
      Size = 9
    end
    object spSelNaklRForOlegSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spSelNaklRForOlegPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spSelNaklRForOlegPostNoFirst: TSmallintField
      FieldName = 'PostNoFirst'
    end
    object spSelNaklRForOlegchanged: TStringField
      FieldKind = fkCalculated
      FieldName = 'changed'
      Size = 1
      Calculated = True
    end
    object spSelNaklRForOlegToArh: TSmallintField
      FieldName = 'ToArh'
    end
  end
  object dsSelNaklRForOleg: TDataSource
    DataSet = spSelNaklRForOleg
    Left = 216
    Top = 72
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.514297858800000000
    ReportOptions.LastChange = 38730.469386064810000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 240
    Top = 208
    Datasets = <
      item
        DataSet = frxDBSelNaklRForOleg
        DataSetName = 'frxDBSelNaklRForOleg'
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
        Height = 30.236240000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 3.779530000000001000
          Width = 578.268090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 71.811070000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 128.504020000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 343.937230000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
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
        end
        object Memo5: TfrxMemoView
          Left = 423.307360000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1057#1026#1056#181#1056#176#1056#187'.')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 510.236550000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1056#1029#1056#1105#1057#8224#1056#176)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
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
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 52.913420000000000000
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
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 597.165740000000000000
          Width = 86.929190000000000000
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
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 196.535560000000000000
        Width = 718.110700000000000000
        DataSet = frxDBSelNaklRForOleg
        DataSetName = 'frxDBSelNaklRForOleg'
        RowCount = 0
        object Memo6: TfrxMemoView
          Left = 128.504020000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSelNaklRForOleg."Name"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 343.937230000000000000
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
            '[frxDBSelNaklRForOleg."Summa"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 423.307360000000000000
          Width = 86.929190000000000000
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
            '[frxDBSelNaklRForOleg."SummaReal"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 510.236550000000000000
          Width = 86.929190000000000000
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
            
              '[<frxDBSelNaklRForOleg."Summa">-<frxDBSelNaklRForOleg."SummaReal' +
              '">]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Width = 52.913420000000000000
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
            '[frxDBSelNaklRForOleg."Nom"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 52.913420000000000000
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
            '[frxDBSelNaklRForOleg."DateNakl"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 597.165740000000000000
          Width = 86.929190000000000000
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
            '[frxDBSelNaklRForOleg."NaklNo"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 684.094930000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBSelNaklRForOleg."changed"]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 321.260050000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Width = 340.157700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 343.937230000000000000
          Width = 79.370130000000000000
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
            '[SUM(<frxDBSelNaklRForOleg."Summa">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          Left = 423.307360000000000000
          Width = 86.929190000000000000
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
            '[SUM(<frxDBSelNaklRForOleg."SummaReal">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo6: TfrxSysMemoView
          Left = 510.236550000000000000
          Width = 86.929190000000000000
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
            
              '[SUM(<frxDBSelNaklRForOleg."Summa">-<frxDBSelNaklRForOleg."Summa' +
              'Real">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 151.181200000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBSelNaklRForOleg."SotrudName"'
        object Memo12: TfrxMemoView
          Top = 3.779529999999994000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBSelNaklRForOleg."SotrudName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 238.110390000000000000
        Width = 718.110700000000000000
        object Memo13: TfrxMemoView
          Left = 3.779530000000000000
          Width = 340.157700000000000000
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
        object SysMemo3: TfrxSysMemoView
          Left = 343.937230000000000000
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
            '[SUM(<frxDBSelNaklRForOleg."Summa">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo4: TfrxSysMemoView
          Left = 423.307360000000000000
          Width = 86.929190000000000000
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
            '[SUM(<frxDBSelNaklRForOleg."SummaReal">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo5: TfrxSysMemoView
          Left = 510.236550000000000000
          Width = 86.929190000000000000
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
            
              '[SUM(<frxDBSelNaklRForOleg."Summa">-<frxDBSelNaklRForOleg."Summa' +
              'Real">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBSelNaklRForOleg: TfrxDBDataset
    UserName = 'frxDBSelNaklRForOleg'
    CloseDataSource = False
    DataSource = dsSelNaklRForOleg
    Left = 216
    Top = 128
  end
  object spSaleCompanyPeriods: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SaleCompanyPeriods'
    Left = 328
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.05.2005'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '10.05.2005'
      end
      item
        DataType = ftSmallint
        Name = '@KolDay'
        ParamType = ptInput
        Value = '7'
      end
      item
        DataType = ftString
        Name = '@Services'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = '@Vidnakl'
        ParamType = ptInput
        Value = '(1,2)'
      end>
  end
  object dsSaleCompanyPeriods: TDataSource
    DataSet = spSaleCompanyPeriods
    Left = 328
    Top = 72
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.514297858800000000
    ReportOptions.LastChange = 38730.483470694440000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 328
    Top = 176
    Datasets = <
      item
        DataSet = frxDBSaleCompanyPeriods
        DataSetName = 'frxDBSaleCompanyPeriods'
      end
      item
        DataSet = frxUDS1
        DataSetName = 'frxUDS1'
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
      object Header1: TfrxHeader
        Height = 113.385900000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 7.559059999999999000
          Width = 445.984540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 37.795300000000000000
          Width = 226.771800000000000000
          Height = 75.590600000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo3: TfrxMemoView
          Left = 245.669450000000000000
          Top = 37.795300000000000000
          Width = 30.236240000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#183'/'#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 275.905690000000000000
          Top = 37.795300000000000000
          Width = 34.015770000000010000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1029#1056#176#1057#8224'-'
            #1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 332.598640000000000000
          Top = 37.795300000000000000
          Width = 75.590600000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[CellHead]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 442.205010000000000000
          Top = 37.795300000000000000
          Width = 75.590600000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header2: TfrxHeader
        Height = 1046.810124883333000000
        Left = 18.897650000000000000
        Vertical = True
        Width = 291.023810000000000000
      end
      object MasterData1: TfrxMasterData
        Height = 1046.810124883333000000
        Left = 332.598640000000000000
        Vertical = True
        Width = 75.590600000000030000
        DataSet = frxUDS1
        DataSetName = 'frxUDS1'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 1046.810124883333000000
        Left = 442.205010000000000000
        Vertical = True
        Width = 75.590600000000040000
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 154.960730000000000000
        Width = 718.009912533333500000
        DataSet = frxDBSaleCompanyPeriods
        DataSetName = 'frxDBSaleCompanyPeriods'
        RowCount = 0
        object Memo7: TfrxMemoView
          Left = 18.897650000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSaleCompanyPeriods."CompanyName"]')
        end
        object Memo8: TfrxMemoView
          Left = 245.669450000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSaleCompanyPeriods."PercentSalary"]')
        end
        object Memo9: TfrxMemoView
          Left = 275.905690000000000000
          Width = 34.015770000000010000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSaleCompanyPeriods."PercentProfit"]')
        end
        object Memo10: TfrxMemoView
          Left = 332.598640000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Cell]')
        end
        object Memo11: TfrxMemoView
          Left = 442.205010000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaRow]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 234.330860000000000000
        Width = 718.009912533333500000
        object Memo12: TfrxMemoView
          Left = 18.897650000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo13: TfrxMemoView
          Left = 332.598640000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaCol]'
            '')
        end
        object Memo14: TfrxMemoView
          Left = 442.205010000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaItog]')
        end
      end
    end
  end
  object frxDBSaleCompanyPeriods: TfrxDBDataset
    UserName = 'frxDBSaleCompanyPeriods'
    CloseDataSource = False
    DataSource = dsSaleCompanyPeriods
    Left = 328
    Top = 128
  end
  object frxUDS1: TfrxUserDataSet
    UserName = 'frxUDS1'
    OnCheckEOF = frxUDS1CheckEOF
    OnFirst = frxUDS1First
    OnNext = frxUDS1Next
    Left = 416
    Top = 128
  end
  object quNaklP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklP.NaklNo,NaklP.DateNakl,NaklP.Nom,Post.Name,(NaklP.Su' +
        'mma + NaklP.SummaTara)Summa'
      'from NaklP,Post'
      'where NaklP.DateNakl>=:DateBegin and'
      '      NaklP.DateNakl<=:DateEnd   and'
      '      NaklP.PostNo=Post.PostNo   and'
      '      NaklP.SkladNo=:SkladNo     and'
      
        '      exists(select * from Prihod where Prihod.NaklNo=NaklP.Nakl' +
        'No) '
      'order by NaklP.DateNakl,NaklP.Nom        '
      ' '
      ' ')
    Left = 488
    Top = 24
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SkladNo'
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
    object quNaklPName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quNaklPSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklP.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklPNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
  end
  object dsNaklP: TDataSource
    DataSet = quNaklP
    Left = 488
    Top = 72
  end
  object quNaklMPrih: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklM.NaklNo,NaklM.DateNakl,NaklM.Nom,Sklads.SkladName,Na' +
        'klM.SummaOut'
      'from NaklM,Sklads'
      'where NaklM.DateNakl>=:DateBegin and'
      '      NaklM.DateNakl<=:DateEnd   and'
      '      NaklM.SkladNoReceiver=:SkladNo and'
      '      NaklM.SkladNoSender=Sklads.SkladNo'
      'order by NaklM.DateNakl,NaklM.Nom'
      ' '
      ' '
      ' ')
    Left = 552
    Top = 24
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SkladNo'
        ParamType = ptInput
      end>
    object quNaklMPrihNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklM.NaklNo'
    end
    object quNaklMPrihDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklM.DateNakl'
    end
    object quNaklMPrihNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklM.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklMPrihSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quNaklMPrihSummaOut: TBCDField
      FieldName = 'SummaOut'
      Origin = 'BASE.NaklM.SummaOut'
      Precision = 18
      Size = 2
    end
  end
  object dsNaklMPrih: TDataSource
    DataSet = quNaklMPrih
    Left = 552
    Top = 72
  end
  object frxDBNaklP: TfrxDBDataset
    UserName = 'frxDBNaklP'
    CloseDataSource = False
    DataSource = dsNaklP
    Left = 488
    Top = 128
  end
  object frxDBNaklMPrih: TfrxDBDataset
    UserName = 'frxDBNaklMPrih'
    CloseDataSource = False
    DataSource = dsNaklMPrih
    Left = 552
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
    ReportOptions.CreateDate = 38727.514297858800000000
    ReportOptions.LastChange = 38755.517921608800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport4GetValue
    Left = 488
    Top = 184
    Datasets = <
      item
        DataSet = frxDBNaklP
        DataSetName = 'frxDBNaklP'
      end
      item
        DataSet = frxDBNaklMPrih
        DataSetName = 'frxDBNaklMPrih'
      end
      item
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
      end
      item
        DataSet = frxDBNaklMRash
        DataSetName = 'frxDBNaklMRash'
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
        Height = 83.149660000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 3.779530000000000000
          Width = 589.606680000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 219.212740000000000000
          Top = 30.236240000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1029#1056#181#1057#8364#1056#1029#1056#1105#1056#181' '#1056#1111#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1057#8249' ')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 124.724490000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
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
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 83.149660000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 173.858380000000000000
          Width = 83.149660000000000000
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
        object Memo6: TfrxMemoView
          Left = 257.008040000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 529.134200000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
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
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 718.110700000000000000
        DataSet = frxDBNaklP
        DataSetName = 'frxDBNaklP'
        RowCount = 0
        object Memo8: TfrxMemoView
          Left = 7.559060000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklP."NaklNo"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 83.149660000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklP."DateNakl"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 173.858380000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklP."Nom"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 257.008040000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklP."Name"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 529.134200000000000000
          Width = 98.267780000000000000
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
            '[frxDBNaklP."Summa"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 283.464750000000000000
        Width = 718.110700000000000000
        object Memo13: TfrxMemoView
          Left = 7.559060000000000000
          Width = 521.575140000000000000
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
          Left = 529.134200000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBNaklP."Summa">,MasterData1)]')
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
      object ReportTitle2: TfrxReportTitle
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo15: TfrxMemoView
          Left = 219.212740000000000000
          Top = 7.559060000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1029#1057#1107#1057#8218#1057#1026#1056#181#1056#1029#1056#1029#1056#1105#1056#181' '#1056#1111#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1057#8249' ')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 7.559060000000000000
          Top = 49.133890000000000000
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
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 83.149660000000000000
          Top = 49.133890000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 173.858380000000000000
          Top = 49.133890000000000000
          Width = 83.149660000000000000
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
        object Memo61: TfrxMemoView
          Left = 257.008040000000000000
          Top = 49.133890000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 529.134200000000000000
          Top = 49.133890000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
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
        end
      end
      object PageHeader2: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 109.606370000000000000
        Width = 718.110700000000000000
        object Memo16: TfrxMemoView
          Left = 7.559060000000000000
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
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 83.149660000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 173.858380000000000000
          Width = 83.149660000000000000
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
        object Memo19: TfrxMemoView
          Left = 257.008040000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 529.134200000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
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
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 188.976500000000000000
        Width = 718.110700000000000000
        DataSet = frxDBNaklMPrih
        DataSetName = 'frxDBNaklMPrih'
        RowCount = 0
        object Memo21: TfrxMemoView
          Left = 7.559060000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMPrih."NaklNo"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 83.149660000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMPrih."DateNakl"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 173.858380000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMPrih."Nom"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 257.008040000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMPrih."SkladName"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 529.134200000000000000
          Width = 98.267780000000000000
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
            '[frxDBNaklMPrih."SummaOut"]')
          ParentFont = False
        end
      end
      object ReportSummary2: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 268.346630000000000000
        Width = 718.110700000000000000
        object Memo26: TfrxMemoView
          Left = 7.559060000000000000
          Width = 521.575140000000000000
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
        object SysMemo2: TfrxSysMemoView
          Left = 529.134200000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBNaklMPrih."SummaOut">,MasterData2)]')
        end
      end
    end
    object Page3: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintOnPreviousPage = True
      object ReportTitle3: TfrxReportTitle
        Height = 52.913420000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo14: TfrxMemoView
          Left = 219.212740000000000000
          Top = 7.559060000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1029#1056#181#1057#8364#1056#1029#1056#1105#1056#181' '#1057#1026#1056#176#1057#1027#1057#8230#1056#1109#1056#1169#1057#8249)
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Top = 34.015770000000000000
          Width = 49.133890000000000000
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
        object Memo64: TfrxMemoView
          Left = 49.133890000000000000
          Top = 34.015770000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 120.944960000000000000
          Top = 34.015770000000000000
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
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 185.196970000000000000
          Top = 34.015770000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 404.409710000000000000
          Top = 34.015770000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 472.441250000000000000
          Top = 34.015770000000000000
          Width = 54.301818780000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470)
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Left = 526.743068780000000000
          Top = 34.015770000000000000
          Width = 54.301818780000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183)
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          Left = 581.044887550000000000
          Top = 34.015770000000000000
          Width = 57.695682450000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108)
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          Left = 638.740570000000000000
          Top = 34.015770000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[SkladName]')
          ParentFont = False
        end
      end
      object PageHeader3: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 94.488250000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          Width = 49.133890000000000000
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
        object Memo28: TfrxMemoView
          Left = 49.133890000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 120.944960000000000000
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
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 185.196970000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 404.409710000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 472.441250000000000000
          Width = 54.301818780000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470)
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 526.743068780000000000
          Width = 54.301818780000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183)
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 581.044887550000000000
          Width = 57.695682450000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108)
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 638.740570000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[SkladName]')
          ParentFont = False
        end
      end
      object MasterData3: TfrxMasterData
        Height = 18.897650000000000000
        Top = 173.858380000000000000
        Width = 718.110700000000000000
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
        RowCount = 0
        object Memo32: TfrxMemoView
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklR."NaklNo"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 49.133890000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklR."DateNakl"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 120.944960000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklR."Nom"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 185.196970000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklR."Name"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 404.409710000000000000
          Width = 68.031540000000000000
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
            '[frxDBNaklR."Summa"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 472.441250000000000000
          Width = 54.301818780000000000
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
            '[frxDBNaklR."SummaBreak"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 526.743068780000000000
          Width = 54.301818780000000000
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
            '[frxDBNaklR."SummaSub"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 581.044887550000000000
          Width = 57.695682450000000000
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
            '[frxDBNaklR."SummaAdd"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 638.740570000000000000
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
            '[frxDBNaklR."SummaSklad"]')
          ParentFont = False
        end
      end
      object ReportSummary3: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 253.228510000000000000
        Width = 718.110700000000000000
        object Memo37: TfrxMemoView
          Left = 7.559060000000000000
          Width = 396.850650000000000000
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
        object SysMemo3: TfrxSysMemoView
          Left = 638.740570000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBNaklR."SummaSklad">,MasterData3)]')
        end
        object SysMemo4: TfrxSysMemoView
          Left = 404.409710000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBNaklR."Summa">,MasterData3)]')
        end
        object SysMemo5: TfrxSysMemoView
          Left = 472.441250000000000000
          Width = 54.301818780000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBNaklR."SummaBreak">,MasterData3)]')
        end
        object SysMemo6: TfrxSysMemoView
          Left = 526.743068780000000000
          Width = 54.301818780000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBNaklR."SummaSub">,MasterData3)]')
        end
        object SysMemo7: TfrxSysMemoView
          Left = 581.044887550000000000
          Width = 57.695682450000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBNaklR."SummaAdd">,MasterData3)]')
        end
      end
    end
    object Page4: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintOnPreviousPage = True
      object ReportTitle4: TfrxReportTitle
        Height = 60.472480000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo46: TfrxMemoView
          Left = 219.212740000000000000
          Top = 7.559060000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1029#1057#1107#1057#8218#1057#1026#1056#181#1056#1029#1056#1029#1056#1105#1056#181' '#1057#1026#1056#176#1057#1027#1057#8230#1056#1109#1056#1169#1057#8249)
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Left = 7.559060000000000000
          Top = 41.574830000000000000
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
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Left = 83.149660000000000000
          Top = 41.574830000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Left = 173.858380000000000000
          Top = 41.574830000000000000
          Width = 83.149660000000000000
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
        object Memo75: TfrxMemoView
          Left = 257.008040000000000000
          Top = 41.574830000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Left = 529.134200000000000000
          Top = 41.574830000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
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
        end
      end
      object PageHeader4: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 102.047310000000000000
        Width = 718.110700000000000000
        object Memo47: TfrxMemoView
          Left = 7.559060000000000000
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
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 83.149660000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 173.858380000000000000
          Width = 83.149660000000000000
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
        object Memo50: TfrxMemoView
          Left = 257.008040000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 529.134200000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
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
        end
      end
      object MasterData4: TfrxMasterData
        Height = 18.897650000000000000
        Top = 181.417440000000000000
        Width = 718.110700000000000000
        DataSet = frxDBNaklMRash
        DataSetName = 'frxDBNaklMRash'
        RowCount = 0
        object Memo52: TfrxMemoView
          Left = 7.559060000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMRash."NaklNo"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 83.149660000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMRash."DateNakl"]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 173.858380000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMRash."Nom"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 257.008040000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMRash."SkladName"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 529.134200000000000000
          Width = 98.267780000000000000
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
            '[frxDBNaklMRash."SummaOut"]')
          ParentFont = False
        end
      end
      object ReportSummary4: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 260.787570000000000000
        Width = 718.110700000000000000
        object Memo57: TfrxMemoView
          Left = 7.559060000000000000
          Width = 521.575140000000000000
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
        object SysMemo8: TfrxSysMemoView
          Left = 529.134200000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBNaklMRash."SummaOut">,MasterData4)]')
        end
      end
    end
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl,(NaklR.Summa + Nakl' +
        'R.SummaTara)Summa,SummaBreak,SummaAdd,SummaSub,'
      '       Post.Name'
      'from NaklR,Post'
      'where NaklR.DateNakl>=:DateBegin and'
      '      NaklR.DateNakl<=:DateEnd   and'
      '      NaklR.PostNo=Post.PostNo   and'
      
        '      exists(select * from Rashod where Rashod.NaklNo=NaklR.Nakl' +
        'No and Rashod.SkladNo=:SkladNo)'
      'order by DateNakl,Nom'
      ' '
      ' '
      ' '
      ' ')
    Left = 616
    Top = 24
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'SkladNo'
        ParamType = ptUnknown
      end>
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Origin = 'BASE.NaklR.SummaBreak'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaAdd: TBCDField
      FieldName = 'SummaAdd'
      Origin = 'BASE.NaklR.SummaAdd'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaSub: TBCDField
      FieldName = 'SummaSub'
      Origin = 'BASE.NaklR.SummaSub'
      Precision = 18
      Size = 2
    end
    object quNaklRName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
    object quNaklRSummaSklad: TBCDField
      FieldKind = fkLookup
      FieldName = 'SummaSklad'
      LookupDataSet = quRashodSklad
      LookupKeyFields = 'NaklNo'
      LookupResultField = 'Summa'
      KeyFields = 'NaklNo'
      Size = 2
      Lookup = True
    end
  end
  object dsNaklR: TDataSource
    DataSet = quNaklR
    Left = 616
    Top = 72
  end
  object frxDBNaklR: TfrxDBDataset
    UserName = 'frxDBNaklR'
    CloseDataSource = False
    DataSource = dsNaklR
    Left = 616
    Top = 128
  end
  object quRashodSklad: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Rashod.NaklNo,SUM(Kol*PriceOut) Summa'
      'from NaklR,Rashod'
      'where NaklR.DateNakl>=:DateBegin and'
      '      NaklR.DateNakl<=:DateEnd   and'
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      Rashod.SkladNo=:SkladNo'
      'group by Rashod.NaklNo'
      ''
      ' ')
    Left = 616
    Top = 192
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SkladNo'
        ParamType = ptInput
      end>
    object quRashodSkladNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quRashodSkladSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 128
    Top = 224
  end
  object quNaklMRash: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklM.NaklNo,NaklM.DateNakl,NaklM.Nom,Sklads.SkladName,Na' +
        'klM.SummaOut'
      'from NaklM,Sklads'
      'where NaklM.DateNakl>=:DateBegin and'
      '      NaklM.DateNakl<=:DateEnd   and'
      '      NaklM.SkladNoSender=:SkladNo and'
      '      NaklM.SkladNoReceiver=Sklads.SkladNo'
      'order by NaklM.DateNakl,NaklM.Nom'
      ' '
      ' '
      ' '
      ' ')
    Left = 680
    Top = 24
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SkladNo'
        ParamType = ptInput
      end>
    object quNaklMRashNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklM.NaklNo'
    end
    object quNaklMRashDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklM.DateNakl'
    end
    object quNaklMRashNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklM.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklMRashSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quNaklMRashSummaOut: TBCDField
      FieldName = 'SummaOut'
      Origin = 'BASE.NaklM.SummaOut'
      Precision = 18
      Size = 2
    end
  end
  object dsNaklMRash: TDataSource
    DataSet = quNaklMRash
    Left = 680
    Top = 72
  end
  object frxDBNaklMRash: TfrxDBDataset
    UserName = 'frxDBNaklMRash'
    CloseDataSource = False
    DataSource = dsNaklMRash
    Left = 680
    Top = 128
  end
end
