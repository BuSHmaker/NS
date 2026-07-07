object fmOtchets4: TfmOtchets4
  Left = 205
  Top = 216
  Width = 773
  Height = 522
  Caption = 'fmOtchets4'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object ZReport1: TZReport
    Left = 642
    Top = 217
    Width = 163
    Height = 60
    DataSet = quDolgPost
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PaperType = zptContinuous
    Minimized = True
    object zrvName: TZRField
      Format.Width = 30
      DataField = 'Name'
      DataSet = quDolgPost
    end
    object zrvAddress: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = quDolgPost
    end
    object zrvNameLong: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quDolgPost
    end
    object zrvMyNameLong: TZRExpression
      OnGetValue = zrvMyNameLongGetValue
    end
    object ZReport1Detail: TZRBand
      Left = 2
      Top = 11
      Width = 160
      Height = 5
      Stretch = False
      BandType = zbtDetail
      object ZRFrameLine6: TZRFrameLine
        Left = 0
        Top = 0
        Width = 50
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine7: TZRFrameLine
        Left = 50
        Top = 0
        Width = 50
        Height = 5
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRLabel71: TZRLabel
        Left = 1
        Top = 1
        Width = 48
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = #1050#1086#1087#1080#1103' '#1095#1077#1082#1072
      end
      object ZRLabel72: TZRLabel
        Left = 1
        Top = 2
        Width = 11
        Height = 1
        Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
      end
      object ZRLabel73: TZRLabel
        Left = 1
        Top = 3
        Width = 11
        Height = 1
        Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
      end
      object ZRLabel74: TZRLabel
        Left = 13
        Top = 2
        Width = 36
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvMyNameLong
      end
      object ZRLabel75: TZRLabel
        Left = 13
        Top = 3
        Width = 36
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel75'
        Variable = zrvNameLong
      end
      object ZRLabel76: TZRLabel
        Left = 50
        Top = 2
        Width = 11
        Height = 1
        Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
      end
      object ZRLabel77: TZRLabel
        Left = 50
        Top = 3
        Width = 11
        Height = 1
        Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
      end
      object ZRLabel78: TZRLabel
        Left = 62
        Top = 3
        Width = 36
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel75'
        Variable = zrvNameLong
      end
      object ZRLabel79: TZRLabel
        Left = 62
        Top = 2
        Width = 36
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvMyNameLong
      end
      object ZRLabel80: TZRLabel
        Left = 50
        Top = 1
        Width = 48
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = #1050#1086#1087#1080#1103' '#1095#1077#1082#1072
      end
    end
    object ZReport1SubDetail: TZRSubDetail
      Left = 2
      Top = 16
      Width = 160
      Height = 1
      DataSet = quDolg
      Stretch = False
      MasterIndex = 0
      object zrvNom: TZRField
        Format.Width = 10
        DataField = 'Nom'
        DataSet = quDolg
      end
      object zrvDateNakl: TZRField
        Format.Width = 18
        DataField = 'DateNakl'
        DataSet = quDolg
      end
      object zrvSummaDolg: TZRField
        Format.DisplayMask = '0.00'
        Format.Width = 19
        DataField = 'SummaDolg'
        DataSet = quDolg
      end
      object zrvSumSummaDolg: TZRAggregator
        Format.DisplayMask = '0.00'
        Format.Width = 19
        Variable = zrvSummaDolg
      end
      object ZReport1SubDetailGroup: TZRGroup
      end
      object ZRLabel51: TZRLabel
        Left = 0
        Top = 0
        Width = 9
        Height = 1
        Frame.Left = 1
        Caption = #1053#1072#1082#1083' '#8470
      end
      object ZRLabel52: TZRLabel
        Left = 9
        Top = 0
        Width = 8
        Height = 1
        Caption = 'ZRLabel52'
        Variable = zrvNom
      end
      object ZRLabel53: TZRLabel
        Left = 17
        Top = 0
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel54: TZRLabel
        Left = 20
        Top = 0
        Width = 10
        Height = 1
        Caption = 'ZRLabel54'
        Variable = zrvDateNakl
      end
      object ZRLabel55: TZRLabel
        Left = 31
        Top = 0
        Width = 6
        Height = 1
        Caption = #1057#1091#1084#1084#1072
      end
      object ZRLabel56: TZRLabel
        Left = 38
        Top = 0
        Width = 11
        Height = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel56'
        Variable = zrvSummaDolg
      end
      object ZRLabel60: TZRLabel
        Left = 49
        Top = 0
        Width = 9
        Height = 1
        Frame.Left = 1
        Caption = #1053#1072#1082#1083' '#8470
      end
      object ZRLabel61: TZRLabel
        Left = 59
        Top = 0
        Width = 8
        Height = 1
        Caption = 'ZRLabel52'
        Variable = zrvNom
      end
      object ZRLabel63: TZRLabel
        Left = 70
        Top = 0
        Width = 10
        Height = 1
        Caption = 'ZRLabel54'
        Variable = zrvDateNakl
      end
      object ZRLabel62: TZRLabel
        Left = 67
        Top = 0
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel64: TZRLabel
        Left = 81
        Top = 0
        Width = 6
        Height = 1
        Caption = #1057#1091#1084#1084#1072
      end
      object ZRLabel65: TZRLabel
        Left = 88
        Top = 0
        Width = 12
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel56'
        Variable = zrvSummaDolg
      end
      object ZReport1SubDetailGroupFooter: TZRBand
        Left = 2
        Top = 17
        Width = 160
        Height = 6
        Stretch = False
        BandType = zbtGroupFooter
        GroupOrder = 0
        object ZRFrameLine8: TZRFrameLine
          Left = 49
          Top = 0
          Width = 51
          Height = 6
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
        end
        object ZRFrameLine5: TZRFrameLine
          Left = 0
          Top = 0
          Width = 50
          Height = 6
          Frame.Left = 1
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
        end
        object ZRLabel57: TZRLabel
          Left = 2
          Top = 1
          Width = 8
          Height = 1
          Caption = #1055#1086#1076#1087#1080#1089#1100
        end
        object ZRLabel59: TZRLabel
          Left = 10
          Top = 2
          Width = 19
          Height = 1
          Caption = #1055#1086#1089#1090#1072#1074#1096#1080#1082'__________'
        end
        object ZRLabel58: TZRLabel
          Left = 10
          Top = 4
          Width = 19
          Height = 1
          Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100'_________'
        end
        object ZRLabel69: TZRLabel
          Left = 25
          Top = 1
          Width = 8
          Height = 1
          Alignment.X = zawRight
          Caption = #1048#1090#1086#1075#1086':'
        end
        object ZRTotalLabel3: TZRTotalLabel
          Left = 33
          Top = 1
          Width = 16
          Height = 1
          Alignment.X = zawRight
          Kind = ztkSum
          Level = ZReport1
          Variable = zrvSumSummaDolg
        end
        object ZRLabel66: TZRLabel
          Left = 53
          Top = 1
          Width = 8
          Height = 1
          Caption = #1055#1086#1076#1087#1080#1089#1100
        end
        object ZRLabel68: TZRLabel
          Left = 61
          Top = 4
          Width = 19
          Height = 1
          Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100'_________'
        end
        object ZRLabel67: TZRLabel
          Left = 61
          Top = 2
          Width = 19
          Height = 1
          Caption = #1055#1086#1089#1090#1072#1074#1096#1080#1082'__________'
        end
        object ZRLabel70: TZRLabel
          Left = 75
          Top = 1
          Width = 8
          Height = 1
          Alignment.X = zawRight
          Caption = #1048#1090#1086#1075#1086':'
        end
        object ZRTotalLabel4: TZRTotalLabel
          Left = 83
          Top = 1
          Width = 16
          Height = 1
          Alignment.X = zawRight
          Kind = ztkSum
          Level = ZReport1
          Variable = zrvSumSummaDolg
        end
      end
    end
  end
  object spOrderAndRashod: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OrderAndRashod'
    Left = 32
    Top = 4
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
        Name = '@PostNo'
        ParamType = ptInput
      end>
  end
  object dsOrderAndRashod: TDataSource
    DataSet = spOrderAndRashod
    Left = 32
    Top = 52
  end
  object frxDBOrderAndRashod: TfrxDBDataset
    UserName = 'frxDBOrderAndRashod'
    CloseDataSource = False
    DataSource = dsOrderAndRashod
    Left = 32
    Top = 100
  end
  object frxUserDataset1: TfrxUserDataSet
    UserName = 'frxUserDataset1'
    OnCheckEOF = frxUserDataset1CheckEOF
    OnFirst = frxUserDataset1First
    OnNext = frxUserDataset1Next
    Left = 32
    Top = 148
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38734.519181967600000000
    ReportOptions.LastChange = 38756.563298437500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 16
    Top = 424
    Datasets = <
      item
        DataSet = frxDBStoreCheckForVedomost
        DataSetName = 'frxDBStoreCheckForVedomost'
      end
      item
        DataSet = frxDBSelfPost
        DataSetName = 'frxDBSelfPost'
      end>
    Variables = <>
    Style = <>
  end
  object quNotCompleteOrder: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tovar.NameTovar,'
      '       SUM(ISNULL(Kol,0)+ISNULL(KolB,0)) KolOrder,'
      '       SUM(ISNULL(KolToNakl,0)+ISNULL(KolToNaklB,0)) KolToNakl,'
      
        '       SUM((ISNULL(Kol,0)+ISNULL(KolB,0)-ISNULL(KolToNakl,0)-ISN' +
        'ULL(KolToNaklB,0))*PriceOut) SummaOut'
      'from Tovar,OrderD,OrderM'
      'where OrderM.DateNakl>=:DateBegin and'
      '      OrderM.DateNakl<=:DateEnd   and'
      '      OrderM.NaklNo=OrderD.NaklNo and'
      '      OrderD.TovarNo=Tovar.TovarNo'
      'group by Tovar.NameTovar'
      
        'having SUM(ISNULL(Kol,0)+ISNULL(KolB,0))>SUM(ISNULL(KolToNakl,0)' +
        '+ISNULL(KolToNaklB,0))'
      'order by Tovar.NameTovar'
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 152
    Top = 4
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
    object quNotCompleteOrderNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quNotCompleteOrderKolOrder: TBCDField
      FieldName = 'KolOrder'
      Origin = 'BASE.OrderD.Kol'
      Precision = 32
      Size = 3
    end
    object quNotCompleteOrderKolToNakl: TBCDField
      FieldName = 'KolToNakl'
      Origin = 'BASE.OrderD.KolToNakl'
      Precision = 32
      Size = 3
    end
    object quNotCompleteOrderSummaOut: TBCDField
      FieldName = 'SummaOut'
      Precision = 32
      Size = 7
    end
  end
  object dsNotCompleteOrder: TDataSource
    DataSet = quNotCompleteOrder
    Left = 152
    Top = 52
  end
  object frxDBNotCompleteOrder: TfrxDBDataset
    UserName = 'frxDBNotCompleteOrder'
    CloseDataSource = False
    DataSource = dsNotCompleteOrder
    Left = 152
    Top = 100
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DataSetName = 'frDSSelfPost'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38657.703537581000000000
    ReportOptions.LastChange = 38924.742654560180000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport2GetValue
    Left = 72
    Top = 424
    Datasets = <
      item
        DataSetName = 'frxDBDataset12'
      end
      item
        DataSetName = 'frDSPost'
      end
      item
        DataSetName = 'frDSSelfPost'
      end>
    Variables = <>
    Style = <>
  end
  object quDolgKOplat: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Sotrud.SotrudName,NaklR.DateNakl,NaklR.Summa,NaklR.SummaD' +
        'olg,'
      
        '       Post.Name,AddressPost.Address,NaklR.Nom,Expeditors.Expedi' +
        'torName,'
      
        '       %FieldGroup FieldGroup,NaklR.PostNo,NaklR.AddressNo,Post.' +
        'NameLong'
      
        'from NaklR left outer join AddressPost on (NaklR.PostNo=AddressP' +
        'ost.PostNo and NaklR.AddressNo=AddressPost.AddressNo)'
      
        '           left outer join Sotrud on NaklR.SotrudNo=Sotrud.Sotru' +
        'dNo'
      '           left outer join Expeditors on Expeditors.ExpeditorNo='
      '            (select TOP 1 HodkaM.ExpeditorNo'
      '             from HodkaM,HodkaD,NaklR NRNow'
      '             where HodkaD.NaklNo=NRNow.NaklNo    and'
      '                   HodkaM.HodkaNo=HodkaD.HodkaNo and'
      '                   NRNow.PostNo=NaklR.PostNo     and'
      '                   NRNow.AddressNo=NaklR.AddressNo and'
      '                   NRNow.DateNakl=:DateNakl),'
      '     Post'
      'where NaklR.DateOpl<=:DateNakl   and'
      '      NaklR.PostNo=Post.PostNo   and'
      '      NaklR.SummaDolg>0          and'
      '      NaklR.Buh in (1,3)         and'
      '      %_where'
      'order by %_order'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'FieldGroup'
        ParamType = ptInput
        Value = 'Sotrud.SotrudName'
      end
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Sotrud.SotrudName'
      end>
    Left = 256
    Top = 4
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end>
    object quDolgKOplatSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quDolgKOplatDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quDolgKOplatSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quDolgKOplatSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object quDolgKOplatName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quDolgKOplatAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quDolgKOplatNom: TIntegerField
      FieldName = 'Nom'
    end
    object quDolgKOplatExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object quDolgKOplatFieldGroup: TStringField
      FieldName = 'FieldGroup'
      FixedChar = True
      Size = 30
    end
    object quDolgKOplatPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quDolgKOplatAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quDolgKOplatNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
  end
  object dsDolgKOplat: TDataSource
    DataSet = quDolgKOplat
    Left = 256
    Top = 52
  end
  object frxDBDolgKOplat: TfrxDBDataset
    UserName = 'frxDBDolgKOplat'
    CloseDataSource = False
    DataSource = dsDolgKOplat
    Left = 256
    Top = 100
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.518027071760000000
    ReportOptions.LastChange = 38734.490101921300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport3GetValue
    Left = 128
    Top = 424
    Datasets = <
      item
        DataSet = frxDBDolgKOplat
        DataSetName = 'frxDBDolgKOplat'
      end>
    Variables = <>
    Style = <>
  end
  object quDolg: TQuery
    DatabaseName = 'Base'
    DataSource = dsDolgPost
    SQL.Strings = (
      'select NaklR.Nom,NaklR.DateNakl,NaklR.SummaDolg,Post.NameLong'
      'from NaklR,Post'
      'where NaklR.DateOpl<=:DateNakl   and'
      '      NaklR.PostNo=:PostNo       and'
      '      NaklR.AddressNo=:AddressNo and'
      '      NaklR.SummaDolg>0          and'
      '      NaklR.Buh in (1,3)         and'
      '      NaklR.PostNo=Post.PostNo'
      'order by NaklR.DateNakl,NaklR.Nom'
      ' '
      ' '
      ' ')
    Left = 638
    Top = 52
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AddressNo'
        ParamType = ptInput
      end>
    object quDolgNom: TIntegerField
      FieldName = 'Nom'
    end
    object quDolgDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quDolgSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object quDolgNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
  end
  object quDolgPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.PostNo,NaklR.AddressNo,Post.Name,AddressPost.Address' +
        ',Post.NameLong'
      
        'from NaklR left outer join AddressPost on (NaklR.PostNo=AddressP' +
        'ost.PostNo and NaklR.AddressNo=AddressPost.AddressNo),'
      '     Post'
      'where NaklR.DateOpl<=:DateNakl   and'
      '      NaklR.PostNo=Post.PostNo   and'
      '      NaklR.SummaDolg>0          and'
      '      NaklR.Buh in (1,3)         and'
      '      %_where'
      
        'group by Post.PostNo,NaklR.AddressNo,Post.Name,AddressPost.Addre' +
        'ss,Post.NameLong'
      'order by Post.Name'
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
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 632
    Top = 4
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end>
    object quDolgPostPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quDolgPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quDolgPostAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quDolgPostNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quDolgPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
  end
  object dsDolgPost: TDataSource
    DataSet = quDolgPost
    Left = 688
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438361088000000000
    ReportOptions.LastChange = 41915.684063310180000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport4GetValue
    Left = 176
    Top = 424
    Datasets = <
      item
        DataSet = frxDBStoreCheckForGroup
        DataSetName = 'frxDBStoreCheckForGroup'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBStoreCheckForGroup: TfrxDBDataset
    UserName = 'frxDBStoreCheckForGroup'
    CloseDataSource = False
    DataSource = dsStoreCheckForGroup
    Left = 376
    Top = 96
  end
  object spStoreCheckForGroup: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StoreCheckForGroupContractEx'
    Left = 376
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
        DataType = ftDateTime
        Name = '@DatePrev'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@GroupNo'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    object spStoreCheckForGroupSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spStoreCheckForGroupCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spStoreCheckForGroupGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object spStoreCheckForGroupGroupNo: TSmallintField
      FieldName = 'GroupNo'
    end
    object spStoreCheckForGroupDateContract: TDateTimeField
      FieldName = 'DateContract'
    end
    object spStoreCheckForGroupNomContract: TStringField
      FieldName = 'NomContract'
      FixedChar = True
      Size = 10
    end
    object spStoreCheckForGroupSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spStoreCheckForGroupName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spStoreCheckForGroupCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spStoreCheckForGroupPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spStoreCheckForGroupAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spStoreCheckForGroupPhotoExist: TBooleanField
      FieldName = 'PhotoExist'
    end
    object spStoreCheckForGroupCP: TBCDField
      FieldName = 'CP'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupCF: TBCDField
      FieldName = 'CF'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupSP: TBCDField
      FieldName = 'SP'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupSF: TBCDField
      FieldName = 'SF'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLS: TBCDField
      FieldName = 'ALLS'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLSPrev: TBCDField
      FieldName = 'ALLSPrev'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupOplata: TBCDField
      FieldName = 'Oplata'
      Precision = 32
      Size = 5
    end
    object spStoreCheckForGroupALLSP: TBCDField
      FieldName = 'ALLSP'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLSPrevP: TBCDField
      FieldName = 'ALLSPrevP'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLSS: TBCDField
      FieldName = 'ALLSS'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLSPrevS: TBCDField
      FieldName = 'ALLSPrevS'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLSG: TBCDField
      FieldName = 'ALLSG'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLSPrevG: TBCDField
      FieldName = 'ALLSPrevG'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLSAll: TBCDField
      FieldName = 'ALLSAll'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupALLSPrevAll: TBCDField
      FieldName = 'ALLSPrevAll'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForGroupContractNo: TSmallintField
      FieldName = 'ContractNo'
    end
    object spStoreCheckForGroupAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spStoreCheckForGroupSummaConst: TBCDField
      FieldName = 'SummaConst'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForGroupPercentOplat: TBCDField
      FieldName = 'PercentOplat'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForGroupSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForGroupSummaOplatV: TBCDField
      FieldName = 'SummaOplatV'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForGroupBonusOnOplat: TBCDField
      FieldName = 'BonusOnOplat'
      Precision = 18
      Size = 2
    end
  end
  object dsStoreCheckForGroup: TDataSource
    DataSet = spStoreCheckForGroup
    Left = 376
    Top = 48
  end
  object frxReport5: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438361088000000000
    ReportOptions.LastChange = 41918.466319895840000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport5GetValue
    Left = 232
    Top = 424
    Datasets = <
      item
        DataSet = fmContracts.frxDBStoreCheckForCompany
        DataSetName = 'frxDBStoreCheckForCompany'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBStoreCheckForCompany: TfrxDBDataset
    UserName = 'frxDBStoreCheckForCompany'
    CloseDataSource = False
    DataSource = dsStoreCheckForCompany
    Left = 528
    Top = 96
  end
  object spStoreCheckForCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StoreCheckForGroupCompany'
    Left = 512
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
  end
  object dsStoreCheckForCompany: TDataSource
    DataSet = spStoreCheckForCompany
    Left = 512
    Top = 48
  end
  object frxReport6: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38734.519181967600000000
    ReportOptions.LastChange = 41921.531149062500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport6GetValue
    Left = 288
    Top = 424
    Datasets = <
      item
        DataSet = frxDBStoreCheckForVedomost
        DataSetName = 'frxDBStoreCheckForVedomost'
      end
      item
        DataSet = frxDBSelfPost
        DataSetName = 'frxDBSelfPost'
      end>
    Variables = <>
    Style = <>
  end
  object quSelfPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NameLong, Address,Surname,Firstname,Patronymic,Titul'
      'from Post'
      'where PostNo=:PostNo')
    Macros = <>
    Left = 640
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
        Value = 0
      end>
    object quSelfPostNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quSelfPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quSelfPostSurname: TStringField
      FieldName = 'Surname'
      Origin = 'BASE.Post.Surname'
      FixedChar = True
      Size = 50
    end
    object quSelfPostFirstname: TStringField
      FieldName = 'Firstname'
      Origin = 'BASE.Post.Firstname'
      FixedChar = True
      Size = 30
    end
    object quSelfPostPatronymic: TStringField
      FieldName = 'Patronymic'
      Origin = 'BASE.Post.Patronymic'
      FixedChar = True
      Size = 40
    end
    object quSelfPostTitul: TStringField
      FieldName = 'Titul'
      Origin = 'BASE.Post.Titul'
      FixedChar = True
      Size = 40
    end
  end
  object frxReport7: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.518027245400000000
    ReportOptions.LastChange = 41920.744678923620000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport7GetValue
    Left = 344
    Top = 424
    Datasets = <
      item
        DataSet = frxDBSelfPost
        DataSetName = 'frxDBSelfPost'
      end
      item
        DataSet = frxDBStoreCheckForAktForSotrud
        DataSetName = 'frxDBStoreCheckForAktForSotrud'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBStoreCheckForAktForSotrud: TfrxDBDataset
    UserName = 'frxDBStoreCheckForAktForSotrud'
    CloseDataSource = False
    DataSource = dsStoreCheckForAktForSotrud
    Left = 384
    Top = 312
  end
  object dsStoreCheckForAktForSotrud: TDataSource
    DataSet = spStoreCheckForAktForSotrud
    Left = 384
    Top = 264
  end
  object spStoreCheckForAktForSotrud: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StoreCheckForAktForSotrud'
    Left = 384
    Top = 216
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
        Value = '(11)'
      end>
    object spStoreCheckForAktForSotrudCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spStoreCheckForAktForSotrudCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spStoreCheckForAktForSotrudNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object spStoreCheckForAktForSotrudAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spStoreCheckForAktForSotrudDateContract: TDateTimeField
      FieldName = 'DateContract'
    end
    object spStoreCheckForAktForSotrudNomContract: TStringField
      FieldName = 'NomContract'
      FixedChar = True
    end
    object spStoreCheckForAktForSotrudContractNo: TSmallintField
      FieldName = 'ContractNo'
    end
    object spStoreCheckForAktForSotrudSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object spStoreCheckForAktForSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spStoreCheckForAktForSotrudCP: TBCDField
      FieldName = 'CP'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForAktForSotrudCF: TBCDField
      FieldName = 'CF'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForAktForSotrudSP: TBCDField
      FieldName = 'SP'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForAktForSotrudSF: TBCDField
      FieldName = 'SF'
      Precision = 32
      Size = 3
    end
    object spStoreCheckForAktForSotrudOplata: TBCDField
      FieldName = 'Oplata'
      Precision = 32
      Size = 5
    end
    object spStoreCheckForAktForSotrudPlanOplata: TBCDField
      FieldName = 'PlanOplata'
      Precision = 32
      Size = 5
    end
    object spStoreCheckForAktForSotrudSummaConst: TBCDField
      FieldName = 'SummaConst'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForAktForSotrudPercentOplat: TBCDField
      FieldName = 'PercentOplat'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForAktForSotrudSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForAktForSotrudSummaOplatV: TBCDField
      FieldName = 'SummaOplatV'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForAktForSotrudBonusOnOplat: TBCDField
      FieldName = 'BonusOnOplat'
      Precision = 18
      Size = 2
    end
    object spStoreCheckForAktForSotrudPriceCount: TBCDField
      FieldName = 'PriceCount'
      Precision = 10
      Size = 2
    end
    object spStoreCheckForAktForSotrudPercentCount: TBCDField
      FieldName = 'PercentCount'
      Precision = 10
      Size = 2
    end
    object spStoreCheckForAktForSotrudITOG: TBCDField
      FieldName = 'ITOG'
      Precision = 32
      Size = 5
    end
  end
  object spStoreCheckForSelectedCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StoreCheckForSelectedCompany'
    Left = 200
    Top = 216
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
        Name = '@Companys'
        ParamType = ptInput
        Value = '(518)'
      end>
  end
  object dsStoreCheckForSelectedCompany: TDataSource
    DataSet = spStoreCheckForSelectedCompany
    Left = 200
    Top = 264
  end
  object frxReport8: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.438361088000000000
    ReportOptions.LastChange = 41919.504928067130000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport8GetValue
    Left = 400
    Top = 424
    Datasets = <
      item
        DataSet = frxDBStoreCheckForSelectedCompany
        DataSetName = 'frxDBStoreCheckForSelectedCompany'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBStoreCheckForSelectedCompany: TfrxDBDataset
    UserName = 'frxDBStoreCheckForSelectedCompany'
    CloseDataSource = False
    DataSource = dsStoreCheckForSelectedCompany
    Left = 200
    Top = 312
  end
  object spStoreCheckForVedomost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StoreCheckForGroupContract'
    Left = 544
    Top = 216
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
        Name = '@GroupNo'
        ParamType = ptInput
        Value = '(1)'
      end>
  end
  object dsStoreCheckForVedomost: TDataSource
    DataSet = spStoreCheckForVedomost
    Left = 544
    Top = 264
  end
  object frxDBStoreCheckForVedomost: TfrxDBDataset
    UserName = 'frxDBStoreCheckForVedomost'
    CloseDataSource = False
    DataSource = dsStoreCheckForVedomost
    Left = 544
    Top = 312
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 696
    Top = 416
  end
  object spNaklROnColnPrice: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.NaklROnColnPrice'
    Left = 48
    Top = 216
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
        Name = '@Services'
        ParamType = ptInput
        Value = '(1)'
      end>
  end
  object dsNaklROnColnPrice: TDataSource
    DataSet = spNaklROnColnPrice
    Left = 48
    Top = 264
  end
  object frxUserDataset2: TfrxUserDataSet
    UserName = 'frxUserDataset2'
    OnCheckEOF = frxUserDataset2CheckEOF
    OnFirst = frxUserDataset2First
    OnNext = frxUserDataset2Next
    Left = 48
    Top = 360
  end
  object frxReport9: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.518027245400000000
    ReportOptions.LastChange = 38754.674011296290000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport9GetValue
    Left = 456
    Top = 424
    Datasets = <
      item
        DataSet = frxUserDataset2
        DataSetName = 'frxUserDataset2'
      end
      item
        DataSet = frxDBNaklROnColnPrice
        DataSetName = 'frxDBNaklROnColnPrice'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBNaklROnColnPrice: TfrxDBDataset
    UserName = 'frxDBNaklROnColnPrice'
    CloseDataSource = False
    DataSource = dsNaklROnColnPrice
    Left = 48
    Top = 312
  end
  object quGetColnPriceName: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select ColnPriceName '
      'from ColnPrice'
      'where ColnPriceNo=:ColnPriceNo')
    Left = 640
    Top = 152
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'ColnPriceNo'
        ParamType = ptInput
        Value = 0
      end>
    object quGetColnPriceNameColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      Origin = 'BASE.ColnPrice.ColnPriceName'
      FixedChar = True
    end
  end
  object frxDBSelfPost: TfrxDBDataset
    UserName = 'frxDBSelfPost'
    CloseDataSource = False
    DataSet = quSelfPost
    Left = 720
    Top = 104
  end
end
