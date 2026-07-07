object fmOtchet6: TfmOtchet6
  Left = 111
  Top = 134
  Width = 686
  Height = 449
  Caption = #1054#1090#1095#1077#1090#1099' '#1087#1086' '#1090#1086#1074#1072#1088#1091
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
    Left = 8
    Top = 8
    Width = 161
    Height = 235
    Caption = ' '#1058#1086#1074#1072#1088' '#1073#1077#1079' '#1096#1090#1088#1080#1093'-'#1082#1086#1076#1072' '
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 170
    Top = 8
    Width = 156
    Height = 235
    Caption = #1058#1086#1074#1072#1088' '#1073#1077#1079' '#1089#1077#1088#1090#1080#1092#1080#1082#1072#1090#1086#1074
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 336
    Top = 8
    Width = 337
    Height = 137
    Caption = #1053#1072#1082#1083#1072#1076#1085#1099#1077' '#1087#1086' '#1087#1072#1088#1090#1085#1077#1088#1072#1084' '#1089' '#1088#1072#1079#1085#1099#1084#1080' '#1084#1077#1085#1077#1076#1078#1077#1088#1072#1084#1080
    TabOrder = 2
  end
  object GroupBox4: TGroupBox
    Left = 336
    Top = 152
    Width = 337
    Height = 137
    Caption = #1053#1072#1082#1083#1072#1076#1085#1099#1077' '#1087#1086' '#1076#1074#1086#1081#1085#1099#1084' '#1072#1075#1077#1085#1090#1072#1084
    TabOrder = 3
  end
  object GroupBox5: TGroupBox
    Left = 16
    Top = 248
    Width = 305
    Height = 169
    Caption = #1048#1085#1092#1086#1088#1084#1072#1094#1080#1103' '#1086#1073' '#1080#1079#1084#1077#1085#1077#1085#1080#1103#1093' '#1074' '#1076#1086#1082#1091#1084#1077#1085#1090#1072#1093
    TabOrder = 4
  end
  object GroupBox6: TGroupBox
    Left = 336
    Top = 296
    Width = 337
    Height = 121
    Caption = #1057#1087#1080#1089#1072#1085#1080#1077' '#1087#1086' '#1088#1072#1089#1093#1086#1076#1085#1099#1084' '#1085#1072#1082#1083#1072#1076#1085#1099#1084' '#1079#1072' '#1087#1077#1088#1080#1086#1076
    TabOrder = 5
  end
  object quTovarWithOutBarCode: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Tovar.TovarNo,Company.CompanyName,VidTov.VidName, Tovar.N' +
        'ameTovar,Tovar.EdIzm,'
      
        '       Tovar.BarCode,Tovar.sertificat,Tovar.Liters,Tovar.Weight,' +
        ' Sum(Ostatok.Kol) KolOst'
      'from   Ostatok,Sklads, Tovar'
      
        '       left outer join Company on (Company.CompanyNo=Tovar.Compa' +
        'nyNo)'
      '       left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)'
      'where  ((Tovar.BarCode = '#39#39') or  (Tovar.BarCode is null)) and'
      '         Tovar.TovarNo = Ostatok.TovarNo and'
      '         Sklads.SkladNo = Ostatok.SkladNo and'
      '         Ostatok.Kol > 0 and'
      '         Sklads.Priority <> 0'
      
        'group by Tovar.TovarNo,Company.CompanyName,VidTov.VidName, Tovar' +
        '.NameTovar,Tovar.EdIzm,'
      
        '         Tovar.BarCode,Tovar.sertificat,Tovar.Liters,Tovar.Weigh' +
        't'
      'order by Company.CompanyName, VidTov.VidName, Tovar.NameTovar')
    Macros = <>
    Left = 78
    Top = 26
    object quTovarWithOutBarCodeCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quTovarWithOutBarCodeVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quTovarWithOutBarCodeNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quTovarWithOutBarCodeEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quTovarWithOutBarCodeBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quTovarWithOutBarCodesertificat: TStringField
      FieldName = 'sertificat'
      FixedChar = True
      Size = 60
    end
    object quTovarWithOutBarCodeLiters: TBCDField
      FieldName = 'Liters'
      Precision = 18
      Size = 3
    end
    object quTovarWithOutBarCodeWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object quTovarWithOutBarCodeTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quTovarWithOutBarCodeKolOst: TBCDField
      FieldName = 'KolOst'
      Precision = 32
      Size = 3
    end
  end
  object quTovarWithOutSertificat: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Tovar.TovarNo,Company.CompanyName,VidTov.VidName, Tovar.N' +
        'ameTovar,Tovar.EdIzm,'
      
        '       Tovar.BarCode,Tovar.sertificat,Tovar.Liters,Tovar.Weight,' +
        ' Sum(Ostatok.Kol) KolOst'
      'from   Ostatok,Sklads, Tovar'
      
        '       left outer join Company on (Company.CompanyNo=Tovar.Compa' +
        'nyNo)'
      '       left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)'
      
        'where  ((Tovar.sertificat = '#39#39') or  (Tovar.Sertificat is null)) ' +
        'and'
      '         Tovar.TovarNo = Ostatok.TovarNo and'
      '         Sklads.SkladNo = Ostatok.SkladNo and'
      '         Ostatok.Kol > 0 and'
      '         Sklads.Priority <> 0'
      
        'group by Tovar.TovarNo,Company.CompanyName,VidTov.VidName, Tovar' +
        '.NameTovar,Tovar.EdIzm,'
      
        '         Tovar.BarCode,Tovar.sertificat,Tovar.Liters,Tovar.Weigh' +
        't'
      'order by Company.CompanyName, VidTov.VidName, Tovar.NameTovar'
      '')
    Macros = <>
    Left = 227
    Top = 24
    object quTovarWithOutSertificatCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quTovarWithOutSertificatVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quTovarWithOutSertificatNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quTovarWithOutSertificatEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quTovarWithOutSertificatBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quTovarWithOutSertificatsertificat: TStringField
      FieldName = 'sertificat'
      FixedChar = True
      Size = 60
    end
    object quTovarWithOutSertificatLiters: TBCDField
      FieldName = 'Liters'
      Precision = 18
      Size = 3
    end
    object quTovarWithOutSertificatWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object quTovarWithOutSertificatTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quTovarWithOutSertificatKolOst: TBCDField
      FieldName = 'KolOst'
      Precision = 32
      Size = 3
    end
  end
  object dsTovarWithOutBarCode: TDataSource
    DataSet = quTovarWithOutBarCode
    Left = 76
    Top = 77
  end
  object dsTovarWithOutSertificat: TDataSource
    DataSet = quTovarWithOutSertificat
    Left = 227
    Top = 75
  end
  object frdsdsTovarWithOutBarCode: TfrxDBDataset
    UserName = 'frdsdsTovarWithOutBarCode'
    CloseDataSource = False
    DataSource = dsTovarWithOutBarCode
    Left = 74
    Top = 128
  end
  object frdsTovarWithOutSertificat: TfrxDBDataset
    UserName = 'frdsTovarWithOutSertificat'
    CloseDataSource = False
    DataSource = dsTovarWithOutSertificat
    Left = 226
    Top = 128
  end
  object frxReportTovarWithOutBarCode: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521807268520000000
    ReportOptions.LastChange = 38735.697452106480000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportTovarWithOutBarCodeGetValue
    Left = 72
    Top = 176
    Datasets = <
      item
        DataSet = frdsdsTovarWithOutBarCode
        DataSetName = 'frdsdsTovarWithOutBarCode'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo1: TfrxMemoView
          Left = 139.842610000000000000
          Width = 396.850650000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#1038#1056#1111#1056#1105#1057#1027#1056#1109#1056#1108' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#1109#1056#1030' '#1057#1027' '#1056#1029#1056#181#1056#1029#1057#1107#1056#187#1056#181#1056#1030#1057#8249#1056#1112#1056#1105' '#1056#1109#1057#1027#1057#8218#1056#176#1057#8218#1056#1108 +
              #1056#176#1056#1112#1056#1105' '#1056#177#1056#181#1056#183' '#1057#8364#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169#1056#1109#1056#1030)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.009912533333500000
        object Memo2: TfrxMemoView
          Left = 7.559060000000000000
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
        object Memo3: TfrxMemoView
          Left = 56.692950000000010000
          Width = 226.771800000000000000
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
          Left = 283.464750000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1108#1056#1105)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 351.496290000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169'. '#1056#152#1056#183#1056#1112'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 419.527830000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#8218#1057#1026#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 487.559370000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 555.590910000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#181#1057#1026#1057#8218#1056#1105#1057#8222#1056#1105#1056#1108#1056#176#1057#8218)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.009912533333500000
        Condition = 'frdsdsTovarWithOutBarCode."CompanyName"'
        object Memo9: TfrxMemoView
          Left = 7.559060000000000000
          Width = 691.653990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frdsdsTovarWithOutBarCode."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 718.009912533333500000
        Condition = 'frdsdsTovarWithOutBarCode."VidName"'
        object Memo10: TfrxMemoView
          Left = 7.559060000000000000
          Width = 691.653990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frdsdsTovarWithOutBarCode."VidName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 718.009912533333500000
        DataSet = frdsdsTovarWithOutBarCode
        DataSetName = 'frdsdsTovarWithOutBarCode'
        RowCount = 0
        object Memo11: TfrxMemoView
          Left = 7.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdsdsTovarWithOutBarCode."TovarNo"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 56.692950000000010000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdsdsTovarWithOutBarCode."NameTovar"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 283.464750000000000000
          Width = 68.031540000000010000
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
            '[frdsdsTovarWithOutBarCode."KolOst"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 351.496290000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdsdsTovarWithOutBarCode."EdIzm"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 419.527830000000000000
          Width = 68.031540000000010000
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
            '[frdsdsTovarWithOutBarCode."Liters"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 487.559370000000000000
          Width = 68.031540000000010000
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
            '[frdsdsTovarWithOutBarCode."Weight"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 555.590910000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdsdsTovarWithOutBarCode."sertificat"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 268.346630000000000000
        Width = 718.009912533333500000
      end
      object GroupFooter2: TfrxGroupFooter
        Top = 291.023810000000000000
        Width = 718.009912533333500000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 351.496290000000000000
        Width = 718.009912533333500000
        object Memo18: TfrxMemoView
          Left = 60.472480000000000000
          Top = 3.779530000000022000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1109#1057#8218#1057#8225#1057#8216#1057#8218#1057#1107':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 287.244280000000000000
          Top = 3.779530000000022000
          Width = 68.031540000000010000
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
            '[COUNTTOVAR]')
          ParentFont = False
        end
      end
    end
  end
  object frxReportTovarWithOutSertificat: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521807268500000000
    ReportOptions.LastChange = 38754.657131122690000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportTovarWithOutSertificatGetValue
    Left = 226
    Top = 176
    Datasets = <
      item
        DataSet = frdsTovarWithOutSertificat
        DataSetName = 'frdsTovarWithOutSertificat'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 139.842610000000000000
          Width = 468.661720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#1038#1056#1111#1056#1105#1057#1027#1056#1109#1056#1108' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#1109#1056#1030' '#1057#1027' '#1056#1029#1056#181#1056#1029#1057#1107#1056#187#1056#181#1056#1030#1057#8249#1056#1112#1056#1105' '#1056#1109#1057#1027#1057#8218#1056#176#1057#8218#1056#1108 +
              #1056#176#1056#1112#1056#1105' '#1056#177#1056#181#1056#183' '#1057#1027#1056#181#1057#1026#1057#8218#1056#1105#1057#8222#1056#1105#1056#1108#1056#176#1057#8218#1056#1109#1056#1030)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 7.559060000000000000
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
        object Memo3: TfrxMemoView
          Left = 56.692950000000000000
          Width = 226.771800000000000000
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
          Left = 283.464750000000000000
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
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1108#1056#1105)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 351.496290000000000000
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
            #1056#8226#1056#1169'. '#1056#152#1056#183#1056#1112'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 419.527830000000000000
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
            #1056#8250#1056#1105#1057#8218#1057#1026#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 487.559370000000000000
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
            #1056#8217#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 555.590910000000000000
          Width = 143.622140000000000000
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
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        Condition = 'frdsTovarWithOutSertificat."CompanyName"'
        object Memo9: TfrxMemoView
          Left = 7.559060000000000000
          Width = 691.653990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frdsTovarWithOutSertificat."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 718.110700000000000000
        Condition = 'frdsTovarWithOutSertificat."VidName"'
        object Memo10: TfrxMemoView
          Left = 7.559060000000000000
          Width = 691.653990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frdsTovarWithOutSertificat."VidName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        DataSet = frdsTovarWithOutSertificat
        DataSetName = 'frdsTovarWithOutSertificat'
        RowCount = 0
        object Memo11: TfrxMemoView
          Left = 7.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdsTovarWithOutSertificat."TovarNo"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 56.692950000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdsTovarWithOutSertificat."NameTovar"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 283.464750000000000000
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
            '[frdsTovarWithOutSertificat."KolOst"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 351.496290000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frdsTovarWithOutSertificat."EdIzm"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 419.527830000000000000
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
            '[frdsTovarWithOutSertificat."Liters"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 487.559370000000000000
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
            '[frdsTovarWithOutSertificat."Weight"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 555.590910000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdsTovarWithOutSertificat."BarCode"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 268.346630000000000000
        Width = 718.110700000000000000
      end
      object GroupFooter2: TfrxGroupFooter
        Top = 291.023810000000000000
        Width = 718.110700000000000000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 351.496290000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Left = 56.692950000000000000
          Top = 3.779530000000022000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1109#1057#8218#1057#8225#1057#8216#1057#8218#1057#1107':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 283.464750000000000000
          Top = 3.779530000000022000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[COUNTTOVAR]')
          ParentFont = False
        end
      end
    end
  end
  object spNaklRMoreOneSotrud: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.NaklRMoreOneSotrud'
    Left = 384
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
    object spNaklRMoreOneSotrudNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spNaklRMoreOneSotrudName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spNaklRMoreOneSotrudAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spNaklRMoreOneSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spNaklRMoreOneSotrudSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object spNaklRMoreOneSotrudSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object spNaklRMoreOneSotrudNom: TIntegerField
      FieldName = 'Nom'
    end
    object spNaklRMoreOneSotrudDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spNaklRMoreOneSotrudDateOpl: TDateTimeField
      FieldName = 'DateOpl'
    end
    object spNaklRMoreOneSotrudSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Precision = 18
      Size = 2
    end
    object spNaklRMoreOneSotrudSummaAdd: TBCDField
      FieldName = 'SummaAdd'
      Precision = 18
      Size = 2
    end
    object spNaklRMoreOneSotrudSummaSub: TBCDField
      FieldName = 'SummaSub'
      Precision = 18
      Size = 2
    end
    object spNaklRMoreOneSotrudTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
    object spNaklRMoreOneSotrudSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object spNaklRMoreOneSotrudSrok: TFloatField
      FieldName = 'Srok'
    end
  end
  object dsNaklRMoreOneSotrud: TDataSource
    DataSet = spNaklRMoreOneSotrud
    Left = 384
    Top = 96
  end
  object frxReportNaklRMoreOneSotrud: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521807453700000000
    ReportOptions.LastChange = 38735.690888703710000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportNaklRMoreOneSotrudGetValue
    Left = 528
    Top = 80
    Datasets = <
      item
        DataSet = frdsNaklRMoreOneSotrud
        DataSetName = 'frdsNaklRMoreOneSotrud'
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
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 102.047310000000000000
          Top = 3.779530000000001000
          Width = 559.370440000000000000
          Height = 52.913420000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 109.606370000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Top = 3.779529999999994000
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
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 49.133890000000000000
          Top = 3.779529999999994000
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
        object Memo4: TfrxMemoView
          Left = 120.944960000000000000
          Top = 3.779529999999994000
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
            #1056#1118#1056#1105#1056#1111)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 158.740260000000000000
          Top = 3.779529999999994000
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
        object Memo6: TfrxMemoView
          Left = 238.110390000000000000
          Top = 3.779529999999994000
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
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 309.921460000000000000
          Top = 3.779529999999994000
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
            #1056#1118#1056#176#1057#1026#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 381.732530000000000000
          Top = 3.779529999999994000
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
            #1056#8216#1056#1109#1056#8470)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 449.764070000000000000
          Top = 3.779529999999994000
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
            #1056#1116#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 514.016080000000000000
          Top = 3.779529999999994000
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
            #1056#1119#1056#181#1057#1026#1056#181#1056#1030#1056#1109#1056#183)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 585.827150000000000000
          Top = 3.779529999999994000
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
            #1056#1119#1057#1026#1056#1109#1057#1027#1057#1026#1056#1109#1057#8225#1056#1108#1056#176)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 718.110700000000000000
        Condition = 'frdsNaklRMoreOneSotrud."Name"'
        object Memo12: TfrxMemoView
          Top = 3.779529999999994000
          Width = 668.976810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrud."Name"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 238.110390000000000000
        Width = 718.110700000000000000
        Condition = 'frdsNaklRMoreOneSotrud."Address"'
        object Memo13: TfrxMemoView
          Top = 3.779529999999994000
          Width = 668.976810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrud."Address"]')
          ParentFont = False
        end
      end
      object GroupHeader4: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 283.464750000000000000
        Width = 718.110700000000000000
        Condition = 'frdsNaklRMoreOneSotrud."SotrudName"'
        object Memo15: TfrxMemoView
          Top = 3.779530000000022000
          Width = 668.976810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrud."SotrudName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 328.819110000000000000
        Width = 718.110700000000000000
        DataSet = frdsNaklRMoreOneSotrud
        DataSetName = 'frdsNaklRMoreOneSotrud'
        RowCount = 0
        object Memo16: TfrxMemoView
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrud."Nom"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 49.133890000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrud."DateNakl"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 120.944960000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrud."TipName"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 158.740260000000000000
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
            '[frdsNaklRMoreOneSotrud."Summa"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 238.110390000000000000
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
            '[frdsNaklRMoreOneSotrud."SummaDolg"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 309.921460000000000000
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
            '[frdsNaklRMoreOneSotrud."SummaTara"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 381.732530000000000000
          Width = 68.031540000000010000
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
            '[frdsNaklRMoreOneSotrud."SummaBreak"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 449.764070000000000000
          Width = 64.252010000000000000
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
            '[frdsNaklRMoreOneSotrud."SummaSub"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 514.016080000000000000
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
            '[frdsNaklRMoreOneSotrud."SummaAdd"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 585.827150000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrud."Srok"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 370.393940000000000000
        Width = 718.110700000000000000
        object Memo45: TfrxMemoView
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1057#1027#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108#1057#1107':')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 158.740260000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 238.110390000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 309.921460000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 381.732530000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaBreak">,MasterData1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 449.764070000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaSub">,MasterData1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 514.016080000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaAdd">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 411.968770000000000000
        Width = 718.110700000000000000
        object Memo33: TfrxMemoView
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#181':')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 158.740260000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 238.110390000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 309.921460000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 381.732530000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaBreak">,MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 449.764070000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaSub">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 514.016080000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrud."SummaAdd">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupFooter4: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 453.543600000000000000
        Width = 718.110700000000000000
        object Memo40: TfrxMemoView
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026#1057#1107':')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 158.740260000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 238.110390000000000000
          Width = 71.811070000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 309.921460000000000000
          Width = 71.811070000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 381.732530000000000000
          Width = 68.031540000000010000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaBreak">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 449.764070000000000000
          Width = 64.252010000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaSub">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 514.016080000000000000
          Width = 71.811070000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaAdd">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 26.456710000000000000
        Top = 532.913730000000000000
        Width = 718.110700000000000000
        object Memo47: TfrxMemoView
          Top = 7.559060000000045000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 158.740260000000000000
          Top = 7.559060000000045000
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
            '[SUM(<frdsNaklRMoreOneSotrud."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 238.110390000000000000
          Top = 7.559060000000045000
          Width = 71.811070000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 309.921460000000000000
          Top = 7.559060000000045000
          Width = 71.811070000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 381.732530000000000000
          Top = 7.559060000000045000
          Width = 68.031540000000010000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaBreak">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 449.764070000000000000
          Top = 7.559060000000045000
          Width = 64.252010000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaSub">,MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 514.016080000000000000
          Top = 7.559060000000045000
          Width = 71.811070000000000000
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
            '[SUM(<frdsNaklRMoreOneSotrud."SummaAdd">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frdsNaklRMoreOneSotrud: TfrxDBDataset
    UserName = 'frdsNaklRMoreOneSotrud'
    CloseDataSource = False
    DataSource = dsNaklRMoreOneSotrud
    Left = 496
    Top = 24
  end
  object dsNaklRMoreOneSotrudSelectSotrud: TDataSource
    DataSet = spNaklRMoreOneSotrudSelectSotrud
    Left = 440
    Top = 232
  end
  object spNaklRMoreOneSotrudSelectSotrud: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.NaklRMoreOneSotrudSelectSotrud'
    Left = 408
    Top = 184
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
        DataType = ftString
        Name = '@Sotruds'
        ParamType = ptInput
        Value = '(0)'
      end>
    object IntegerField1: TIntegerField
      FieldName = 'NaklNo'
    end
    object StringField1: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object StringField2: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object StringField3: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object BCDField1: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object BCDField2: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object IntegerField2: TIntegerField
      FieldName = 'Nom'
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DateNakl'
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DateOpl'
    end
    object BCDField3: TBCDField
      FieldName = 'SummaBreak'
      Precision = 18
      Size = 2
    end
    object BCDField4: TBCDField
      FieldName = 'SummaAdd'
      Precision = 18
      Size = 2
    end
    object BCDField5: TBCDField
      FieldName = 'SummaSub'
      Precision = 18
      Size = 2
    end
    object StringField4: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
    object BCDField6: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object spNaklRMoreOneSotrudSelectSotrudSotrudFirst: TStringField
      FieldName = 'SotrudFirst'
      FixedChar = True
      Size = 30
    end
    object spNaklRMoreOneSotrudSelectSotrudSrok: TFloatField
      FieldName = 'Srok'
    end
  end
  object frdsNaklRMoreOneSotrudSelectSotrud: TfrxDBDataset
    UserName = 'frdsNaklRMoreOneSotrudSelectSotrud'
    CloseDataSource = False
    DataSource = dsNaklRMoreOneSotrudSelectSotrud
    Left = 536
    Top = 160
  end
  object frxReportNaklRMoreOneSotrudSelectSotrud: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521807453700000000
    ReportOptions.LastChange = 38755.623545358800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportNaklRMoreOneSotrudGetValue
    Left = 560
    Top = 216
    Datasets = <
      item
        DataSet = frdsNaklRMoreOneSotrudSelectSotrud
        DataSetName = 'frdsNaklRMoreOneSotrudSelectSotrud'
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
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 102.047310000000000000
          Top = 3.779530000000001000
          Width = 559.370440000000000000
          Height = 52.913420000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 109.606370000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Top = 3.779529999999994000
          Width = 52.465001186440700000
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
        object Memo3: TfrxMemoView
          Left = 52.465001186440700000
          Top = 3.779529999999994000
          Width = 76.679617118644110000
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
        object Memo4: TfrxMemoView
          Left = 129.144618305084800000
          Top = 3.779529999999994000
          Width = 40.357693220339000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 169.502311525423800000
          Top = 3.779529999999994000
          Width = 84.751155762711900000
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
        object Memo6: TfrxMemoView
          Left = 254.253467288135700000
          Top = 3.779529999999994000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 330.933084406779800000
          Top = 3.779529999999994000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 407.612701525423900000
          Top = 3.779529999999994000
          Width = 72.643847796610200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 480.256549322034100000
          Top = 3.779529999999994000
          Width = 68.608078474576310000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 548.864627796610400000
          Top = 3.779529999999994000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#181#1057#1026#1056#181#1056#1030#1056#1109#1056#183)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 625.544244915254500000
          Top = 3.779529999999994000
          Width = 88.786925084745800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1057#1027#1057#1026#1056#1109#1057#8225#1056#1108#1056#176)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 718.110700000000000000
        Condition = 'frdsNaklRMoreOneSotrudSelectSotrud."SotrudFirst"'
        object Memo12: TfrxMemoView
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrudSelectSotrud."SotrudFirst"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 234.330860000000000000
        Width = 718.110700000000000000
        Condition = 'frdsNaklRMoreOneSotrudSelectSotrud."Name"'
        object Memo13: TfrxMemoView
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrudSelectSotrud."Name"]')
          ParentFont = False
        end
      end
      object GroupHeader3: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 718.110700000000000000
        Condition = 'frdsNaklRMoreOneSotrudSelectSotrud."Address"'
        object Memo14: TfrxMemoView
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrudSelectSotrud."Address"]')
          ParentFont = False
        end
      end
      object GroupHeader4: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 317.480520000000000000
        Width = 718.110700000000000000
        Condition = 'frdsNaklRMoreOneSotrudSelectSotrud."SotrudName"'
        object Memo15: TfrxMemoView
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrudSelectSotrud."SotrudName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 359.055350000000000000
        Width = 718.110700000000000000
        DataSet = frdsNaklRMoreOneSotrudSelectSotrud
        DataSetName = 'frdsNaklRMoreOneSotrudSelectSotrud'
        RowCount = 0
        object Memo16: TfrxMemoView
          Width = 52.465001186440700000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrudSelectSotrud."Nom"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 52.465001186440700000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrudSelectSotrud."DateNakl"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 129.144618305084800000
          Width = 40.357693220339000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrudSelectSotrud."TipName"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 169.502311525423800000
          Width = 84.751155762711900000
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
            '[frdsNaklRMoreOneSotrudSelectSotrud."Summa"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 254.253467288135700000
          Width = 76.679617118644110000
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
            '[frdsNaklRMoreOneSotrudSelectSotrud."SummaDolg"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 330.933084406779800000
          Width = 76.679617118644110000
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
            '[frdsNaklRMoreOneSotrudSelectSotrud."SummaTara"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 407.612701525423900000
          Width = 72.643847796610200000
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
            '[frdsNaklRMoreOneSotrudSelectSotrud."SummaBreak"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 480.256549322034100000
          Width = 68.608078474576310000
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
            '[frdsNaklRMoreOneSotrudSelectSotrud."SummaSub"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 548.864627796610400000
          Width = 76.679617118644110000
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
            '[frdsNaklRMoreOneSotrudSelectSotrud."SummaAdd"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 625.544244915254500000
          Width = 88.786925084745800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frdsNaklRMoreOneSotrudSelectSotrud."Srok"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 400.630180000000000000
        Width = 718.110700000000000000
        object Memo26: TfrxMemoView
          Width = 169.502311525423800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1057#1027#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108#1057#1107':')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 169.502311525423800000
          Width = 84.751155762711900000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 254.253467288135700000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaDolg">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 330.933084406779800000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaTara">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 407.612701525423900000
          Width = 72.643847796610200000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaBreak">,MasterDat' +
              'a1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 480.256549322034100000
          Width = 68.608078474576310000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaSub">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 548.864627796610400000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaAdd">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 625.544244915254500000
          Width = 88.786925084745800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 442.205010000000000000
        Width = 718.110700000000000000
        object Memo33: TfrxMemoView
          Width = 169.502311525423800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#181':')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 169.502311525423800000
          Width = 84.751155762711900000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 254.253467288135700000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaDolg">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 330.933084406779800000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaTara">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 407.612701525423900000
          Width = 72.643847796610200000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaBreak">,MasterDat' +
              'a1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 480.256549322034100000
          Width = 68.608078474576310000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaSub">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 548.864627796610400000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaAdd">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 625.544244915254500000
          Width = 88.786925084745800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 483.779840000000000000
        Width = 718.110700000000000000
        object Memo40: TfrxMemoView
          Width = 169.502311525423800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026#1057#1107':')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 169.502311525423800000
          Width = 84.751155762711900000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 254.253467288135700000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaDolg">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 330.933084406779800000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaTara">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 407.612701525423900000
          Width = 72.643847796610200000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaBreak">,MasterDat' +
              'a1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 480.256549322034100000
          Width = 68.608078474576310000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaSub">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 548.864627796610400000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaAdd">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 625.544244915254500000
          Width = 88.786925084745800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
      object GroupFooter4: TfrxGroupFooter
        Height = 7.559060000000000000
        Top = 525.354670000000100000
        Width = 718.110700000000000000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 593.386210000000000000
        Width = 718.110700000000000000
        object Memo47: TfrxMemoView
          Width = 169.502311525423800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 169.502311525423800000
          Width = 84.751155762711900000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 254.253467288135700000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaDolg">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 330.933084406779800000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaTara">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 407.612701525423900000
          Width = 72.643847796610200000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaBreak">,MasterDat' +
              'a1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 480.256549322034100000
          Width = 68.608078474576310000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaSub">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 548.864627796610400000
          Width = 76.679617118644110000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frdsNaklRMoreOneSotrudSelectSotrud."SummaAdd">,MasterData1' +
              ')]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 625.544244915254500000
          Width = 88.786925084745800000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
    end
  end
  object spHistoryInfo: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.HistoryInfo'
    Left = 64
    Top = 280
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
    object spHistoryInfoNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 1
    end
    object spHistoryInfoDateDoc: TDateTimeField
      FieldName = 'DateDoc'
    end
    object spHistoryInfoSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 100
    end
    object spHistoryInfoDateTimeInsert: TDateTimeField
      FieldName = 'DateTimeInsert'
    end
    object spHistoryInfoUserName: TStringField
      FieldName = 'UserName'
      FixedChar = True
    end
    object spHistoryInfoTipDocName: TStringField
      FieldName = 'TipDocName'
      FixedChar = True
    end
    object spHistoryInfoTableName: TStringField
      FieldName = 'TableName'
      FixedChar = True
      Size = 30
    end
  end
  object dsHistoryInfo: TDataSource
    DataSet = spHistoryInfo
    Left = 112
    Top = 320
  end
  object frxReportHistoryInfo: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521807453700000000
    ReportOptions.LastChange = 38755.510667928240000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportHistoryInfoGetValue
    Left = 232
    Top = 312
    Datasets = <
      item
        DataSet = frdbdsHistoryInfo
        DataSetName = 'frdbdsHistoryInfo'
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
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 56.692950000000000000
          Width = 604.724800000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 90.708720000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 7.559060000000000000
          Top = 7.559060000000000000
          Width = 94.488250000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1105' '#1056#1030#1057#1026#1056#181#1056#1112#1057#1039' '#1056#1105#1056#183#1056#1112#1056#181#1056#1029#1056#181#1056#1029#1056#1105#1057#1039)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 102.047310000000000000
          Top = 7.559060000000000000
          Width = 253.228510000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057#8218)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 355.275820000000000000
          Top = 7.559060000000000000
          Width = 230.551330000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#8470#1057#1027#1057#8218#1056#1030#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 585.827150000000000000
          Top = 7.559060000000000000
          Width = 120.944960000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1034#1056#183#1056#1109#1056#1030#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 188.976500000000000000
        Width = 718.110700000000000000
        DataSet = frdbdsHistoryInfo
        DataSetName = 'frdbdsHistoryInfo'
        RowCount = 0
        Stretched = True
        object Memo6: TfrxMemoView
          Left = 7.559060000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdbdsHistoryInfo."DateTimeInsert"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 102.047310000000000000
          Width = 253.228510000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Document]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 355.275820000000000000
          Width = 230.551330000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdbdsHistoryInfo."Spravka"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 585.827150000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frdbdsHistoryInfo."UserName"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 264.567100000000000000
        Width = 718.110700000000000000
        object Memo10: TfrxMemoView
          Left = 7.559060000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1105#1056#183#1056#1112#1056#181#1056#1029#1056#181#1056#1029#1056#1105#1056#8470)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 355.275820000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CountRecord]')
          ParentFont = False
        end
      end
    end
  end
  object frdbdsHistoryInfo: TfrxDBDataset
    UserName = 'frdbdsHistoryInfo'
    CloseDataSource = False
    DataSource = dsHistoryInfo
    Left = 184
    Top = 272
  end
  object quSpisNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Tovar.NameTovar, Sum(Rashod.Kol) SumKol,'
      
        '       Sum(Rashod.Kol)*(100 - Tovar.MakeWeight)/100 SumKolAfterS' +
        'pis,'
      '       Sum(Rashod.Kol)*(Tovar.MakeWeight)/100 SumKolSpis,'
      '       Sum(Rashod.Kol)*(InfoParty.PriceIn) SumAll,'
      
        '       Sum(Rashod.Kol)*(Tovar.MakeWeight)/100*(InfoParty.PriceIn' +
        ') SumSpis,'
      
        '       Sum(Rashod.Kol)*(100 - Tovar.MakeWeight)/100*(InfoParty.P' +
        'riceIn) SumAfterSpis,'
      '       InfoParty.PriceIn'
      'FROM   Tovar, Rashod, InfoParty, NaklR'
      'WHERE  Tovar.TovarNo = Rashod.TovarNo and'
      '       Tovar.TovarNo = InfoParty.TovarNo and'
      '       Rashod.PartyNo = InfoParty.PartyNo and'
      '       NaklR.NaklNo = Rashod.NaklNo and'
      '       NaklR.DateNakl >= :DateBegin and'
      '       NaklR.DateNakl <= :DateEnd and'
      '       NaklR.VidNaklNo IN %_VidNakl and'
      '       NaklR.Buh IN %_Buh and'
      '       ISNULL(Tovar.MakeWeight,0)<>0'
      'GROUP BY Tovar.NameTovar, InfoParty.PriceIn, Tovar.MakeWeight'
      'ORDER BY Tovar.NameTovar'
      ''
      ''
      ''
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '_Buh'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 384
    Top = 320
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
    object quSpisNaklRNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quSpisNaklRSumKol: TBCDField
      FieldName = 'SumKol'
      Precision = 32
      Size = 3
    end
    object quSpisNaklRSumKolSpis: TBCDField
      FieldName = 'SumKolSpis'
      Precision = 32
      Size = 6
    end
    object quSpisNaklRSumAll: TBCDField
      FieldName = 'SumAll'
      Precision = 32
      Size = 6
    end
    object quSpisNaklRSumSpis: TBCDField
      FieldName = 'SumSpis'
      Precision = 32
      Size = 6
    end
    object quSpisNaklRPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 18
      Size = 6
    end
    object quSpisNaklRSumKolAfterSpis: TBCDField
      FieldName = 'SumKolAfterSpis'
      Precision = 32
      Size = 6
    end
    object quSpisNaklRSumAfterSpis: TBCDField
      FieldName = 'SumAfterSpis'
      Precision = 32
      Size = 6
    end
  end
  object frDBdsSpisNaklR: TfrxDBDataset
    UserName = 'frDBdsSpisNaklR'
    CloseDataSource = False
    DataSource = dsSpisNaklR
    Left = 496
    Top = 320
  end
  object frxReportSpisNaklR: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521807453700000000
    ReportOptions.LastChange = 38735.682099456020000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportSpisNaklRGetValue
    Left = 496
    Top = 368
    Datasets = <
      item
        DataSet = frDBdsSpisNaklR
        DataSetName = 'frDBdsSpisNaklR'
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
        Height = 45.354360000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo1: TfrxMemoView
          Left = 71.811070000000000000
          Top = 7.559059999999999000
          Width = 551.811380000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        Height = 56.692950000000010000
        Top = 86.929190000000000000
        Width = 718.009912533333500000
        object Memo2: TfrxMemoView
          Top = 7.559060000000003000
          Width = 192.756030000000000000
          Height = 49.133890000000000000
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
        object Memo3: TfrxMemoView
          Left = 192.756030000000000000
          Top = 7.559060000000003000
          Width = 71.811070000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1169#1056#1109' '
            #1057#1027#1056#1111#1056#1105#1057#1027#1056#176#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 264.567100000000000000
          Top = 7.559060000000003000
          Width = 71.811070000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1111#1056#1105#1057#1027#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 336.378170000000000000
          Top = 7.559060000000003000
          Width = 68.031540000000010000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1111#1056#1109#1057#1027#1056#187#1056#181
            #1057#1027#1056#1111#1056#1105#1057#1027#1056#176#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 404.409710000000000000
          Top = 7.559060000000003000
          Width = 64.252010000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#8230#1056#1109#1056#1169#1056#1029#1056#176#1057#1039' '#1057#8224#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 468.661720000000000000
          Top = 7.559060000000003000
          Width = 68.031540000000010000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1169#1056#1109' '#1057#1027#1056#1111#1056#1105#1057#1027#1056#176#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 536.693260000000000000
          Top = 7.559060000000003000
          Width = 68.031540000000010000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1057#1027#1056#1111#1056#1105#1057#1027#1056#176#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 604.724800000000000000
          Top = 7.559060000000003000
          Width = 71.811070000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1111#1056#1109#1057#1027#1056#187#1056#181' '#1057#1027#1056#1111#1056#1105#1057#1027#1056#176#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 718.009912533333500000
        DataSet = frDBdsSpisNaklR
        DataSetName = 'frDBdsSpisNaklR'
        RowCount = 0
        object Memo10: TfrxMemoView
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsSpisNaklR."NameTovar"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 192.756030000000000000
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
            '[frDBdsSpisNaklR."SumKol"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 264.567100000000000000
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
            '[frDBdsSpisNaklR."SumKolSpis"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 336.378170000000000000
          Width = 68.031540000000010000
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
            '[frDBdsSpisNaklR."SumKolAfterSpis"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 404.409710000000000000
          Width = 64.252010000000000000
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
            '[frDBdsSpisNaklR."PriceIn"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 468.661720000000000000
          Width = 68.031540000000010000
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
            '[frDBdsSpisNaklR."SumAll"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 536.693260000000000000
          Width = 68.031540000000010000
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
            '[frDBdsSpisNaklR."SumSpis"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 604.724800000000000000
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
            '[frDBdsSpisNaklR."SumAfterSpis"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 283.464750000000000000
        Width = 718.009912533333500000
        object Memo18: TfrxMemoView
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 192.756030000000000000
          Width = 71.811070000000000000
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
            '[SUM(<frDBdsSpisNaklR."SumKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 264.567100000000000000
          Width = 71.811070000000000000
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
            '[SUM(<frDBdsSpisNaklR."SumKolSpis">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 336.378170000000000000
          Width = 68.031540000000010000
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
            '[SUM(<frDBdsSpisNaklR."SumKolAfterSpis">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 404.409710000000000000
          Width = 64.252010000000000000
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
            '')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 468.661720000000000000
          Width = 68.031540000000010000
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
            '[SUM(<frDBdsSpisNaklR."SumAll">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 536.693260000000000000
          Width = 68.031540000000010000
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
            '[SUM(<frDBdsSpisNaklR."SumSpis">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 604.724800000000000000
          Width = 71.811070000000000000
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
            '[SUM(<frDBdsSpisNaklR."SumAfterSpis">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object dsSpisNaklR: TDataSource
    DataSet = quSpisNaklR
    Left = 384
    Top = 368
  end
end
