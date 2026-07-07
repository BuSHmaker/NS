object fmNewPrice: TfmNewPrice
  Left = 253
  Top = 227
  Width = 577
  Height = 272
  Caption = 'fmNewPrice'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object quOstatok: TRxQuery
    DatabaseName = 'Base'
    Filter = 'Kol>0 '
    SQL.Strings = (
      
        'select Tovar.TovarNo,Tovar.NameTovar,VidTov.VidName,Company.Comp' +
        'anyName,'
      '       Company.OrderColn,Tovar.KolPerPak,'
      
        '       Tovar.Price0 ,Tovar.Price1,Tovar.Price2,Tovar.Price3,Tova' +
        'r.Price4,'
      '       Tovar.Price5,Tovar.Price6,Tovar.Price7,Tovar.Price8,'
      
        '       Tovar.Price9,Tovar.Price10,Tovar.Price11,Tovar.Price12,To' +
        'var.Price13,Tovar.Price14,Tovar.Price15,Tovar.Price16,'
      
        '       SUM(Ostatok.Kol) Kol,CONVERT(SmallInt,Company.IsBrand) Is' +
        'Brand,VidTov.OrderColn,'
      '       %FieldGroup FieldGroup,%FieldGroup2 FieldGroup2,'
      '       Tovar.TimeLife,Tovar.CompanyNo,Tovar.BarCode,Tovar.OldPoz'
      'from Tovar left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)'
      
        '           left outer join Company on (Tovar.CompanyNo=Company.C' +
        'ompanyNo)'
      
        '           left outer join Ostatok on (Ostatok.TovarNo=Tovar.Tov' +
        'arNo and Ostatok.SkladNo in (select SkladNo from Sklads where Pr' +
        'iority>0) )'
      'where (VidTov.PrintToPrice=1)         and'
      '      (%_whereVid)                    and'
      '      (%_whereCompany)          and'
      '      (%_NotBuy)                       and'
      '      (%_WithOldTovar)'
      
        'group by Tovar.TovarNo,Tovar.NameTovar,VidTov.VidName,Company.Co' +
        'mpanyName,'
      '       Company.OrderColn,Tovar.KolPerPak,'
      
        '       Tovar.Price0,Tovar.Price1,Tovar.Price2,Tovar.Price3,Tovar' +
        '.Price4,Tovar.Price5,Tovar.Price6,Tovar.Price7,Tovar.Price8,'
      
        '       Tovar.Price9,Tovar.Price10,Tovar.Price11,Tovar.Price12,To' +
        'var.Price13,Tovar.Price14,Tovar.Price15,Tovar.Price16,'
      
        '       CONVERT(SmallInt,Company.IsBrand),VidTov.OrderColn,Tovar.' +
        'CompanyNo,'
      
        '       %FieldGroup ,%FieldGroup2,Tovar.TimeLife,Tovar.BarCode,To' +
        'var.KolHold,Tovar.OldPoz'
      'order by %_order'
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
        Name = 'FieldGroup'
        ParamType = ptInput
        Value = 'CompanyName'
      end
      item
        DataType = ftString
        Name = 'FieldGroup2'
        ParamType = ptInput
        Value = 'VidName'
      end
      item
        DataType = ftString
        Name = '_whereVid'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_whereCompany'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_NotBuy'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_WithOldTovar'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'VidName,CompanyName,NameTovar'
      end>
    Left = 56
    Top = 8
    object quOstatokNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 30
    end
    object quOstatokVidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quOstatokCompanyName: TStringField
      FieldName = 'CompanyName'
    end
    object quOstatokTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quOstatokFieldGroup: TStringField
      FieldName = 'FieldGroup'
    end
    object quOstatokFieldGroup2: TStringField
      FieldName = 'FieldGroup2'
      Size = 30
    end
    object quOstatokOrderColn: TSmallintField
      FieldName = 'OrderColn'
    end
    object quOstatokPrice1: TBCDField
      FieldName = 'Price1'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice2: TBCDField
      FieldName = 'Price2'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice3: TBCDField
      FieldName = 'Price3'
      Precision = 18
      Size = 2
    end
    object quOstatokPrice4: TBCDField
      FieldName = 'Price4'
      Precision = 18
      Size = 2
    end
    object quOstatokIsBrand: TSmallintField
      FieldName = 'IsBrand'
    end
    object quOstatokPrice0: TBCDField
      FieldName = 'Price0'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice5: TBCDField
      FieldName = 'Price5'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice6: TBCDField
      FieldName = 'Price6'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice7: TBCDField
      FieldName = 'Price7'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice8: TBCDField
      FieldName = 'Price8'
      Precision = 10
      Size = 2
    end
    object quOstatokTimeLife: TBCDField
      FieldName = 'TimeLife'
      Precision = 10
      Size = 2
    end
    object quOstatokCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quOstatokKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quOstatokOrderColn_1: TSmallintField
      FieldName = 'OrderColn_1'
    end
    object quOstatokBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quOstatokKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quOstatokPrice9: TBCDField
      FieldName = 'Price9'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice10: TBCDField
      FieldName = 'Price10'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice11: TBCDField
      FieldName = 'Price11'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice12: TBCDField
      FieldName = 'Price12'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice13: TBCDField
      FieldName = 'Price13'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice14: TBCDField
      FieldName = 'Price14'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice15: TBCDField
      FieldName = 'Price15'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice16: TBCDField
      FieldName = 'Price16'
      Precision = 10
      Size = 2
    end
    object quOstatokOldPoz: TBooleanField
      FieldName = 'OldPoz'
    end
  end
  object dsOstatok: TDataSource
    DataSet = quOstatok
    Left = 56
    Top = 56
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.511765312500000000
    ReportOptions.LastChange = 38755.481952673610000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure Memo10OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'if <frxDBOstatok."IsBrand"> <> 0 then'
      '  Memo10.font.style:=1'
      '  else'
      '  Memo10.font.style:=0;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 128
    Datasets = <
      item
        DataSet = frxDBOstatok
        DataSetName = 'frxDBOstatok'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Columns = 2
      ColumnWidth = 138.500000000000000000
      ColumnPositions.Strings = (
        '0'
        '138,50')
      PrintOnPreviousPage = True
      object ColumnHeader1: TfrxColumnHeader
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          Width = 208.045946820000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 208.045946820000000000
          Width = 29.731216590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217' '#1057#1107#1056#1111' -'#1056#1108#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 237.777163410000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice1]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 294.536758730000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice2]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 351.296354050000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice3]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 408.055949370000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice4]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 464.815544680000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 113.385900000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDBOstatok."FieldGroup"'
        object Memo8: TfrxMemoView
          Width = 521.575140000000000000
          Height = 22.677180000000000000
          Color = clSilver
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBOstatok."FieldGroup"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 158.740260000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDBOstatok."FieldGroup2"'
        object Memo9: TfrxMemoView
          Width = 521.575140000000000000
          Height = 22.677180000000000000
          Color = 14211288
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold, fsItalic]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBOstatok."FieldGroup2"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 1084.725110000000000000
        DataSet = frxDBOstatok
        DataSetName = 'frxDBOstatok'
        RowCount = 0
        Stretched = True
        object Memo10: TfrxMemoView
          Left = 38.525436480000000000
          Width = 169.520510340000000000
          Height = 18.897650000000000000
          OnBeforePrint = 'Memo10OnBeforePrint'
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 208.045946820000000000
          Width = 29.731216590000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."KolPerPak"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 237.777163410000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price1]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 294.536758730000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price2]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 351.296354050000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price3]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 408.055949370000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price4]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 464.815544680000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KolOst]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Width = 38.525436477272700000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."TovarNo"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 245.669450000000000000
        Width = 1084.725110000000000000
      end
      object GroupFooter2: TfrxGroupFooter
        Top = 268.346630000000000000
        Width = 1084.725110000000000000
      end
    end
  end
  object frxDBOstatok: TfrxDBDataset
    UserName = 'frxDBOstatok'
    CloseDataSource = False
    DataSet = quOstatok
    Left = 56
    Top = 112
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.511765312500000000
    ReportOptions.LastChange = 38775.552576516200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure Memo10OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'if <frxDBOstatok."IsBrand"> <> 0 then'
      '  Memo10.font.style:=1'
      '  else'
      '  Memo10.font.style:=0;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 128
    Top = 64
    Datasets = <
      item
        DataSet = frxDBOstatok
        DataSetName = 'frxDBOstatok'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Columns = 2
      ColumnWidth = 138.500000000000000000
      ColumnPositions.Strings = (
        '0'
        '138,50')
      PrintOnPreviousPage = True
      object ColumnHeader1: TfrxColumnHeader
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          Width = 208.045946820000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 208.045946820000000000
          Width = 29.731216590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217' '#1057#1107#1056#1111' -'#1056#1108#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 237.777163410000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice1]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 294.536758730000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice2]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 351.296354050000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice3]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 408.055949370000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice4]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 464.815544680000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 113.385900000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDBOstatok."FieldGroup"'
        object Memo8: TfrxMemoView
          Width = 521.575140000000000000
          Height = 22.677180000000000000
          Color = clSilver
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBOstatok."FieldGroup"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 158.740260000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDBOstatok."FieldGroup2"'
        object Memo9: TfrxMemoView
          Width = 521.575140000000000000
          Height = 22.677180000000000000
          Color = 14211288
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold, fsItalic]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBOstatok."FieldGroup2"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 1084.725110000000000000
        DataSet = frxDBOstatok
        DataSetName = 'frxDBOstatok'
        RowCount = 0
        Stretched = True
        object Memo10: TfrxMemoView
          Left = 38.525436480000000000
          Width = 169.520510340000000000
          Height = 18.897650000000000000
          OnBeforePrint = 'Memo10OnBeforePrint'
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 208.045946820000000000
          Width = 29.731216590000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."KolPerPak"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 237.777163410000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price1]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 294.536758730000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price2]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 351.296354050000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price3]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 408.055949370000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price4]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 464.815544680000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KolOst]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Width = 38.525436477272700000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."TovarNo"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 245.669450000000000000
        Width = 1084.725110000000000000
      end
      object GroupFooter2: TfrxGroupFooter
        Top = 268.346630000000000000
        Width = 1084.725110000000000000
      end
    end
  end
  object quTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Tovar.NameTovar,Tovar.Tip,Tovar.SurPrice1,Tovar.Price0 Pr' +
        'ice,'
      '       Tovar.SurPrice2,Tovar.SurPrice4,Tovar.SurPrice5,'
      '       Tovar.SurPrice3,'
      '       Company.CompanyName'
      'from Tovar join Ostatok on (Ostatok.TovarNo=Tovar.TovarNo)'
      
        '           join Company on (Company.CompanyNo=Tovar.CompanyNo),S' +
        'klads'
      'where (Tovar.Tip=:Tip) and'
      '      (Ostatok.Kol>0)  and'
      '      (Ostatok.SkladNo=Sklads.SkladNo) and'
      '      (Sklads.Priority<>0)'
      'order by Company.CompanyName,NameTovar'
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
      ' ')
    Left = 256
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'Tip'
        ParamType = ptInput
      end>
    object quTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quTovarTip: TSmallintField
      FieldName = 'Tip'
      Origin = 'BASE.Tovar.Tip'
    end
    object quTovarPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.Ostatok.Price'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quTovarSurPrice4: TBCDField
      FieldName = 'SurPrice4'
      Precision = 18
      Size = 2
    end
    object quTovarSurPrice2: TBCDField
      FieldName = 'SurPrice2'
      Precision = 18
      Size = 2
    end
    object quTovarSurPrice1: TBCDField
      FieldName = 'SurPrice1'
      Precision = 18
      Size = 2
    end
    object quTovarSurPrice5: TBCDField
      FieldName = 'SurPrice5'
      Precision = 18
      Size = 2
    end
    object quTovarSurPrice3: TBCDField
      FieldName = 'SurPrice3'
      Precision = 18
      Size = 2
    end
  end
  object dsTovar: TDataSource
    DataSet = quTovar
    Left = 256
    Top = 56
  end
  object frxDBTovar: TfrxDBDataset
    UserName = 'frxDBTovar'
    CloseDataSource = False
    DataSet = quTovar
    Left = 256
    Top = 104
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.511885578700000000
    ReportOptions.LastChange = 38755.491096446760000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 256
    Top = 160
    Datasets = <
      item
        DataSet = frxDBTovar
        DataSetName = 'frxDBTovar'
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
          Left = 234.330860000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Memo.UTF8 = (
            '[Date]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 170.078850000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBTovar."Tip"'
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Width = 623.622450000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[IIF(<frxDBTovar."Tip">=2,'#39#1056#8221#1056#181#1057#8364#1056#181#1056#1030#1056#176#1057#1039' '#1056#1030#1056#1109#1056#1169#1056#1108#1056#176#39','#39#1056#1119#1056#1109#1056#1169#1056#176#1057 +
              #1026#1056#1109#1056#1108#39')]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 215.433210000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBTovar."CompanyName"'
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Width = 623.622450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBTovar."CompanyName"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 45.354360000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 18.897650000000000000
          Width = 306.141930000000000000
          Height = 45.354360000000000000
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
        object Memo5: TfrxMemoView
          Left = 325.039580000000000000
          Width = 68.031540000000000000
          Height = 45.354360000000000000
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
        object Memo6: TfrxMemoView
          Left = 393.071120000000000000
          Width = 249.448980000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' 8-)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 393.071120000000000000
          Top = 22.677180000000010000
          Width = 83.149660000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Price1]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 476.220780000000000000
          Top = 22.677180000000010000
          Width = 83.149660000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Price3]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 559.370440000000000000
          Top = 22.677180000000010000
          Width = 83.149660000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Price4]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        DataSet = frxDBTovar
        DataSetName = 'frxDBTovar'
        RowCount = 0
        object Memo10: TfrxMemoView
          Left = 18.897650000000000000
          Width = 306.141930000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBTovar."NameTovar"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 325.039580000000000000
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
            '[frxDBTovar."Price"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 393.071120000000000000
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
            '[frxDBTovar."SurPrice1"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 476.220780000000000000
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
            '[frxDBTovar."SurPrice3"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 559.370440000000000000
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
            '[frxDBTovar."SurPrice4"]')
          ParentFont = False
        end
      end
    end
  end
  object quOstatok2: TRxQuery
    DatabaseName = 'Base'
    Filter = 'Kol>0'
    SQL.Strings = (
      
        'select Tovar.NameTovar, Tovar.NameTovarFull, VidTov.VidName,Comp' +
        'any.CompanyName,Tovar.Price0,'
      
        '       Tovar.Price1,Tovar.Price2,Tovar.Price3,Tovar.Price4,Tovar' +
        '.Price5,'
      '       Tovar.Price6,Tovar.Price7,Tovar.Price8,'
      
        '       Tovar.Price9,Tovar.Price10,Tovar.Price11,Tovar.Price12,To' +
        'var.Price13,Tovar.Price14,Tovar.Price15,Tovar.Price16,'
      '      Tovar.TimeLife, Tovar.Volume,'
      
        '       SUM(Ostatok.Kol) Kol,Tovar.BarCode, Tovar.CodeUKT, Tovar.' +
        'Sertificat, Tovar.DateSertificat, Tovar.Weight,'
      '       Tovar.KolPerPak,Tovar.TovarNo,Tovar.LastPriceIn'
      'from Tovar left outer join VidTov  on VidTov.VidNo=Tovar.VidNo'
      
        '           left outer join Company on (Company.CompanyNo=Tovar.C' +
        'ompanyNo)'
      
        '           left outer join Ostatok on (Ostatok.TovarNo=Tovar.Tov' +
        'arNo and Ostatok.SkladNo in (select SkladNo from Sklads where Pr' +
        'iority>0))'
      'where '
      '      (%_whereCompany)                and'
      '      (%_whereVid)                          and'
      '      (%_NotBuy)                            and'
      '      (%_WithOldTovar)'
      ''
      
        'group by Tovar.TovarNo,Tovar.NameTovar,Tovar.NameTovarFull,VidTo' +
        'v.VidName,Company.CompanyName,Tovar.KolPerPak,Tovar.CodeUKT,'
      
        '       Tovar.Price0,Tovar.Price1,Tovar.Price2,Tovar.Price3,Tovar' +
        '.Price4,Tovar.Price5,'
      '       Tovar.Price6,Tovar.Price7,Tovar.Price8,'
      
        '       Tovar.Price9,Tovar.Price10,Tovar.Price11,Tovar.Price12,To' +
        'var.Price13,Tovar.Price14,Tovar.Price15,Tovar.Price16,'
      
        '       Tovar.TimeLife,Tovar.LastPriceIn,Tovar.BarCode,Tovar.Volu' +
        'me,Tovar.Sertificat, Tovar.DateSertificat, Tovar.Weight'
      'order by Company.CompanyName,Tovar.NameTovar'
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
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_whereCompany'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_whereVid'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_NotBuy'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_WithOldTovar'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 360
    Top = 8
    object quOstatok2NameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
    object quOstatok2VidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quOstatok2CompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quOstatok2Kol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quOstatok2TovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quOstatok2Price0: TBCDField
      FieldName = 'Price0'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price1: TBCDField
      FieldName = 'Price1'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price2: TBCDField
      FieldName = 'Price2'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price3: TBCDField
      FieldName = 'Price3'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price4: TBCDField
      FieldName = 'Price4'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price5: TBCDField
      FieldName = 'Price5'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price6: TBCDField
      FieldName = 'Price6'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price7: TBCDField
      FieldName = 'Price7'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price8: TBCDField
      FieldName = 'Price8'
      Precision = 10
      Size = 2
    end
    object quOstatok2LastPriceIn: TBCDField
      FieldName = 'LastPriceIn'
      Precision = 10
    end
    object quOstatok2TimeLife: TBCDField
      FieldName = 'TimeLife'
      Precision = 10
      Size = 2
    end
    object quOstatok2KolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quOstatok2BarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quOstatok2Price9: TBCDField
      FieldName = 'Price9'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price10: TBCDField
      FieldName = 'Price10'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price11: TBCDField
      FieldName = 'Price11'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price12: TBCDField
      FieldName = 'Price12'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price13: TBCDField
      FieldName = 'Price13'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price14: TBCDField
      FieldName = 'Price14'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price15: TBCDField
      FieldName = 'Price15'
      Precision = 10
      Size = 2
    end
    object quOstatok2Price16: TBCDField
      FieldName = 'Price16'
      Precision = 10
      Size = 2
    end
    object quOstatok2CodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
    object quOstatok2NameTovarFull: TStringField
      FieldName = 'NameTovarFull'
      FixedChar = True
      Size = 70
    end
    object quOstatok2Volume: TFloatField
      FieldName = 'Volume'
    end
    object quOstatok2Sertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quOstatok2DateSertificat: TDateTimeField
      FieldName = 'DateSertificat'
    end
    object quOstatok2Weight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
  end
end
