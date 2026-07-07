object fmOtchet8: TfmOtchet8
  Left = 196
  Top = 13
  Width = 604
  Height = 557
  Caption = #1063#1077#1082' '#1085#1072' '#1089#1082#1083#1072#1076'  '#1080' '#1087#1088'.'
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
    Top = 8
    Width = 241
    Height = 257
    Caption = #1063#1077#1082' '#1085#1072' '#1089#1082#1083#1072#1076
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 272
    Top = 8
    Width = 305
    Height = 257
    Caption = #1058#1072#1088#1085#1099#1077' '#1087#1088#1080#1093#1086#1076#1085#1099#1077' '#1087#1086' '#1093#1086#1076#1082#1072#1084' '
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 16
    Top = 272
    Width = 241
    Height = 249
    Caption = #1055#1088#1080#1093#1086#1076#1085#1099#1077' '#1085#1077' '#1080#1079' '#1079#1072#1082#1072#1079#1086#1074
    TabOrder = 2
  end
  object GroupBox4: TGroupBox
    Left = 272
    Top = 272
    Width = 305
    Height = 249
    Caption = #1058#1088#1077#1073#1086#1074#1072#1085#1080#1077' '#1085#1072' '#1087#1086#1075#1088#1091#1079#1082#1091
    TabOrder = 3
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Nom,NaklR.DateNakl,NaklR.Buh,NaklR.Summa,'
      
        '       Post.NameLong,Service.ServiceName,AddressPost.Address,Nak' +
        'lR.SummaDolg,'
      '       NaklR.SummaTara,NaklR.AddTaraAuto, Post.Name '
      'from NaklR join Post on (Post.PostNo=NaklR.PostNo)'
      
        '           join AddressPost on (AddressPost.AddressNo=NaklR.Addr' +
        'essNo) and (AddressPost.PostNo=NaklR.PostNo)'
      
        '           left outer join Service on (Service.ServiceNo=NaklR.S' +
        'erviceNo)'
      'where NaklNo=:NaklNo'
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
    Left = 104
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 40
    end
    object quNaklRServiceName: TStringField
      FieldName = 'ServiceName'
      FixedChar = True
      Size = 15
    end
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklRAddTaraAuto: TBooleanField
      FieldName = 'AddTaraAuto'
    end
    object quNaklRName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
  end
  object quRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select SUM(Rashod.Kol) Kol,Rashod.PriceOut,NameTovar,VidName,Tov' +
        'ar.EdIzm,'
      
        '       Company.CompanyName,KolPerPak,Rashod.TovarNo, Tara.NameTa' +
        'ra,'
      
        '       Tovar.BarCode, Tovar.Weight , InfoParty.ExpDate, Tovar.Vo' +
        'lume, ISNULL(dbo.GetPlaceDisl(Rashod.TovarNo),'#39#39') PlaceDisl'
      
        'from Rashod, Sklads,Tovar left outer join VidTov on (VidTov.VidN' +
        'o=Tovar.VidNo)'
      
        '                         left outer join Company on (Company.Com' +
        'panyNo=Tovar.CompanyNo),'
      
        '                  InfoParty left outer join Tara on (Tara.TaraNo' +
        '=InfoParty.TaraNo)'
      'where (NaklNo=:NaklNo) and'
      '      (InfoParty.PartyNo=Rashod.PartyNo) and'
      '      (InfoParty.TovarNo=Rashod.TovarNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Sklads.SkladNo=Rashod.SkladNo)'
      'group by Rashod.PriceOut,NameTovar,VidName,Tovar.EdIzm,'
      
        '       Company.CompanyName,KolPerPak,VidTov.Podval,Rashod.TovarN' +
        'o,'
      
        '       Tovar.BarCode, Tovar.Weight,NameTara, InfoParty.ExpDate, ' +
        'Tovar.Volume'
      'order by PlaceDisl,Company.CompanyName,NameTovar,NameTara'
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
    Left = 36
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end>
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      Size = 5
    end
    object quRashodIsTara: TBooleanField
      FieldKind = fkCalculated
      FieldName = 'IsTara'
      Calculated = True
    end
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quRashodCompanyName: TStringField
      FieldName = 'CompanyName'
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      DisplayFormat = '0.00####'
      Precision = 18
      Size = 6
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quRashodBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashodWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object quRashodNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodExpDate: TDateTimeField
      FieldName = 'ExpDate'
    end
    object quRashodVolume: TFloatField
      FieldName = 'Volume'
    end
    object quRashodPlaceDisl: TStringField
      FieldName = 'PlaceDisl'
      FixedChar = True
      Size = 30
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 182
    Top = 193
  end
  object quRashodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Kol,Price,NameTara, 1 GR'
      'FROM'
      
        '(select RashodTara.Kol, CONVERT(NUMERIC(18,2),RashodTara.Price) ' +
        'Price,Tara.NameTara'
      'from RashodTara,Tara'
      'where (NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo)'
      'UNION ALL'
      
        'SELECT RashodTara.Kol Kol,  CONVERT(NUMERIC(18,2),RashodTara.Pri' +
        'ce) Price,Tara.NameTara'
      'FROM RashodTara, Tara, DocToDoc'
      'WHERE DocToDoc.DocMNo=:NaklNo           AND'
      '      DocToDoc.DocDNo<>:NaklNo          AND'
      '      DocToDoc.TipDocMNo = 2            AND'
      '      DocToDoc.TipDocDNo = 2            AND'
      '      RashodTara.NaklNo=DocToDoc.DocDNo AND'
      '      RashodTara.TaraNo=Tara.TaraNo'
      'GROUP BY Tara.NameTara , RashodTara.Kol, RashodTara.Price'
      ') as ddd'
      'order by NameTara'
      ''
      ' '
      ' ')
    Left = 184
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
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTaraKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTaraPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 2
    end
    object quRashodTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodTaraGR: TIntegerField
      FieldName = 'GR'
    end
  end
  object frxReportCheck: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.496519363400000000
    ReportOptions.LastChange = 41617.720458773150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportCheckGetValue
    Left = 48
    Top = 208
    Datasets = <
      item
        DataSet = frDBdsRashod
        DataSetName = 'frDBdsRashod'
      end
      item
        DataSet = frDBdsRashodTara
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
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 124.724490000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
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
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034':')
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
            '[frxDBNaklR."Name"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 170.078850000000000000
          Top = 83.149660000000000000
          Width = 548.031849999999900000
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
        Width = 755.906000000000000000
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
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1057#1027#1057#8218#1056#1109)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 120.944960000000000000
          Width = 279.685220000000000000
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
          Left = 400.630180000000000000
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
          Left = 476.220780000000000000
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
            #1056#8226#1056#1169#1056#181#1056#1029#1056#1105#1057#8224)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 529.134199999999900000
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
            #1056#1032#1056#1111#1056#176#1056#1108#1056#1109#1056#1030#1056#1109#1056#1108)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 597.165740000000000000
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
          Left = 691.653990000000000000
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
            #1056#1038#1057#1026#1056#1109#1056#1108)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        DataSet = frDBdsRashod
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
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBdsRashod."PlaceDisl"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 120.944960000000000000
          Width = 279.685220000000000000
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
          Left = 400.630180000000000000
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
          Left = 476.220780000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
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
        object Memo33: TfrxMemoView
          Left = 529.134200000000000000
          Width = 68.031540000000010000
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
            '[KolPak]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 597.165740000000000000
          Width = 94.488249999999990000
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
          Left = 691.653990000000000000
          Width = 64.252010000000000000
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
      object ReportSummary1: TfrxReportSummary
        Height = 219.212740000000000000
        Top = 325.039580000000000000
        Width = 755.906000000000000000
        object Memo38: TfrxMemoView
          Left = 294.803340000000000000
          Top = 15.118119999999980000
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
          Top = 60.472480000000010000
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
          Top = 15.118119999999980000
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
          Top = 60.472480000000010000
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
          Top = 15.118119999999980000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
        end
        object Memo45: TfrxMemoView
          Left = 604.724800000000000000
          Top = 15.118119999999980000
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
          Left = 612.283860000000000000
          Top = 75.590600000000000000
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
          Top = 98.267780000000010000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1057#1026#1056#181#1057#8364#1056#1105#1056#187' ___________________')
        end
        object Memo48: TfrxMemoView
          Left = 332.598640000000000000
          Top = 98.267780000000010000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#1029#1057#1039#1056#187' '#1056#1108' '#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#181' ___________________')
        end
        object Memo49: TfrxMemoView
          Left = 15.118120000000000000
          Top = 139.842610000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1038#1056#1169#1056#176#1056#187' ___________________')
        end
        object Memo50: TfrxMemoView
          Left = 332.598640000000000000
          Top = 139.842610000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#1029#1057#1039#1056#187' ___________________')
        end
        object Memo58: TfrxMemoView
          Left = 551.811380000000000000
          Top = 41.574830000000020000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1115#1056#177#1057#1033#1056#181#1056#1112)
        end
        object Memo59: TfrxMemoView
          Left = 604.724800000000000000
          Top = 41.574830000000020000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[AllVolume]')
          ParentFont = False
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
        Height = 68.031540000000010000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        Condition = 'frDBdsRashodTara."GR"'
        object Memo51: TfrxMemoView
          Left = 56.692950000000000000
          Top = 7.559059999999999000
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
          Top = 49.133889999999990000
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
          Top = 49.133889999999990000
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
          Top = 49.133889999999990000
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
        DataSet = frDBdsRashodTara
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
  object frDBdsRashod: TfrxDBDataset
    UserName = 'frDBdsRashod'
    CloseDataSource = False
    DataSource = dsRashod
    Left = 40
    Top = 136
  end
  object frDBdsRashodTara: TfrxDBDataset
    UserName = 'frDBdsRashodTara'
    CloseDataSource = False
    DataSource = dsRashodTara
    Left = 184
    Top = 136
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 40
    Top = 80
  end
  object dsRashodTara: TDataSource
    DataSet = quRashodTara
    Left = 184
    Top = 80
  end
  object quPrihodTaraOnHodki: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Cars.CarName, Expeditors.ExpeditorName, HodkaM.HodkaNo,'
      '       HodkaM.Nom, HodkaM.DateHodka, Sum(PrihodTara.Kol) SumKol,'
      '       Sum(PrihodTara.Kol*PrihodTara.Price) Summa,'
      '       Tara.NameTara, SkladsTara.NameOtdel'
      
        'FROM Cars, Expeditors, HodkaM,SkladsTara, NaklP, PrihodTara, Doc' +
        'ToDoc, Tara'
      'WHERE DocToDoc.DocMNo = HodkaM.HodkaNo and'
      '      DocToDoc.DocDNo = NaklP.NaklNo and'
      '      DocToDoc.TipDocMNo = 8 and'
      '      DocToDoc.TipDocDNo = 1 and'
      '      Cars.CarNo = HodkaM.CarNo and'
      '      Expeditors.ExpeditorNo = HodkaM.ExpeditorNo and'
      '      NaklP.OtdelNoTara =  SkladsTara.OtdelNo and'
      '      NaklP.NaklNo =  PrihodTara.NaklNo and'
      '      PrihodTara.TaraNo = Tara.TaraNo and'
      '      NaklP.DateNakl >= :DateBegin and'
      '      NaklP.DateNakl <= :DateEnd'
      'GROUP BY Cars.CarName, Expeditors.ExpeditorName, HodkaM.HodkaNo,'
      
        '         HodkaM.Nom, HodkaM.DateHodka, Tara.NameTara, SkladsTara' +
        '.NameOtdel'
      ''
      ''
      ''
      ' '
      ' '
      ' ')
    Macros = <>
    Left = 336
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'DateBegin'
        ParamType = ptInputOutput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quPrihodTaraOnHodkiCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object quPrihodTaraOnHodkiExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object quPrihodTaraOnHodkiHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
    end
    object quPrihodTaraOnHodkiNom: TIntegerField
      FieldName = 'Nom'
    end
    object quPrihodTaraOnHodkiDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object quPrihodTaraOnHodkiNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quPrihodTaraOnHodkiNameOtdel: TStringField
      FieldName = 'NameOtdel'
      FixedChar = True
    end
    object quPrihodTaraOnHodkiSumKol: TBCDField
      FieldName = 'SumKol'
      Precision = 32
      Size = 3
    end
    object quPrihodTaraOnHodkiSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object frxReportPrihodTaraOnHodki: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.496519363400000000
    ReportOptions.LastChange = 38743.509228587970000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportPrihodTaraOnHodkiGetValue
    Left = 344
    Top = 136
    Datasets = <
      item
        DataSet = frDBdsPrihodTaraOnHodki
        DataSetName = 'frDBdsPrihodTaraOnHodki'
      end
      item
        DataSet = frDBdsPrihodOnSklads
        DataSetName = 'frDBdsPrihodOnSklads'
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
        '616,06339')
      object ReportTitle1: TfrxReportTitle
        Height = 64.252010000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779530000000001000
          Width = 457.323130000000000000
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
        Height = 18.897650000000000000
        Top = 105.826840000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Width = 347.716760000000000000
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
        object Memo3: TfrxMemoView
          Left = 359.055350000000000000
          Width = 128.504020000000000000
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
        object Memo4: TfrxMemoView
          Left = 487.559370000000000000
          Width = 128.504020000000000000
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
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 718.110700000000000000
        Condition = 'frDBdsPrihodTaraOnHodki."HodkaNo"'
        object Memo5: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779529999999994000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1168#1056#1109#1056#1169#1056#1108#1056#176' '#1074#8222#8211)
        end
        object Memo6: TfrxMemoView
          Left = 71.811070000000000000
          Top = 3.779529999999994000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsPrihodTaraOnHodki."Nom"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 120.944960000000000000
          Top = 3.779529999999994000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1109#1057#8218)
        end
        object Memo8: TfrxMemoView
          Left = 139.842610000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frDBdsPrihodTaraOnHodki."DateHodka"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 222.992270000000000000
          Top = 3.779529999999994000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frDBdsPrihodTaraOnHodki."CarName"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 419.527830000000000000
          Top = 3.779529999999994000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frDBdsPrihodTaraOnHodki."ExpeditorName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 230.551330000000000000
        Width = 718.110700000000000000
        Condition = 'frDBdsPrihodTaraOnHodki."NameOtdel"'
        object Memo11: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779529999999994000
          Width = 604.724800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frDBdsPrihodTaraOnHodki."NameOtdel"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 718.110700000000000000
        DataSet = frDBdsPrihodTaraOnHodki
        DataSetName = 'frDBdsPrihodTaraOnHodki'
        RowCount = 0
        object Memo12: TfrxMemoView
          Left = 11.338590000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsPrihodTaraOnHodki."NameTara"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 359.055350000000000000
          Width = 128.504020000000000000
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
            '[frDBdsPrihodTaraOnHodki."SumKol"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 487.559370000000000000
          Width = 128.504020000000000000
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
            '[frDBdsPrihodTaraOnHodki."Summa"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 317.480520000000000000
        Width = 718.110700000000000000
        object Memo15: TfrxMemoView
          Left = 11.338590000000000000
          Width = 347.716760000000000000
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
        object Memo16: TfrxMemoView
          Left = 359.055350000000000000
          Width = 128.504020000000000000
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
            '[SUM(<frDBdsPrihodTaraOnHodki."SumKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 487.559370000000000000
          Width = 128.504020000000000000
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
            '[SUM(<frDBdsPrihodTaraOnHodki."Summa">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 359.055350000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Left = 11.338590000000000000
          Width = 347.716760000000000000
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
        object Memo19: TfrxMemoView
          Left = 359.055350000000000000
          Width = 128.504020000000000000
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
            '[SUM(<frDBdsPrihodTaraOnHodki."SumKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 487.559370000000000000
          Width = 128.504020000000000000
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
            '[SUM(<frDBdsPrihodTaraOnHodki."Summa">,MasterData1)]')
          ParentFont = False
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
      object ReportTitle2: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo21: TfrxMemoView
          Left = 22.677180000000000000
          Top = 3.779530000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1105' '#1056#1111#1056#1109' '#1057#1027#1056#1108#1056#187#1056#176#1056#1169#1056#176#1056#1112)
          ParentFont = False
        end
      end
      object GroupHeader3: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 102.047310000000000000
        Width = 718.110700000000000000
        Condition = 'frDBdsPrihodOnSklads."NameOtdel"'
        object Memo22: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779529999999990000
          Width = 604.724800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frDBdsPrihodOnSklads."NameOtdel"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 718.110700000000000000
        DataSet = frDBdsPrihodOnSklads
        DataSetName = 'frDBdsPrihodOnSklads'
        RowCount = 0
        object Memo23: TfrxMemoView
          Left = 11.338590000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsPrihodOnSklads."NameTara"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 359.055350000000000000
          Width = 128.504020000000000000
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
            '[frDBdsPrihodOnSklads."SumKol"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 487.559370000000000000
          Width = 128.504020000000000000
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
            '[frDBdsPrihodOnSklads."Summa"]')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 188.976500000000000000
        Width = 718.110700000000000000
        object Memo26: TfrxMemoView
          Left = 11.338590000000000000
          Width = 347.716760000000000000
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
        object Memo27: TfrxMemoView
          Left = 359.055350000000000000
          Width = 128.504020000000000000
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
            '[SUM(<frDBdsPrihodOnSklads."SumKol">,MasterData2)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 487.559370000000000000
          Width = 128.504020000000000000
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
            '[SUM(<frDBdsPrihodOnSklads."Summa">,MasterData2)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 268.346630000000000000
        Width = 718.110700000000000000
        object Memo29: TfrxMemoView
          Left = 11.338590000000000000
          Width = 347.716760000000000000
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
        object Memo30: TfrxMemoView
          Left = 359.055350000000000000
          Width = 128.504020000000000000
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
            '[SUM(<frDBdsPrihodOnSklads."SumKol">,MasterData2)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 487.559370000000000000
          Width = 128.504020000000000000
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
            '[SUM(<frDBdsPrihodOnSklads."Summa">,MasterData2)]')
          ParentFont = False
        end
      end
    end
  end
  object frDBdsPrihodTaraOnHodki: TfrxDBDataset
    UserName = 'frDBdsPrihodTaraOnHodki'
    CloseDataSource = False
    DataSource = dsPrihodTaraOnHodki
    Left = 464
    Top = 96
  end
  object dsPrihodTaraOnHodki: TDataSource
    DataSet = quPrihodTaraOnHodki
    Left = 456
    Top = 32
  end
  object quPrihodOnSklads: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Sum(PrihodTara.Kol) SumKol,'
      '       Sum(PrihodTara.Kol*PrihodTara.Price) Summa,'
      '       Tara.NameTara, SkladsTara.NameOtdel'
      
        'FROM Cars, Expeditors, HodkaM,SkladsTara, NaklP, PrihodTara, Doc' +
        'ToDoc, Tara'
      'WHERE DocToDoc.DocMNo = HodkaM.HodkaNo and'
      '      DocToDoc.DocDNo = NaklP.NaklNo and'
      '      DocToDoc.TipDocMNo = 8 and'
      '      DocToDoc.TipDocDNo = 1 and'
      '      Cars.CarNo = HodkaM.CarNo and'
      '      Expeditors.ExpeditorNo = HodkaM.ExpeditorNo and'
      '      NaklP.OtdelNoTara =  SkladsTara.OtdelNo and'
      '      NaklP.NaklNo =  PrihodTara.NaklNo and'
      '      PrihodTara.TaraNo = Tara.TaraNo and'
      '      NaklP.DateNakl >= :DateBegin and'
      '      NaklP.DateNakl <= :DateEnd'
      'GROUP BY Tara.NameTara, SkladsTara.NameOtdel'
      ''
      ''
      ''
      ' '
      ' '
      ' '
      ' ')
    Macros = <>
    Left = 336
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'DateBegin'
        ParamType = ptInputOutput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quPrihodOnSkladsSumKol: TBCDField
      FieldName = 'SumKol'
      Precision = 32
      Size = 3
    end
    object quPrihodOnSkladsSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quPrihodOnSkladsNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quPrihodOnSkladsNameOtdel: TStringField
      FieldName = 'NameOtdel'
      FixedChar = True
    end
  end
  object frDBdsPrihodOnSklads: TfrxDBDataset
    UserName = 'frDBdsPrihodOnSklads'
    CloseDataSource = False
    DataSource = dsPrihodOnSklads
    Left = 472
    Top = 168
  end
  object dsPrihodOnSklads: TDataSource
    DataSet = quPrihodOnSklads
    Left = 400
    Top = 208
  end
  object quNaklPNotDemand: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT NaklP.NaklNo, NaklP.Nom, NaklP.DateNakl, NaklP.Summa,'
      '       NaklP.DateInsert, Users.UserName, Post.Name'
      
        'FROM   NaklP left outer join Post on (NaklP.PostNo = Post.PostNo' +
        ')'
      
        '             left outer join Users on (NaklP.UserNo=Users.UserNo' +
        ')'
      'WHERE NaklP.DateNakl >= :DateBegin and'
      '      NaklP.DateNakl <= :DateEnd   and'
      '      VidNaklNo in (1,4)    and'
      '      Summa > 0 and'
      '      NaklP.NaklNo not in (select NaklPNo from DemandM)  and'
      '%_Where'
      'ORDER BY %_OrderBy'
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'NaklP.DateNakl'
      end>
    Left = 64
    Top = 301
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
    object quNaklPNotDemandNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklPNotDemandNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklPNotDemandDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklPNotDemandSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklPNotDemandDateInsert: TDateTimeField
      FieldName = 'DateInsert'
    end
    object quNaklPNotDemandUserName: TStringField
      FieldName = 'UserName'
      FixedChar = True
    end
    object quNaklPNotDemandName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
  end
  object dsNaklPNotDemand: TDataSource
    DataSet = quNaklPNotDemand
    Left = 144
    Top = 336
  end
  object frDBdsNaklPNotDemand: TfrxDBDataset
    UserName = 'frDBdsNaklPNotDemand'
    CloseDataSource = False
    DataSource = dsNaklPNotDemand
    Left = 72
    Top = 368
  end
  object frxReportNaklPNotDemand: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.496519363420000000
    ReportOptions.LastChange = 38736.419964328700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportNaklPNotDemandGetValue
    Left = 152
    Top = 408
    Datasets = <
      item
        DataSet = frDBdsNaklPNotDemand
        DataSetName = 'frDBdsNaklPNotDemand'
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
          Width = 593.386210000000000000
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
        Top = 86.929190000000000000
        Width = 718.009912533333500000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 45.354360000000000000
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
        object Memo3: TfrxMemoView
          Left = 49.133890000000000000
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
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 147.401670000000000000
          Width = 215.433210000000000000
          Height = 37.795300000000000000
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
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 362.834880000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 461.102660000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1057#1039' '#1056#1030#1056#1030#1056#181#1056#1169#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 461.102660000000000000
          Top = 18.897650000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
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
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 574.488560000000000000
          Top = 18.897650000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1105' '#1056#1030#1057#1026#1056#181#1056#1112#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 718.009912533333500000
        DataSet = frDBdsNaklPNotDemand
        DataSetName = 'frDBdsNaklPNotDemand'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsNaklPNotDemand."Nom"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 49.133890000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsNaklPNotDemand."DateNakl"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 147.401670000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsNaklPNotDemand."Name"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 362.834880000000000000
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
            '[frDBdsNaklPNotDemand."Summa"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 461.102660000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsNaklPNotDemand."UserName"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 574.488560000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsNaklPNotDemand."DateInsert"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 264.567100000000000000
        Width = 718.009912533333500000
        object Memo15: TfrxMemoView
          Left = 15.118120000000000000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109':   [CountNakl]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 309.921460000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176':  [SUM(<frDBdsNaklPNotDemand."Summa">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBNaklR: TfrxDBDataset
    UserName = 'frxDBNaklR'
    CloseDataSource = False
    DataSet = quNaklR
    Left = 112
    Top = 120
  end
  object quRashodLoad: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Sum(Kol) Kol,Tovar.NameTovar,Company.CompanyName,Rashod.T' +
        'ovarNo,'
      
        '          Tovar.KolPerPak,VidTov.VidName, Tovar.Weight, Tovar.Vo' +
        'lume,Tovar.BarCode, Tara.NameTara,'
      '          ISNULL(dbo.GetPlaceDisl(Rashod.TovarNo),'#39#39') PlaceDisl'
      
        'from Rashod,Tovar left outer join VidTov on (VidTov.VidNo=Tovar.' +
        'VidNo)'
      
        '                  left outer join Company on (Company.CompanyNo=' +
        'Tovar.CompanyNo),     Sklads,'
      
        '                  InfoParty left outer join Tara on (Tara.TaraNo' +
        '=InfoParty.TaraNo)'
      'where (Tovar.TovarNo=Rashod.TovarNo)  and'
      '      (InfoParty.PartyNo=Rashod.PartyNo) and'
      '      (InfoParty.TovarNo=Rashod.TovarNo) and'
      '      (Rashod.SkladNo=Sklads.SkladNo) and'
      '      (NaklNo In %_Nakl)  and'
      '      (%_PlaceDisl)'
      
        'group by VidName,CompanyName,NameTovar,KolPerPak,Rashod.TovarNo,' +
        'Tovar.Weight,Tovar.Volume,Tovar.BarCode,NameTara'
      'order by PlaceDisl,CompanyName,NameTovar,NameTara'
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
    Macros = <
      item
        DataType = ftString
        Name = '_Nakl'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = '_PlaceDisl'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 296
    Top = 304
    object quRashodLoadKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodLoadNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodLoadCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quRashodLoadTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodLoadKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quRashodLoadVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quRashodLoadWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object quRashodLoadPlaceDisl: TStringField
      FieldName = 'PlaceDisl'
      FixedChar = True
      Size = 30
    end
    object quRashodLoadVolume: TFloatField
      FieldName = 'Volume'
    end
    object quRashodLoadBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashodLoadNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object quNaklRSummaLoad: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Nom,DateNakl,Summa,Post.Name,AddressPost.Address'
      'from NaklR join Post on (Post.PostNo=NaklR.PostNo)'
      
        '           join AddressPost on (AddressPost.AddressNo=NaklR.Addr' +
        'essNo) and (AddressPost.PostNo=NaklR.PostNo) '
      'where (NaklNo in %_NaklNo)'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_NaklNo'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 496
    Top = 304
    object quNaklRSummaLoadNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRSummaLoadDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRSummaLoadSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaLoadName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRSummaLoadAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
  end
  object dsRashodLoad: TDataSource
    DataSet = quRashodLoad
    Left = 296
    Top = 360
  end
  object dsRashodTaraLoad: TDataSource
    DataSet = quRashodTaraLoad
    Left = 384
    Top = 360
  end
  object frxDBRashodLoad: TfrxDBDataset
    UserName = 'frxDBRashodLoad'
    CloseDataSource = False
    DataSource = dsRashodLoad
    Left = 304
    Top = 424
  end
  object frxDBRashodTaraLoad: TfrxDBDataset
    UserName = 'frxDBRashodTaraLoad'
    CloseDataSource = False
    DataSource = dsRashodTaraLoad
    Left = 408
    Top = 424
  end
  object frxReportLoad: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 41613.753072719900000000
    ReportOptions.LastChange = 41617.722348912040000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportLoadGetValue
    Left = 496
    Top = 440
    Datasets = <
      item
        DataSet = frxDBRashodLoad
        DataSetName = 'frxDBRashodLoad'
      end
      item
        DataSet = frxDBRashodTaraLoad
        DataSetName = 'frxDBRashodTaraLoad'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 45.354360000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Top = 15.118120000000000000
          Width = 755.905999999999900000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1057#1026#1056#181#1056#177#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1056#1029#1056#176' '#1056#1111#1056#1109#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1057#1107)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 612.283860000000000000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[CurrentDateTime]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1057#8230':  [CountNakl] '#1057#8364#1057#8218)
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 166.299320000000000000
        Width = 755.906000000000000000
        DataSet = frxDBRashodLoad
        DataSetName = 'frxDBRashodLoad'
        RowCount = 0
        Stretched = True
        object Memo1: TfrxMemoView
          Left = 113.385900000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[TovarTara]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 37.795300000000000000
          Width = 75.590599999999990000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBRashodLoad
          DataSetName = 'frxDBRashodLoad'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashodLoad."PlaceDisl"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'TovarNo'
          DataSet = frxDBRashodLoad
          DataSetName = 'frxDBRashodLoad'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodLoad."TovarNo"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 400.630180000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'CompanyName'
          DataSet = frxDBRashodLoad
          DataSetName = 'frxDBRashodLoad'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodLoad."CompanyName"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo11: TfrxMemoView
          Left = 521.575140000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'Kol'
          DataSet = frxDBRashodLoad
          DataSetName = 'frxDBRashodLoad'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodLoad."Kol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 593.386210000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBRashodLoad
          DataSetName = 'frxDBRashodLoad'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KolPak] ')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 665.197280000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'BarCode'
          DataSet = frxDBRashodLoad
          DataSetName = 'frxDBRashodLoad'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashodLoad."BarCode"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 86.929190000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 113.385900000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 37.795300000000000000
          Width = 75.590599999999990000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1057#1027#1057#8218#1056#1109)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 400.630180000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 521.575140000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 593.386210000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1032#1056#1111#1056#176#1056#1108#1056#1109#1056#1030#1056#1109#1056#1108)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 665.197280000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1025#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169)
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 49.133890000000000000
        Top = 245.669450000000000000
        Width = 755.906000000000000000
        object Memo17: TfrxMemoView
          Left = 582.047620000000100000
          Top = 11.338589999999980000
          Width = 83.149660000000000000
          Height = 37.795300000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -20
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[AllKolPak]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 366.614410000000000000
          Top = 11.338589999999980000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllWeight]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 366.614410000000000000
          Top = 30.236239999999980000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllVolume]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 464.882190000000000000
          Top = 11.338589999999980000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1108#1056#1110)
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 464.882190000000000000
          Top = 30.236239999999980000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1112' '#1056#1108#1057#1107#1056#177'.')
          ParentFont = False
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
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 90.708720000000000000
        Width = 718.110700000000000000
        DataSet = frxDBRashodTaraLoad
        DataSetName = 'frxDBRashodTaraLoad'
        RowCount = 0
        object Memo22: TfrxMemoView
          Left = 37.795300000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodTaraLoad."NameTara"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 188.976500000000000000
          Width = 75.590599999999990000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodTaraLoad."Kol"]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo24: TfrxMemoView
          Left = 37.795300000000000000
          Top = 7.559059999999999000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#176' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#1112)
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 37.795300000000000000
          Top = 30.236240000000000000
          Width = 151.181200000000000000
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
        object Memo26: TfrxMemoView
          Left = 188.976500000000000000
          Top = 30.236240000000000000
          Width = 75.590599999999990000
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
        object Memo28: TfrxMemoView
          Left = 188.976500000000000000
          Top = 7.559059999999999000
          Width = 230.551330000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '('#1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1057#8230': [CountNakl] '#1057#8364#1057#8218')')
        end
      end
    end
  end
  object quRashodTaraLoad: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 384
    Top = 304
  end
end
