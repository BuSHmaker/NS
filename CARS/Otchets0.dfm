object fmOtchets: TfmOtchets
  Left = 362
  Top = 298
  Width = 662
  Height = 440
  Caption = 'fmOtchets'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object quHodkaM: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select HodkaM.HodkaNo,HodkaM.Nom,Cars.CarName,HodkaM.CarNo,Hodka' +
        'M.DateHodka,'
      
        '       HodkaM.DateBegin,HodkaM.DateEnd,HodkaM.Spravka,NaklR.Nom ' +
        'NaklNom,Post.Name,'
      
        '       Expeditors.ExpeditorName, Round(Sum(Rashod.Kol/Tovar.KolP' +
        'erPak),0) KolPak,'
      '       Points.ShortName'
      
        'from HodkaD, Cars, Post, NaklR, HodkaM left outer join Expeditor' +
        's on (Expeditors.ExpeditorNo=HodkaM.ExpeditorNo),'
      '     Rashod, Tovar, Points'
      'where (HodkaM.DateHodka>=:DateBegin)  and'
      '      (HodkaM.DateHodka<=:DateEnd)    and'
      '      (Cars.CarNo=HodkaM.CarNo)       and'
      '      (HodkaD.HodkaNo=HodkaM.HodkaNo) and'
      '      (HodkaD.NaklNo=NaklR.NaklNo)    and'
      '      (HodkaD.PointNo=NaklR.PointNo)  and'
      '      (HodkaD.PointNo=Points.PointNo) and'
      '      (NaklR.PostNo=Post.PostNo)      and'
      '      (NaklR.PointNo=Post.PointNo)    and'
      '      (NaklR.NaklNo=Rashod.NaklNo)    and'
      '      (NaklR.PointNo=Rashod.PointNo)  and'
      '      (Rashod.TovarNo=Tovar.TovarNo)  and'
      '      (Rashod.PointNo=Tovar.PointNo)'
      
        'group by HodkaM.HodkaNo,HodkaM.Nom,Cars.CarName,HodkaM.CarNo,Hod' +
        'kaM.DateHodka,'
      
        '       HodkaM.DateBegin,HodkaM.DateEnd,HodkaM.Spravka,NaklR.Nom ' +
        ',Post.Name,'
      '       Expeditors.ExpeditorName, Points.ShortName'
      'order by Cars.CarName,HodkaM.HodkaNo,Post.Name')
    Left = 32
    Top = 8
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptUnknown
        Value = 37233d
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptUnknown
        Value = 37233d
      end>
    object quHodkaMHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
      Origin = 'HodkaM.HodkaNo'
    end
    object quHodkaMNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'HodkaM.Nom'
    end
    object quHodkaMCarName: TStringField
      FieldName = 'CarName'
      Origin = 'Cars.CarName'
      Size = 50
    end
    object quHodkaMCarNo: TSmallintField
      FieldName = 'CarNo'
      Origin = 'HodkaM.CarNo'
    end
    object quHodkaMDateHodka: TDateTimeField
      FieldName = 'DateHodka'
      Origin = 'HodkaM.DateHodka'
    end
    object quHodkaMDateBegin: TDateTimeField
      FieldName = 'DateBegin'
      Origin = 'HodkaM.DateBegin'
      DisplayFormat = 'hh:mm'
    end
    object quHodkaMDateEnd: TDateTimeField
      FieldName = 'DateEnd'
      Origin = 'HodkaM.DateEnd'
      DisplayFormat = 'hh:mm'
    end
    object quHodkaMSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'HodkaM.Spravka'
      Size = 50
    end
    object quHodkaMName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      Size = 30
    end
    object quHodkaMNaklNom: TIntegerField
      FieldName = 'NaklNom'
      Origin = 'NaklR.Nom'
    end
    object quHodkaMExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      Origin = 'HodkaM.HodkaNo'
      Size = 50
    end
    object quHodkaMKolPak: TBCDField
      FieldName = 'KolPak'
      Precision = 32
      Size = 14
    end
    object quHodkaMShortName: TStringField
      FieldName = 'ShortName'
      FixedChar = True
      Size = 5
    end
  end
  object dsHodkaM: TDataSource
    DataSet = quHodkaM
    Left = 24
    Top = 56
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset11'
    CloseDataSource = False
    DataSet = quHodkaM
    Left = 24
    Top = 112
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38698.812436967600000000
    ReportOptions.LastChange = 38698.821042118050000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 152
    Top = 168
    Datasets = <
      item
        DataSet = fmTariffs.frxDBDataset1
        DataSetName = 'frxDBDatasetTariffs'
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
      DataSet = frxDBDataset1
      DataSetName = 'frxDBDataset11'
      PrintIfEmpty = False
      object ReportTitle1: TfrxReportTitle
        Height = 113.385900000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 79.370130000000000000
          Top = 18.897650000000000000
          Width = 563.149970000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#1105#1057#8222#1057#8249)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 68.031540000000010000
          Width = 272.126160000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 272.126160000000000000
          Top = 68.031540000000010000
          Width = 188.976500000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 461.102660000000000000
          Top = 68.031540000000010000
          Width = 257.008040000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105#1056#1112#1056#1109#1057#1027#1057#8218#1057#1034' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#1105', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 461.102660000000000000
          Top = 90.708720000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1-'#1056#176#1057#1039' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 540.472790000000000000
          Top = 90.708720000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2-'#1056#176#1057#1039' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 619.842920000000000000
          Top = 90.708720000000000000
          Width = 98.267780000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#183#1056#176' '#1056#1108#1056#1112)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 718.110700000000000000
        DataSet = fmTariffs.frxDBDataset1
        DataSetName = 'frxDBDatasetTariffs'
        RowCount = 0
        Stretched = True
        object Memo9: TfrxMemoView
          Width = 272.126160000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'CarName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."CarName"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 272.126160000000000000
          Width = 188.976500000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'DriverName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."DriverName"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 461.102660000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'FirstCity'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."FirstCity"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 540.472790000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'SecondCity'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."SecondCity"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 619.842920000000000000
          Width = 98.267780000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'CostOfkm'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."CostOfkm"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 275.905690000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 642.419312533333000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
        end
      end
    end
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Tovar.TovarNo,Tovar.NameTovar,Tovar.KolPerPak,Sum(Rashod.' +
        'Kol) Kol, Points.ShortName,'
      
        '       Company.CompanyName,SUM(Tovar.Weight*Rashod.Kol) Weight,R' +
        'ashod.PointNo'
      
        'FROM   Points, Rashod, HodkaD, Tovar left outer join Company on ' +
        '( (Company.CompanyNo = Tovar.CompanyNo ) and'
      
        '                                                                ' +
        '  (Company.PointNo   = Tovar.PointNo)  )'
      'WHERE (Rashod.PointNo   = Points.PointNo ) AND'
      '      (Rashod.TovarNo   = Tovar.TovarNo  ) AND'
      '      (Rashod.NaklNo    = HodkaD.NaklNo  ) AND'
      '      (:HodkaNo         = HodkaD.HodkaNo ) AND'
      '      (Rashod.PointNo   = HodkaD.PointNo ) AND'
      '      (Rashod.PointNo   = Tovar.PointNo  )'
      
        'GROUP BY Tovar.TovarNo,Tovar.NameTovar,Tovar.KolPerPak,Company.C' +
        'ompanyName,'
      '         Rashod.PointNo, Points.ShortName'
      'ORDER BY Company.CompanyName,Tovar.NameTovar')
    Macros = <>
    Left = 176
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end>
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Size = 3
    end
    object quRashodCompanyName: TStringField
      FieldName = 'CompanyName'
    end
    object quRashodWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
    object quRashodKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quRashodPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quRashodShortName: TStringField
      FieldName = 'ShortName'
      FixedChar = True
      Size = 5
    end
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 176
    Top = 72
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBDataset21'
    CloseDataSource = False
    DataSet = quRashod
    Left = 176
    Top = 120
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38698.812436967600000000
    ReportOptions.LastChange = 38775.694587210650000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 240
    Top = 168
    Datasets = <
      item
        DataSet = fmTariffs.frxDBDataset1
        DataSetName = 'frxDBDatasetTariffs'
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
        Height = 113.385900000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Top = 18.897650000000000000
          Width = 680.315400000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#1105#1057#8222#1057#8249)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 68.031540000000010000
          Width = 272.126160000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 272.126160000000000000
          Top = 68.031540000000010000
          Width = 188.976500000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 461.102660000000000000
          Top = 68.031540000000010000
          Width = 226.771653543307000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105#1056#1112#1056#1109#1057#1027#1057#8218#1057#1034' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#1105', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 461.102660000000000000
          Top = 90.708720000000000000
          Width = 56.692913385826800000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1-'#1056#176#1057#1039' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 517.795610000000000000
          Top = 90.708720000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2-'#1056#176#1057#1039' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 574.488560000000000000
          Top = 90.708720000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#183#1056#176' '#1056#1108#1056#1112)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 631.181510000000000000
          Top = 90.708720000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#183#1056#176' '#1057#8225#1056#176#1057#1027)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset11'
        RowCount = 0
        Stretched = True
        object Memo9: TfrxMemoView
          Width = 272.126160000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'CarName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset11."CarName"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 272.126160000000000000
          Width = 188.976500000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'DriverName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset11."DriverName"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 461.102660000000000000
          Width = 56.692913385826800000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'FirstCity'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset11."FirstCity"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 517.795610000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'SecondCity'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset11."SecondCity"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 574.488560000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'#39'%'#39
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset11."CostOfkm"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 631.181510000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'CostOfHour'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset11'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset11."CostOfHour"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 275.905690000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 612.183072530000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
        end
      end
    end
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name, AddressPost.Address'
      'from NaklR,Post,AddressPost, HodkaD'
      'where (HodkaD.HodkaNo  = :HodkaNo      ) and'
      '      (HodkaD.NaklNo   = NaklR.NaklNo  ) and'
      '      (HodkaD.PointNo  = NaklR.PointNo ) and'
      '      (NaklR.PostNo    = Post.PostNo   ) and'
      '      (NaklR.PointNo   = Post.PointNo  ) and'
      '      (NaklR.PostNo    = AddressPost.PostNo) and'
      '      (NaklR.PointNo=AddressPost.PointNo) and'
      '      (NaklR.AddressNo=AddressPost.AddressNo) and'
      '      (NaklR.PointNo=AddressPost.PointNo)'
      'GROUP BY Post.Name, AddressPost.Address')
    Macros = <>
    Left = 256
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end>
    object quNaklRName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      Size = 50
    end
  end
  object dsNaklR: TDataSource
    DataSet = quNaklR
    Left = 256
    Top = 72
  end
  object frxDBDataset3: TfrxDBDataset
    UserName = 'frxDBDataset31'
    CloseDataSource = False
    DataSource = dsNaklR
    Left = 256
    Top = 120
  end
  object quNaklR2: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name,Sum(Rashod.Kol/Tovar.KolPerPak) KolPak,'
      
        '       Post.Phone,Post.PostNo,CategorPost.CategorName,AddressPos' +
        't.Address,'
      
        '       NaklR.AddressNo, AddressPost.WorkTime,SUM(Rashod.Kol*Tova' +
        'r.Weight) Weight,'
      '       Points.ShortName, AddressPost.PointNo, HodkaD.OrderNo,'
      '       (SELECT Count(Koreshok.KoreshokNo)'
      
        '                      FROM Koreshok, KoreshokNakl, HodkaD, NaklR' +
        ' NR'
      
        '                      WHERE Koreshok.KoreshokNo = KoreshokNakl.K' +
        'oreshokNo and'
      
        '                            Koreshok.PointNo = KoreshokNakl.Poin' +
        'tNo       and'
      
        '                            NR.NaklNo   = KoreshokNakl.NaklNo   ' +
        '          and'
      
        '                            NR.PointNo  = KoreshokNakl.PointNo  ' +
        '          and'
      
        '                            NR.NaklNo   = HodkaD.NaklNo         ' +
        '          and'
      
        '                            NR.PointNo  = HodkaD.PointNo        ' +
        '          and'
      
        '                            NR.PostNo   = Post.PostNo           ' +
        '          and'
      
        '                            NR.PointNo  = Post.PointNo          ' +
        '          and'
      
        '                            NR.AddressNo = AddressPost.AddressNo' +
        '          and'
      
        '                            NR.PointNo   = AddressPost.PointNo  ' +
        '          and'
      
        '                            HodkaD.HodkaNo=:HodkaNo             ' +
        '          and'
      '                            Koreshok.SotrudTip = 2) AS K,'
      '       (SELECT Sum(Koreshok.SummaZayavki)'
      
        '                      FROM Koreshok, KoreshokNakl, HodkaD, NaklR' +
        ' NR'
      
        '                      WHERE Koreshok.KoreshokNo = KoreshokNakl.K' +
        'oreshokNo and'
      
        '                            Koreshok.PointNo    = KoreshokNakl.P' +
        'ointNo    and                            NR.NaklNo   = KoreshokN' +
        'akl.NaklNo             and'
      
        '                            NR.PointNo  = KoreshokNakl.PointNo  ' +
        '          and'
      
        '                            NR.NaklNo   = HodkaD.NaklNo         ' +
        '          and'
      
        '                            NR.PointNo  = HodkaD.PointNo        ' +
        '          and'
      
        '                            NR.PostNo   = Post.PostNo           ' +
        '          and'
      
        '                            NR.PointNo  = Post.PointNo          ' +
        '          and'
      
        '                            NR.AddressNo = AddressPost.AddressNo' +
        '          and'
      
        '                            HodkaD.HodkaNo=:HodkaNo             ' +
        '          and'
      '                            Koreshok.SotrudTip = 2) AS S'
      'from NaklR, Rashod,HodkaD, AddressPost, Tovar,Points, Post'
      
        '     left outer join CategorPost on (CategorPost.CategorNo=Post.' +
        'CategorNo)'
      'where (NaklR.NaklNo  = Rashod.NaklNo)         and'
      '      (NaklR.PointNo = Points.PointNo)        and'
      '      (NaklR.PointNo = Rashod.PointNo)        and'
      '      (NaklR.PostNo  = Post.PostNo)           and'
      '      (NaklR.PointNo = Post.PointNo)          and'
      '      (NaklR.PostNo  = AddressPost.PostNo)    and'
      '      (NaklR.PointNo = AddressPost.PointNo)   and'
      '      (NaklR.AddressNo=AddressPost.AddressNo) and'
      '      (HodkaD.HodkaNo=:HodkaNo)               and'
      '      (NaklR.NaklNo  = HodkaD.NaklNo)         and'
      '      (NaklR.PointNo = HodkaD.PointNo)        and'
      '      (Rashod.TovarNo=Tovar.TovarNo)          and'
      '      (Rashod.PointNo=Tovar.PointNo)'
      
        'group by Post.PostNo, Post.Name, Post.AddressFact, AddressPost.W' +
        'orkTime,'
      
        '         AddressPost.AddressNo, Post.Phone, CategorPost.CategorN' +
        'ame,'
      '         AddressPost.Address, NaklR.AddressNo, Points.ShortName,'
      '         AddressPost.PointNo , Post.PointNo, HodkaD.OrderNo'
      'order by %_orderby'
      ''
      ''
      ''
      ''
      ''
      ''
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_orderby'
        ParamType = ptInput
        Value = 'HodkaD.OrderNo'
      end>
    Left = 336
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end>
    object quNaklR2Name: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quNaklR2Phone: TStringField
      FieldName = 'Phone'
      Size = 15
    end
    object quNaklR2PostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quNaklR2CategorName: TStringField
      FieldName = 'CategorName'
      Size = 50
    end
    object quNaklR2Address: TStringField
      FieldName = 'Address'
      Size = 50
    end
    object quNaklR2AddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quNaklR2WorkTime: TStringField
      FieldName = 'WorkTime'
      Size = 50
    end
    object quNaklR2Weight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
    object quNaklR2KolPak: TBCDField
      FieldName = 'KolPak'
      Precision = 32
      Size = 14
    end
    object quNaklR2K: TIntegerField
      FieldName = 'K'
    end
    object quNaklR2S: TBCDField
      FieldName = 'S'
      Precision = 32
      Size = 6
    end
    object quNaklR2ShortName: TStringField
      FieldName = 'ShortName'
      FixedChar = True
      Size = 5
    end
    object quNaklR2PointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quNaklR2OrderNo: TSmallintField
      FieldName = 'OrderNo'
    end
  end
  object dsNaklR2: TDataSource
    DataSet = quNaklR2
    Left = 336
    Top = 64
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38547.747020949100000000
    ReportOptions.LastChange = 38692.793187731480000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 312
    Top = 176
    Datasets = <
      item
        DataSet = frxDBDataset4
        DataSetName = 'frxDBDNaklR2'
      end
      item
        DataSet = frxDBDataset5
        DataSetName = 'frxDBDNaklRasTara'
      end
      item
        DataSet = frxDBDataset6
        DataSetName = 'frxDBDNaklRasTaraItog'
      end
      item
        DataSet = frxDBDataset7
        DataSetName = 'frxDBDDolgTaraPost'
      end
      item
        DataSet = frxDBDataset8
        DataSetName = 'frxDBDNaklRPosts'
      end
      item
        DataSet = frxDBDataset9
        DataSetName = 'frxDBDLimitDolgTara'
      end
      item
        DataSet = frxDBDataset11
        DataSetName = 'frxDBDquHodkaM2'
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
      object ReportTitle1: TfrxReportTitle
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Left = 15.118120000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1168#1056#1109#1056#1169#1056#1108#1056#176' '#1074#8222#8211)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 79.370130000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Nom]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 143.622140000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 15.118120000000000000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 15.118120000000000000
          Top = 37.795300000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 15.118120000000000000
          Top = 56.692950000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 170.078850000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDquHodkaM2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DateHodka]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 102.047310000000000000
          Top = 18.897650000000000000
          Width = 612.283860000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[CarName]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 102.047310000000000000
          Top = 37.795300000000000000
          Width = 612.283860000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[ExpeditorName]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 102.047310000000000000
          Top = 56.692950000000000000
          Width = 612.283860000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DriverName]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 30.236240000000000000
        Top = 132.283550000000000000
        Width = 755.906000000000000000
        Stretched = True
        object Memo12: TfrxMemoView
          Width = 26.456710000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 26.456710000000000000
          Width = 105.826840000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 132.283550000000000000
          Width = 139.842610000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 272.126160000000000000
          Width = 60.472480000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1026#1056#181#1056#1112#1057#1039' '#1057#1026#1056#176#1056#177#1056#1109#1057#8218#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 385.512060000000000000
          Width = 41.574830000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1031#1057#8240'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 427.086890000000000000
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 472.441250000000000000
          Width = 49.133890000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1029#1056#176#1056#1108#1056#187'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 521.575140000000000000
          Width = 26.456710000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 548.031850000000000000
          Width = 60.472480000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 332.598640000000000000
          Width = 52.913420000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1056#176#1056#183#1057#8225#1056#1105#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 608.504330000000000000
          Width = 15.118110236220470000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 623.622450000000000000
          Width = 15.118110240000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 638.740570000000000000
          Width = 15.118110240000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 653.858690000000000000
          Width = 15.118110240000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1057#1026)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 668.976810000000000000
          Width = 15.118110240000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113'30')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 684.094930000000000000
          Width = 15.118110240000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113'50')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 699.213050000000000000
          Width = 15.118110240000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#8222)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 714.331170000000000000
          Width = 15.118110240000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#177)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 729.449290000000000000
          Width = 15.118110240000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1027)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 222.992270000000000000
        Width = 755.906000000000000000
        DataSet = frxDBDataset4
        DataSetName = 'frxDBDNaklR2'
        RowCount = 0
        Stretched = True
        object Memo30: TfrxMemoView
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDNaklR2."OrderNo"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 26.456710000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklR2."Name"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 132.283550000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklR2."Address"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 272.126160000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklR2."WorkTime"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 385.512060000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDNaklR2."KolPak"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 427.086890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDNaklR2."Weight"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 472.441250000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[NomNakls]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 521.575140000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDNaklR2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[K]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 548.031850000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[S]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 332.598640000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'ShortName'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDNaklR2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklR2."ShortName"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 608.504330000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 653.858690000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 623.622450000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 638.740570000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 668.976810000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 729.449290000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 714.331170000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 699.213050000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 684.094930000000000000
          Width = 15.118110240000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 79.370130000000000000
        Top = 298.582870000000000000
        Width = 755.906000000000000000
        object Memo49: TfrxMemoView
          Width = 385.512060000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 385.512060000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDNaklR2."KolPak">,MasterData1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 427.086890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDNaklR2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 472.441250000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 521.575140000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDNaklR2."K">,MasterData1)]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 548.031850000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDNaklR2."S">,MasterData1)]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 238.110390000000000000
          Top = 30.236240000000000000
          Width = 283.464750000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109'_______ '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107' ______________  '#1056#1110#1057#1026#1056#1029'. ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 551.811380000000000000
          Top = 30.236240000000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#176#1057#1027#1057#1027#1056#1105#1057#1026' _________________ ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          Left = 551.811380000000000000
          Top = 49.133890000000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026'_____________')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
    object Page2: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Columns = 3
      ColumnWidth = 92.333333333333300000
      ColumnPositions.Strings = (
        '0'
        '92,3333333333333'
        '184,666666666667')
      PrintOnPreviousPage = True
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDNaklRasTara."GroupField"'
        object Memo62: TfrxMemoView
          Left = 2.000000000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklRasTara."Nom"]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 66.252010000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklRasTara."Name"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 105.826840000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset5
        DataSetName = 'frxDBDNaklRasTara'
        RowCount = 0
        object Memo64: TfrxMemoView
          Left = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo65: TfrxMemoView
          Left = 85.149660000000000000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklRasTara."NameTara"]')
        end
        object Memo66: TfrxMemoView
          Left = 259.008040000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklRasTara."Kol"]')
        end
      end
      object Header1: TfrxHeader
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo59: TfrxMemoView
          Top = 0.000000000000000007
          Width = 532.913730000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo83: TfrxMemoView
          Left = 2.000000000000000000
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
        object Memo84: TfrxMemoView
          Left = 66.252010000000000000
          Width = 264.567100000000000000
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
      end
    end
  end
  object frxDBDataset4: TfrxDBDataset
    UserName = 'frxDBDNaklR2'
    CloseDataSource = False
    DataSet = quNaklR2
    Left = 336
    Top = 120
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 88
    Top = 232
  end
  object quHodkaM2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select HodkaM.Nom,Cars.CarName,Expeditors.ExpeditorName,HodkaM.D' +
        'ateHodka,'
      '       Drivers.DriverName'
      
        'from HodkaM left outer join Expeditors on HodkaM.ExpeditorNo=Exp' +
        'editors.ExpeditorNo'
      '            left outer join Cars on Cars.CarNo=HodkaM.CarNo'
      
        '            left outer join Drivers on HodkaM.DriverNo=Drivers.D' +
        'riverNo'
      'where HodkaM.HodkaNo=:HodkaNo'
      ' '
      ' '
      ' '
      ' ')
    Left = 416
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptUnknown
      end>
    object quHodkaM2Nom: TIntegerField
      FieldName = 'Nom'
    end
    object quHodkaM2CarName: TStringField
      FieldName = 'CarName'
      Size = 50
    end
    object quHodkaM2ExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      Size = 50
    end
    object quHodkaM2DateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object quHodkaM2DriverName: TStringField
      FieldName = 'DriverName'
      FixedChar = True
      Size = 50
    end
  end
  object quNaklRasTara: TQuery
    OnCalcFields = quNaklRasTaraCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,2) TipDoc,NaklR.NaklNo NaklNo_,NaklR.Pos' +
        'tNo,'
      
        '      CONVERT(VarChar(10),NaklR.Nom) Nom,RashodTara.Kol,Tara.Nam' +
        'eTara,'
      '       Post.Name'
      'from NaklR, RashodTara, Post, Tara, HodkaDTara'
      'where (NaklR.NaklNo=HodkaDTara.NaklNo) and'
      '      (NaklR.PointNo=HodkaDTara.PointNo) and'
      '      (HodkaDTara.HodkaNo=:HodkaNo)    and'
      '      (NaklR.PostNo=Post.PostNo)       and'
      '      (NaklR.PointNo=Post.PointNo)     and'
      '      (NaklR.NaklNo=RashodTara.NaklNo) and'
      '      (NaklR.PointNo=RashodTara.PointNo) and'
      '      (RashodTara.TaraNo=Tara.TaraNo)  and'
      '      (RashodTara.PointNo=Tara.PointNo)  and'
      '      (HodkaDTara.TipDoc=2)'
      'order by TipDoc,NaklNo_,Tara.NameTara'
      ''
      ' '
      ' ')
    Left = 416
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptUnknown
      end>
    object quNaklRasTaraPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'NaklRasTara.PostNo'
    end
    object quNaklRasTaraNom: TStringField
      FieldName = 'Nom'
      Origin = 'NaklRasTara.Nom'
      Size = 10
    end
    object quNaklRasTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'RasTara.Kol'
      Size = 3
    end
    object quNaklRasTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'Tara.NameTara'
      Size = 30
    end
    object quNaklRasTaraName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      Size = 30
    end
    object quNaklRasTaraTipDoc: TSmallintField
      FieldName = 'TipDoc'
    end
    object quNaklRasTaraNaklNo_: TIntegerField
      FieldName = 'NaklNo_'
    end
    object quNaklRasTaraGroupField: TStringField
      FieldKind = fkCalculated
      FieldName = 'GroupField'
      Size = 10
      Calculated = True
    end
  end
  object dsNaklRasTara: TDataSource
    DataSet = quNaklRasTara
    Left = 416
    Top = 152
  end
  object frxDBDataset5: TfrxDBDataset
    UserName = 'frxDBDNaklRasTara'
    CloseDataSource = False
    DataSet = quNaklRasTara
    Left = 416
    Top = 208
  end
  object quNaklRasTaraItog: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tara.NameTara,SUM(RashodTara.Kol) Kol'
      'from RashodTara,Tara,HodkaDTara'
      'where (RashodTara.TaraNo=Tara.TaraNo) and'
      '      (RashodTara.PointNo=Tara.PointNo) and'
      '      (RashodTara.NaklNo=HodkaDTara.NaklNo) and'
      '      (RashodTara.PointNo=HodkaDTara.PointNo) and'
      '      (HodkaDTara.HodkaNo=:HodkaNo) and'
      '      (HodkaDTara.TipDoc=2)'
      'group by Tara.NameTara'
      'order by NameTara'
      ' '
      ' '
      ' ')
    Left = 224
    Top = 240
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptUnknown
      end>
    object quNaklRasTaraItogNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'Tara.NameTara'
      Size = 30
    end
    object quNaklRasTaraItogKol: TBCDField
      FieldName = 'Kol'
      Origin = 'RasTara.Kol'
      Size = 3
    end
  end
  object frxDBDataset6: TfrxDBDataset
    UserName = 'frxDBDNaklRasTaraItog'
    CloseDataSource = False
    DataSet = quNaklRasTaraItog
    Left = 232
    Top = 352
  end
  object dsNaklRasTaraItog: TDataSource
    DataSet = quNaklRasTaraItog
    Left = 232
    Top = 296
  end
  object spDolgTaraPost: TStoredProc
    DatabaseName = 'Base'
    OnFilterRecord = spDolgTaraPostFilterRecord
    StoredProcName = 'dbo.DolgTaraPost'
    Left = 504
    Top = 16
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
        Value = '01.01.2003'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftSmallint
        Name = '@PostNo'
        ParamType = ptInput
      end>
    object spDolgTaraPostKolDolg: TBCDField
      FieldName = 'KolDolg'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostPrice: TBCDField
      FieldName = 'Price'
      Precision = 10
      Size = 3
    end
    object spDolgTaraPostNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object dsDolgTaraPost: TDataSource
    DataSet = spDolgTaraPost
    Left = 504
    Top = 80
  end
  object frxDBDataset7: TfrxDBDataset
    UserName = 'frxDBDDolgTaraPost'
    CloseDataSource = False
    DataSet = spDolgTaraPost
    Left = 504
    Top = 136
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38547.747020949100000000
    ReportOptions.LastChange = 38590.768908958300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 528
    Top = 200
    Datasets = <
      item
        DataSet = frxDBDataset4
        DataSetName = 'frxDBDNaklR2'
      end
      item
        DataSet = frxDBDataset5
        DataSetName = 'frxDBDNaklRasTara'
      end
      item
        DataSet = frxDBDataset6
        DataSetName = 'frxDBDNaklRasTaraItog'
      end
      item
        DataSet = frxDBDataset7
        DataSetName = 'frxDBDDolgTaraPost'
      end
      item
        DataSet = frxDBDataset8
        DataSetName = 'frxDBDNaklRPosts'
      end
      item
        DataSet = frxDBDataset9
        DataSetName = 'frxDBDLimitDolgTara'
      end
      item
        DataSet = frxDBDataset11
        DataSetName = 'frxDBDquHodkaM2'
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
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 15.118120000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1168#1056#1109#1056#1169#1056#1108#1056#176' '#1074#8222#8211)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 79.370130000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Nom]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 143.622140000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 15.118120000000000000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 15.118120000000000000
          Top = 37.795300000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 15.118120000000000000
          Top = 56.692949999999990000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 170.078850000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDquHodkaM2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DateHodka]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 102.047310000000000000
          Top = 18.897650000000000000
          Width = 631.181510000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[CarName]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 102.047310000000000000
          Top = 37.795300000000000000
          Width = 631.181510000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[ExpeditorName]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 102.047310000000000000
          Top = 56.692949999999990000
          Width = 627.401980000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DriverName]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 15.118120000000000000
        Top = 132.283550000000000000
        Width = 1046.929810000000000000
        Stretched = True
        object Memo12: TfrxMemoView
          Left = -3.779530000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 37.795300000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 173.858380000000000000
          Width = 196.535560000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 370.393940000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1026#1056#181#1056#1112#1057#1039' '#1057#1026#1056#176#1056#177#1056#1109#1057#8218#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 506.457020000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1031#1057#8240'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 536.693260000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 582.047620000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1029#1056#176#1056#1108#1056#187'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 631.181510000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 657.638220000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 718.110700000000000000
          Width = 18.141732283464570000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B0]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 736.252444000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B1]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 754.394188000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B2]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 772.535932000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B3]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 790.677676000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B4]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 808.819420000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B5]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 826.961164000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B6]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 845.102908000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B7]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 863.244652000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B8]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 453.543600000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1056#176#1056#183#1057#8225#1056#1105#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo67: TfrxMemoView
          Left = 881.386396000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B9]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          Left = 899.528140000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B10]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo70: TfrxMemoView
          Left = 917.669884000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B11]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo71: TfrxMemoView
          Left = 935.811628000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B12]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo72: TfrxMemoView
          Left = 953.953372000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B13]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo73: TfrxMemoView
          Left = 972.095116000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B14]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo74: TfrxMemoView
          Left = 990.236860000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B15]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo75: TfrxMemoView
          Left = 1008.378604000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B16]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo83: TfrxMemoView
          Left = 1026.520348000000000000
          Width = 18.141732280000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[B17]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 26.456710000000000000
        Top = 207.874150000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset4
        DataSetName = 'frxDBDNaklR2'
        RowCount = 0
        Stretched = True
        object Memo30: TfrxMemoView
          Left = -3.779530000000000000
          Width = 41.574830000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Line#]'
            '  ')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 37.795300000000000000
          Width = 136.063080000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklR2."Name"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 173.858380000000000000
          Width = 196.535560000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklR2."Address"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 370.393940000000000000
          Width = 83.149660000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklR2."WorkTime"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 506.457020000000000000
          Width = 30.236240000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDNaklR2."KolPak"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 536.693260000000000000
          Width = 45.354360000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDNaklR2."Weight"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 582.047620000000000000
          Width = 49.133890000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[NomNakls]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 631.181510000000000000
          Width = 26.456710000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDNaklR2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[K]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 657.638220000000000000
          Width = 60.472480000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[S]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 718.110700000000000000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 736.252403297244000000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 754.394106594488200000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 772.535809891732400000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 790.677513188976500000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 808.819216486220700000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 826.960919783464700000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 845.102623080708900000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 863.244326377953000000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 453.543600000000000000
          Width = 52.913420000000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          DataField = 'ShortName'
          DataSet = frxDBDataset4
          DataSetName = 'frxDBDNaklR2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklR2."ShortName"]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 881.386029675197200000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Left = 899.527732972441300000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          Left = 917.669436269685400000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          Left = 935.811139566929500000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          Left = 953.952842864173700000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Left = 972.094546161417900000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          Left = 990.236249458662000000
          Width = 18.141732283464570000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          Left = 1008.377952760000000000
          Width = 18.141732280000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          Left = 1026.520348000000000000
          Width = 18.141732280000000000
          Height = 26.456710000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 79.370130000000000000
        Top = 294.803340000000000000
        Width = 1046.929810000000000000
        object Memo49: TfrxMemoView
          Width = 506.457020000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 506.457020000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDNaklR2."KolPak">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 536.693260000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDNaklR2."Weight">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 582.047620000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 631.181510000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDNaklR2."K">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Left = 657.638220000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDNaklR2."S">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          Left = 718.110700000000000000
          Width = 321.260050000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          Left = 578.268090000000000000
          Top = 22.677180000000020000
          Width = 283.464750000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109'_______ '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107' ______________  '#1056#1110#1057#1026#1056#1029'. ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 876.850960000000000000
          Top = 22.677180000000020000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#176#1057#1027#1057#1027#1056#1105#1057#1026' _________________ ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          Left = 876.850960000000000000
          Top = 41.574830000000020000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026'_____________')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
    object Page2: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Columns = 3
      ColumnWidth = 92.333333333333300000
      ColumnPositions.Strings = (
        '0'
        '92,3333333333333'
        '184,666666666667')
      PrintOnPreviousPage = True
      object ReportTitle2: TfrxReportTitle
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo59: TfrxMemoView
          Left = 3.779530000000000000
          Width = 532.913730000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo60: TfrxMemoView
          Top = 15.118120000000000000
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
        object Memo61: TfrxMemoView
          Left = 64.252010000000000000
          Top = 15.118120000000000000
          Width = 264.567100000000000000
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
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 113.385900000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDNaklRasTara."GroupField"'
        object Memo62: TfrxMemoView
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklRasTara."Nom"]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 64.252010000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklRasTara."Name"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 154.960730000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset5
        DataSetName = 'frxDBDNaklRasTara'
        RowCount = 0
        object Memo64: TfrxMemoView
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo65: TfrxMemoView
          Left = 83.149660000000000000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklRasTara."NameTara"]')
        end
        object Memo66: TfrxMemoView
          Left = 257.008040000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDNaklRasTara."Kol"]')
        end
      end
    end
  end
  object quNaklRPosts: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.PostNo PostNoFirst,Post.Name'
      'from NaklR,Post,HodkaD'
      'where HodkaD.HodkaNo=:HodkaNo      and'
      '      NaklR.NaklNo=HodkaD.NaklNo   and'
      '      NaklR.PointNo=HodkaD.PointNo and'
      '      NaklR.PostNo=Post.PostNo     and'
      '      NaklR.PointNo=Post.PointNo'
      'group by NaklR.PostNo,Post.Name'
      'order by Post.Name'
      ' ')
    Macros = <>
    Left = 336
    Top = 256
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end>
    object quNaklRPostsPostNoFirst: TSmallintField
      FieldName = 'PostNoFirst'
    end
    object quNaklRPostsName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
  end
  object frxDBDataset8: TfrxDBDataset
    UserName = 'frxDBDNaklRPosts'
    CloseDataSource = False
    DataSet = quNaklRPosts
    Left = 336
    Top = 360
  end
  object dsNaklRPosts: TDataSource
    DataSet = quNaklRPosts
    OnDataChange = dsNaklRPostsDataChange
    Left = 336
    Top = 312
  end
  object quLimitDolgTara: TQuery
    DatabaseName = 'Base'
    DataSource = dsNaklRPosts
    SQL.Strings = (
      'select Tara.NameTara,LimitDolgTara.Kol'
      'from LimitDolgTara,Tara'
      'where LimitDolgTara.PostNo=:PostNoFirst and'
      '      LimitDolgTara.TaraNo=Tara.TaraNo'
      'order by Tara.NameTara       ')
    Left = 584
    Top = 16
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNoFirst'
        ParamType = ptUnknown
      end>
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
  end
  object dsLimitDolgTara: TDataSource
    DataSet = quLimitDolgTara
    Left = 584
    Top = 80
  end
  object frxDBDataset9: TfrxDBDataset
    UserName = 'frxDBDLimitDolgTara'
    CloseDataSource = False
    DataSet = quLimitDolgTara
    Left = 584
    Top = 136
  end
  object frxDotMatrixExport1: TfrxDotMatrixExport
    UseFileCache = True
    ShowProgress = True
    EscModel = 0
    GraphicFrames = False
    SaveToFile = False
    UseIniSettings = True
    Left = 40
    Top = 192
  end
  object frxDBDataset10: TfrxDBDataset
    UserName = 'frxDBDataset10'
    CloseDataSource = False
    DataSet = quHodkaM2
    Left = 160
    Top = 224
  end
  object frxDBDataset11: TfrxDBDataset
    UserName = 'frxDBDquHodkaM2'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Nom=Nom'
      'CarName=CarName'
      'ExpeditorName=ExpeditorName'
      'DateHodka=DateHodka'
      'DriverName=DriverName')
    DataSet = quHodkaM2
    Left = 440
    Top = 272
  end
  object quBottle: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NameTara from Tara'
      'where TipTaraNo = 1'
      'group by NameTara')
    Left = 520
    Top = 296
    object quBottleNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object quNaklRs: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Nom,TipNakl.TipName, NaklR.NaklNo'
      '                  from NaklR,HodkaD,TipNakl'
      '                  where (HodkaD.HodkaNo=:HodkaNo)      and'
      '                        (HodkaD.NaklNo=NaklR.NaklNo)   and'
      '                        (NaklR.AddressNo=:AddressNo)   and'
      '                        (NaklR.PostNo=:PostNo)         and '
      '                        (NaklR.PointNo=:PointNo)       and '
      '                        (NaklR.PointNo=HodkaD.PointNo) and '
      '                        (NaklR.Buh=TipNakl.TipNo) ')
    Left = 576
    Top = 232
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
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
        Name = 'PointNo'
        ParamType = ptInput
      end>
    object quNaklRsNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklRsTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
    object quNaklRsNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
  end
  object quNaklRTaras: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Nom'
      'from NaklR,DocToDoc'
      'where (DocToDoc.DocMNo in %_NaklNos)   and'
      '      (DocToDoc.DocDNo=NaklR.NaklNo)   and'
      '      (DocToDoc.PointNo=NaklR.PointNo) and'
      '      (DocToDoc.TipDocMNo = 2)       and '
      '      (DocToDoc.TipDocDNo = 2)       and '
      '      (NaklR.PointNo=:PointNo) and'
      '      (DocToDoc.DocDNo not in %_NaklNos)')
    Macros = <
      item
        DataType = ftString
        Name = '_NaklNos'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 584
    Top = 296
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PointNo'
        ParamType = ptInput
      end>
  end
end
