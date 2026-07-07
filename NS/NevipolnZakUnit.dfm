object frmNevipolnZak: TfrmNevipolnZak
  Left = 22
  Top = 37
  Width = 812
  Height = 480
  Caption = #1053#1077#1074#1099#1087#1086#1083#1085#1077#1085#1099#1077' '#1079#1072#1082#1072#1079#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 804
    Height = 24
    AutoSize = True
    Caption = 'ToolBar1'
    Ctl3D = False
    Flat = True
    Images = dmDataModule.ImageList1
    TabOrder = 0
    object DatBeg: TDateTimePicker
      Left = 0
      Top = 0
      Width = 92
      Height = 22
      Date = 38726.742309386600000000
      Time = 38726.742309386600000000
      TabOrder = 0
    end
    object DatEnd: TDateTimePicker
      Left = 92
      Top = 0
      Width = 88
      Height = 22
      Date = 38726.742431643500000000
      Time = 38726.742431643500000000
      TabOrder = 1
    end
    object ToolButton1: TToolButton
      Left = 180
      Top = 0
      Action = AcExeck
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton7: TToolButton
      Left = 203
      Top = 0
      Action = AcPrint
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton2: TToolButton
      Left = 226
      Top = 0
      Action = acExit
    end
    object strFind: TLabel
      Left = 249
      Top = 0
      Width = 5
      Height = 22
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 24
    Width = 804
    Height = 429
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 1
    object TabSheet1: TTabSheet
      Caption = #1057#1074#1105#1088#1085#1091#1090#1086
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 796
        Height = 401
        Align = alClient
        Ctl3D = False
        DataSource = dsOAR
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        ParentCtl3D = False
        ReadOnly = True
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
        OnDblClick = DBGridEh1DblClick
        OnKeyPress = DBGridEh1KeyPress
        OnTitleBtnClick = DBGridEh1TitleBtnClick
        Columns = <
          item
            EditButtons = <>
            FieldName = 'CompanyName'
            Footers = <>
            Title.TitleButton = True
            Width = 128
          end
          item
            EditButtons = <>
            FieldName = 'TovarName'
            Footers = <>
            Title.TitleButton = True
            Width = 224
          end
          item
            EditButtons = <>
            FieldName = 'KolOrd'
            Footer.FieldName = 'KolOrd'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.TitleButton = True
            Width = 96
          end
          item
            EditButtons = <>
            FieldName = 'KolLoad'
            Footer.FieldName = 'KolLoad'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1054#1090#1075#1088#1091#1078#1077#1085#1086
            Width = 75
          end
          item
            EditButtons = <>
            FieldName = 'KolAkt'
            Footer.FieldName = 'KolAkt'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1055#1086' '#1072#1082#1090#1072#1084
          end
          item
            EditButtons = <>
            FieldName = 'KolNakl'
            Footer.FieldName = 'KolNakl'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1055#1088#1086#1076#1072#1085#1086
            Title.TitleButton = True
            Width = 75
          end
          item
            EditButtons = <>
            FieldName = 'KolRazn'
            Footer.FieldName = 'KolRazn'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.TitleButton = True
            Width = 82
          end
          item
            DisplayFormat = '0.00'
            EditButtons = <>
            FieldName = 'Sum'
            Footer.FieldName = 'Sum'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1056#1072#1079#1085#1080#1094#1072
            Title.TitleButton = True
            Width = 66
          end
          item
            DisplayFormat = '0.00'
            EditButtons = <>
            FieldName = 'SumAkt'
            Footer.FieldName = 'SumAkt'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'| '#1074' '#1090'.'#1095'.'#1087#1086' '#1072#1082#1090#1072#1084
          end>
      end
    end
    object TabSheet2: TTabSheet
      Caption = #1056#1072#1079#1074#1105#1088#1085#1091#1090#1086
      ImageIndex = 1
      object DBGridEh2: TDBGridEh
        Left = 0
        Top = 0
        Width = 850
        Height = 401
        Align = alClient
        Ctl3D = False
        DataSource = dsOARDetail
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghAutoSortMarking, dghDialogFind]
        ParentCtl3D = False
        ReadOnly = True
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
        OnKeyPress = DBGridEh1KeyPress
        OnTitleBtnClick = DBGridEh1TitleBtnClick
        Columns = <
          item
            EditButtons = <>
            FieldName = 'PostName'
            Footers = <>
            Title.TitleButton = True
            Width = 151
          end
          item
            EditButtons = <>
            FieldName = 'Address'
            Footers = <>
            Title.TitleButton = True
            Width = 218
          end
          item
            EditButtons = <>
            FieldName = 'SotrudName'
            Footers = <>
            Title.TitleButton = True
            Width = 113
          end
          item
            EditButtons = <>
            FieldName = 'CompanyName'
            Footers = <>
            Title.TitleButton = True
            Width = 82
          end
          item
            EditButtons = <>
            FieldName = 'TovarName'
            Footers = <>
            Title.TitleButton = True
            Width = 149
          end
          item
            EditButtons = <>
            FieldName = 'KolOrd'
            Footer.FieldName = 'KolOrd'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.TitleButton = True
            Width = 80
          end
          item
            EditButtons = <>
            FieldName = 'KolLoad'
            Footer.FieldName = 'KolLoad'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1054#1090#1075#1088#1091#1078#1077#1085#1086
            Width = 70
          end
          item
            EditButtons = <>
            FieldName = 'KolAkt'
            Footer.FieldName = 'KolAkt'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1055#1086' '#1072#1082#1090#1072#1084
            Width = 72
          end
          item
            EditButtons = <>
            FieldName = 'KolNakl'
            Footer.FieldName = 'KolNakl'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1055#1088#1086#1076#1072#1085#1086
            Title.TitleButton = True
            Width = 80
          end
          item
            EditButtons = <>
            FieldName = 'KolRazn'
            Footer.FieldName = 'KolRazn'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.TitleButton = True
            Width = 74
          end
          item
            DisplayFormat = '0.00'
            EditButtons = <>
            FieldName = 'Sum'
            Footer.FieldName = 'Sum'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'|'#1056#1072#1079#1085#1080#1094#1099
            Title.TitleButton = True
            Width = 76
          end
          item
            DisplayFormat = '0.00'
            EditButtons = <>
            FieldName = 'SumAkt'
            Footer.FieldName = 'SumAkt'
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Caption = #1057#1091#1084#1084#1072'| '#1074' '#1090'.'#1095'.'#1087#1086' '#1072#1082#1090#1072#1084
          end>
      end
    end
  end
  object spOAR2: TStoredProc
    Active = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OrderAndRashod2'
    Left = 128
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
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end>
    object spOAR2PostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spOAR2TovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spOAR2KolOrd: TBCDField
      FieldName = 'KolOrd'
      Precision = 32
      Size = 3
    end
    object spOAR2KolLoad: TBCDField
      FieldName = 'KolLoad'
      Precision = 32
      Size = 3
    end
    object spOAR2KolAkt: TBCDField
      FieldName = 'KolAkt'
      Precision = 32
      Size = 3
    end
    object spOAR2KolNakl: TBCDField
      FieldName = 'KolNakl'
      Precision = 32
      Size = 3
    end
    object spOAR2PriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 32
      Size = 2
    end
    object spOAR2NameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spOAR2CompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spOAR2Name: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spOAR2AddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spOAR2SotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spOAR2Address: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spOAR2SotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 309
    Top = 280
    object AcPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 35
      OnExecute = AcPrintExecute
    end
    object AcExeck: TAction
      Caption = 'AcExeck'
      ImageIndex = 1
      OnExecute = AcExeckExecute
    end
    object acExit: TAction
      Caption = 'acExit'
      ImageIndex = 2
      OnExecute = acExitExecute
    end
  end
  object dsOARDetail: TDataSource
    DataSet = mdOARDetail
    Left = 176
    Top = 168
  end
  object mdOARDetail: TRxMemoryData
    FieldDefs = <
      item
        Name = 'PostNo'
        DataType = ftInteger
      end
      item
        Name = 'PostName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'TovarNo'
        DataType = ftInteger
      end
      item
        Name = 'TovarName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PriceOut'
        DataType = ftCurrency
      end
      item
        Name = 'KolOrd'
        DataType = ftCurrency
      end
      item
        Name = 'KolNakl'
        DataType = ftCurrency
      end
      item
        Name = 'Sum'
        DataType = ftCurrency
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'ID'
        DataType = ftAutoInc
      end
      item
        Name = 'Address'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'SotrudName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'AddressNo'
        DataType = ftInteger
      end
      item
        Name = 'SotrudNo'
        DataType = ftInteger
      end>
    OnCalcFields = mdOARDetailCalcFields
    OnFilterRecord = mdOARDetailFilterRecord
    Left = 176
    Top = 216
    object mdOARDetailPostNo: TIntegerField
      FieldName = 'PostNo'
      Visible = False
    end
    object mdOARDetailPostName: TStringField
      DisplayLabel = #1050#1083#1080#1077#1085#1090
      FieldName = 'PostName'
    end
    object mdOARDetailTovarNo: TIntegerField
      FieldName = 'TovarNo'
      Visible = False
    end
    object mdOARDetailTovarName: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1086#1074#1072#1088#1072
      FieldName = 'TovarName'
      Size = 50
    end
    object mdOARDetailPriceOut: TCurrencyField
      FieldName = 'PriceOut'
      Visible = False
      DisplayFormat = '0.00'
    end
    object mdOARDetailKolOrd: TCurrencyField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1047#1072#1082#1072#1079
      FieldName = 'KolOrd'
      DisplayFormat = '0.00'
    end
    object mdOARDetailKolNakl: TCurrencyField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1054#1090#1075#1088#1091#1078#1077#1085#1086
      FieldName = 'KolNakl'
      DisplayFormat = '0.00'
    end
    object mdOARDetailKolRazn: TCurrencyField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1056#1072#1079#1085#1080#1094#1072
      FieldKind = fkCalculated
      FieldName = 'KolRazn'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object mdOARDetailSum: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072' '#1088#1072#1079#1085#1080#1094#1099
      FieldName = 'Sum'
      DisplayFormat = '0.00'
    end
    object mdOARDetailCompanyName: TStringField
      DisplayLabel = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
      FieldName = 'CompanyName'
    end
    object mdOARDetailID: TAutoIncField
      FieldName = 'ID'
    end
    object mdOARDetailKolLoad: TFloatField
      FieldName = 'KolLoad'
    end
    object mdOARDetailKolAkt: TFloatField
      FieldName = 'KolAkt'
    end
    object mdOARDetailSumAkt: TCurrencyField
      FieldName = 'SumAkt'
      DisplayFormat = '0.00'
    end
    object mdOARDetailAddress: TStringField
      DisplayLabel = #1040#1076#1088#1077#1089
      FieldName = 'Address'
      Size = 50
    end
    object mdOARDetailSotrudName: TStringField
      DisplayLabel = #1040#1075#1077#1085#1090
      FieldName = 'SotrudName'
    end
    object mdOARDetailAddressNo: TIntegerField
      FieldName = 'AddressNo'
      Visible = False
    end
    object mdOARDetailSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
      Visible = False
    end
  end
  object mdOAR: TRxMemoryData
    FieldDefs = <
      item
        Name = 'TovarNo'
        DataType = ftInteger
      end
      item
        Name = 'TovarName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PriceOut'
        DataType = ftCurrency
      end
      item
        Name = 'KolOrd'
        DataType = ftCurrency
      end
      item
        Name = 'KolNakl'
        DataType = ftCurrency
      end
      item
        Name = 'Sum'
        DataType = ftCurrency
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'ID'
        DataType = ftAutoInc
      end>
    OnCalcFields = mdOARCalcFields
    Left = 64
    Top = 216
    object mdOARTovarNo: TIntegerField
      FieldName = 'TovarNo'
      Visible = False
    end
    object mdOARTovarName: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1086#1074#1072#1088#1072
      FieldName = 'TovarName'
      Size = 50
    end
    object mdOARPriceOut: TCurrencyField
      FieldName = 'PriceOut'
      Visible = False
    end
    object mdOARKolOrd: TCurrencyField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1047#1072#1082#1072#1079
      FieldName = 'KolOrd'
      DisplayFormat = '0.00'
    end
    object mdOARKolNakl: TCurrencyField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1054#1090#1075#1088#1091#1078#1077#1085#1086
      FieldName = 'KolNakl'
      DisplayFormat = '0.00'
    end
    object mdOARKolRazn: TCurrencyField
      DisplayLabel = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086'|'#1056#1072#1079#1085#1080#1094#1072
      FieldKind = fkCalculated
      FieldName = 'KolRazn'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object mdOARSum: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072' '#1088#1072#1079#1085#1080#1094#1099
      FieldName = 'Sum'
      DisplayFormat = '0.00'
    end
    object mdOARCompanyName: TStringField
      DisplayLabel = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
      FieldName = 'CompanyName'
    end
    object mdOARID: TAutoIncField
      FieldName = 'ID'
    end
    object mdOARKolLoad: TFloatField
      FieldName = 'KolLoad'
    end
    object mdOARKolAkt: TFloatField
      FieldName = 'KolAkt'
    end
    object mdOARSumAkt: TCurrencyField
      FieldName = 'SumAkt'
      DisplayFormat = '0.00'
    end
  end
  object dsOAR: TDataSource
    DataSet = mdOAR
    Left = 64
    Top = 168
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38728.711908310200000000
    ReportOptions.LastChange = 38920.542175219910000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 108
    Top = 320
    Datasets = <
      item
        DataSet = frxDBOARDetail
        DataSetName = 'frxDBOARDetail'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      VGuides.Strings = (
        '744,56741')
      object ReportTitle1: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 3.779530000000001000
          Width = 710.551640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1057#8225#1057#8216#1057#8218' '#1056#1111#1056#1109' '#1056#1029#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183#1057#1107)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 52.913420000000000000
        Top = 68.031540000000010000
        Width = 1084.725110000000000000
        object Memo2: TfrxMemoView
          Left = 438.425480000000000000
          Width = 71.811070000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109'-'#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 510.236550000000000000
          Width = 234.330860000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Width = 128.504020000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#187#1056#1105#1056#181#1056#1029#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 744.567410000000000000
          Width = 245.669291340000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 744.567410000000000000
          Top = 18.897650000000000000
          Width = 49.133858270000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1056#176#1056#183)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 793.701300000000000000
          Top = 18.897650000000000000
          Width = 49.133858270000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1110#1057#1026#1057#1107'-'
            #1056#182#1056#181#1056#1029#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 842.835190000000000000
          Top = 18.897650000000000000
          Width = 49.133858270000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '
            #1056#176#1056#1108#1057#8218#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 990.236860000000000000
          Width = 75.590600000000000000
          Height = 52.913420000000000000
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
        object Memo22: TfrxMemoView
          Left = 941.102970000000000000
          Top = 18.897650000000000000
          Width = 49.133858270000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1056#1029#1056#1105'-'
            #1057#8224#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 891.969080000000000000
          Top = 18.897650000000000000
          Width = 49.133858270000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176'-'
            #1056#1029#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 128.504020000000000000
          Width = 162.519790000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 291.023810000000000000
          Width = 147.401670000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1110#1056#181#1056#1029#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 181.417440000000000000
        Width = 1084.725110000000000000
        DataSet = frxDBOARDetail
        DataSetName = 'frxDBOARDetail'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 438.425480000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOARDetail."CompanyName"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 510.236550000000000000
          Width = 234.330860000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOARDetail."TovarName"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 744.567410000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[frxDBOARDetail."KolOrd"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 891.969080000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[frxDBOARDetail."KolNakl"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 941.102970000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[frxDBOARDetail."KolRazn"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 990.236860000000000000
          Width = 74.834694000000000000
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
            '[frxDBOARDetail."Sum"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOARDetail."PostName"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 793.701300000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[frxDBOARDetail."KolLoad"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 842.835190000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[frxDBOARDetail."KolAkt"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 128.504020000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOARDetail."Address"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 291.023810000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOARDetail."SotrudName"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 260.787570000000000000
        Width = 1084.725110000000000000
        object Memo15: TfrxMemoView
          Width = 744.567410000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 744.567410000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBOARDetail."KolOrd">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 891.969080000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBOARDetail."KolNakl">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 941.103001730000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBOARDetail."KolRazn">,MasterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 990.236860000000000000
          Width = 74.834694000000000000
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
            '[SUM(<frxDBOARDetail."Sum">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 793.701300000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBOARDetail."KolLoad">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 842.835190000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBOARDetail."KolAkt">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBOARDetail: TfrxDBDataset
    UserName = 'frxDBOARDetail'
    CloseDataSource = False
    DataSource = dsOARDetail
    Left = 172
    Top = 272
  end
  object frxDBOAR: TfrxDBDataset
    UserName = 'frxDBOAR'
    CloseDataSource = False
    DataSource = dsOAR
    Left = 60
    Top = 264
  end
end
