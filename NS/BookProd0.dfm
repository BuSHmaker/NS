object fmBookProd: TfmBookProd
  Left = 206
  Top = 84
  Width = 228
  Height = 178
  Caption = 'fmBookProd'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 32
    Top = 56
  end
  object dsReestrNaklM: TDataSource
    DataSet = quReestrNaklM
    Left = 104
    Top = 8
  end
  object quReestrNaklM: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R.T' +
        'ipDocNo,'
      
        '       Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS) NotPlatNDS' +
        ',Post.NameLong,CONVERT(Decimal(18,2),Summa) Summa,'
      '       CONVERT(Decimal(18,2),SummaNDS) SummaNDS,R.IsExport,'
      '       CONVERT(Bit,0) IsCorrect, Post.TipNDS'
      'from ReestrNalogNaklM R,Post'
      'where (R.PostNo=Post.PostNo)     and'
      '      (R.DateReestr>=:DateBegin) and'
      '      (R.DateReestr<=:DateEnd)   and'
      '      (R.TipDocNo=-1)'
      'union all'
      
        'select R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R.T' +
        'ipDocNo,'
      
        '       Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS) NotPlatNDS' +
        ',Post.NameLong,CONVERT(Decimal(18,2),SUM(NaklR.Summa+ISNULL(Summ' +
        'aSaleTara,0))) Summa,'
      
        '       CONVERT(Decimal(18,2),Sum((NaklR.Summa+ISNULL(SummaSaleTa' +
        'ra,0))/6)) SummaNDS,R.IsExport,'
      '       CONVERT(Bit,0) IsCorrect, Post.TipNDS'
      'from ReestrNalogNaklM R,Post,NaklR,ReestrNalogNaklD RD'
      'where (R.PostNo=Post.PostNo)     and'
      '      (R.DateReestr>=:DateBegin) and'
      '      (R.DateReestr<=:DateEnd)   and'
      '      (R.ReestrNo=RD.ReestrNo)   and'
      '      (RD.DocNo=NaklR.NaklNo)    and'
      '      (R.TipDocNo=2) and'
      '      (TipReestr=1)'
      
        'group by R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R' +
        '.TipDocNo,'
      
        '         Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS),Post.Nam' +
        'eLong,R.IsExport, Post.TipNDS'
      'union all'
      
        'select R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R.T' +
        'ipDocNo,'
      
        '       Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS) NotPlatNDS' +
        ',Post.NameLong,'
      
        '       CONVERT(Decimal(18,2),SUM(ISNULL(NaklR.SummaAdd,0)-ISNULL' +
        '(NaklR.SummaBreak,0)-ISNULL(NaklR.SummaSub,0))) Summa,'
      
        '       CONVERT(Decimal(18,2),SUM((ISNULL(NaklR.SummaAdd,0)-ISNUL' +
        'L(NaklR.SummaBreak,0)-ISNULL(NaklR.SummaSub,0)))/6) SummaNDS,'
      '       R.IsExport,   CONVERT(Bit,1) AS IsCorrect, Post.TipNDS'
      'from ReestrNalogNaklM R,Post,NaklR,ReestrNalogNaklD RD'
      'where (R.PostNo=Post.PostNo)     and'
      '      (R.DateReestr>=:DateBegin) and'
      '      (R.DateReestr<=:DateEnd)   and'
      '      (R.ReestrNo=RD.ReestrNo)   and'
      '      (RD.DocNo=NaklR.NaklNo)    and'
      '      (R.TipDocNo=2)             and'
      '      (R.TipReestr=2)'
      
        'group by R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R' +
        '.TipDocNo,'
      
        '         Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS),Post.Nam' +
        'eLong,R.IsExport,R.TipReestr, Post.TipNDS'
      'union all'
      
        'select R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R.T' +
        'ipDocNo,'
      
        '       Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS) NotPlatNDS' +
        ',Post.NameLong,CONVERT(Decimal(18,2),(R.Summa)) Summa,'
      '       CONVERT(Decimal(18,2),(R.SummaNDS)) SummaNDS,R.IsExport,'
      '       CONVERT(Bit,1) IsCorrect, Post.TipNDS'
      'from ReestrNalogNaklM R,Post,ReestrNalogNaklD RD'
      'where (R.PostNo=Post.PostNo)     and'
      '      (R.DateReestr>=:DateBegin) and'
      '      (R.DateReestr<=:DateEnd)   and'
      '      (R.ReestrNo=RD.ReestrNo)   and'
      '      (R.TipDocNo=1) and'
      '      (TipReestr=2)'
      
        'group by R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R' +
        '.TipDocNo,R.SummaNDS,R.Summa,'
      
        '         Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS),Post.Nam' +
        'eLong,R.IsExport, Post.TipNDS'
      'union all'
      
        'select R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R.T' +
        'ipDocNo,'
      
        '       Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS) NotPlatNDS' +
        ',Post.NameLong,CONVERT(Decimal(18,2),SUM(PlatP.Summa)) Summa,'
      
        '       CONVERT(Decimal(18,2),Sum(PlatP.Summa/6)) SummaNDS,R.IsEx' +
        'port,'
      '       CONVERT(Bit,0) IsCorrect, Post.TipNDS'
      'from ReestrNalogNaklM R,Post,PlatP,ReestrNalogNaklD RD'
      'where (R.PostNo=Post.PostNo)     and'
      '      (R.DateReestr>=:DateBegin) and'
      '      (R.DateReestr<=:DateEnd)   and'
      '      (R.ReestrNo=RD.ReestrNo)   and'
      '      (RD.DocNo=PlatP.PlatNo)    and'
      '      (R.TipDocNo=5) and'
      '      (TipReestr=1)'
      
        'group by R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R' +
        '.TipDocNo,'
      
        '         Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS),Post.Nam' +
        'eLong,R.IsExport, Post.TipNDS'
      'union all'
      
        'select R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R.T' +
        'ipDocNo,'
      
        '       Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS) NotPlatNDS' +
        ',Post.NameLong,-CONVERT(Decimal(18,2),SUM(ISNULL(NaklRRet.SummaO' +
        'ut,0)-ISNULL(SummaRetTara,0))) Summa,'
      
        '       CONVERT(Decimal(18,2),-SUM(ISNULL(NaklRRet.SummaOut,0)-IS' +
        'NULL(SummaRetTara,0))/6) SummaNDS,R.IsExport,'
      '       CONVERT(Bit,0) IsCorrect, Post.TipNDS'
      'from ReestrNalogNaklM R,Post,NaklRRet,ReestrNalogNaklD RD'
      'where (R.PostNo=Post.PostNo)     and'
      '      (R.DateReestr>=:DateBegin) and'
      '      (R.DateReestr<=:DateEnd)   and'
      '      (R.ReestrNo=RD.ReestrNo)   and'
      '      (RD.DocNo=NaklRRet.NaklNo)    and'
      '      (R.TipDocNo=11)'
      
        'group by R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R' +
        '.TipDocNo,'
      
        '         Post.CodeNDS,Convert(SmallInt,Post.NotPlatNDS),Post.Nam' +
        'eLong,R.IsExport, Post.TipNDS'
      'order by R.DateReestr,R.NalogNom'
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <>
    Left = 32
    Top = 8
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptUnknown
        Value = 37377d
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptUnknown
        Value = 37407d
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptUnknown
      end>
    object quReestrNaklMReestrNo: TIntegerField
      FieldName = 'ReestrNo'
    end
    object quReestrNaklMNalogNom: TStringField
      FieldName = 'NalogNom'
      Size = 10
    end
    object quReestrNaklMPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quReestrNaklMName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quReestrNaklMTipDocNo: TSmallintField
      FieldName = 'TipDocNo'
    end
    object quReestrNaklMCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Size = 12
    end
    object quReestrNaklMNameLong: TStringField
      FieldName = 'NameLong'
      Size = 80
    end
    object quReestrNaklMNotPlatNDS: TSmallintField
      FieldName = 'NotPlatNDS'
    end
    object quReestrNaklMDateReestr: TDateTimeField
      FieldName = 'DateReestr'
    end
    object quReestrNaklMSumma: TBCDField
      FieldName = 'Summa'
      Size = 2
    end
    object quReestrNaklMSummaNDS: TBCDField
      FieldName = 'SummaNDS'
      Size = 2
    end
    object quReestrNaklMIsExport: TBooleanField
      FieldName = 'IsExport'
    end
    object quReestrNaklMIsCorrect: TBooleanField
      FieldName = 'IsCorrect'
    end
    object quReestrNaklMTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object frxDBReestrNaklM: TfrxDBDataset
    UserName = 'frxDBReestrNaklM'
    CloseDataSource = False
    DataSource = dsReestrNaklM
    Left = 168
    Top = 8
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.519440185200000000
    ReportOptions.LastChange = 38735.515875208330000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnBeforePrint = frxReport2BeginDoc
    OnGetValue = frxReport2GetValue
    Left = 64
    Top = 104
    Datasets = <
      item
        DataSet = frxDBReestrNaklM
        DataSetName = 'frxDBReestrNaklM'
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
        Height = 351.496290000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo17: TfrxMemoView
          Top = 211.653680000000000000
          Width = 306.141930000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1115#1056#177#1057#1027#1057#1039#1056#1110' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107'  '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1057#8211#1056#1030' ('#1057#1026#1056#1109#1056#177#1057#8211#1057#8218', '#1056#1111#1056#1109#1057#1027#1056#187#1057 +
              #1107#1056#1110'), '#1056#1111#1056#1109' '#1057#1039#1056#1108#1056#1105#1057#8230' '#1056#1030#1056#1105#1056#1029#1056#1105#1056#1108#1056#176#1057#8221' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1056#181' '#1056#183#1056#1109#1056#177#1056#1109#1056#1030 +
              #39#1057#1039#1056#183#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Top = 253.228510000000000000
          Width = 64.252010000000000000
          Height = 98.267780000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1110#1056#176#1056#187#1057#1034#1056#1029#1057#8211' '#1056#1109#1056#177#1057#1027#1057#1039#1056#1110#1056#1105' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107' (16+17+ 18+19)  ')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 64.252010000000000000
          Top = 253.228510000000000000
          Width = 241.889920000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#182' '#1056#1029#1056#176' '#1056#1112#1056#1105#1057#8218#1056#1029#1057#8211#1056#8470' '#1057#8218#1056#181#1057#1026#1056#1105#1057#8218#1056#1109#1057#1026#1057#8211#1057#8212' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#1105)
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 306.141930000000000000
          Top = 317.480520000000000000
          Width = 56.692950000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#183#1056#176' '#1056#1109#1056#1111#1056#1109'- '#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 419.527830000000000000
          Top = 253.228510000000000000
          Width = 192.756030000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1108#1056#1109#1057#1026#1056#1105#1056#1110#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#183' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1057#8211#1056#1030', '
            #1057#1026#1056#1109#1056#177#1057#8211#1057#8218', '#1056#1111#1056#1109#1057#1027#1056#187#1057#1107#1056#1110', '#1056#1111#1056#1109' '#1057#1039#1056#1108#1056#1105#1057#8230' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1109#1056#1108' '#1056#1029#1056#176' '
            #1056#1169#1056#1109#1056#1169#1056#176#1056#1029#1057#1107' '#1056#1030#1056#176#1057#1026#1057#8218#1057#8211#1057#1027#1057#8218#1057#1034' '#1056#1029#1056#181' '#1056#1029#1056#176#1057#1026#1056#176#1057#8230#1056#1109#1056#1030#1057#1107#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039)
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 306.141930000000000000
          Top = 211.653680000000000000
          Width = 306.141930000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#177#1057#1027#1057#1039#1056#1110' '#1056#1111#1057#1026#1056#1109#1056#1030#1056#181#1056#1169#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1108#1056#1109#1057#1026#1056#1105#1056#1110#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 306.141930000000000000
          Top = 253.228510000000000000
          Width = 113.385900000000000000
          Height = 64.252010000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1108#1056#1109#1057#1026#1056#1105#1056#1110#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1057#8211#1056#1030', '#1057#1026#1056#1109#1056#177#1057#8211#1057#8218 +
              ','#1057#8240#1056#1109' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1057#1107#1057#8221#1057#8218#1057#1034#1057#1027#1057#1039' '#1056#183#1056#176' '#1057#1027#1057#8218#1056#176#1056#1030#1056#1108'. 20%')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 419.527830000000000000
          Top = 291.023810000000000000
          Width = 192.756030000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#183#1056#176' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 419.527830000000000000
          Top = 317.480520000000000000
          Width = 102.047310000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#183#1056#176' '#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1109#1057#1035' 0%'
            '(+,-)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 612.283860000000000000
          Top = 211.653680000000000000
          Width = 113.385900000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#1109#1056#1030'. '#1057#1026#1056#1109#1056#183#1057#1026#1056#176#1057#8230#1057#1107#1056#1029#1056#1108#1057#1107' '#1056#183' '#1056#1111#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1057#1107' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1057#1107', '#1057 +
              #1026#1056#1109#1056#177#1057#8211#1057#8218', '#1056#1111#1056#1109#1057#1027#1056#187#1057#1107#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 612.283860000000000000
          Top = 253.228510000000000000
          Width = 60.472480000000000000
          Height = 98.267780000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1057#8222#1056#1109#1057#1026#1056#1112#1056#176' '#1057#1026#1056#1109#1056#183#1057#1026#1056#176#1057#8230'. ('#1056#177#1056#176#1057#1026#1057#8218#1056#181#1057#1026', '#1056#1109#1056#1111#1056#187#1056#176#1057#8218#1056#176' '#1056#183' '#1057#1026'/'#1057#1026')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 672.756340000000000000
          Top = 253.228510000000000000
          Width = 52.913420000000000000
          Height = 98.267780000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1169#1056#176#1057#8218#1056#176' '#1056#1111#1057#1026#1056#1109#1056#1030#1056#181#1056#1169#1056#181#1056#1029' '#1056#1029#1057#1039' '#1057#1026#1056#1109#1056#183#1057#1026#1056#176'- '#1057#8230#1057#1107#1056#1029#1056#1108#1057#1107)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 64.252010000000000000
          Top = 279.685220000000000000
          Width = 120.944960000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#1105#1056#1108#1056#176#1056#1112' '#1056#1119#1056#8221#1056#8217)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 64.252010000000000000
          Top = 306.141930000000000000
          Width = 60.472480000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#183#1056#176' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107'- '#1056#1030#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 124.724490000000000000
          Top = 306.141930000000000000
          Width = 60.472480000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#8221#1056#8217' '#1056#183#1056#176' '#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1109#1057#1035
            ' 20 %')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 185.196970000000000000
          Top = 279.685220000000000000
          Width = 120.944960000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1029#1056#181#1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#1105#1056#1108#1056#176#1056#1112' '#1056#1119#1056#8221#1056#8217)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 185.196970000000000000
          Top = 306.141930000000000000
          Width = 60.472480000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#183#1056#176' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107'- '#1056#1030#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 245.669450000000000000
          Top = 306.141930000000000000
          Width = 60.472480000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#8221#1056#8217' '#1056#183#1056#176' '#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1109#1057#1035
            ' 20 %')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 362.834880000000000000
          Top = 317.480520000000000000
          Width = 56.692950000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1057#1027#1057#1107#1056#1112#1056#176' '#1056#1119#1056#8221#1056#8217' (+,-)')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 521.575140000000000000
          Top = 317.480520000000000000
          Width = 90.708720000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#183#1056#1030#1057#8211#1056#187#1057#1034#1056#1029#1056#181#1056#1029#1057#8211' '#1056#1030#1057#8211#1056#1169' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' ('#1057#1027#1057#8218'.5) (+' +
              ',-)')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 15.118110240000000000
        Top = 393.071120000000000000
        Width = 1046.929810000000000000
        object Memo34: TfrxMemoView
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '15')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '16')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 124.724490000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '17')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 185.196970000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '18')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 245.669450000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '19')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 306.141930000000000000
          Width = 56.692950000000010000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '20')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 362.834880000000000000
          Width = 56.692950000000010000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '21')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 419.527830000000000000
          Width = 102.047310000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '22')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 521.575140000000100000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '23')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 612.283860000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '24')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 672.756340000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '25')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 468.661720000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBReestrNaklM
        DataSetName = 'frxDBReestrNaklM'
        RowCount = 0
        object Memo9: TfrxMemoView
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa_15]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa_16]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 124.724490000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa_17]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 185.196970000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa_18]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 245.669450000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa_19]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 306.141930000000000000
          Width = 56.692950000000010000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa_20]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 362.834880000000000000
          Width = 56.692950000000010000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa_21]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 419.527830000000000000
          Width = 102.047310000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 521.575140000000100000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 612.283860000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[FormaPlat]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 672.756340000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 15.118120000000000000
        Top = 544.252320000000100000
        Width = 1046.929810000000000000
        object Memo26: TfrxMemoView
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSumma_15]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSumma_16]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 124.724490000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSumma_17]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 185.196970000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSumma_18]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 245.669450000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSumma_19]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 306.141930000000000000
          Width = 56.692950000000010000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSumma_20]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 362.834880000000000000
          Width = 56.692950000000010000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSumma_21]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 419.527830000000000000
          Width = 102.047310000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 521.575140000000100000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
    end
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.519440185180000000
    ReportOptions.LastChange = 38727.519440185180000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 120
    Top = 104
    Datasets = <>
    Variables = <>
    Style = <>
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38735.522193564800000000
    ReportOptions.LastChange = 38819.600683229160000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 8
    Top = 104
    Datasets = <
      item
        DataSet = frxDBReestrNaklM
        DataSetName = 'frxDBReestrNaklM'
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
        Height = 215.433210000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 302.362400000000000000
          Top = 15.118119999999990000
          Width = 396.850650000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#160#1056#1109#1056#183#1056#1169#1057#8211#1056#187' '#1056#8224#1056#8224'. '#1056#8217#1056#1105#1056#1169#1056#176#1056#1029#1057#8211' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1057#8211' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056 +
              #1029#1057#8211)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 60.472480000000000000
          Width = 22.677180000000000000
          Height = 154.960730000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#183'/'#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 26.456710000000000000
          Top = 60.472480000000000000
          Width = 381.732530000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1056#176' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 26.456710000000000000
          Top = 102.047310000000000000
          Width = 60.472480000000000000
          Height = 113.385900000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1030#1056#1105#1056#1111#1056#1105#1057#1027#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 86.929190000000000000
          Top = 102.047310000000000000
          Width = 60.472480000000000000
          Height = 113.385900000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1029#1056#1109#1056#1112#1056#181#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 147.401670000000000000
          Top = 102.047310000000000000
          Width = 260.787570000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#1105#1056#1108' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107'-'#1056#1111#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 147.401670000000000000
          Top = 139.842610000000000000
          Width = 173.858380000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1029#1056#176#1056#183#1056#1030#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 321.260050000000000000
          Top = 139.842610000000000000
          Width = 86.929190000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1057#8211#1056#1029#1056#1169#1056#1105#1056#1030#1057#8211'-'#1056#1169#1057#1107#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#8470' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 408.189240000000000000
          Top = 60.472480000000000000
          Width = 96.472480000000000000
          Height = 154.960730000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#8212#1056#176#1056#1110#1056#176#1056#187#1057#1034#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#176' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105', '#1056#1030#1056#1108#1056#187#1057#1035#1057#8225#1056#176#1057#1035#1057#8225#1056#1105' '#1056 +
              #1119#1056#8221#1056#8217)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 504.661720000000000000
          Top = 60.472480000000000000
          Width = 417.543600000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1119#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1056#176' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#176' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1057#8211 +
              #1056#1030' ('#1056#1111#1056#1109#1057#1027#1056#187#1057#1107#1056#1110') '#1057#8218#1056#176' '#1056#1111#1056#1109#1057#1027#1056#187#1057#1107#1056#1110#1056#1105', '#1056#1029#1056#176#1056#1169#1056#176#1056#1029#1057#8211' '#1056#1029#1056#181#1057#1026#1056#181#1056#183#1056#1105 +
              #1056#1169#1056#181#1056#1029#1057#8218#1056#1109#1056#1112' '#1056#1029#1056#176' '#1056#1112#1056#1105#1057#8218#1056#1029#1057#8211#1056#8470' '#1057#8218#1056#181#1057#1026#1056#1105#1057#8218#1056#1109#1057#1026#1057#8211#1057#8212' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#1105 +
              ', '#1057#1039#1056#1108#1057#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 922.205320000000000000
          Top = 60.472480000000000000
          Width = 113.385900000000000000
          Height = 154.960730000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#8226#1056#1108#1057#1027#1056#1111#1056#1109#1057#1026#1057#8218' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1057#8211#1056#1030' '#1057#8218#1056#176' '#1057#1027#1057#1107#1056#1111#1057#1107#1057#8218#1056#1029#1057#8211#1057#8230' '#1057#8218#1056#176#1056#1108#1056#1109#1056#1112#1057#1107 +
              ' '#1056#181#1056#1108#1057#1027#1056#1111#1056#1109#1057#1026#1057#8218#1057#1107' '#1056#1111#1056#1109#1057#1027#1056#187#1057#1107#1056#1110' ('#1056#177#1056#176#1056#183#1056#176' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056 +
              #1029#1057#1039')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 504.661720000000000000
          Top = 102.047310000000000000
          Width = 306.141930000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1111#1057#8211#1056#1169#1056#187#1057#1039#1056#1110#1056#176#1057#1035#1057#8218#1057#1034' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1035' '#1056#183#1056#176' '#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056 +
              #1109#1057#1035)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 504.661720000000000000
          Top = 139.842610000000000000
          Width = 204.094620000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '20%')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 708.756340000000000000
          Top = 139.842610000000000000
          Width = 102.047310000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '0%')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 504.661720000000000000
          Top = 177.637910000000000000
          Width = 98.267780000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#183#1056#176' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 602.929500000000000000
          Top = 177.637910000000000000
          Width = 105.826840000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#176' '#1056#1119#1056#8221#1056#8217)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 708.756340000000000000
          Top = 177.637910000000000000
          Width = 102.047310000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#177#1056#176#1056#183#1056#176' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 810.803650000000000000
          Top = 102.047310000000000000
          Width = 111.401670000000000000
          Height = 113.385900000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#183#1056#1030#1057#8211#1056#187#1057#1034#1056#1029#1056#181#1056#1029#1057#8211' '#1056#1030#1057#8211#1056#1169' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039', '#1056#1029#1056#181' '#1057#8221' '#1056#1109 +
              #1056#177#39#1057#8221#1056#1108#1057#8218#1056#176#1056#1112#1056#1105' '#1056#1109#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107#1056#1030#1056#176#1056#1029#1056#1029#1057#1039' ('#1057#1027#1057#1107#1056#1112#1056#176' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056 +
              #1030#1056#1108#1056#1105')')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897637800000000000
        Top = 300.378170000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBReestrNaklM
        DataSetName = 'frxDBReestrNaklM'
        RowCount = 0
        Stretched = True
        object Memo30: TfrxMemoView
          Left = 3.779530000000000000
          Top = 0.000000000000011435
          Width = 22.677180000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 26.456710000000000000
          Top = 0.000000000000011435
          Width = 60.472480000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBReestrNaklM."DateReestr"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 86.929190000000000000
          Top = 0.000000000000011435
          Width = 60.472480000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBReestrNaklM."NalogNom"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 147.401670000000000000
          Top = 0.000000000000011435
          Width = 173.858380000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBReestrNaklM."NameLong"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 321.260050000000000000
          Top = 0.000000000000011435
          Width = 86.929190000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBReestrNaklM."CodeNDS"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 408.189240000000000000
          Top = 0.000000000000011435
          Width = 96.472480000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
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
            '[frxDBReestrNaklM."Summa"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 922.205320000000000000
          Top = 0.000000000000011435
          Width = 113.385900000000000000
          Height = 18.897637800000000000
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
        object Memo37: TfrxMemoView
          Left = 504.661720000000000000
          Top = 0.000000000000011435
          Width = 98.267780000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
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
            '[<frxDBReestrNaklM."Summa">-<frxDBReestrNaklM."SummaNDS">]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 602.929500000000000000
          Top = 0.000000000000011435
          Width = 105.826840000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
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
            '[frxDBReestrNaklM."SummaNDS"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 708.756340000000000000
          Top = 0.000000000000011435
          Width = 102.047310000000000000
          Height = 18.897637800000000000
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
        object Memo40: TfrxMemoView
          Left = 810.803650000000000000
          Top = 0.000000000000011435
          Width = 111.401670000000000000
          Height = 18.897637800000000000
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
      object PageHeader1: TfrxPageHeader
        Height = 18.897637800000000000
        Top = 257.008040000000000000
        Width = 1046.929810000000000000
        object Memo19: TfrxMemoView
          Left = 3.779530000000000000
          Top = -0.000000000000005940
          Width = 22.677180000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 26.456710000000000000
          Top = -0.000000000000005940
          Width = 60.472480000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 86.929190000000000000
          Top = -0.000000000000005940
          Width = 60.472480000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 147.401670000000000000
          Top = -0.000000000000005940
          Width = 173.858380000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 321.260050000000000000
          Top = -0.000000000000005940
          Width = 86.929190000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '5')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 408.189240000000000000
          Top = -0.000000000000005940
          Width = 96.472480000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '6')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 922.205320000000000000
          Top = -0.000000000000005940
          Width = 113.385900000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '11')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 504.661720000000000000
          Top = -0.000000000000005940
          Width = 98.267780000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '7')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 602.929500000000000000
          Top = -0.000000000000005940
          Width = 105.826840000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '8')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 708.756340000000000000
          Top = -0.000000000000005940
          Width = 102.047310000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '9')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 810.803650000000000000
          Top = -0.000000000000005940
          Width = 111.401670000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '10')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897637800000000000
        Top = 343.748300000000000000
        Width = 1046.929810000000000000
        object Memo41: TfrxMemoView
          Left = 3.779530000000000000
          Top = -0.000000000000028005
          Width = 404.409710000000000000
          Height = 18.897637795275600000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1057#1034#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 408.189240000000000000
          Top = -0.000000000000028005
          Width = 96.472480000000000000
          Height = 18.897637800000000000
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
            '[SUM(<frxDBReestrNaklM."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 922.205320000000000000
          Top = -0.000000000000028005
          Width = 113.385900000000000000
          Height = 18.897637795275600000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 504.661720000000000000
          Top = -0.000000000000028005
          Width = 98.267780000000000000
          Height = 18.897637800000000000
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
            
              '[SUM(<frxDBReestrNaklM."Summa">-<frxDBReestrNaklM."SummaNDS">,Ma' +
              'sterData1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 602.929500000000000000
          Top = -0.000000000000028005
          Width = 105.826840000000000000
          Height = 18.897637800000000000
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
            '[SUM(<frxDBReestrNaklM."SummaNDS">,MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 708.756340000000000000
          Top = -0.000000000000028005
          Width = 102.047310000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 810.803650000000000000
          Top = -0.000000000000028005
          Width = 111.401670000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
      end
    end
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.519461527780000000
    ReportOptions.LastChange = 38735.520896909720000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport4GetValue
    Left = 176
    Top = 104
    Datasets = <>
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
        Height = 196.535560000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 835.276130000000000000
          Width = 200.315090000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8212#1056#176#1057#8218#1056#1030#1056#181#1057#1026#1056#1169#1056#182#1056#181#1056#1029#1056#1109' '#1056#1029#1056#176#1056#1108#1056#176#1056#183#1056#1109#1056#1112' '#1056#8221#1056#1119#1056#1106' '#1056#1032#1056#1108#1057#1026#1056#176#1057#8212#1056#1029#1056#1105' '
            #1056#1030#1057#8211#1056#1169' 30.06.2005 '#1074#8222#8211'244')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 196.535560000000000000
          Top = 34.015770000000010000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#160#1056#8226#1056#8222#1056#1038#1056#1118#1056#160' '#1056#1115#1056#1118#1056#160#1056#152#1056#1114#1056#1106#1056#1116#1056#152#1056#1168' '#1056#1118#1056#1106' '#1056#8217#1056#152#1056#8221#1056#1106#1056#1116#1056#152#1056#1168' '#1056#1119#1056#1115#1056#8221#1056#1106#1056#1118#1056#1113 +
              #1056#1115#1056#8217#1056#152#1056#1168' '#1056#1116#1056#1106#1056#1113#1056#8250#1056#1106#1056#8221#1056#1116#1056#152#1056#1168)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 11.338590000000000000
          Top = 68.031540000000010000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176' '#1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#1105#1056#1108#1056#176' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107)
        end
        object Memo4: TfrxMemoView
          Left = 173.858380000000000000
          Top = 68.031540000000010000
          Width = 551.811380000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 11.338590000000000000
          Top = 90.708720000000000000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8224#1056#1029#1056#1169#1056#1105#1056#1030#1057#8211#1056#1169#1057#1107#1056#176#1056#187#1057#1034#1056#1029#1056#1105#1056#8470' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1056#1105#1056#8470' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026)
        end
        object Memo6: TfrxMemoView
          Left = 253.228510000000000000
          Top = 90.708720000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[CodeNDS]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 11.338590000000000000
          Top = 113.385900000000000000
          Width = 241.889920000000000000
          Height = 34.015770000000010000
          Memo.UTF8 = (
            
              #1056#1038#1056#1030#1057#8211#1056#1169#1056#1109#1057#8218#1057#8224#1057#8218#1056#1030#1056#1109' '#1056#1111#1057#1026#1056#1109' '#1057#1026#1056#181#1057#8221#1057#1027#1057#8218#1057#1026#1056#176#1057#8224#1057#8211#1057#1035' '#1056#1111#1056#187#1056#176#1057#8218#1056#1029#1056#1105#1056#1108#1056 +
              #176' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1057#1107' '#1056#1029#1056#176' '#1056#1169#1056#1109#1056#1169#1056#176#1056#1029#1057#1107' '#1056#1030#1056#176#1057#1026#1057#8218#1057#8211#1057#1027#1057#8218#1057#1034)
        end
        object Memo8: TfrxMemoView
          Left = 253.228510000000000000
          Top = 113.385900000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[NoSvidNDS]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 718.110700000000000000
          Top = 105.826840000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#160#1056#181#1057#8221#1057#1027#1057#8218#1057#1026' '#1057#1026#1056#1109#1056#183#1056#1111#1056#1109#1057#8225#1056#176#1057#8218#1056#1109)
        end
        object Memo10: TfrxMemoView
          Left = 839.055660000000000000
          Top = 105.826840000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo11: TfrxMemoView
          Left = 718.110700000000000000
          Top = 128.504020000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#160#1056#181#1057#8221#1057#1027#1057#8218#1057#1026' '#1056#183#1056#176#1056#1108#1057#8211#1056#1029#1057#8225#1056#181#1056#1029#1056#1109)
        end
        object Memo12: TfrxMemoView
          Left = 839.055660000000000000
          Top = 128.504020000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo13: TfrxMemoView
          Left = 718.110700000000000000
          Top = 151.181200000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8212#1056#177#1056#181#1057#1026#1057#8211#1056#1110#1056#176#1057#8218#1056#1105)
        end
        object Memo14: TfrxMemoView
          Left = 786.142240000000000000
          Top = 151.181200000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
      end
    end
  end
end
