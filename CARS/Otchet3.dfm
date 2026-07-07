object fmOtchet3: TfmOtchet3
  Left = 244
  Top = 169
  Width = 479
  Height = 416
  Caption = 'fmOtchet3'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 337
    Height = 313
    Caption = #1054#1090#1095#1077#1090
    TabOrder = 0
  end
  object Query1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select carname, our from cars'
      'order by  our')
    Left = 88
    Top = 32
    object Query1carname: TStringField
      FieldName = 'carname'
      FixedChar = True
      Size = 50
    end
    object Query1our: TBooleanField
      FieldName = 'our'
    end
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 88
    Top = 88
  end
  object frxReport1: TfrxReport
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38744.403180509260000000
    ReportOptions.LastChange = 38744.410312858800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 88
    Top = 200
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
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
      DataSetName = 'frxDBDataset1'
      object ReportTitle1: TfrxReportTitle
        GroupIndex = 0
        Height = 32.000000000000000000
        Top = 16.000000000000000000
        Width = 718.110700000000000000
      end
      object MasterData1: TfrxMasterData
        GroupIndex = 0
        Height = 20.000000000000000000
        Top = 116.000000000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo3: TfrxMemoView
          GroupIndex = 0
          Left = 4.000000000000000000
          Width = 348.000000000000000000
          Height = 16.000000000000000000
          DataField = 'carname'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.Strings = (
            '[frxDBDataset1."carname"]')
        end
        object Memo4: TfrxMemoView
          GroupIndex = 0
          Left = 360.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          DataField = 'our'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.Strings = (
            '[frxDBDataset1."our"]')
        end
      end
      object PageFooter1: TfrxPageFooter
        GroupIndex = 0
        Height = 20.000000000000000000
        Top = 228.000000000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          GroupIndex = 0
          Left = 642.419312533333400000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.Strings = (
            '[Page#]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        GroupIndex = 0
        Height = 20.000000000000000000
        OutlineText = 'frxDBDataset1."our"'
        Top = 72.000000000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."our"'
        StartNewPage = True
        object Memo2: TfrxMemoView
          GroupIndex = 0
          Left = 4.000000000000000000
          Width = 208.000000000000000000
          Height = 16.000000000000000000
          DataField = 'our'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.Strings = (
            '[frxDBDataset1."our"]')
        end
      end
      object GroupFooter1: TfrxGroupFooter
        GroupIndex = 0
        Height = 20.000000000000000000
        Top = 164.000000000000000000
        Width = 718.110700000000000000
        object Memo5: TfrxMemoView
          GroupIndex = 0
          Left = 32.000000000000000000
          Width = 80.000000000000000000
          Height = 16.000000000000000000
          Memo.Strings = (
            'all')
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    GroupIndex = 0
    UserName = 'frxDBDataset1'
    DataSet = Query1
    Left = 88
    Top = 144
  end
end
