object fmCrossSotrud: TfmCrossSotrud
  Left = 137
  Top = 131
  Width = 575
  Height = 284
  Caption = 'fmCrossSotrud'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quRow: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Sum(SumamOut) SumamOut, VidName, VidNo'
      'FROM'
      
        '(select Sum((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNU' +
        'LL(KolAdd,0))*'
      '               case Rashod.TovarTip'
      '                when 1 then Rashod.PriceOut'
      '                when 2 then Rashod.SurPrice'
      '                when 3 then Rashod.PriceOutFirst'
      '               end) SumamOut, VidTov.VidName, VidTov.VidNo'
      
        'from NaklR, Rashod, Sotrud, Tovar left outer join VidTov on (Vid' +
        'Tov.VidNo=Tovar.VidNo)'
      'where (NaklR.DateNakl>=:DateBegin)   and'
      '      (NaklR.DateNakl<=:DateEnd)     and'
      '      (NaklR.NaklNo=Rashod.NaklNo)   and'
      '      (Rashod.TovarNo=Tovar.TovarNo) and'
      '      (NaklR.SotrudNo=Sotrud.SotrudNo) and'
      '      (NaklR.Buh <> 4) and'
      '      (NaklR.VidNaklNo IN (1,4,5,6)) and'
      '      (Sotrud.GroupNo in %Groups)    and'
      '      (NaklR.ServiceNo in %_ServiceNo)'
      'group by VidTov.VidNo,VidName'
      'UNION ALL'
      
        'select Sum(RashodTara.Kol*RashodTara.Price) SumamOut, '#39#1090#1072#1088#1072#39'  as' +
        '  VidName, Convert(smallint,1000)  as VidNo'
      'from NaklR, RashodTara, Sotrud'
      'where (NaklR.DateNakl>=:DateBegin)   and'
      '      (NaklR.DateNakl<=:DateEnd)     and'
      '      (NaklR.NaklNo=RashodTara.NaklNo)   and'
      '      (NaklR.SotrudNo=Sotrud.SotrudNo) and'
      '      (NaklR.VidNaklNo IN (1,4,5,6)) and'
      '      (NaklR.Buh <> 4) and'
      '      (Sotrud.GroupNo in %Groups)    and'
      '      (RashodTara.TipTara=3)  and'
      '      (NaklR.ServiceNo in %_ServiceNo)'
      ') AS TTTT'
      'GROUP by VidNo,VidName'
      'order by VidName'
      ''
      ''
      ''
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
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Groups'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_ServiceNo'
        ParamType = ptInput
        Value = '(1,2,3)'
      end>
    Left = 8
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = 0d
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = 0d
      end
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
    object quRowVidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quRowVidNo: TIntegerField
      FieldName = 'VidNo'
    end
    object quRowSumamOut: TBCDField
      FieldName = 'SumamOut'
      Precision = 32
      Size = 7
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38729.618694074110000000
    ReportOptions.LastChange = 38755.605990914350000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 104
    Top = 168
    Datasets = <
      item
        DataSet = frxDBCol
        DataSetName = 'frxDBCol'
      end
      item
        DataSet = frxDBRow
        DataSetName = 'frxDBRow'
      end
      item
        DataSet = frxDBCell
        DataSetName = 'frxDBCell'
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
      object ReportSummary1: TfrxReportSummary
        Height = 37.795300000000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        object Memo7: TfrxMemoView
          Left = 22.677180000000000000
          Width = 196.535560000000000000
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
        object Memo8: TfrxMemoView
          Left = 279.685220000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SumSotrud]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 22.677180000000000000
          Top = 18.897650000000030000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1115#1056#1111#1056#187#1056#176#1057#8218#1057#8249':')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 279.685220000000000000
          Top = 18.897650000000030000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[SumPlatSotrud]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 430.866420000000000000
          Top = 18.897650000000030000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumPlatSotrudAll]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 430.866420000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
            '[ItogoSumOut]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBRow
        DataSetName = 'frxDBRow'
        RowCount = 0
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRow."VidName"]')
        end
        object Memo5: TfrxMemoView
          Left = 279.685220000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Cell]')
        end
        object Memo6: TfrxMemoView
          Left = 430.866420000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRow."SumamOut"]')
        end
      end
      object Header1: TfrxHeader
        Height = 105.826840000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 22.677180000000000000
          Width = 196.535560000000000000
          Height = 105.826840000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo2: TfrxMemoView
          Left = 279.685220000000000000
          Width = 71.811070000000000000
          Height = 105.826840000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBCol."SotrudName"]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 430.866420000000000000
          Width = 71.811070000000000000
          Height = 105.826840000000000000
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
          Rotation = 90
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 430.866420000000000000
        Vertical = True
        Width = 71.811070000000000000
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 279.685220000000000000
        Vertical = True
        Width = 71.811070000000000000
        DataSet = frxDBCol
        DataSetName = 'frxDBCol'
        RowCount = 0
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 196.535560000000000000
      end
    end
  end
  object dsRow: TDataSource
    DataSet = quRow
    Left = 8
    Top = 72
  end
  object quCol: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.SotrudNo,Sotrud.SotrudName'
      
        'from NaklR left outer join Sotrud on (NaklR.SotrudNo=Sotrud.Sotr' +
        'udNo)'
      'where (NaklR.DateNakl>=:DateBegin)       and'
      '      (NaklR.DateNakl<=:DateEnd)         and'
      '      (Sotrud.GroupNo in %Groups)        and'
      '      (NaklR.Buh <> 4) and'
      '      (NaklR.ServiceNo in %_ServiceNo)'
      'group by NaklR.SotrudNo,Sotrud.SotrudName'
      'order by Sotrud.SotrudName'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Groups'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_ServiceNo'
        ParamType = ptInput
        Value = '(1,2,3)'
      end>
    Left = 56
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
    object quColSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quColSotrudName: TStringField
      FieldName = 'SotrudName'
      Size = 30
    end
  end
  object frxDBCol: TfrxDBDataset
    UserName = 'frxDBCol'
    CloseDataSource = False
    DataSet = quCol
    Left = 56
    Top = 128
  end
  object dsCol: TDataSource
    DataSet = quCol
    Left = 56
    Top = 72
  end
  object frxDBRow: TfrxDBDataset
    UserName = 'frxDBRow'
    CloseDataSource = False
    DataSet = quRow
    Left = 8
    Top = 128
  end
  object quCell: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Sum(SummaOut) SummaOut, VidNo, SotrudNo'
      'FROM'
      
        '(select Sum((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNU' +
        'LL(KolAdd,0))*'
      '               case Rashod.TovarTip'
      '                when 1 then Rashod.PriceOut'
      '                when 2 then Rashod.SurPrice'
      '                when 3 then Rashod.PriceOutFirst'
      '               end'
      '               ) SummaOut,VidTov.VidNo,NaklR.SotrudNo'
      
        'from NaklR,Rashod,Tovar left outer join VidTov on (VidTov.VidNo=' +
        'Tovar.VidNo)'
      'where (NaklR.DateNakl>=:DateBegin)     and'
      '      (NaklR.DateNakl<=:DateEnd)       and'
      '      (NaklR.NaklNo=Rashod.NaklNo)     and'
      '      (Rashod.TovarNo=Tovar.TovarNo)   and'
      '      (NaklR.VidNaklNo in (1,4,5,6)) and'
      '      (NaklR.Buh <> 4) and'
      '      (NaklR.ServiceNo in %_ServiceNo)'
      'group by VidTov.VidNo,NaklR.SotrudNo'
      'UNION ALL'
      
        'select Sum(RashodTara.Kol*RashodTara.Price) SummaOut, Convert(sm' +
        'allint,1000) as VidNo, NaklR.SotrudNo'
      'from NaklR, RashodTara, Sotrud'
      'where (NaklR.DateNakl>=:DateBegin)   and'
      '      (NaklR.DateNakl<=:DateEnd)     and'
      '      (NaklR.NaklNo=RashodTara.NaklNo)   and'
      '      (NaklR.SotrudNo=Sotrud.SotrudNo) and'
      '      (NaklR.VidNaklNo IN (1,4,5,6)) and'
      '      (NaklR.Buh <> 4) and'
      '      (RashodTara.TipTara=3)  and'
      '      (NaklR.ServiceNo in %_ServiceNo)'
      'group by NaklR.SotrudNo ) AS TTTT'
      'GROUP by VidNo, SotrudNo'
      'order by VidNo'
      ''
      ''
      ''
      ''
      ''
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
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_ServiceNo'
        ParamType = ptInput
      end>
    Left = 104
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = 0d
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = 0d
      end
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
    object quCellVidNo: TSmallintField
      FieldName = 'VidNo'
    end
    object quCellSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quCellSummaOut: TBCDField
      FieldName = 'SummaOut'
      Precision = 32
      Size = 7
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
    ReportOptions.CreateDate = 38727.509984166700000000
    ReportOptions.LastChange = 38755.611689409720000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 232
    Top = 200
    Datasets = <
      item
        DataSet = frxDBSCPS
        DataSetName = 'frxDBSCPS'
      end
      item
        DataSet = frxUD2
        DataSetName = 'frxUD2'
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
      VGuides.Strings = (
        '415,7483')
      object Header1: TfrxHeader
        Height = 71.811070000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 3.779530000000001000
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            'RepTitle')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 22.677180000000000000
          Top = 30.236240000000000000
          Width = 234.330860000000000000
          Height = 41.574830000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo3: TfrxMemoView
          Left = 257.008040000000000000
          Top = 30.236240000000000000
          Width = 45.354360000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#176#1057#8218#1056#181'- '#1056#1110#1056#1109#1057#1026#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 336.378170000000000000
          Top = 30.236239999999990000
          Width = 79.370130000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[CellHeader]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 465.609022690000000000
          Top = 30.236239999999990000
          Width = 82.422827310000000000
          Height = 41.574830000000000000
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
      object GroupHeader1: TfrxGroupHeader
        Height = 11.338590000000000000
        Top = 113.385900000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBSCPS."CategorName"'
        object Memo15: TfrxMemoView
          Left = 26.456710000000000000
          Width = 275.905690000000000000
          Height = 11.338590000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBSCPS
        DataSetName = 'frxDBSCPS'
        RowCount = 0
        object Memo6: TfrxMemoView
          Left = 22.677180000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
        end
        object Memo7: TfrxMemoView
          Left = 52.913420000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSCPS."Name"]')
        end
        object Memo8: TfrxMemoView
          Left = 257.008040000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSCPS."CategorName"]')
        end
        object Memo11: TfrxMemoView
          Left = 336.378170000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Cell]')
        end
        object Memo12: TfrxMemoView
          Left = 465.609022690000000000
          Width = 82.422827310000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaRow]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 249.448980000000000000
        Width = 1046.929810000000000000
        object Memo9: TfrxMemoView
          Left = 22.677180000000000000
          Width = 234.330860000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 257.008040000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Count]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 336.378170000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaCol]')
        end
        object Memo14: TfrxMemoView
          Left = 465.609022690000000000
          Width = 82.422827310000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaAll]')
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 279.685220000000000000
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 336.378170000000000000
        Vertical = True
        Width = 79.370130000000010000
        DataSet = frxUD2
        DataSetName = 'frxUD2'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 464.882190000000000000
        Vertical = True
        Width = 83.149660000000000000
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 188.976500000000000000
        Width = 1046.929810000000000000
      end
    end
  end
  object frxDBSCPS: TfrxDBDataset
    UserName = 'frxDBSCPS'
    CloseDataSource = False
    OpenDataSource = False
    DataSet = spSaleCompanyPeriodsSotrud
    Left = 232
    Top = 152
  end
  object dsSaleCompanyPeriodsSotrud: TDataSource
    DataSet = spSaleCompanyPeriodsSotrud
    Left = 232
    Top = 64
  end
  object spSotrudSaleCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SotrudSaleCompany'
    Left = 376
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
        DataType = ftString
        Name = '@GroupSotruds'
        ParamType = ptInput
      end>
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.509984166700000000
    ReportOptions.LastChange = 42922.400908969910000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 384
    Top = 200
    Datasets = <
      item
        DataSet = frxDBSSC
        DataSetName = 'frxDBSSC'
      end
      item
        DataSet = frxUD1
        DataSetName = 'frxUD1'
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
      object Header1: TfrxHeader
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 23.677180000000000000
          Top = 1.000000000000000000
          Width = 232.330860000000000000
          Height = 46.133890000000000000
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
          Left = 22.677180000000000000
          Top = 49.133889999999990000
          Width = 234.330860000000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 336.378170000000000000
          Top = 49.133889999999990000
          Width = 60.472480000000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[CellHead]')
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 430.866420000000000000
          Top = 49.133889999999990000
          Width = 68.031540000000000000
          Height = 71.811070000000000000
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
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBSSC
        DataSetName = 'frxDBSSC'
        RowCount = 0
        object Memo7: TfrxMemoView
          Left = 22.677180000000000000
          Width = 234.330860000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSSC."CompanyName"]')
        end
        object Memo11: TfrxMemoView
          Left = 336.378170000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Cell]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 430.866420000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaRow]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 241.889920000000000000
        Width = 1046.929810000000000000
        object Memo9: TfrxMemoView
          Left = 22.677180000000000000
          Top = 3.779529999999994000
          Width = 234.330860000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 336.378170000000000000
          Top = 3.779529999999994000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaCol]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 430.866420000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMMAITOGO]')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 234.330860000000000000
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 336.378170000000000000
        Vertical = True
        Width = 60.472480000000000000
        DataSet = frxUD1
        DataSetName = 'frxUD1'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 427.086890000000000000
        Vertical = True
        Width = 71.811070000000000000
      end
    end
  end
  object sdsSotrudSaleCompany: TDataSource
    DataSet = spSotrudSaleCompany
    Left = 376
    Top = 56
  end
  object frxDBSSC: TfrxDBDataset
    UserName = 'frxDBSSC'
    CloseDataSource = False
    DataSet = spSotrudSaleCompany
    Left = 384
    Top = 152
  end
  object frxUD1: TfrxUserDataSet
    UserName = 'frxUD1'
    OnCheckEOF = frxUD1CheckEOF
    OnFirst = frxUD1First
    OnNext = frxUD1Next
    Left = 480
    Top = 152
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 520
    Top = 72
  end
  object spSaleCompanyPeriodsSotrud: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SaleCompanyPeriodsSotrud'
    Left = 232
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
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@KolDay'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
      end>
  end
  object frxUD2: TfrxUserDataSet
    UserName = 'frxUD2'
    OnCheckEOF = frxUD2CheckEOF
    OnFirst = frxUD2First
    OnNext = frxUD2Next
    Left = 304
    Top = 152
  end
  object frxDBCell: TfrxDBDataset
    UserName = 'frxDBCell'
    CloseDataSource = False
    DataSet = quCell
    Left = 104
    Top = 128
  end
end
