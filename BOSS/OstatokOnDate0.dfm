object fmOstatokOndate: TfmOstatokOndate
  Left = 195
  Top = 195
  BorderStyle = bsSingle
  Caption = #1054#1089#1090#1072#1090#1082#1080' '#1085#1072' '#1076#1072#1090#1091
  ClientHeight = 727
  ClientWidth = 641
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 641
    Height = 35
    ButtonHeight = 33
    ButtonWidth = 57
    Caption = 'ToolBar1'
    EdgeBorders = [ebLeft, ebRight, ebBottom]
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Hint = #1055#1077#1095#1072#1090#1100
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 21
      OnClick = ToolButton2Click
    end
    object ToolButton3: TToolButton
      Left = 65
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 35
    Width = 313
    Height = 692
    Align = alLeft
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    TabOrder = 1
    object GroupBox4: TGroupBox
      Left = 2
      Top = 19
      Width = 309
      Height = 61
      Align = alTop
      Caption = #1044#1072#1090#1072
      TabOrder = 0
      object DateTimePicker1: TDateTimePicker
        Left = 98
        Top = 20
        Width = 130
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
    end
    object GroupBox6: TGroupBox
      Left = 2
      Top = 80
      Width = 309
      Height = 610
      Align = alClient
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 1
      object CheckListBox1: TCheckListBox
        Left = 2
        Top = 19
        Width = 305
        Height = 589
        Align = alClient
        ItemHeight = 17
        TabOrder = 0
      end
      object clbPoints: TCheckListBox
        Left = 2
        Top = 19
        Width = 305
        Height = 589
        Align = alClient
        ItemHeight = 17
        TabOrder = 1
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 313
    Top = 35
    Width = 328
    Height = 692
    Align = alClient
    Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
    TabOrder = 2
    object clbCompany: TCheckListBox
      Left = 2
      Top = 19
      Width = 324
      Height = 671
      Align = alClient
      ItemHeight = 17
      PopupMenu = PopupMenu2
      TabOrder = 0
      OnKeyDown = clbCompanyKeyDown
    end
  end
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT CompanyNo, LTRIM(CompanyName ) CompanyName1 ,IsBrand'
      'FROM  Company '
      'ORDER BY CompanyName')
    Macros = <>
    Left = 440
    Top = 104
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quCompanyCompanyName1: TStringField
      FieldName = 'CompanyName1'
      FixedChar = True
    end
    object quCompanyIsBrand: TBooleanField
      FieldName = 'IsBrand'
    end
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName'
      'from Points'
      'order by PointNo')
    Left = 144
    Top = 184
    object quPointPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quPointPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
    object quPointDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'BASE.Points.DataBaseName'
      FixedChar = True
      Size = 50
    end
  end
  object spOstatokOnDate: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OstatokOnDate'
    Left = 408
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateOst'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Company'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spOstatokOnDateTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spOstatokOnDateNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spOstatokOnDateBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object spOstatokOnDateLiters: TBCDField
      FieldName = 'Liters'
      Precision = 18
      Size = 3
    end
    object spOstatokOnDateEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object spOstatokOnDateCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spOstatokOnDateKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object spOstatokOnDateSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 6
    end
  end
  object dsOstatokOnDate: TDataSource
    DataSet = spOstatokOnDate
    Left = 416
    Top = 264
  end
  object frxDbOstatokOnDate: TfrxDBDataset
    UserName = 'frxDbOstatokOnDate'
    CloseDataSource = False
    FieldAliases.Strings = (
      'TovarNo=TovarNo'
      'NameTovar=NameTovar'
      'BarCode=BarCode'
      'Liters=Liters'
      'EdIzm=EdIzm'
      'CompanyName=CompanyName'
      'Kol=Kol'
      'Summa=Summa')
    DataSet = spOstatokOnDate
    Left = 416
    Top = 328
  end
  object frxOstatokOndate: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 41942.477287615700000000
    ReportOptions.LastChange = 41991.535260486110000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxOstatokOndateGetValue
    Left = 408
    Top = 392
    Datasets = <
      item
        DataSet = frxDbOstatokOnDate
        DataSetName = 'frxDbOstatokOnDate'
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
        Height = 30.236240000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Width = 695.433520000000000000
          Height = 22.677180000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1108#1056#1105' '#1056#1029#1056#176' '#1056#1169#1056#176#1057#8218#1057#1107' [DateOst] ')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 215.433210000000000000
        Width = 718.110700000000000000
        DataSet = frxDbOstatokOnDate
        DataSetName = 'frxDbOstatokOnDate'
        RowCount = 0
        object Memo3: TfrxMemoView
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          DataField = 'NameTovar'
          DataSet = frxDbOstatokOnDate
          DataSetName = 'frxDbOstatokOnDate'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDbOstatokOnDate."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 321.260050000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'Kol'
          DataSet = frxDbOstatokOnDate
          DataSetName = 'frxDbOstatokOnDate'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbOstatokOnDate."Kol"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 400.630180000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'Summa'
          DataSet = frxDbOstatokOnDate
          DataSetName = 'frxDbOstatokOnDate'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbOstatokOnDate."Summa"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 578.268090000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'BarCode'
          DataSet = frxDbOstatokOnDate
          DataSetName = 'frxDbOstatokOnDate'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbOstatokOnDate."BarCode"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 676.535870000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataField = 'TovarNo'
          DataSet = frxDbOstatokOnDate
          DataSetName = 'frxDbOstatokOnDate'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbOstatokOnDate."TovarNo"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 491.338900000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = frxDbOstatokOnDate
          DataSetName = 'frxDbOstatokOnDate'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<frxDbOstatokOnDate."Liters">*<frxDbOstatokOnDate."Kol">]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 381.732530000000000000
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
      object PageHeader1: TfrxPageHeader
        Height = 41.574830000000000000
        Top = 71.811070000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Width = 321.260050000000000000
          Height = 41.574830000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 321.260050000000000000
          Width = 79.370130000000000000
          Height = 41.574830000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 400.630180000000000000
          Width = 90.708720000000000000
          Height = 41.574830000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
        object Memo14: TfrxMemoView
          Left = 578.268090000000000000
          Width = 98.267780000000000000
          Height = 41.574830000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 676.535870000000000000
          Width = 41.574830000000000000
          Height = 41.574830000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 491.338900000000000000
          Width = 86.929190000000000000
          Height = 41.574830000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 298.582870000000000000
        Width = 718.110700000000000000
        object Memo16: TfrxMemoView
          Width = 321.260050000000000000
          Height = 22.677180000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 321.260050000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
            '[SUM(<frxDbOstatokOnDate."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 400.630180000000000000
          Width = 90.708720000000000000
          Height = 22.677180000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
            '[SUM(<frxDbOstatokOnDate."Summa">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 578.268090000000000000
          Width = 98.267780000000000000
          Height = 22.677180000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 676.535870000000000000
          Width = 41.574830000000000000
          Height = 22.677180000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 491.338900000000000000
          Width = 86.929190000000000000
          Height = 22.677180000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
            
              '[SUM(<frxDbOstatokOnDate."Liters">*<frxDbOstatokOnDate."Kol">,Ma' +
              'sterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 173.858380000000000000
        Width = 718.110700000000000000
        Condition = '<frxDbOstatokOnDate."CompanyName">'
        object Memo22: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Color = clSilver
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDbOstatokOnDate."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        object Memo23: TfrxMemoView
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#177#1057#1026#1056#181#1056#1029#1056#1169#1057#1107':')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 321.260050000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDbOstatokOnDate."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 400.630180000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDbOstatokOnDate."Summa">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 578.268090000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 676.535870000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 491.338900000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = fmProfitByCompany.frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDbOstatokOnDate."Liters">*<frxDbOstatokOnDate."Kol">,Ma' +
              'sterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 360
    Top = 128
    object N2: TMenuItem
      Caption = #1042#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = #1057#1085#1103#1090#1100' '#1074#1089#1077
      OnClick = N3Click
    end
    object N4: TMenuItem
      Caption = #1058#1086#1083#1100#1082#1086' "'#1041#1088#1101#1085#1076'"'
      OnClick = N4Click
    end
    object N5: TMenuItem
      Caption = #1058#1086#1083#1100#1082#1086' '#1085#1077' "'#1041#1088#1101#1085#1076'"'
      OnClick = N5Click
    end
  end
end
