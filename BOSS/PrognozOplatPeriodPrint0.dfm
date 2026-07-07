object fmPrognozOplatPeriodPrint: TfmPrognozOplatPeriodPrint
  Left = 119
  Top = 150
  Width = 544
  Height = 375
  Caption = 'fmPrognozOplatPeriodPrint'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 39097.689097222200000000
    ReportOptions.LastChange = 39104.416449282410000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 88
    Top = 208
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBPrognozOplat'
      end>
    Variables = <>
    Style = <>
  end
  object mdPrognozOplat: TRxMemoryData
    FieldDefs = <>
    Left = 88
    Top = 96
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBPrognozOplat'
    CloseDataSource = False
    DataSet = mdPrognozOplat
    Left = 88
    Top = 152
  end
end
