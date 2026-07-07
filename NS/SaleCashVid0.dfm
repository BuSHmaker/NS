object fmSaleCashVid: TfmSaleCashVid
  Left = 318
  Top = 225
  Width = 201
  Height = 235
  Caption = 'fmSaleCashVid'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quSaleCash: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select VidName,Sum(Kol*Price) Summa'
      
        'from SaleCash left outer join Tovar on (Tovar.TovarNo=SaleCash.T' +
        'ovarNo)'
      
        '              left outer join VidTov on (Tovar.VidNo=VidTov.VidN' +
        'o)'
      'where (DateSale>=:DateBegin) and'
      '      (DateSale<:DateEnd)'
      'group by VidName'
      'order by VidName'
      ''
      ' '
      ' '
      ' '
      ' ')
    Left = 48
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2000'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.12.2001'
      end>
    object quSaleCashVidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quSaleCashSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 5
    end
  end
  object dsSaleCash: TDataSource
    DataSet = quSaleCash
    Left = 48
    Top = 72
  end
  object frxDBSaleCash: TfrxDBDataset
    UserName = 'frxDBSaleCash'
    CloseDataSource = False
    DataSet = quSaleCash
    Left = 48
    Top = 136
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.513081504630000000
    ReportOptions.LastChange = 38729.695986944450000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 120
    Top = 16
    Datasets = <
      item
        DataSet = frxDBSaleCash
        DataSetName = 'frxDBSaleCash'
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
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333400000
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Top = 3.779530000000000000
          Width = 430.866420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 105.826840000000000000
        Width = 718.009912533333400000
        DataSet = frxDBSaleCash
        DataSetName = 'frxDBSaleCash'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Width = 230.551330000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSaleCash."VidName"]')
        end
        object Memo3: TfrxMemoView
          Left = 241.889920000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSaleCash."Summa"]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 185.196970000000000000
        Width = 718.009912533333400000
        object Memo4: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779530000000000000
          Width = 230.551330000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 241.889920000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCash."Summa">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
