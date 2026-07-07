object fmReport: TfmReport
  Left = 160
  Top = 273
  Width = 640
  Height = 246
  Caption = 'fmReport'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.502997210600000000
    ReportOptions.LastChange = 39338.427371238430000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 24
    Top = 160
    Datasets = <
      item
        DataSet = frxDBPlatP
        DataSetName = 'frxDBPlatP'
      end
      item
        DataSet = frxDBPlatR
        DataSetName = 'frxDBPlatR'
      end>
    Variables = <>
    Style = <>
  end
  object frxDBPlatP: TfrxDBDataset
    UserName = 'frxDBPlatP'
    CloseDataSource = False
    OpenDataSource = False
    DataSource = dsPlatP
    Left = 8
    Top = 104
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 600
    Top = 160
  end
  object dsPlatP: TDataSource
    DataSet = quPlatP
    Left = 8
    Top = 56
  end
  object quPlatR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select PlatRNS.DatePlat,PlatRNS.Nom,PlatRNS.Summa,PlatRNS.Spravk' +
        'a,'
      
        '       Post.Name NamePost,FinCentre.FinCentreNo,FinCentre.FinCen' +
        'treName'
      'from PlatRNS,Post,FinCentre'
      'where PlatRNS.DatePlat>=:DateBegin and'
      '      PlatRNS.DatePlat<=:DateEnd   and'
      '      PlatRNS.PostNo=Post.PostNo   and'
      '      PlatRNS.FinCentreNo=FinCentre.FinCentreNo'
      'union all'
      
        'select PlatRKassa.DatePlat,PlatRKassa.Nom,PlatRKassa.Summa,PlatR' +
        'Kassa.Spravka,'
      
        '       PostKassa.NamePost,FinCentre.FinCentreNo,FinCentre.FinCen' +
        'treName'
      'from PlatRKassa,PostKassa,FinCentre'
      'where PlatRKassa.DatePlat>=:DateBegin and'
      '      PlatRKassa.DatePlat<=:DateEnd   and'
      '      PlatRKassa.Buh = 3 and'
      '      PlatRKassa.PostNo=PostKassa.PostNo and'
      '      PlatRKassa.FinCentreNo=FinCentre.FinCentreNo'
      'order by FinCentre.FinCentreNo,DatePlat,Nom'
      ''
      ' '
      ' ')
    Left = 64
    Top = 8
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2003'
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
    object quPlatRDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object quPlatRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quPlatRSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quPlatRSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 250
    end
    object quPlatRNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 50
    end
    object quPlatRFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
    end
    object quPlatRFinCentreName: TStringField
      FieldName = 'FinCentreName'
      FixedChar = True
      Size = 50
    end
  end
  object dsPlatR: TDataSource
    DataSet = quPlatR
    Left = 64
    Top = 56
  end
  object frxDBPlatR: TfrxDBDataset
    UserName = 'frxDBPlatR'
    CloseDataSource = False
    DataSource = dsPlatR
    Left = 64
    Top = 104
  end
  object quPlatPShort: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select PlatPNS.DatePlat,CONVERT(Int,null) Nom,SUM(PlatPNS.Summa)' +
        ' Summa,CONVERT(VarChar(55),'#39'??'#39') Spravka,'
      '       CONVERT(VarChar(30),'#39#39') NamePost'
      'from PlatPNS'
      'where PlatPNS.DatePlat>=:DateBegin and'
      '      PlatPNS.DatePlat<=:DateEnd   and'
      '      %_where'
      'group by PlatPNS.DatePlat'
      'union all'
      
        'select PlatPKassa.DatePlat,PlatPKassa.Nom,PlatPKassa.Summa,PlatP' +
        'Kassa.Spravka,'
      '       PostKassa.NamePost'
      'from PlatPKassa,PostKassa'
      'where PlatPKassa.DatePlat>=:DateBegin and'
      '      PlatPKassa.DatePlat<=:DateEnd   and'
      '      PlatPKassa.Buh = 3 and'
      '      PlatPKassa.PostNo=PostKassa.PostNo and'
      '      %_where'
      'order by DatePlat,Nom'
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
    Left = 136
    Top = 8
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2003'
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
    object quPlatPShortDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object quPlatPShortNom: TIntegerField
      FieldName = 'Nom'
    end
    object quPlatPShortSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 2
    end
    object quPlatPShortSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 250
    end
    object quPlatPShortNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 50
    end
  end
  object dsPlatPShort: TDataSource
    DataSet = quPlatPShort
    Left = 136
    Top = 56
  end
  object frxDBPlatPShort: TfrxDBDataset
    UserName = 'frxDBPlatPShort'
    CloseDataSource = False
    DataSource = dsPlatPShort
    Left = 136
    Top = 104
  end
  object quPlatRGroupPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sum(PlatR.Summa) Summa, Post.Name NamePost,'
      '       FinCentre.FinCentreNo,FinCentre.FinCentreName'
      'from PlatR, Post, FinCentre'
      'where PlatR.DatePlat>=:DateBegin    and'
      '      PlatR.DatePlat<=:DateEnd      and'
      '      PlatR.Buh     = 3             and'
      '      PlatR.PostNo  = Post.PostNo   and'
      '      FinCentre.FinCentreNo=PlatR.FinCentreNo'
      'group by Post.Name,FinCentre.FinCentreNo,FinCentre.FinCentreName'
      'union all'
      'select SUM(PlatRKassa.Summa) Summa,PostKassa.NamePost,'
      '       FinCentre.FinCentreNo,FinCentre.FinCentreName'
      'from PlatRKassa,PostKassa, FinCentre'
      'where PlatRKassa.DatePlat>=:DateBegin and'
      '      PlatRKassa.DatePlat<=:DateEnd   and'
      '      PlatRKassa.Buh = 3 and'
      '      PlatRKassa.PostNo=PostKassa.PostNo and'
      '      FinCentre.FinCentreNo=PlatRKassa.FinCentreNo'
      
        'group by PostKassa.NamePost,FinCentre.FinCentreNo,FinCentre.FinC' +
        'entreName'
      'order by FinCentre.FinCentreNo,NamePost'
      '')
    Left = 232
    Top = 8
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2003'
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
    object quPlatRGroupPostSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.PlatPKassa.Summa'
      Precision = 32
      Size = 2
    end
    object quPlatRGroupPostNamePost: TStringField
      FieldName = 'NamePost'
      Origin = 'BASE.PostKassa.NamePost'
      FixedChar = True
      Size = 50
    end
    object quPlatRGroupPostFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
    end
    object quPlatRGroupPostFinCentreName: TStringField
      FieldName = 'FinCentreName'
      FixedChar = True
      Size = 50
    end
  end
  object dsPlatRGroupPost: TDataSource
    DataSet = quPlatRGroupPost
    Left = 232
    Top = 56
  end
  object frxDBPlatRGroupPost: TfrxDBDataset
    UserName = 'frxDBPlatRGroupPost'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Summa=Summa'
      'NamePost=NamePost'
      'FinCentreNo=FinCentreNo'
      'FinCentreName=FinCentreName')
    DataSource = dsPlatRGroupPost
    Left = 232
    Top = 104
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.502997384290000000
    ReportOptions.LastChange = 39353.350072511570000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport2GetValue
    Left = 232
    Top = 152
    Datasets = <
      item
        DataSet = frxDBPlatGroupTipPlat
        DataSetName = 'frxDBPlatGroupTipPlat'
      end>
    Variables = <>
    Style = <>
  end
  object quPlatP: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select PlatPNS.DatePlat,PlatPNS.Nom,PlatPNS.Summa,PlatPNS.Spravk' +
        'a,'
      
        '       Post.Name NamePost,FinCentre.FinCentreNo,FinCentre.FinCen' +
        'treName'
      'from PlatPNS,Post,FinCentre'
      'where PlatPNS.DatePlat>=:DateBegin and'
      '      PlatPNS.DatePlat<=:DateEnd   and'
      '      PlatPNS.PostNo=Post.PostNo and'
      '      PlatPNS.FinCentreNo=FinCentre.FinCentreNo and'
      '      %_where'
      'union all'
      
        'select PlatPKassa.DatePlat,PlatPKassa.Nom,PlatPKassa.Summa,PlatP' +
        'Kassa.Spravka,'
      
        '       PostKassa.NamePost,FinCentre.FinCentreNo,FinCentre.FinCen' +
        'treName'
      'from PlatPKassa,PostKassa,FinCentre'
      'where PlatPKassa.DatePlat>=:DateBegin and'
      '      PlatPKassa.DatePlat<=:DateEnd   and'
      '      PlatPKassa.PostNo=PostKassa.PostNo  and'
      '      PlatPKassa.Buh = 3 and'
      '      PlatPKassa.FinCentreNo=FinCentre.FinCentreNo and'
      '      %_where2'
      'order by FinCentre.FinCentreNo,DatePlat,Nom'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_where2'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 8
    Top = 8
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
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quPlatPDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object quPlatPNom: TIntegerField
      FieldName = 'Nom'
    end
    object quPlatPSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quPlatPSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 250
    end
    object quPlatPNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 50
    end
    object quPlatPFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
    end
    object quPlatPFinCentreName: TStringField
      FieldName = 'FinCentreName'
      FixedChar = True
      Size = 50
    end
  end
  object quPlatGroupTipPlat: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Sum(PlatR.Summa) Summa, TipPlat.TipName, Post.Name NamePo' +
        'st,FinCentre.FinCentreNo,FinCentre.FinCentreName'
      'from PlatR, Post, TipPlat, FinCentre'
      'where PlatR.DatePlat>=:DateBegin    and'
      '      PlatR.DatePlat<=:DateEnd      and'
      '      PlatR.TipNo   = TipPlat.TipNo and'
      '      PlatR.Buh     = 3             and'
      '      PlatR.PostNo  = Post.PostNo   and'
      '      PlatR.FinCentreNo=FinCentre.FinCentreNo'
      
        'group by TipPlat.TipName, Post.Name,FinCentre.FinCentreNo,FinCen' +
        'tre.FinCentreName'
      'union all'
      
        'select SUM(PlatRKassa.Summa) Summa, TipPlat.TipName, PostKassa.N' +
        'amePost,FinCentre.FinCentreNo,FinCentre.FinCentreName'
      'from PlatRKassa, TipPlatKassa TipPlat, PostKassa, FinCentre'
      'where PlatRKassa.DatePlat>=:DateBegin and'
      '      PlatRKassa.DatePlat<=:DateEnd   and'
      '      PlatRKassa.TipNo=TipPlat.TipNo  and'
      '      PlatRKassa.Buh = 3              and'
      '      PlatRKassa.PostNo=PostKassa.PostNo and'
      '      PlatRKassa.FinCentreNo=FinCentre.FinCentreNo'
      
        'group by TipPlat.TipName, PostKassa.NamePost,FinCentre.FinCentre' +
        'No,FinCentre.FinCentreName'
      'order by FinCentre.FinCentreNo,TipPlat.TipName'
      ''
      ' '
      ' ')
    Left = 344
    Top = 8
    ParamData = <
      item
        DataType = ftString
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftString
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftString
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quPlatGroupTipPlatSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 2
    end
    object quPlatGroupTipPlatTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
    end
    object quPlatGroupTipPlatNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 50
    end
    object quPlatGroupTipPlatFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
    end
    object quPlatGroupTipPlatFinCentreName: TStringField
      FieldName = 'FinCentreName'
      FixedChar = True
      Size = 50
    end
  end
  object frxDBPlatGroupTipPlat: TfrxDBDataset
    UserName = 'frxDBPlatGroupTipPlat'
    CloseDataSource = False
    DataSource = dsPlatGroupTipPlat
    Left = 344
    Top = 104
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.502997384290000000
    ReportOptions.LastChange = 39341.005367476850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport3GetValue
    Left = 344
    Top = 152
    Datasets = <
      item
        DataSet = frxDBPlatGroupTipPlat
        DataSetName = 'frxDBPlatGroupTipPlat'
      end>
    Variables = <>
    Style = <>
  end
  object dsPlatGroupTipPlat: TDataSource
    DataSet = quPlatGroupTipPlat
    Left = 344
    Top = 56
  end
  object dsPlatOnTip: TDataSource
    DataSet = quPlatOnTip
    Left = 448
    Top = 56
  end
  object frxDBPlatOnTip: TfrxDBDataset
    UserName = 'frxDBPlatOnTip'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Summa=Summa'
      'TipName=TipName'
      'NamePost=NamePost'
      'Spravka=Spravka'
      'FinCentreNo=FinCentreNo'
      'FinCentreName=FinCentreName')
    DataSource = dsPlatOnTip
    Left = 456
    Top = 104
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.502997384290000000
    ReportOptions.LastChange = 39353.350700405090000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport3GetValue
    Left = 448
    Top = 152
    Datasets = <
      item
        DataSet = frxDBPlatOnTip
        DataSetName = 'frxDBPlatOnTip'
      end>
    Variables = <>
    Style = <>
  end
  object quPlatOnTip: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select PlatRKassa.Summa, TipPlat.TipName, PostKassa.NamePost, Pl' +
        'atRKassa.Spravka,'
      '       PlatRKassa.FinCentreNo,FinCentre.FinCentreName'
      'from PlatRKassa, TipPlatKassa TipPlat, PostKassa, FinCentre'
      'where PlatRKassa.DatePlat>=:DateBegin and'
      '      PlatRKassa.DatePlat<=:DateEnd   and'
      '      PlatRKassa.TipNo=TipPlat.TipNo and'
      '      PlatRKassa.PostNo=PostKassa.PostNo and'
      '      PlatRKassa.Buh = 3 and'
      '      PlatRKassa.FinCentreNo=FinCentre.FinCentreNo and'
      '      %_where'
      
        'order by PlatRKassa.FinCentreNo,TipPlat.TipName, PostKassa.NameP' +
        'ost'
      ''
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 448
    Top = 8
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
    object quPlatOnTipSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.PlatRKassa.Summa'
      Precision = 18
      Size = 2
    end
    object quPlatOnTipTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.TipPlatKassa.TipName'
      FixedChar = True
    end
    object quPlatOnTipNamePost: TStringField
      FieldName = 'NamePost'
      Origin = 'BASE.PostKassa.NamePost'
      FixedChar = True
      Size = 50
    end
    object quPlatOnTipSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.PlatRKassa.Spravka'
      FixedChar = True
      Size = 250
    end
    object quPlatOnTipFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
      Origin = 'BASE.PlatRKassa.FinCentreNo'
    end
    object quPlatOnTipFinCentreName: TStringField
      FieldName = 'FinCentreName'
      Origin = 'BASE.FinCentre.FinCentreName'
      FixedChar = True
      Size = 50
    end
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 521
    Top = 160
  end
  object quPlatP1: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PlatPNS.DatePlat,PlatPNS.Summa,PlatPNS.Spravka,'
      '       Post.Name NamePost'
      'from PlatPNS,Post'
      'where PlatPNS.DatePlat>=:DateBegin and'
      '      PlatPNS.DatePlat<=:DateEnd   and'
      '      PlatPNS.PostNo=Post.PostNo and'
      '      %_where'
      'GROUP BY PlatPNS.DatePlat,PlatPNS.Summa,PlatPNS.Spravka,'
      '       Post.Name'
      'having count(*) > 1'
      'union all'
      'select PlatPKassa.DatePlat,PlatPKassa.Summa,PlatPKassa.Spravka,'
      '       PostKassa.NamePost'
      'from PlatPKassa,PostKassa'
      'where PlatPKassa.DatePlat>=:DateBegin and'
      '      PlatPKassa.DatePlat<=:DateEnd   and'
      '      PlatPKassa.PostNo=PostKassa.PostNo  and'
      '      PlatPKassa.Buh = 3 and'
      '      %_where2'
      
        'GROUP BY PlatPKassa.DatePlat,PlatPKassa.Summa,PlatPKassa.Spravka' +
        ','
      '       PostKassa.NamePost'
      'having count(*) > 1'
      'order by DatePlat'
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_where2'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 520
    Top = 8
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
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object DateTimeField1: TDateTimeField
      FieldName = 'DatePlat'
    end
    object BCDField1: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object StringField1: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 250
    end
    object StringField2: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 50
    end
  end
  object dsPlatP1: TDataSource
    DataSet = quPlatP1
    Left = 520
    Top = 56
  end
  object frxDBPlatP1: TfrxDBDataset
    UserName = 'frxDBPlatP1'
    CloseDataSource = False
    OpenDataSource = False
    DataSource = dsPlatP1
    Left = 528
    Top = 104
  end
  object quPlatR1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PlatRNS.DatePlat,PlatRNS.Summa,PlatRNS.Spravka,'
      '       Post.Name NamePost'
      'from PlatRNS,Post'
      'where PlatRNS.DatePlat>=:DateBegin and'
      '      PlatRNS.DatePlat<=:DateEnd   and'
      '      PlatRNS.PostNo=Post.PostNo'
      'GROUP BY PlatRNS.DatePlat,PlatRNS.Summa,PlatRNS.Spravka,'
      '       Post.Name'
      'HAVING Count(*)>1'
      'union all'
      'select PlatRKassa.DatePlat,PlatRKassa.Summa,PlatRKassa.Spravka,'
      '       PostKassa.NamePost'
      'from PlatRKassa,PostKassa'
      'where PlatRKassa.DatePlat>=:DateBegin and'
      '      PlatRKassa.DatePlat<=:DateEnd   and'
      '      PlatRKassa.Buh = 3 and'
      '      PlatRKassa.PostNo=PostKassa.PostNo '
      
        'GROUP BY PlatRKassa.DatePlat,PlatRKassa.Summa,PlatRKassa.Spravka' +
        ','
      '       PostKassa.NamePost'
      'HAVING Count(*)>1'
      'order by DatePlat'
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 584
    Top = 8
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2003'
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
    object DateTimeField2: TDateTimeField
      FieldName = 'DatePlat'
    end
    object BCDField2: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object StringField3: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 250
    end
    object StringField4: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 50
    end
  end
  object dsPlatR1: TDataSource
    DataSet = quPlatR1
    Left = 584
    Top = 56
  end
  object frxDBPlatR1: TfrxDBDataset
    UserName = 'frxDBPlatR1'
    CloseDataSource = False
    DataSource = dsPlatR1
    Left = 592
    Top = 112
  end
end
