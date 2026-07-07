object fmOtchets11: TfmOtchets11
  Left = 32
  Top = 197
  Width = 1207
  Height = 590
  Caption = 'fmOtchets11'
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
    Top = 20
    Width = 228
    Height = 316
    Caption = #1055#1088#1086#1089#1088#1086#1095#1082#1072' '#1087#1086' '#1087#1072#1088#1090#1085#1077#1088#1072#1084
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 256
    Top = 20
    Width = 228
    Height = 316
    Caption = #1054#1090#1095#1077#1090' '#1087#1086' '#1087#1072#1088#1090#1085#1077#1088#1072#1084
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 492
    Top = 20
    Width = 198
    Height = 237
    Caption = #1054#1090#1095#1077#1090#1099' '#1087#1086' '#1085#1077#1076#1086#1074#1086#1079#1072#1084
    TabOrder = 2
  end
  object GroupBox4: TGroupBox
    Left = 10
    Top = 354
    Width = 228
    Height = 179
    Caption = #1054#1073#1086#1088#1072#1095#1080#1074#1072#1077#1084#1086#1089#1090#1100' '#1050#1045#1043
    TabOrder = 3
  end
  object GroupBox5: TGroupBox
    Left = 256
    Top = 354
    Width = 228
    Height = 90
    Caption = #1055#1088#1086#1076#1072#1078#1080' '#1087#1086' '#1075#1088#1091#1087#1087#1072#1084' '#1090#1086#1074#1072#1088#1072' '#8470'1'
    TabOrder = 4
  end
  object GroupBox6: TGroupBox
    Left = 256
    Top = 453
    Width = 228
    Height = 90
    Caption = #1055#1088#1086#1076#1072#1078#1080' '#1087#1086' '#1075#1088#1091#1087#1087#1072#1084' '#1090#1086#1074#1072#1088#1072' '#8470'2'
    TabOrder = 5
  end
  object GroupBox7: TGroupBox
    Left = 492
    Top = 266
    Width = 198
    Height = 159
    Caption = #1044#1086#1083#1075#1080' '#1087#1086' '#1075#1088#1091#1087#1087#1072#1084' '#1082#1083#1080#1077#1085#1090#1086#1074
    TabOrder = 6
  end
  object GroupBox8: TGroupBox
    Left = 492
    Top = 443
    Width = 198
    Height = 90
    Caption = #1054#1090#1095#1077#1090' '#1087#1086' '#1087#1086#1089#1077#1097#1077#1085#1080#1103#1084
    TabOrder = 7
  end
  object GroupBox9: TGroupBox
    Left = 699
    Top = 20
    Width = 188
    Height = 99
    Caption = #1052#1077#1085#1077#1076#1078#1077#1088#1099' '#1087#1086' '#1085#1072#1082#1083#1072#1076#1085#1099#1084
    TabOrder = 8
  end
  object GroupBox10: TGroupBox
    Left = 699
    Top = 128
    Width = 188
    Height = 110
    Caption = #1052#1077#1085#1077#1076#1078#1077#1088#1099' '#1087#1086' '#1076#1077#1085#1100#1075#1072#1084
    TabOrder = 9
  end
  object GroupBox11: TGroupBox
    Left = 896
    Top = 20
    Width = 241
    Height = 99
    Caption = #1084#1077#1085#1077#1076#1078#1077#1088#1099' '#1087#1086' '#1076#1077#1085#1100#1075#1072#1084' '#1087#1086' '#1075#1088#1091#1087#1087#1072#1084
    TabOrder = 10
  end
  object dsDebtOutOnPost: TDataSource
    DataSet = spDebtOutOnPost
    Left = 96
    Top = 112
  end
  object spDebtOutOnPost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DebtOutOnPost'
    Left = 96
    Top = 48
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDate
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = '@DateEnd'
        ParamType = ptInput
      end>
    object spDebtOutOnPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spDebtOutOnPostTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
    object spDebtOutOnPostSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object spDebtOutOnPostDayOut: TSmallintField
      FieldName = 'DayOut'
    end
    object spDebtOutOnPostMinDate: TDateTimeField
      FieldName = 'MinDate'
    end
    object spDebtOutOnPostSummaSale: TBCDField
      FieldName = 'SummaSale'
      Precision = 18
      Size = 2
    end
    object spDebtOutOnPostSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Precision = 18
      Size = 3
    end
    object spDebtOutOnPostSummaOplatV: TBCDField
      FieldName = 'SummaOplatV'
      Precision = 18
      Size = 3
    end
  end
  object frxDBDebtOutOnPost: TfrxDBDataset
    UserName = 'frxDBDebtOutOnPost'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Name=Name'
      'TipName=TipName'
      'SummaDolg=SummaDolg'
      'DayOut=DayOut'
      'MinDate=MinDate'
      'SummaSale=SummaSale'
      'SummaOplat=SummaOplat'
      'SummaOplatV=SummaOplatV')
    DataSource = dsDebtOutOnPost
    Left = 96
    Top = 168
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 40715.518808576400000000
    ReportOptions.LastChange = 40716.419321365700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    Left = 96
    Top = 232
    Datasets = <>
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
      PrintOnPreviousPage = True
      object ReportTitle1: TfrxReportTitle
        Height = 64.252010000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 113.385900000000000000
          Top = 3.779530000000001000
          Width = 566.929500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[NamePost]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo5: TfrxMemoView
          Left = 113.385900000000000000
          Top = 22.677180000000000000
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1057#8249' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176)
        end
        object Memo6: TfrxMemoView
          Top = 45.354360000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 83.149660000000000000
          Top = 45.354360000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 162.519790000000000000
          Top = 45.354360000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 226.771800000000000000
          Top = 45.354360000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 340.157700000000000000
          Top = 45.354360000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#176)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 453.543600000000000000
          Top = 45.354360000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 574.488560000000000000
          Top = 45.354360000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111' '#1057#8218#1056#176#1057#1026#1057#8249)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118110240000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        DataSet = fmNaklR.frxDBData1
        DataSetName = 'frxDBData1'
        RowCount = 0
        object Memo7: TfrxMemoView
          Width = 75.590600000000000000
          Height = 15.118110236220500000
          Memo.UTF8 = (
            '[frxDBData1."DateNakl"]')
        end
        object Memo9: TfrxMemoView
          Left = 83.149660000000000000
          Width = 68.031540000000000000
          Height = 15.118110236220500000
          Memo.UTF8 = (
            '[frxDBData1."Nom"]')
        end
        object Memo11: TfrxMemoView
          Left = 162.519790000000000000
          Width = 56.692950000000000000
          Height = 15.118110236220500000
          Memo.UTF8 = (
            '[frxDBData1."BuhName"]')
        end
        object Memo13: TfrxMemoView
          Left = 226.771800000000000000
          Width = 105.826840000000000000
          Height = 15.118110236220500000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBData1."Summa"]')
        end
        object Memo15: TfrxMemoView
          Left = 340.157700000000000000
          Width = 105.826840000000000000
          Height = 15.118110236220500000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBData1."SummaTara"]')
        end
        object Memo17: TfrxMemoView
          Left = 453.543600000000000000
          Width = 105.826840000000000000
          Height = 15.118110236220500000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBData1."SummaDolg"]')
        end
        object Memo19: TfrxMemoView
          Left = 574.488560000000000000
          Width = 105.826840000000000000
          Height = 15.118110236220500000
          Memo.UTF8 = (
            
              '[IIF(<frxDBData1."TipTara"> >=3,'#39#1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1056#1029#1056#176#1057#1039#39','#39#1056#8217#1056#1109#1056#183#1056#1030#1057#1026 +
              #1056#176#1057#8218#1056#1029#1056#176#1057#1039#39')]')
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 15.118120000000000000
        Top = 264.567100000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 642.419312530000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 226.771800000000000000
          Top = 3.779529999999994000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBData1."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 83.149660000000000000
          Top = 3.779529999999994000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115':')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 340.157700000000000000
          Top = 3.779529999999994000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBData1."SummaTara">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 453.543600000000000000
          Top = 3.779529999999994000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBData1."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object quSaldo: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT ('
      
        ' ISNULL((select Sum((R.Kol-ISNULL(R.KolBreak,0)-ISNULL(R.KolSub,' +
        '0)+ISNULL(R.KolAdd,0))*R.PriceOut) Summa -- '#1088#1072#1089#1093#1086#1076#1099
      ' from NaklR, Rashod as R '
      ' where DateNakl<:DateBegin'
      '  and  R.NaklNo= NaklR.NaklNo'
      '  and  Buh in %Tip'
      '  and  PostNo=:PostNo'
      '  and  NaklR.ToArh=0'
      '  and  NaklR.ServiceNo<>6),0)'
      '+'
      
        ' ISNULL((select SUM((Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISN' +
        'ULL(KolAdd,0))*Price) SummaTara -- '#1090#1072#1088#1072' '#1088#1072#1089#1093#1086#1076#1099
      ' from  NaklR,RashodTara'
      ' where DateNakl<:DateBegin'
      '  and  RashodTara.TipTara>=3'
      '  and  Buh in %Tip'
      '  and  PostNo=:PostNo'
      '  and  NaklR.NaklNo=RashodTara.NaklNo'
      '  and  NaklR.ToArh=0'
      '  and  NaklR.ServiceNo<>6),0)'
      '-'
      
        ' ISNULL((select Sum((P.Kol-IsNull(P.KolBreak,0))*Price) Summa --' +
        ' '#1087#1088#1080#1093#1086#1076#1099
      ' from NaklP , Prihod as P'
      ' where DateNakl<:DateBegin'
      '  and  Buh in %Tip'
      '  and  PostNo=:PostNo'
      '  and  NaklP.ToArh=0'
      '  and  P.NaklNo=NaklP.NaklNo),0)'
      '-'
      ' ISNULL((select Sum(PT.Kol*Price) Summa --'#1090#1072#1088#1072' '#1087#1088#1080#1093#1086#1076#1099
      ' from NaklP , PrihodTara as PT'
      ' where DateNakl<:DateBegin'
      '  and  TipTara>=3'
      '  and  Buh in %Tip'
      '  and  PostNo=:PostNo'
      '  and  PT.NaklNo=NaklP.NaklNo),0)'
      '+'
      ' ISNULL((select Sum(Summa) Summa -- '#1087#1083#1072#1090#1077#1078#1080' '#1088#1072#1089#1093#1086#1076#1099
      ' from PlatR'
      ' where DatePlat <:DateBegin'
      '  and  Buh in %Tip'
      '  and  PostNo=:PostNo),0)'
      '-'
      ' ISNULL((select Sum(Summa) Summa -- '#1087#1083#1072#1090#1077#1078#1080' '#1087#1088#1080#1093#1086#1076#1099
      ' from PlatP_'
      ' where DatePlat <:DateBegin'
      '  and  Buh in %Tip'
      '  and  PostNo=:PostNo),0)'
      '-'
      
        ' ISNULL((select Sum(case tip when 1 then Summa when 2 then -Summ' +
        'a end) Summa -- '#1087#1088#1086#1095#1080#1077' '#1076#1086#1082#1091#1084#1077#1085#1090#1099
      ' from OtherDoc'
      ' where DateDoc <:DateBegin'
      '  and  Buh in %Tip'
      '  and  PostNo=:PostNo),0)'
      '- '
      
        ' ISNULL((select IsNull(Sum(ISNULL(SummaOut,0)-ISNULL(SummaRetTar' +
        'a,0)),0) Summa  -- '#1074#1086#1079#1074#1088#1072#1090#1099
      ' from NaklRRet'
      ' where DateNakl<:DateBegin'
      '  and  Buh in %Tip'
      '  and  PostNo=:PostNo),0)'
      ') SaldoBegin'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 296
    Top = 40
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quSaldoSaldoBegin: TBCDField
      FieldName = 'SaldoBegin'
      Precision = 32
      Size = 2
    end
  end
  object quNaklP: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklP.DateNakl,NaklP.Nom,CASE WHEN NaklP.TipTara = 3 THEN' +
        ' ISNULL(NaklP.Summa,0)+ISNULL(NaklP.SummaTara,0) ELSE ISNULL(Nak' +
        'lP.Summa,0) END Summa ,NaklP.SummaDolg,'
      '       NaklP.TipTara,NaklP.SummaTara,TipNakl.TipName BuhName,'
      '       NaklP.SummaBreak '
      'from NaklP join TipNakl on (TipNakl.TipNo=NaklP.Buh)'
      'where (PostNo=:PostNo)       and'
      '      (DateNakl>=:DateBegin) and'
      '      (DateNakl<=:DateEnd)   and'
      '      (Buh in %Tip )         and'
      '      (ToArh<>1)  and'
      '      (Summa <> 0 or SummaTara<>0)'
      'order by DateNakl '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 376
    Top = 40
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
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
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklPSumma: TBCDField
      FieldName = 'Summa'
      Precision = 19
      Size = 2
    end
    object quNaklPSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object quNaklPTipTara: TSmallintField
      FieldName = 'TipTara'
    end
    object quNaklPSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklPBuhName: TStringField
      FieldName = 'BuhName'
      FixedChar = True
      Size = 6
    end
    object quNaklPSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Precision = 18
      Size = 2
    end
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo, NaklR.DateNakl, NaklR.Nom, NaklR.SummaDolg,'
      '       TipNakl.TipName BuhName ,VidNaklR.VidNaklName,'
      
        '       SUM(RashodAll.Summa) Summa, SUM(RashodAll.SummaSaleTara) ' +
        'SummaSaleTara,'
      
        '       SUM(RashodAll.SummaRetTara) SummaRetTara, SUM(RashodAll.S' +
        'ummaKor) SummaKor'
      'from TipNakl, VidNaklR, NaklR join  '
      
        ' (select NaklR.NaklNo, SUM(Kol*PriceOut ) Summa,0 SummaSaleTara,' +
        '0 SummaRetTara,'
      
        '        SUM((ISNULL(KolAdd,0)-ISNULL(KolSub,0)-ISNULL(KolBreak,0' +
        '))*PriceOut) SummaKor'
      ' from NaklR, Rashod'
      ' where   NaklR.DateNakl >=:DateBegin '
      '    and  NaklR.DateNakl <=:DateEnd   '
      '    and  NaklR.NaklNo=Rashod.NaklNo  '
      '    and  NaklR.PostNo=:PostNo'
      '    and  Summa>0'
      '    and  NaklR.ToArh=0'
      '    and  NaklR.Buh in %Tip'
      '    and  NaklR.ServiceNo<>6'
      ' group by NaklR.NaklNo'
      ' union all'
      ' select NaklR.NaklNo, '
      
        '        CASE WHEN RashodTara.TipTara >= 3 THEN SUM(Kol*Price) EL' +
        'SE 0 END Summa,'
      
        '        CASE WHEN RashodTara.TipTara >= 3 THEN SUM(Kol*Price) EL' +
        'SE 0 END SummaSaleTara,'
      
        '        CASE WHEN RashodTara.TipTara < 3  THEN SUM((Kol-ISNULL(K' +
        'olBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAdd,0))*Price) ELSE 0 END ' +
        'SummaRetTara,'
      
        '        CASE WHEN RashodTara.TipTara >= 3 THEN SUM((ISNULL(KolAd' +
        'd,0)-ISNULL(KolSub,0)-ISNULL(KolBreak,0))*Price) ELSE 0 END Summ' +
        'aKor'
      ' from NaklR, RashodTara'
      ' where   NaklR.DateNakl >=:DateBegin '
      '    and  NaklR.DateNakl <=:DateEnd   '
      '    and  NaklR.NaklNo=RashodTara.NaklNo  '
      '    and  NaklR.PostNo=:PostNo'
      '    and  NaklR.ToArh=0'
      '    and  NaklR.Buh in %Tip'
      '    and  NaklR.ServiceNo<>6'
      ' group by NaklR.NaklNo, RashodTara.TipTara)as RashodAll'
      ' on NaklR.NaklNo = RashodAll.NaklNo'
      'where   NaklR.DateNakl>=:DateBegin '
      '   and  NaklR.DateNakl<=:DateEnd   '
      '   and  NaklR.Buh = TipNakl.TipNo'
      '   and  NaklR.VidNaklNo = VidNaklR.VidNaklNo'
      '   and  NaklR.PostNo=:PostNo'
      '   and  (RashodAll.Summa>0 or RashodAll.SummaRetTara > 0)'
      '   and  NaklR.ToArh=0'
      '   and NaklR.Buh in %Tip'
      '   and NaklR.ServiceNo<>6'
      
        'group by NaklR.NaklNo, NaklR.DateNakl, NaklR.Nom, NaklR.SummaDol' +
        'g,'
      '         TipNakl.TipName ,VidNaklR.VidNaklName'
      'order by NaklR.DateNakl, NaklR.naklNo')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 296
    Top = 96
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
        DataType = ftInteger
        Name = 'PostNo'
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
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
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
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object quNaklRVidNaklName: TStringField
      FieldName = 'VidNaklName'
      FixedChar = True
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quNaklRSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Precision = 32
      Size = 9
    end
    object quNaklRSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Precision = 32
      Size = 7
    end
    object quNaklRSummaKor: TBCDField
      FieldName = 'SummaKor'
      Precision = 32
      Size = 8
    end
    object quNaklRBuhName: TStringField
      FieldName = 'BuhName'
      FixedChar = True
      Size = 6
    end
  end
  object quPlatR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PlatR.DatePlat,PlatR.Nom,PlatR.Summa,PlatR.Spravka,'
      '       TipNakl.TipName NameBuh'
      'from PlatR join TipNakl on (PlatR.Buh=TipNakl.TipNo)'
      'where (PostNo=:PostNo)       and'
      '      (DatePlat>=:DateBegin) and'
      '      (DatePlat<=:DateEnd)   and'
      '      (PlatR.Buh in %Tip)'
      'order by DatePlat')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 376
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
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
      Size = 55
    end
    object quPlatRNameBuh: TStringField
      FieldName = 'NameBuh'
      FixedChar = True
      Size = 6
    end
  end
  object quPlatP: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Nom,DatePlat,Summa,Spravka,TipNakl.TipName NameBuh'
      'from PlatP_ PlatP join TipNakl on (PlatP.Buh=TipNakl.TipNo)'
      'where (PostNo=:PostNo)       and'
      '      (DatePlat>=:DateBegin) and'
      '      (DatePlat<=:DateEnd)   and'
      '      (Buh in %Tip)'
      'order by DatePlat')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 296
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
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
    object quPlatPNom: TIntegerField
      FieldName = 'Nom'
    end
    object quPlatPDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object quPlatPSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quPlatPSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 55
    end
    object quPlatPNameBuh: TStringField
      FieldName = 'NameBuh'
      FixedChar = True
      Size = 6
    end
  end
  object quOtherDocP: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select OtherDoc.DateDoc,TipsOtherDoc.NameTipOtherDoc,'
      '       OtherDoc.Summa,OtherDoc.Spravka'
      'from OtherDoc,TipsOtherDoc'
      'where (OtherDoc.DateDoc>=:DateBegin) and'
      '      (OtherDoc.DateDoc<=:DateEnd)   and'
      '      (OtherDoc.PostNo=:PostNo)      and'
      '      (OtherDoc.Tip= 1)               and'
      '      (OtherDoc.TipOtherDoc=TipsOtherDoc.TipOtherDoc) and'
      '      (OtherDoc.Buh in %Tip)  '
      'order by OtherDoc.DateDoc')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 376
    Top = 152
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
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quOtherDocPDateDoc: TDateTimeField
      FieldName = 'DateDoc'
    end
    object quOtherDocPNameTipOtherDoc: TStringField
      FieldName = 'NameTipOtherDoc'
      FixedChar = True
    end
    object quOtherDocPSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quOtherDocPSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 50
    end
  end
  object quOtherDocR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select OtherDoc.DateDoc,TipsOtherDoc.NameTipOtherDoc,'
      '       OtherDoc.Summa,OtherDoc.Spravka'
      'from OtherDoc,TipsOtherDoc'
      'where (OtherDoc.DateDoc>=:DateBegin) and'
      '      (OtherDoc.DateDoc<=:DateEnd)   and'
      '      (OtherDoc.PostNo=:PostNo)      and'
      '      (OtherDoc.Tip= 2)               and'
      '      (OtherDoc.TipOtherDoc=TipsOtherDoc.TipOtherDoc) and'
      '      (OtherDoc.Buh in %Tip)  '
      'order by OtherDoc.DateDoc')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 296
    Top = 240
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
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object DateTimeField1: TDateTimeField
      FieldName = 'DateDoc'
    end
    object StringField1: TStringField
      FieldName = 'NameTipOtherDoc'
      FixedChar = True
    end
    object BCDField1: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object StringField2: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 50
    end
  end
  object quNaklRRet: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklRRet.Nom,NaklRRet.DateNakl,ISNULL(NaklRRet.SummaOut,0' +
        ')-ISNULL(NaklRRet.SummaRetTara,0) Summa,'
      '       TipNakl.TipName,NaklRRet.SummaRetTara'
      'from NaklRRet,TipNakl'
      'where NaklRRet.PostNo=:PostNo and'
      '      NaklRRet.DateNakl>=:DateBegin and'
      '      NaklRRet.DateNakl<=:DateEnd and'
      '      NaklRRet.Buh=TipNakl.TipNo and'
      '      NaklRRet.Buh in %_Buh'
      'order by DateNakl,Nom'
      '')
    Macros = <
      item
        DataType = ftString
        Name = '_Buh'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 376
    Top = 240
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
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
    object quNaklRRetNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklRRetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRRetSumma: TBCDField
      FieldName = 'Summa'
      Precision = 19
      Size = 2
    end
    object quNaklRRetTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
    object quNaklRRetSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Precision = 18
      Size = 2
    end
  end
  object spErrorLogisticsList: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ErrorLogisticsList'
    Left = 560
    Top = 56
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
        Name = '@TipReason'
        ParamType = ptInput
      end>
    object spErrorLogisticsListDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spErrorLogisticsListNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spErrorLogisticsListNom: TIntegerField
      FieldName = 'Nom'
    end
    object spErrorLogisticsListBuhName: TStringField
      FieldName = 'BuhName'
      FixedChar = True
      Size = 5
    end
    object spErrorLogisticsListPostName: TStringField
      FieldName = 'PostName'
      FixedChar = True
      Size = 30
    end
    object spErrorLogisticsListSumSub: TBCDField
      FieldName = 'SumSub'
      Precision = 18
      Size = 2
    end
    object spErrorLogisticsListSumAdd: TBCDField
      FieldName = 'SumAdd'
      Precision = 18
      Size = 2
    end
    object spErrorLogisticsListReason: TStringField
      FieldName = 'Reason'
      FixedChar = True
      Size = 30
    end
    object spErrorLogisticsListSotrud1: TStringField
      FieldName = 'Sotrud1'
      FixedChar = True
      Size = 50
    end
    object spErrorLogisticsListSumOnS1: TBCDField
      FieldName = 'SumOnS1'
      Precision = 18
      Size = 2
    end
    object spErrorLogisticsListSotrud2: TStringField
      FieldName = 'Sotrud2'
      FixedChar = True
      Size = 50
    end
    object spErrorLogisticsListSumOnS2: TBCDField
      FieldName = 'SumOnS2'
      Precision = 18
      Size = 2
    end
  end
  object spErrorLogisticsSotrudList: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ErrorLogisticsSotrudList'
    Left = 560
    Top = 112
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
        Value = 36526d
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = 36526d
      end
      item
        DataType = ftString
        Name = '@TipReason'
        ParamType = ptInput
      end>
    object spErrorLogisticsSotrudListTipSotrud: TStringField
      FieldName = 'TipSotrud'
      FixedChar = True
      Size = 22
    end
    object spErrorLogisticsSotrudListSotrud: TStringField
      FieldName = 'Sotrud'
      FixedChar = True
      Size = 50
    end
    object spErrorLogisticsSotrudListDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spErrorLogisticsSotrudListNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spErrorLogisticsSotrudListNom: TIntegerField
      FieldName = 'Nom'
    end
    object spErrorLogisticsSotrudListPostName: TStringField
      FieldName = 'PostName'
      FixedChar = True
      Size = 30
    end
    object spErrorLogisticsSotrudListSumOnS1: TBCDField
      FieldName = 'SumOnS1'
      Precision = 18
      Size = 2
    end
  end
  object spErrorLogisticsSotrud: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ErrorLogisticsSotrud'
    Left = 560
    Top = 176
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
        Value = 36892d
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = 36892d
      end
      item
        DataType = ftString
        Name = '@TipReason'
        ParamType = ptInput
      end>
    object spErrorLogisticsSotrudTipSotrud: TStringField
      FieldName = 'TipSotrud'
      FixedChar = True
      Size = 22
    end
    object spErrorLogisticsSotrudSotrud: TStringField
      FieldName = 'Sotrud'
      FixedChar = True
      Size = 50
    end
    object spErrorLogisticsSotrudSumOnS1: TBCDField
      FieldName = 'SumOnS1'
      Precision = 32
      Size = 2
    end
  end
  object spTurnoverKEG: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TurnoverKEG'
    Left = 88
    Top = 384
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
      end
      item
        DataType = ftBoolean
        Name = '@Pr'
        ParamType = ptInput
      end>
    object spTurnoverKEGName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spTurnoverKEGAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spTurnoverKEGNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spTurnoverKEGDolg: TBCDField
      FieldName = 'Dolg'
      Precision = 32
      Size = 2
    end
    object spTurnoverKEGRashod: TBCDField
      FieldName = 'Rashod'
      Precision = 32
      Size = 2
    end
  end
  object spTurnoverKEGTotal: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TurnoverKEG'
    Left = 96
    Top = 456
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
      end
      item
        DataType = ftBoolean
        Name = '@Pr'
        ParamType = ptInput
      end>
    object StringField5: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object BCDField2: TBCDField
      FieldName = 'Dolg'
      Precision = 32
      Size = 2
    end
    object BCDField3: TBCDField
      FieldName = 'Rashod'
      Precision = 32
      Size = 2
    end
  end
  object quSaleTovarGroup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Sotrud.SotrudName, TovarGroup.TovarGroupName, Tovar.NameT' +
        'ovar, '
      
        '       SUM(Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAdd' +
        ',0)) Kol, Tovar.MakeWeight,'
      
        '       SUM(Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAdd' +
        ',0))/Tovar.MakeWeight Koeff ,'
      
        '       SUM(Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAdd' +
        ',0))*Tovar.Weight Weight'
      'FROM NaklR, Rashod, Sotrud,'
      
        '     Tovar left outer join TovarGroup on Tovar.TovarGroupNo = To' +
        'varGroup.TovarGroupNo'
      'WHERE NaklR.NaklNo = Rashod.NaklNo'
      ' and  NaklR.SotrudNo = Sotrud.SotrudNo'
      ' and  Rashod.TovarNo = Tovar.TovarNo'
      ' and  Tovar.CompanyNo in %Companyes'
      ' and  NaklR.DateNakl between :DateBegin and :DateEnd'
      ' and  NaklR.SotrudNo in %Sotruds'
      ' and  NaklR.VidNaklNo in %VidNakl'
      ' and  NaklR.Buh <> 4'
      
        'GROUP BY Sotrud.SotrudName, TovarGroup.TovarGroupName, Tovar.Nam' +
        'eTovar,Tovar.MakeWeight,Tovar.Weight'
      
        'ORDER BY Sotrud.SotrudName, TovarGroup.TovarGroupName, Tovar.Nam' +
        'eTovar')
    Macros = <
      item
        DataType = ftString
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 336
    Top = 392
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
      end>
    object quSaleTovarGroupSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quSaleTovarGroupTovarGroupName: TStringField
      FieldName = 'TovarGroupName'
      FixedChar = True
      Size = 200
    end
    object quSaleTovarGroupNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quSaleTovarGroupKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quSaleTovarGroupMakeWeight: TBCDField
      FieldName = 'MakeWeight'
      Precision = 18
      Size = 3
    end
    object quSaleTovarGroupKoeff: TBCDField
      FieldName = 'Koeff'
      Precision = 32
      Size = 6
    end
    object quSaleTovarGroupWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
  end
  object quSaleTovarGroup2: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT SotrudName, TovarGroupName,SUM(Kol) Kol, SUM(Summa) Summa' +
        ', Count(*) KolTT'
      'FROM ('
      
        ' SELECT Sotrud.SotrudName, TovarGroup.TovarGroupName,NaklR.PostN' +
        'o,NaklR.AddressNo,  '
      
        '        SUM(Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAd' +
        'd,0)) Kol, '
      
        '        SUM((Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolA' +
        'dd,0))*PriceOut) Summa'
      ' FROM NaklR, Rashod, Sotrud, '
      
        '      Tovar left outer join TovarGroup on Tovar.TovarGroupNo = T' +
        'ovarGroup.TovarGroupNo'
      ' WHERE NaklR.NaklNo = Rashod.NaklNo'
      '  and  NaklR.SotrudNo = Sotrud.SotrudNo'
      '  and  Rashod.TovarNo = Tovar.TovarNo'
      '  and  Tovar.TovarGroupNo in %Companyes'
      '  and  NaklR.DateNakl between :DateBegin and :DateEnd'
      '  and  NaklR.SotrudNo in %Sotruds'
      '  and  NaklR.VidNaklNo in %VidNakl'
      '  and  NaklR.Buh <> 4'
      
        ' GROUP BY Sotrud.SotrudName, TovarGroup.TovarGroupName,NaklR.Pos' +
        'tNo,NaklR.AddressNo'
      
        ' HAVING SUM(Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAd' +
        'd,0)) <> 0) as q'
      'GROUP BY SotrudName, TovarGroupName'
      'ORDER BY SotrudName, TovarGroupName')
    Macros = <
      item
        DataType = ftString
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 336
    Top = 488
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
      end>
    object quSaleTovarGroup2SotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quSaleTovarGroup2TovarGroupName: TStringField
      FieldName = 'TovarGroupName'
      FixedChar = True
      Size = 200
    end
    object quSaleTovarGroup2Kol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quSaleTovarGroup2Summa: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
    object quSaleTovarGroup2KolTT: TIntegerField
      FieldName = 'KolTT'
    end
  end
  object quDolgPostGroup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.Nom as ['#1053#1086#1084#1077#1088'], NaklR.DateNakl as ['#1044#1072#1090#1072' '#1085#1072#1082#1083'], Nakl' +
        'R.DateOpl as ['#1044#1072#1090#1072' '#1086#1087#1083'], '
      
        '          TipNakl.TipName as ['#1058#1080#1087'], Post.Name as ['#1055#1086#1082#1091#1087#1072#1090#1077#1083#1100'], A' +
        'ddressPost.Address as ['#1040#1076#1088#1077#1089'],'
      '          NaklR.Summa as ['#1057#1091#1084#1084#1072'], NaklR.SummaDolg as ['#1044#1086#1083#1075'],'
      '        case'
      
        '         when(DateOpl>=floor(convert(float,GetDate())) ) then co' +
        'nvert(VarChar(5),(convert(int,DateOpl-floor(convert(float,GetDat' +
        'e())))))'
      '        else'
      '         convert(VarChar(5),'#39':-('#39')'
      '        end as ['#1054#1089#1090'. '#1076#1085#1077#1081']'
      ''
      'from NaklR join Post on (Post.PostNo=NaklR.PostNo)'
      
        '           join AddressPost on (NaklR.AddressNo = AddressPost.Ad' +
        'dressNo and Post.PostNo = AddressPost.PostNo)'
      '           join TipNakl on (NaklR.Buh=TipNakl.TipNo)'
      
        '           join PostToGroupPost on NaklR.PostNo = PostToGroupPos' +
        't.PostNo'
      'where PostToGroupPost.GroupPostNo in %_Group'
      ' and  NaklR.Buh in %_Buh'
      ' and  NaklR.SummaDolg > 0'
      ' and  NaklR.ToArh = 0'
      ' and'
      '      ( '
      
        '         EXISTS (select * from Rashod where Rashod.NaklNo = Nakl' +
        'R.NaklNo) or'
      '         EXISTS (select * from RashodTara, Tara '
      '                      where RashodTara.NaklNo = NaklR.NaklNo'
      '                          and RashodTara.TaraNo = Tara.TaraNo '
      '                          and ISNULL(Tara.TipTaraNo,0) <> 3'
      '                     )'
      '       ) '
      ''
      'order by  NaklR.DateNakl, NaklR.Nom')
    Macros = <
      item
        DataType = ftString
        Name = '_Group'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_Buh'
        ParamType = ptInput
        Value = '(0)'
      end>
    Left = 568
    Top = 296
    object quDolgPostGroupBDEDesigner: TIntegerField
      FieldName = #1053#1086#1084#1077#1088
    end
    object quDolgPostGroupBDEDesigner2: TDateTimeField
      FieldName = #1044#1072#1090#1072' '#1085#1072#1082#1083
    end
    object quDolgPostGroupBDEDesigner3: TDateTimeField
      FieldName = #1044#1072#1090#1072' '#1086#1087#1083
    end
    object quDolgPostGroupBDEDesigner4: TStringField
      FieldName = #1058#1080#1087
      FixedChar = True
      Size = 6
    end
    object quDolgPostGroupBDEDesigner5: TStringField
      FieldName = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
      FixedChar = True
      Size = 30
    end
    object quDolgPostGroupBDEDesigner6: TStringField
      FieldName = #1040#1076#1088#1077#1089
      FixedChar = True
      Size = 200
    end
    object quDolgPostGroupBDEDesigner7: TBCDField
      FieldName = #1057#1091#1084#1084#1072
      Precision = 18
      Size = 2
    end
    object quDolgPostGroupBDEDesigner8: TBCDField
      FieldName = #1044#1086#1083#1075
      Precision = 18
      Size = 2
    end
    object quDolgPostGroupBDEDesigner9: TStringField
      FieldName = #1054#1089#1090'. '#1076#1085#1077#1081
      FixedChar = True
      Size = 5
    end
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 568
    Top = 344
  end
  object spVisitsPlanFact: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.VisitsPlanFact'
    Left = 568
    Top = 472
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
        Name = '@Sotrud'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftSmallint
        Name = '@Mode'
        ParamType = ptInput
        Value = '1'
      end>
  end
  object quNaklRM: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl,'
      '       Post.Name,AddressPost.Address,'
      
        '       CASE WHEN NaklR.VidNaklNo=5 THEN NaklR.Summa ELSE 0 END S' +
        'ummaPr,'
      
        '       CASE WHEN NaklR.VidNaklNo<>5 THEN NaklR.Summa ELSE 0 END ' +
        'Summa,     '
      '       NaklR.SummaTara,'
      '       Sotrud.SotrudName,VidNaklR.VidNaklName,TipNakl.TipName'
      'from NaklR join Post on NaklR.PostNo=Post.PostNo'
      
        '           join AddressPost on NaklR.AddressNo=AddressPost.Addre' +
        'ssNo and Post.PostNo=AddressPost.PostNo'
      '           join Sotrud on NaklR.SotrudNo=Sotrud.SotrudNo'
      '           join VidNaklR on NaklR.VidnaklNo= VidNaklR.VidNaklNo'
      '           join TipNakl on TipNakl.TipNo=NaklR.Buh'
      'where NaklR.DateNakl between :DateBegin and :DateEnd'
      '  and NaklR.Buh in %_Buh  '
      '  and NaklR.VidNaklNo in %_VidNakl'
      '  and %_Sotruds'
      'order by Sotrud.SotrudName,NaklR.Datenakl,NaklR.NaklNo')
    Macros = <
      item
        DataType = ftString
        Name = '_Buh'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_VidNakl'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_Sotruds'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 760
    Top = 48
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
      end>
    object quNaklRMNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklRMNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRMDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRMName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRMAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 200
    end
    object quNaklRMSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRMSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklRMSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quNaklRMVidNaklName: TStringField
      FieldName = 'VidNaklName'
      FixedChar = True
    end
    object quNaklRMSummaPr: TBCDField
      FieldName = 'SummaPr'
      Precision = 18
      Size = 2
    end
    object quNaklRMTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
  end
  object quPlat: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select P.PlatNo, P.Nom, P.DatePlat,'
      '          Post.Name, P.Summa, PN.Summa SummaPN,'
      '          TipNakl.TipName, Sotrud.SotrudName, '
      '          NaklR.NaklNo, NaklR.Nom NomRN, NaklR.DateNakl'
      
        'from PlatP_ P join PlatToNakl PN on P.PlatNo=PN.PlatNo and PN.Ti' +
        'p=1'
      '              join NaklR  on NaklR.NaklNo = PN.NaklNo'
      '              join Post   on NaklR.PostNo = Post.PostNo'
      '              join Sotrud on NaklR.SotrudNo = Sotrud.SotrudNo'
      '              join TipNakl on P.Buh=TipNakl.TipNo'
      'where P.DatePlat between :DateBegin and :DateEnd'
      '  and P.Buh in %_Buh  '
      '  and %_Sotruds'
      'order by Sotrud.SotrudName,P.DatePlat,Post.Name')
    Macros = <
      item
        DataType = ftString
        Name = '_Buh'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_Sotruds'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 760
    Top = 160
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
      end>
    object quPlatPlatNo: TIntegerField
      FieldName = 'PlatNo'
    end
    object quPlatNom: TIntegerField
      FieldName = 'Nom'
    end
    object quPlatDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object quPlatName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPlatSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quPlatSummaPN: TBCDField
      FieldName = 'SummaPN'
      Precision = 18
      Size = 2
    end
    object quPlatTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
    object quPlatSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPlatNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quPlatNomRN: TIntegerField
      FieldName = 'NomRN'
    end
    object quPlatDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
  end
  object quPlatGr: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select GroupSotrudName,SotrudName,'
      
        '       SUM(SummaKASSA) SummaKASSA, SUM(Summabank) SummaBank, SUM' +
        '(Summa) Summa'
      'from'
      ' (select   GS.GroupSotrudName, Sotrud.SotrudName,'
      
        '         CASE WHEN P.Buh =3  THEN  PN.Summa ELSE 0 END SummaKASS' +
        'A,'
      
        '         CASE WHEN P.Buh <>3 THEN  PN.Summa ELSE 0 END SummaBank' +
        ','
      '         PN.Summa'
      
        ' from PlatP_ P join PlatToNakl PN on P.PlatNo=PN.PlatNo and PN.T' +
        'ip=1'
      '                      join NaklR  on NaklR.NaklNo = PN.NaklNo'
      
        '                      join Sotrud on NaklR.SotrudNo = Sotrud.Sot' +
        'rudNo'
      
        '                      join GroupSotrud GS on GS.GroupSotrudNo =S' +
        'otrud.GroupNo'
      ' where P.DatePlat between :DateBegin and :DateEnd'
      '     and  GS.GroupSotrudNo in %_Groups) as Q'
      'group by GroupSotrudName, SotrudName'
      'order by GroupSotrudName, SotrudName')
    Macros = <
      item
        DataType = ftString
        Name = '_Groups'
        ParamType = ptInput
        Value = '(0)'
      end>
    Left = 968
    Top = 48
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
      end>
    object quPlatGrGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quPlatGrSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPlatGrSummaKASSA: TBCDField
      FieldName = 'SummaKASSA'
      Precision = 32
      Size = 2
    end
    object quPlatGrSummaBank: TBCDField
      FieldName = 'SummaBank'
      Precision = 32
      Size = 2
    end
    object quPlatGrSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 2
    end
  end
end
