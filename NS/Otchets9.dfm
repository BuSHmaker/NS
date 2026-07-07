object fmOtchet9: TfmOtchet9
  Left = 98
  Top = 174
  Width = 1067
  Height = 658
  Caption = #1054#1090#1095#1077#1090#1099' 9'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object GroupBox1: TGroupBox
    Left = 10
    Top = 0
    Width = 228
    Height = 346
    Caption = #1050#1083#1080#1077#1085#1090#1099' '#1089' '#1082#1086#1083#1086#1085#1082#1072#1084#1080' '#1094#1077#1085
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 256
    Top = 2
    Width = 306
    Height = 343
    Caption = #1055#1088#1086#1076#1072#1078#1080' '#1087#1086' '#1082#1083#1080#1077#1085#1090#1072#1084' '#1089' '#1072#1076#1088#1077#1089#1072#1084#1080' '#1079#1072' '#1087#1077#1088#1080#1086#1076
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 571
    Top = 2
    Width = 182
    Height = 149
    Caption = #1047#1072#1088#1087#1083#1072#1090#1072' '#1087#1086' '#1074#1089#1077#1084
    TabOrder = 2
  end
  object GroupBox4: TGroupBox
    Left = 571
    Top = 158
    Width = 182
    Height = 365
    Caption = #1055#1086' '#1090#1086#1088#1075#1086#1074#1099#1084' '#1090#1086#1095#1082#1072#1084
    TabOrder = 3
  end
  object GroupBox5: TGroupBox
    Left = 256
    Top = 345
    Width = 305
    Height = 208
    Caption = 'ActSverki'
    TabOrder = 4
  end
  object GroupBox6: TGroupBox
    Left = 764
    Top = 4
    Width = 228
    Height = 208
    Caption = #1056#1077#1077#1089#1090#1088' '#1074#1086#1079#1074#1088#1072#1090#1085#1099#1093
    TabOrder = 5
  end
  object GroupBox7: TGroupBox
    Left = 764
    Top = 222
    Width = 228
    Height = 90
    Caption = #1056#1077#1077#1089#1090#1088' '#1079#1072#1082#1091#1087#1086#1082
    TabOrder = 6
  end
  object spColnPricePostOnCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ColnPricePostOnCompany'
    Left = 104
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Companys'
        ParamType = ptInput
        Value = '(3,6)'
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
      end>
    object spColnPricePostOnCompanyName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spColnPricePostOnCompanyOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object spColnPricePostOnCompanyColnPriceNames: TStringField
      FieldName = 'ColnPriceNames'
      FixedChar = True
      Size = 200
    end
  end
  object dsColnPricePostOnCompany: TDataSource
    DataSet = spColnPricePostOnCompany
    Left = 104
    Top = 88
  end
  object frxReportColnPricePostOnCompany: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522818912000000000
    ReportOptions.LastChange = 38754.755540532410000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportColnPricePostOnCompanyGetValue
    Left = 104
    Top = 216
    Datasets = <
      item
        DataSet = frDBdsColnPricePostOnCompany
        DataSetName = 'frDBdsColnPricePostOnCompany'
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
        Height = 86.929190000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 94.488250000000000000
          Width = 566.929500000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 41.574830000000000000
          Width = 702.992580000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Companys]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 128.504020000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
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
        end
        object Memo4: TfrxMemoView
          Left = 102.047310000000000000
          Width = 377.953000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 480.000310000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1109#1056#1029#1056#1108#1056#176' '#1057#8224#1056#181#1056#1029)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        DataSet = frDBdsColnPricePostOnCompany
        DataSetName = 'frDBdsColnPricePostOnCompany'
        RowCount = 0
        Stretched = True
        object Memo6: TfrxMemoView
          Left = 7.559060000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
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
        object Memo7: TfrxMemoView
          Left = 102.047310000000000000
          Width = 377.953000000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsColnPricePostOnCompany."Name"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 480.000310000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsColnPricePostOnCompany."ColnPriceNames"]')
          ParentFont = False
        end
      end
    end
  end
  object frDBdsColnPricePostOnCompany: TfrxDBDataset
    UserName = 'frDBdsColnPricePostOnCompany'
    CloseDataSource = False
    DataSource = dsColnPricePostOnCompany
    Left = 104
    Top = 144
  end
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select CompanyName'
      'from  Company'
      'where CompanyNo IN %_Company'
      'order by CompanyName')
    Macros = <
      item
        DataType = ftString
        Name = '_Company'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 168
    Top = 288
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 56
    Top = 280
  end
  object frDBdsSalePostOnCompany: TfrxDBDataset
    UserName = 'frDBdsSalePostOnCompany'
    CloseDataSource = False
    DataSource = dsSalePostOnCompany
    Left = 376
    Top = 162
  end
  object frxReportSalePostOnCompany: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522818912000000000
    ReportOptions.LastChange = 38737.671892361110000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportColnPricePostOnCompanyGetValue
    Left = 376
    Top = 218
    Datasets = <
      item
        DataSet = frDBdsSalePostOnCompany
        DataSetName = 'frDBdsSalePostOnCompany'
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
        Height = 86.929190000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 94.488250000000000000
          Top = -0.000000000000001273
          Width = 566.929500000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 41.574830000000000000
          Width = 702.992580000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Companys]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 128.504020000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
          Top = -0.000000000000002970
          Width = 68.031540000000010000
          Height = 18.897650000000000000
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
        end
        object Memo4: TfrxMemoView
          Left = 75.590600000000000000
          Top = -0.000000000000002970
          Width = 230.551330000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 529.134199999999900000
          Top = -0.000000000000002970
          Width = 177.858380000000000000
          Height = 18.897650000000000000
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
        end
        object Memo9: TfrxMemoView
          Left = 306.141930000000000000
          Top = -0.000000000000002970
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        DataSet = frDBdsSalePostOnCompany
        DataSetName = 'frDBdsSalePostOnCompany'
        RowCount = 0
        object Memo6: TfrxMemoView
          Left = 7.559060000000000000
          Top = -0.000000000000014003
          Width = 68.031540000000010000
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
        object Memo7: TfrxMemoView
          Left = 75.590600000000000000
          Top = -0.000000000000014003
          Width = 230.551330000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsSalePostOnCompany."Name"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 529.134199999999900000
          Top = -0.000000000000014003
          Width = 177.637910000000000000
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
            '[frDBdsSalePostOnCompany."Summa"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 306.141930000000000000
          Top = -0.000000000000014003
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsSalePostOnCompany."Address"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 287.244280000000000000
        Width = 718.110700000000000000
        object Memo11: TfrxMemoView
          Left = 529.134199999999900000
          Top = 0.000000000000003386
          Width = 177.637910000000000000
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
            '[SUM(<frDBdsSalePostOnCompany."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 7.559060000000000000
          Top = 0.000000000000003386
          Width = 521.575140000000100000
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
      end
    end
  end
  object quSalePostOnCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Post.Name, AddressPost.Address,'
      
        '  Sum((Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL(Rashod.KolS' +
        'ub,0)+'
      '      ISNULL(Rashod.KolAdd,0))*PriceOut) Summa'
      'FROM  Post, AddressPost, NaklR, Rashod, Tovar'
      'WHERE Post.PostNo           =  NaklR.PostNo      and'
      '      AddressPost.PostNo    =  NaklR.PostNo      and'
      '      AddressPost.AddressNo =  NaklR.AddressNo   and'
      '      NaklR.DateNakl        >= :DateBegin        and'
      '      NaklR.DateNakl        <= :DateEnd          and'
      '      NaklR.NaklNo          =  Rashod.NaklNo     and'
      '      Tovar.TovarNo         =  Rashod.TovarNo    and'
      '      Tovar.CompanyNo       IN %Companys         and'
      '      NaklR.VidNaklNo       IN %VidNakls'
      'GROUP BY Post.Name, AddressPost.Address'
      'ORDER BY Post.Name, AddressPost.Address'
      ''
      ''
      ''
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'Companys'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = 'VidNakls'
        ParamType = ptInput
        Value = '(0)'
      end>
    Left = 376
    Top = 26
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
    object quSalePostOnCompanyName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quSalePostOnCompanyAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quSalePostOnCompanySumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
  end
  object dsSalePostOnCompany: TDataSource
    DataSet = quSalePostOnCompany
    Left = 376
    Top = 106
  end
  object spSalaryAll: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SalaryAll'
    Left = 600
    Top = 40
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
      end>
    object spSalaryAllSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spSalaryAllSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spSalaryAllSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 3
    end
    object spSalaryAllSummaSalaryClean: TBCDField
      FieldName = 'SummaSalaryClean'
      Precision = 32
      Size = 10
    end
    object spSalaryAllSummaSalary: TBCDField
      FieldName = 'SummaSalary'
      Precision = 32
      Size = 6
    end
  end
  object frxSalaryAll: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38840.503576805560000000
    ReportOptions.LastChange = 38840.525835393520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxSalaryAllGetValue
    Left = 688
    Top = 96
    Datasets = <
      item
        DataSet = frxDBSalaryAll
        DataSetName = 'frxDBSalaryAll'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Columns = 2
      ColumnWidth = 100.000000000000000000
      ColumnPositions.Strings = (
        '0'
        '100')
      object ReportTitle1: TfrxReportTitle
        Height = 18.897650000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo5: TfrxMemoView
          Left = 3.779530000000000000
          Width = 619.842920000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Memo.UTF8 = (
            #1056#8212#1056#176#1057#1026#1056#1111#1056#187#1056#176#1057#8218#1056#176' '#1056#1111#1056#1109' '#1056#1030#1057#1027#1056#181#1056#1112' c [DateBegin] '#1056#1111#1056#1109' [DateEnd]')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 139.842610000000000000
        Width = 755.906000000000000000
        DataSet = frxDBSalaryAll
        DataSetName = 'frxDBSalaryAll'
        RowCount = 0
        object Memo1: TfrxMemoView
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSalaryAll."SotrudName"]')
        end
        object Memo2: TfrxMemoView
          Left = 283.464750000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSalaryAll."SummaSalary"]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Top = 3.779529999999994000
          Width = 283.464750000000000000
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
        object Memo4: TfrxMemoView
          Left = 283.464750000000000000
          Top = 3.779529999999994000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBSalaryAll."SummaSalary">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 60.472480000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 283.464750000000000000
          Width = 90.708720000000000000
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
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
    end
  end
  object frxDBSalaryAll: TfrxDBDataset
    UserName = 'frxDBSalaryAll'
    CloseDataSource = False
    DataSet = spSalaryAll
    Left = 688
    Top = 40
  end
  object spActSverkiAddressPost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ActSverkiAddressPost'
    Left = 648
    Top = 192
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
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
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end>
    object spActSverkiAddressPostDocNo: TIntegerField
      FieldName = 'DocNo'
    end
    object spActSverkiAddressPostNomDoc: TStringField
      FieldName = 'NomDoc'
      FixedChar = True
      Size = 10
    end
    object spActSverkiAddressPostDateDoc: TDateTimeField
      FieldName = 'DateDoc'
    end
    object spActSverkiAddressPostSummaD: TBCDField
      FieldName = 'SummaD'
      Precision = 10
      Size = 2
    end
    object spActSverkiAddressPostSummaK: TBCDField
      FieldName = 'SummaK'
      Precision = 10
      Size = 2
    end
    object spActSverkiAddressPostSummaKPlatFull: TBCDField
      FieldName = 'SummaKPlatFull'
      Precision = 10
      Size = 2
    end
    object spActSverkiAddressPostNameTipDoc: TStringField
      FieldName = 'NameTipDoc'
      FixedChar = True
      Size = 50
    end
  end
  object frActSverkiAddresPost: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38878.605669016200000000
    ReportOptions.LastChange = 39017.792326203700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frActSverkiAddresPostGetValue
    Left = 648
    Top = 272
    Datasets = <
      item
        DataSet = frDSActSverkiAddresPost
        DataSetName = 'frDSActSverkiAddresPost'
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
        '714,33117')
      object ReportTitle1: TfrxReportTitle
        Height = 75.590600000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        Stretched = True
        object Memo13: TfrxMemoView
          Left = 7.559060000000000000
          Width = 702.992580000000000000
          Height = 31.811070000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Title]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 4.000000000000000000
          Top = 53.102350000000000000
          Width = 156.000000000000000000
          Height = 16.000000000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'mm.dd.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' [DateBegin]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 160.000000000000000000
          Top = 53.102350000000000000
          Width = 84.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SaldoInD]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 244.000000000000000000
          Top = 53.102350000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SaldoInK]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 156.000000000000000000
          Top = 33.102350000000000000
          Width = 86.929190000000000000
          Height = 13.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 242.929190000000000000
          Top = 33.102350000000000000
          Width = 83.319526520000000000
          Height = 13.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 219.212740000000000000
        Width = 718.110700000000000000
        DataSet = frDSActSverkiAddresPost
        DataSetName = 'frDSActSverkiAddresPost'
        RowCount = 0
        object Memo1: TfrxMemoView
          Left = -0.000000000000000888
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataField = 'DocNo'
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDSActSverkiAddresPost."DocNo"]')
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 64.252010000000010000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'DateDoc'
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDSActSverkiAddresPost."DateDoc"]')
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 139.842610000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DataField = 'SummaD'
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDSActSverkiAddresPost."SummaD"]')
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 207.874150000000000000
          Width = 83.149660000000010000
          Height = 18.897650000000000000
          DataField = 'SummaK'
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDSActSverkiAddresPost."SummaK"]')
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 374.173470000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frDSActSverkiAddresPost."NameTipDoc">='#39#1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1056#1029#1056#176#1057#1039' ' +
              #1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1057#1039#39',<frDSActSverkiAddresPost."SummaK">,'#39#39')]')
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 445.984540000000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          DataField = 'NameTipDoc'
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDSActSverkiAddresPost."NameTipDoc"]')
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 291.023810000000000000
          Width = 83.149659999999990000
          Height = 18.897650000000000000
          DataField = 'SummaK'
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDSActSverkiAddresPost."SummaK"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 41.574830000000000000
        Top = 117.165430000000000000
        Width = 718.110700000000000000
        object Memo7: TfrxMemoView
          Left = -0.000000000000000888
          Top = 3.779529999999994000
          Width = 64.252010000000000000
          Height = 37.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#8221#1056#1109#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 64.252010000000010000
          Top = 3.779529999999994000
          Width = 75.590600000000010000
          Height = 37.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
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
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 139.842610000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000010000
          Height = 37.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 207.874150000000000000
          Top = 3.779529999999994000
          Width = 83.319526520000000000
          Height = 37.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 291.193676520000000000
          Top = 3.779529999999994000
          Width = 82.979793480000000000
          Height = 37.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1056#1029'. '#1057#1027#1057#1107#1056#1112'. '#1056#1109#1056#1111#1056#187'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 445.984539999999900000
          Top = 3.779529999999994000
          Width = 268.346630000000100000
          Height = 37.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1056#1169#1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 374.173470000000000000
          Top = 3.779529999999994000
          Width = 71.641203480000000000
          Height = 37.795300000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#183#1056#1030#1057#1026#1056#176#1057#8218#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 63.000000000000000000
        Top = 298.582870000000000000
        Width = 718.110700000000000000
        object Memo19: TfrxMemoView
          Left = 0.000940000000000000
          Top = 8.000000000000000000
          Width = 139.440940000000000000
          Height = 20.000000000000000000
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
        object Memo20: TfrxMemoView
          Left = 139.841880000000000000
          Top = 8.000000000000000000
          Width = 75.591410000000030000
          Height = 20.000000000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<SUM(<frDSActSverkiAddresPost."SummaD">)>]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 215.433290000000000000
          Top = 8.000000000000000000
          Width = 75.590940000000010000
          Height = 20.000000000000000000
          DataSet = frDSActSverkiAddresPost
          DataSetName = 'frDSActSverkiAddresPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<SUM(<frDSActSverkiAddresPost."SummaK">)>]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 449.764490000000000000
          Top = 8.000000000000000000
          Width = 264.606680000000000000
          Height = 20.000000000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo23: TfrxMemoView
          Left = -1.338590000000000000
          Top = 29.220469999999970000
          Width = 144.000000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1029#1056#181#1057#8225#1056#1029#1056#1109#1056#181' '#1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109)
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 148.400940000000000000
          Top = 29.220469999999970000
          Width = 86.930000000000010000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SaldoOutD]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 234.330940000000000000
          Top = 29.220469999999970000
          Width = 83.150000000000000000
          Height = 16.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SaldoOutK]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 374.173470000000000000
          Top = 3.779530000000022000
          Width = 71.811070000000000000
          Height = 26.456710000000000000
        end
      end
    end
  end
  object frDSActSverkiAddresPost: TfrxDBDataset
    UserName = 'frDSActSverkiAddresPost'
    CloseDataSource = False
    DataSet = spActSverkiAddressPost
    Left = 656
    Top = 352
  end
  object spGetSaldoAddressPost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetSaldoAddressPost'
    Left = 648
    Top = 432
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
        DataType = ftSmallint
        Name = '@PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@AddressNo'
        ParamType = ptInput
      end>
    object spGetSaldoAddressPostSumma: TBCDField
      FieldName = 'Summa'
      Precision = 10
      Size = 2
    end
  end
  object spGetSaldoPost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetSaldoPost'
    Left = 384
    Top = 368
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@PostNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftDateTime
        Name = '@DateSaldo'
        ParamType = ptInput
        Value = '2006.01.01'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spGetSaldoPostSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
  end
  object spActSverki: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ActSverki'
    Left = 488
    Top = 368
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@PostNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '2006.01.01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '2006.01.02'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spActSverkiDateDoc: TDateTimeField
      FieldName = 'DateDoc'
    end
    object spActSverkiNomDoc: TStringField
      FieldName = 'NomDoc'
      FixedChar = True
      Size = 10
    end
    object spActSverkiSummaPrih: TBCDField
      FieldName = 'SummaPrih'
      Precision = 18
      Size = 2
    end
    object spActSverkiSummaRash: TBCDField
      FieldName = 'SummaRash'
      Precision = 18
      Size = 2
    end
    object spActSverkiNameTipDoc: TStringField
      FieldName = 'NameTipDoc'
      FixedChar = True
      Size = 50
    end
    object spActSverkiTipDoc: TSmallintField
      FieldName = 'TipDoc'
    end
  end
  object frxActSverki: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38878.605669016200000000
    ReportOptions.LastChange = 39060.653204652780000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxActSverkiGetValue
    Left = 296
    Top = 424
    Datasets = <
      item
        DataSet = frDSActSverkiAddresPost
        DataSetName = 'frDSActSverkiAddresPost'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBActSverki: TfrxDBDataset
    UserName = 'frxDBActSverki'
    CloseDataSource = False
    DataSet = spActSverki
    Left = 488
    Top = 488
  end
  object qSelfPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from Post where PostNo=:PostNo')
    Left = 384
    Top = 432
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
        Value = '1'
      end>
    object qSelfPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object qSelfPostName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object qSelfPostNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object qSelfPostNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 8
    end
    object qSelfPostCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object qSelfPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object qSelfPostAddressFact: TStringField
      FieldName = 'AddressFact'
      Origin = 'BASE.Post.AddressFact'
      FixedChar = True
      Size = 30
    end
    object qSelfPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object qSelfPostRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object qSelfPostMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object qSelfPostNameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object qSelfPostAddressBank: TStringField
      FieldName = 'AddressBank'
      Origin = 'BASE.Post.AddressBank'
      FixedChar = True
      Size = 30
    end
    object qSelfPostOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object qSelfPostSotrud: TBooleanField
      FieldName = 'Sotrud'
      Origin = 'BASE.Post.Sotrud'
    end
    object qSelfPostDogovorName: TStringField
      FieldName = 'DogovorName'
      Origin = 'BASE.Post.DogovorName'
      FixedChar = True
      Size = 50
    end
    object qSelfPostDogovorNo: TStringField
      FieldName = 'DogovorNo'
      Origin = 'BASE.Post.DogovorNo'
      FixedChar = True
      Size = 10
    end
    object qSelfPostDateDogovor: TDateTimeField
      FieldName = 'DateDogovor'
      Origin = 'BASE.Post.DateDogovor'
    end
    object qSelfPostDopNo: TStringField
      FieldName = 'DopNo'
      Origin = 'BASE.Post.DopNo'
      FixedChar = True
      Size = 10
    end
    object qSelfPostDateDop: TDateTimeField
      FieldName = 'DateDop'
      Origin = 'BASE.Post.DateDop'
    end
    object qSelfPostLicenseNo: TStringField
      FieldName = 'LicenseNo'
      Origin = 'BASE.Post.LicenseNo'
      FixedChar = True
      Size = 15
    end
    object qSelfPostLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
      Origin = 'BASE.Post.LicenseDate'
    end
    object qSelfPostLicenseVidNo: TSmallintField
      FieldName = 'LicenseVidNo'
      Origin = 'BASE.Post.LicenseVidNo'
    end
    object qSelfPostLicenseEndDate: TDateTimeField
      FieldName = 'LicenseEndDate'
      Origin = 'BASE.Post.LicenseEndDate'
    end
    object qSelfPostSaldo: TBooleanField
      FieldName = 'Saldo'
      Origin = 'BASE.Post.Saldo'
    end
    object qSelfPostNotShowMonopol: TBooleanField
      FieldName = 'NotShowMonopol'
      Origin = 'BASE.Post.NotShowMonopol'
    end
    object qSelfPostArhiv: TBooleanField
      FieldName = 'Arhiv'
      Origin = 'BASE.Post.Arhiv'
    end
    object qSelfPostTipPost: TSmallintField
      FieldName = 'TipPost'
      Origin = 'BASE.Post.TipPost'
    end
    object qSelfPostNotCountDolg: TBooleanField
      FieldName = 'NotCountDolg'
      Origin = 'BASE.Post.NotCountDolg'
    end
    object qSelfPostTobacoLicenseNo: TStringField
      FieldName = 'TobacoLicenseNo'
      Origin = 'BASE.Post.TobacoLicenseNo'
      FixedChar = True
      Size = 15
    end
    object qSelfPostTobacoLicenseDate: TDateTimeField
      FieldName = 'TobacoLicenseDate'
      Origin = 'BASE.Post.TobacoLicenseDate'
    end
    object qSelfPostTobacoLicenseVidNo: TSmallintField
      FieldName = 'TobacoLicenseVidNo'
      Origin = 'BASE.Post.TobacoLicenseVidNo'
    end
    object qSelfPostTobacoLicenseEndDate: TDateTimeField
      FieldName = 'TobacoLicenseEndDate'
      Origin = 'BASE.Post.TobacoLicenseEndDate'
    end
    object qSelfPostNotPlatNDS: TBooleanField
      FieldName = 'NotPlatNDS'
      Origin = 'BASE.Post.NotPlatNDS'
    end
    object qSelfPostCategorNo: TSmallintField
      FieldName = 'CategorNo'
      Origin = 'BASE.Post.CategorNo'
    end
    object qSelfPostPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.Post.PointNo'
    end
    object qSelfPostWorkTime: TStringField
      FieldName = 'WorkTime'
      Origin = 'BASE.Post.WorkTime'
      FixedChar = True
      Size = 50
    end
    object qSelfPostDayDelay: TSmallintField
      FieldName = 'DayDelay'
      Origin = 'BASE.Post.DayDelay'
    end
    object qSelfPostTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      Origin = 'BASE.Post.TovarKredit'
      Precision = 18
      Size = 2
    end
    object qSelfPostAsk: TBooleanField
      FieldName = 'Ask'
      Origin = 'BASE.Post.Ask'
    end
    object qSelfPostCommentAsk: TStringField
      FieldName = 'CommentAsk'
      Origin = 'BASE.Post.CommentAsk'
      FixedChar = True
      Size = 50
    end
    object qSelfPostUserNoAdd: TSmallintField
      FieldName = 'UserNoAdd'
      Origin = 'BASE.Post.UserNoAdd'
    end
    object qSelfPostDayDelayKASSA: TSmallintField
      FieldName = 'DayDelayKASSA'
      Origin = 'BASE.Post.DayDelayKASSA'
    end
    object qSelfPostDayDelayBank: TSmallintField
      FieldName = 'DayDelayBank'
      Origin = 'BASE.Post.DayDelayBank'
    end
    object qSelfPostTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.Post.TipNDS'
    end
    object qSelfPostTitul: TStringField
      FieldName = 'Titul'
      Origin = 'BASE.Post.Titul'
      FixedChar = True
      Size = 40
    end
    object qSelfPostSurname: TStringField
      FieldName = 'Surname'
      Origin = 'BASE.Post.Surname'
      FixedChar = True
      Size = 50
    end
    object qSelfPostFirstname: TStringField
      FieldName = 'Firstname'
      Origin = 'BASE.Post.Firstname'
      FixedChar = True
      Size = 30
    end
    object qSelfPostPatronymic: TStringField
      FieldName = 'Patronymic'
      Origin = 'BASE.Post.Patronymic'
      FixedChar = True
      Size = 40
    end
    object qSelfPostFoundation: TStringField
      FieldName = 'Foundation'
      Origin = 'BASE.Post.Foundation'
      FixedChar = True
      Size = 250
    end
    object qSelfPostRateProfit: TBCDField
      FieldName = 'RateProfit'
      Origin = 'BASE.Post.RateProfit'
      Precision = 18
      Size = 9
    end
    object qSelfPostFoundationProfit: TStringField
      FieldName = 'FoundationProfit'
      Origin = 'BASE.Post.FoundationProfit'
      FixedChar = True
      Size = 100
    end
    object qSelfPostTTN: TBooleanField
      FieldName = 'TTN'
      Origin = 'BASE.Post.TTN'
    end
    object qSelfPostEMail: TStringField
      FieldName = 'EMail'
      Origin = 'BASE.Post.EMail'
      FixedChar = True
      Size = 100
    end
    object qSelfPostDefaultTipTaraNo: TSmallintField
      FieldName = 'DefaultTipTaraNo'
      Origin = 'BASE.Post.DefaultTipTaraNo'
    end
  end
  object qPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from Post Where PostNo=:PostNo')
    Left = 488
    Top = 432
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
        Value = '1'
      end>
    object qPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object qPostName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object qPostNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object qPostNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 8
    end
    object qPostCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object qPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object qPostAddressFact: TStringField
      FieldName = 'AddressFact'
      Origin = 'BASE.Post.AddressFact'
      FixedChar = True
      Size = 30
    end
    object qPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object qPostRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object qPostMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object qPostNameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object qPostAddressBank: TStringField
      FieldName = 'AddressBank'
      Origin = 'BASE.Post.AddressBank'
      FixedChar = True
      Size = 30
    end
    object qPostOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object qPostSotrud: TBooleanField
      FieldName = 'Sotrud'
      Origin = 'BASE.Post.Sotrud'
    end
    object qPostDogovorName: TStringField
      FieldName = 'DogovorName'
      Origin = 'BASE.Post.DogovorName'
      FixedChar = True
      Size = 50
    end
    object qPostDogovorNo: TStringField
      FieldName = 'DogovorNo'
      Origin = 'BASE.Post.DogovorNo'
      FixedChar = True
      Size = 10
    end
    object qPostDateDogovor: TDateTimeField
      FieldName = 'DateDogovor'
      Origin = 'BASE.Post.DateDogovor'
    end
    object qPostDopNo: TStringField
      FieldName = 'DopNo'
      Origin = 'BASE.Post.DopNo'
      FixedChar = True
      Size = 10
    end
    object qPostDateDop: TDateTimeField
      FieldName = 'DateDop'
      Origin = 'BASE.Post.DateDop'
    end
    object qPostLicenseNo: TStringField
      FieldName = 'LicenseNo'
      Origin = 'BASE.Post.LicenseNo'
      FixedChar = True
      Size = 15
    end
    object qPostLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
      Origin = 'BASE.Post.LicenseDate'
    end
    object qPostLicenseVidNo: TSmallintField
      FieldName = 'LicenseVidNo'
      Origin = 'BASE.Post.LicenseVidNo'
    end
    object qPostLicenseEndDate: TDateTimeField
      FieldName = 'LicenseEndDate'
      Origin = 'BASE.Post.LicenseEndDate'
    end
    object qPostSaldo: TBooleanField
      FieldName = 'Saldo'
      Origin = 'BASE.Post.Saldo'
    end
    object qPostNotShowMonopol: TBooleanField
      FieldName = 'NotShowMonopol'
      Origin = 'BASE.Post.NotShowMonopol'
    end
    object qPostArhiv: TBooleanField
      FieldName = 'Arhiv'
      Origin = 'BASE.Post.Arhiv'
    end
    object qPostTipPost: TSmallintField
      FieldName = 'TipPost'
      Origin = 'BASE.Post.TipPost'
    end
    object qPostNotCountDolg: TBooleanField
      FieldName = 'NotCountDolg'
      Origin = 'BASE.Post.NotCountDolg'
    end
    object qPostTobacoLicenseNo: TStringField
      FieldName = 'TobacoLicenseNo'
      Origin = 'BASE.Post.TobacoLicenseNo'
      FixedChar = True
      Size = 15
    end
    object qPostTobacoLicenseDate: TDateTimeField
      FieldName = 'TobacoLicenseDate'
      Origin = 'BASE.Post.TobacoLicenseDate'
    end
    object qPostTobacoLicenseVidNo: TSmallintField
      FieldName = 'TobacoLicenseVidNo'
      Origin = 'BASE.Post.TobacoLicenseVidNo'
    end
    object qPostTobacoLicenseEndDate: TDateTimeField
      FieldName = 'TobacoLicenseEndDate'
      Origin = 'BASE.Post.TobacoLicenseEndDate'
    end
    object qPostNotPlatNDS: TBooleanField
      FieldName = 'NotPlatNDS'
      Origin = 'BASE.Post.NotPlatNDS'
    end
    object qPostCategorNo: TSmallintField
      FieldName = 'CategorNo'
      Origin = 'BASE.Post.CategorNo'
    end
    object qPostPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.Post.PointNo'
    end
    object qPostWorkTime: TStringField
      FieldName = 'WorkTime'
      Origin = 'BASE.Post.WorkTime'
      FixedChar = True
      Size = 50
    end
    object qPostDayDelay: TSmallintField
      FieldName = 'DayDelay'
      Origin = 'BASE.Post.DayDelay'
    end
    object qPostTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      Origin = 'BASE.Post.TovarKredit'
      Precision = 18
      Size = 2
    end
    object qPostAsk: TBooleanField
      FieldName = 'Ask'
      Origin = 'BASE.Post.Ask'
    end
    object qPostCommentAsk: TStringField
      FieldName = 'CommentAsk'
      Origin = 'BASE.Post.CommentAsk'
      FixedChar = True
      Size = 50
    end
    object qPostUserNoAdd: TSmallintField
      FieldName = 'UserNoAdd'
      Origin = 'BASE.Post.UserNoAdd'
    end
    object qPostDayDelayKASSA: TSmallintField
      FieldName = 'DayDelayKASSA'
      Origin = 'BASE.Post.DayDelayKASSA'
    end
    object qPostDayDelayBank: TSmallintField
      FieldName = 'DayDelayBank'
      Origin = 'BASE.Post.DayDelayBank'
    end
    object qPostTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.Post.TipNDS'
    end
    object qPostTitul: TStringField
      FieldName = 'Titul'
      Origin = 'BASE.Post.Titul'
      FixedChar = True
      Size = 40
    end
    object qPostSurname: TStringField
      FieldName = 'Surname'
      Origin = 'BASE.Post.Surname'
      FixedChar = True
      Size = 50
    end
    object qPostFirstname: TStringField
      FieldName = 'Firstname'
      Origin = 'BASE.Post.Firstname'
      FixedChar = True
      Size = 30
    end
    object qPostPatronymic: TStringField
      FieldName = 'Patronymic'
      Origin = 'BASE.Post.Patronymic'
      FixedChar = True
      Size = 40
    end
    object qPostFoundation: TStringField
      FieldName = 'Foundation'
      Origin = 'BASE.Post.Foundation'
      FixedChar = True
      Size = 250
    end
    object qPostRateProfit: TBCDField
      FieldName = 'RateProfit'
      Origin = 'BASE.Post.RateProfit'
      Precision = 18
      Size = 9
    end
    object qPostFoundationProfit: TStringField
      FieldName = 'FoundationProfit'
      Origin = 'BASE.Post.FoundationProfit'
      FixedChar = True
      Size = 100
    end
    object qPostTTN: TBooleanField
      FieldName = 'TTN'
      Origin = 'BASE.Post.TTN'
    end
    object qPostEMail: TStringField
      FieldName = 'EMail'
      Origin = 'BASE.Post.EMail'
      FixedChar = True
      Size = 100
    end
    object qPostDefaultTipTaraNo: TSmallintField
      FieldName = 'DefaultTipTaraNo'
      Origin = 'BASE.Post.DefaultTipTaraNo'
    end
  end
  object frxDSSelfPost: TfrxDBDataset
    UserName = 'frxDSSelfPost'
    CloseDataSource = False
    DataSet = qSelfPost
    Left = 296
    Top = 488
  end
  object frxDSPost: TfrxDBDataset
    UserName = 'frxDSPost'
    CloseDataSource = False
    DataSet = qPost
    Left = 384
    Top = 488
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39064.476249456000000000
    ReportOptions.LastChange = 41997.539662557880000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 800
    Top = 144
    Datasets = <
      item
        DataSet = frxDBNaklRRet2
        DataSetName = 'frxDBNaklRRet2'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBNaklRRet: TfrxDBDataset
    UserName = 'frxDBNaklRRet'
    CloseDataSource = False
    DataSet = quNaklRRet
    Left = 904
    Top = 88
  end
  object quNaklRRet: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklRRet.Nom,NaklRRet.DateNakl,NaklRRet.SummaOut,'
      '       NaklRRet.SummaRetTara,NaklRRet.SummaSaleTara,Post.Name,'
      '       TipNakl.TipName'
      'from NaklRRet,Post,TipNakl'
      'where NaklRRet.DateNakl>=:DateBegin and'
      '      NaklRRet.DateNakl<=:DateEnd   and'
      '      NaklRRet.PostNo=Post.PostNo   and'
      '      NaklRRet.Buh=TipNakl.TipNo    and'
      '      NaklRRet.Buh in %Buhs'
      'order by DateNakl,Nom'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'Buhs'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 904
    Top = 32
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
    object quNaklRRetNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklRRetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRRetSummaOut: TBCDField
      FieldName = 'SummaOut'
      Precision = 18
      Size = 2
    end
    object quNaklRRetSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Precision = 18
      Size = 2
    end
    object quNaklRRetSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Precision = 18
      Size = 2
    end
    object quNaklRRetName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRRetTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
  end
  object quNaklRRet2: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklRRet.Nom,NaklRRet.DateNakl,  Post.Name, TipNakl.TipNa' +
        'me,'
      
        '          RashodRet.Rashod_NaklNo,NaklR.Nom NomNaklR,NaklR.DateN' +
        'akl DateNaklR,'
      '       SUM(Kol*PriceOut) Summa'
      'from NaklRRet,Post,TipNakl,RashodRet,NaklR'
      'where NaklRRet.DateNakl>=:DateBegin and'
      '      NaklRRet.DateNakl<=:DateEnd   and'
      '      NaklRRet.PostNo=Post.PostNo   and'
      '      NaklRRet.Buh=TipNakl.TipNo    and'
      '      NaklRRet.Buh in %Buhs              and'
      '      NaklRRet.NaklNo = RashodRet.NaklNo and'
      '      RashodRet.Rashod_NaklNo = NaklR.NaklNo'
      'group by NaklRRet.Nom,NaklRRet.DateNakl,  Post.Name,'
      
        '       TipNakl.TipName,RashodRet.Rashod_NaklNo,NaklR.Nom,NaklR.D' +
        'ateNakl'
      'order by NaklRRet.DateNakl,NaklRRet.Nom,NaklR.Nom'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'Buhs'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 800
    Top = 32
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
    object quNaklRRet2Nom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklRRet2DateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRRet2Name: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRRet2TipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
    object quNaklRRet2Rashod_NaklNo: TIntegerField
      FieldName = 'Rashod_NaklNo'
    end
    object quNaklRRet2NomNaklR: TIntegerField
      FieldName = 'NomNaklR'
    end
    object quNaklRRet2DateNaklR: TDateTimeField
      FieldName = 'DateNaklR'
    end
    object quNaklRRet2Summa: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object frxDBNaklRRet2: TfrxDBDataset
    UserName = 'frxDBNaklRRet2'
    CloseDataSource = False
    DataSet = quNaklRRet2
    Left = 800
    Top = 88
  end
  object quReestrDemand: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select DemandM.NaklNo, DemandM.Nom, Post.Name, DemandM.DateNakl,' +
        ' DemandM.DateInsert, DateTimeBegin,'
      
        '       DateTimeEnd, DateTimeFact, NaklP.NaklNo NaklPNo, NaklP.No' +
        'm NomNaklP, NaklP.DateNakl DateNaklP,SUM(KolIn*Weight) Weight  '
      
        'from DemandM left outer join DemandD on DemandM.NaklNo   = Deman' +
        'dD.NaklNo'
      
        '                  inner join Tovar   on DemandD.TovarNo  = Tovar' +
        '.TovarNo'
      
        '                  inner join Post    on DemandM.PostNo   = Post.' +
        'PostNo'
      
        '             left outer join NaklP   on DemandM.NaklPNo = NaklP.' +
        'NaklNo'
      'where   (%_where)'
      
        'group by DemandM.NaklNo, DemandM.Nom, Post.Name, DemandM.DateNak' +
        'l, DemandM.DateInsert, DateTimeBegin,'
      
        '       DateTimeEnd, DateTimeFact, NaklP.NaklNo, NaklP.Nom , Nakl' +
        'P.DateNakl'
      'order by DateTimeBegin, DemandM.NaklNo')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 808
    Top = 248
    object quReestrDemandNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quReestrDemandNom: TIntegerField
      FieldName = 'Nom'
    end
    object quReestrDemandName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quReestrDemandDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quReestrDemandDateInsert: TDateTimeField
      FieldName = 'DateInsert'
    end
    object quReestrDemandDateTimeBegin: TDateTimeField
      FieldName = 'DateTimeBegin'
    end
    object quReestrDemandDateTimeEnd: TDateTimeField
      FieldName = 'DateTimeEnd'
    end
    object quReestrDemandDateTimeFact: TDateTimeField
      FieldName = 'DateTimeFact'
    end
    object quReestrDemandNaklPNo: TIntegerField
      FieldName = 'NaklPNo'
    end
    object quReestrDemandNomNaklP: TIntegerField
      FieldName = 'NomNaklP'
    end
    object quReestrDemandDateNaklP: TDateTimeField
      FieldName = 'DateNaklP'
    end
    object quReestrDemandWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
  end
end
