object fmPlanPereocenki: TfmPlanPereocenki
  Left = 270
  Top = 175
  Width = 444
  Height = 408
  Caption = #1055#1083#1072#1085' '#1087#1077#1088#1077#1086#1094#1077#1085#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 436
    Height = 346
    Align = alClient
    DataSource = dsContractAppendixTovar
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1072#1085#1080#1077
        Width = 334
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 436
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 432
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 419
      Height = 24
      AutoSize = True
      ButtonWidth = 32
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object deDatePereoc: TDateEdit
        Left = 0
        Top = 0
        Width = 121
        Height = 22
        NumGlyphs = 2
        TabOrder = 0
        OnChange = deDatePereocChange
      end
      object ToolButton5: TToolButton
        Left = 121
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 129
        Top = 0
        Action = acPereocenka
      end
      object ToolButton1: TToolButton
        Left = 161
        Top = 0
        Action = acPrint
      end
      object ToolButton2: TToolButton
        Left = 193
        Top = 0
        Action = acExit
      end
    end
  end
  object quContractAppendixTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ContractAppendixTovar.TovarNo,'
      '       Tovar.NameTovar,'
      '       ContractAppendixTovar.PriceOut0 PriceOut0New,'
      '       ContractAppendixTovar.PriceOut1 PriceOut1New,'
      '       ContractAppendixTovar.PriceOut2 PriceOut2New,'
      '       ContractAppendixTovar.PriceOut3 PriceOut3New,'
      '       ContractAppendixTovar.PriceOut4 PriceOut4New,'
      '       ContractAppendixTovar.PriceOut5 PriceOut5New,'
      '       ContractAppendixTovar.PriceOut6 PriceOut6New,'
      '       ContractAppendixTovar.PriceOut7 PriceOut7New,'
      '       ContractAppendixTovar.PriceOut8 PriceOut8New,'
      '       Tovar.Price0 PriceOut0Old,'
      '       Tovar.Price1 PriceOut1Old,'
      '       Tovar.Price2 PriceOut2Old,'
      '       Tovar.Price3 PriceOut3Old,'
      '       Tovar.Price4 PriceOut4Old,'
      '       Tovar.Price5 PriceOut5Old,'
      '       Tovar.Price6 PriceOut6Old,'
      '       Tovar.Price7 PriceOut7Old,'
      '       Tovar.Price8 PriceOut8Old'
      'from ContractAppendix,ContractAppendixTovar,Contracts, Tovar'
      'where ContractAppendix.DateAppendix=:DatePere and'
      
        '      ContractAppendix.ContractNo=ContractAppendixTovar.Contract' +
        'No and'
      
        '      ContractAppendix.AppendixNo=ContractAppendixTovar.Appendix' +
        'No and'
      
        '      ContractAppendixTovar.TovarNo=Tovar.TovarNo               ' +
        '   and'
      
        '      ContractAppendixTovar.ContractNo = Contracts.ContractNo   ' +
        '   and'
      '      Contracts.TipContract  = 1'
      'order by Tovar.NameTovar'
      ''
      ''
      ' '
      ' ')
    Left = 128
    Top = 40
    ParamData = <
      item
        DataType = ftDate
        Name = 'DatePere'
        ParamType = ptInput
      end>
    object quContractAppendixTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quContractAppendixTovarPriceOut0New: TBCDField
      FieldName = 'PriceOut0New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut0'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut1New: TBCDField
      FieldName = 'PriceOut1New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut1'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut2New: TBCDField
      FieldName = 'PriceOut2New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut2'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut3New: TBCDField
      FieldName = 'PriceOut3New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut3'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut4New: TBCDField
      FieldName = 'PriceOut4New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut4'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut5New: TBCDField
      FieldName = 'PriceOut5New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut5'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut6New: TBCDField
      FieldName = 'PriceOut6New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut6'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut7New: TBCDField
      FieldName = 'PriceOut7New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut7'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut8New: TBCDField
      FieldName = 'PriceOut8New'
      Origin = 'BASE.ContractAppendixTovar.PriceOut8'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut0Old: TBCDField
      FieldName = 'PriceOut0Old'
      Origin = 'BASE.Tovar.Price0'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut1Old: TBCDField
      FieldName = 'PriceOut1Old'
      Origin = 'BASE.Tovar.Price1'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut2Old: TBCDField
      FieldName = 'PriceOut2Old'
      Origin = 'BASE.Tovar.Price2'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut3Old: TBCDField
      FieldName = 'PriceOut3Old'
      Origin = 'BASE.Tovar.Price3'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut4Old: TBCDField
      FieldName = 'PriceOut4Old'
      Origin = 'BASE.Tovar.Price4'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut5Old: TBCDField
      FieldName = 'PriceOut5Old'
      Origin = 'BASE.Tovar.Price5'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut6Old: TBCDField
      FieldName = 'PriceOut6Old'
      Origin = 'BASE.Tovar.Price6'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut7Old: TBCDField
      FieldName = 'PriceOut7Old'
      Origin = 'BASE.Tovar.Price7'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarPriceOut8Old: TBCDField
      FieldName = 'PriceOut8Old'
      Origin = 'BASE.Tovar.Price8'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quContractAppendixTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.ContractAppendixTovar.TovarNo'
    end
  end
  object dsContractAppendixTovar: TDataSource
    DataSet = quContractAppendixTovar
    Left = 128
    Top = 88
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 328
    Top = 112
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100' '#1087#1083#1072#1085#1072' '#1087#1077#1088#1077#1086#1094#1077#1085#1082#1080
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acPereocenka: TAction
      Caption = #1055#1077#1088#1077#1086#1094#1077#1085#1080#1090#1100
      Hint = #1055#1077#1088#1077#1086#1094#1077#1085#1080#1090#1100
      ImageIndex = 1
      ShortCut = 16466
      OnExecute = acPereocenkaExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 240
    Top = 120
    object N1: TMenuItem
      Action = acPereocenka
    end
    object N2: TMenuItem
      Action = acPrint
    end
  end
  object spPereocenkaFromContract: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PereocenkaFromContract'
    Left = 312
    Top = 64
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DatePere'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@UserNo'
        ParamType = ptInput
        Value = 1
      end>
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.518081319440000000
    ReportOptions.LastChange = 38734.626934062500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 128
    Top = 192
    Datasets = <
      item
        DataSet = frxDBContractAppendixTovar
        DataSetName = 'frxDBContractAppendixTovar'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 45.354360000000000000
          Width = 975.118740000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029' '#1056#1111#1056#181#1057#1026#1056#181#1056#1109#1057#8224#1056#181#1056#1029#1056#1108#1056#1105' '#1056#1029#1056#176' [DATE]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 41.574830000000000000
        Top = 64.252010000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Top = 3.779529999999994000
          Width = 45.354360000000000000
          Height = 37.795300000000000000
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
        object Memo3: TfrxMemoView
          Left = 45.354360000000000000
          Top = 3.779529999999994000
          Width = 188.976500000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 234.330860000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol0]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 234.330860000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 275.905690000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 317.480520000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol1]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 317.480520000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 359.055350000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 400.630180000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol2]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 400.630180000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 442.205010000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 483.779840000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol3]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 483.779840000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 525.354670000000100000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 566.929499999999900000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol4]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 566.929499999999900000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 608.504330000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 650.079160000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol5]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 650.079160000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 691.653990000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 733.228820000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol6]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 733.228820000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 774.803650000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 816.378480000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol7]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 816.378480000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 857.953310000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 899.528140000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TitleCol8]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 899.528140000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 941.102970000000000000
          Top = 22.677180000000010000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 166.299320000000000000
        Width = 1046.929810000000000000
        RowCount = 0
        object Memo31: TfrxMemoView
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."TovarNo"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 45.354360000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."NameTovar"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 234.330860000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut0Old"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 275.905690000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut0New"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 317.480520000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut1Old"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 359.055350000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut1New"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 400.630180000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut2Old"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 442.205010000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut2New"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 483.779840000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut3Old"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 525.354670000000100000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut3New"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 566.929499999999900000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut4Old"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 608.504330000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut4New"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 650.079160000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut5Old"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 691.653990000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut5New"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 733.228820000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut6Old"]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 774.803650000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut6New"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 816.378480000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut7Old"]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 857.953310000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut7New"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 899.528140000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut8Old"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 941.102970000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBContractAppendixTovar."PriceOut8New"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBContractAppendixTovar: TfrxDBDataset
    UserName = 'frxDBContractAppendixTovar'
    CloseDataSource = False
    DataSource = dsContractAppendixTovar
    Left = 128
    Top = 144
  end
end
