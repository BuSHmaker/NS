object fmReportsMerchNew: TfmReportsMerchNew
  Left = 261
  Top = 145
  Width = 696
  Height = 480
  Caption = 'fmReportsMerchNew'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object spPlatPByPostCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PlatPByPostCompany'
    Left = 104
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
        Value = '2008-10-01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '2008-10-31'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(2)'
      end>
    object spPlatPByPostCompanyName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spPlatPByPostCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spPlatPByPostCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spPlatPByPostCompanySummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Precision = 18
      Size = 2
    end
    object spPlatPByPostCompanySummaOplatV: TBCDField
      FieldName = 'SummaOplatV'
      Precision = 18
      Size = 2
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBPlatPByPostCompany'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Name=Name'
      'CompanyName=CompanyName'
      'CompanyNo=CompanyNo'
      'SummaOplat=SummaOplat'
      'SummaOplatV=SummaOplatV')
    DataSet = mdPlatPByPostCompany
    Left = 104
    Top = 184
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 39747.997525127300000000
    ReportOptions.LastChange = 39755.955168182870000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 96
    Top = 256
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBPlatPByPostCompany'
      end>
    Variables = <>
    Style = <>
  end
  object spPlatPByPostCompanyDetail: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PlatPByPostCompanyDetail'
    Left = 248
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
        Value = '2008-10-01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '2008-10-31'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftInteger
        Name = '@PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Tip'
        ParamType = ptInput
      end>
    object spPlatPByPostCompanyDetailDatePlat: TDateTimeField
      FieldName = 'DatePlat'
    end
    object spPlatPByPostCompanyDetailDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spPlatPByPostCompanyDetailNom: TIntegerField
      FieldName = 'Nom'
    end
    object spPlatPByPostCompanyDetailCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spPlatPByPostCompanyDetailSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Precision = 18
      Size = 6
    end
    object spPlatPByPostCompanyDetailSummaPlatP: TBCDField
      FieldName = 'SummaPlatP'
      Precision = 18
      Size = 2
    end
    object spPlatPByPostCompanyDetailSummaToNakl: TBCDField
      FieldName = 'SummaToNakl'
      Precision = 18
      Size = 2
    end
    object spPlatPByPostCompanyDetailPlatNo: TIntegerField
      FieldName = 'PlatNo'
    end
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBPlatPByPostCompanyDetail'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DatePlat=DatePlat'
      'DateNakl=DateNakl'
      'Nom=Nom'
      'CompanyName=CompanyName'
      'SummaOplat=SummaOplat'
      'SummaPlatP=SummaPlatP'
      'SummaToNakl=SummaToNakl'
      'PlatNo=PlatNo')
    DataSet = spPlatPByPostCompanyDetail
    Left = 248
    Top = 112
  end
  object mdPlatPByPostCompany: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdPlatPByPostCompanyFilterRecord
    Left = 104
    Top = 128
    object mdPlatPByPostCompanyName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object mdPlatPByPostCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
    end
    object mdPlatPByPostCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object mdPlatPByPostCompanySummaOplat: TBCDField
      FieldName = 'SummaOplat'
      Size = 2
    end
    object mdPlatPByPostCompanySummaOplatV: TBCDField
      FieldName = 'SummaOplatV'
      Size = 2
    end
  end
end
