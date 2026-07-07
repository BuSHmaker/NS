object frmOborot361: TfrmOborot361
  Left = 272
  Top = 63
  Width = 696
  Height = 480
  Caption = #1044#1077#1073#1077#1090#1086#1088#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 684
      end>
    Ctl3D = False
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 671
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object DateBegin: TDateTimePicker
        Left = 0
        Top = 0
        Width = 89
        Height = 22
        Date = 38948.000000000000000000
        Time = 38948.000000000000000000
        TabOrder = 3
      end
      object DateEnd: TDateTimePicker
        Left = 89
        Top = 0
        Width = 89
        Height = 22
        Date = 38948.000000000000000000
        Time = 38948.000000000000000000
        TabOrder = 0
      end
      object chCBPoints: TcxCheckComboBox
        Left = 178
        Top = 0
        Properties.Delimiter = ','
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.ClearKey = 189
        Properties.Items = <
          item
            Description = 'd'
            ShortDescription = 'dd'
          end>
        TabOrder = 1
        OnKeyPress = chCBPointsKeyPress
        Width = 224
      end
      object chCBBuhs: TcxCheckComboBox
        Left = 402
        Top = 0
        Properties.Delimiter = ','
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.ClearKey = 46
        Properties.Items = <
          item
            Description = #1050#1072#1089#1089#1072
            ShortDescription = #1050#1072#1089#1089#1072
            Tag = 1
          end
          item
            Description = #1041#1072#1085#1082
            ShortDescription = #1041#1072#1085#1082
            Tag = 2
          end
          item
            Description = #1050#1040#1057#1057#1040
            ShortDescription = #1050#1040#1057#1057#1040
            Tag = 3
          end
          item
            Description = #1041#1091#1093
            ShortDescription = #1041#1091#1093
            Tag = 4
          end>
        TabOrder = 2
        OnKeyPress = chCBPointsKeyPress
        Width = 143
      end
      object ToolButton1: TToolButton
        Left = 545
        Top = 0
        Action = AcExecute
      end
      object ToolButton2: TToolButton
        Left = 568
        Top = 0
        Action = AcPrint
      end
      object ToolButton4: TToolButton
        Left = 591
        Top = 0
        Action = AcActSverki
      end
      object ToolButton3: TToolButton
        Left = 614
        Top = 0
        Action = AcExit
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 28
    Width = 688
    Height = 425
    Align = alClient
    PopupMenu = PopupMenu1
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnDblClick = AcActSverkiExecute
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsOborot361
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'OstatokIn'
          Column = cxGrid1DBTableView1OstatokIn
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'SummaPlatP'
          Column = cxGrid1DBTableView1SummaPlatP
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'SummaRashod'
          Column = cxGrid1DBTableView1SummaRashod
        end
        item
          Format = ',0.00'
          Kind = skSum
          FieldName = 'SummaRet'
          Column = cxGrid1DBTableView1SummaRet
        end
        item
          Kind = skSum
          FieldName = 'Result'
          Column = cxGrid1DBTableView1Result
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnMoving = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.ColumnAutoWidth = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderHeight = 45
      object cxGrid1DBTableView1NamePost: TcxGridDBColumn
        DataBinding.FieldName = 'NamePost'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 198
      end
      object cxGrid1DBTableView1OKPO: TcxGridDBColumn
        DataBinding.FieldName = 'OKPO'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 73
      end
      object cxGrid1DBTableView1OstatokIn: TcxGridDBColumn
        DataBinding.FieldName = 'OstatokIn'
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 86
      end
      object cxGrid1DBTableView1SummaRashod: TcxGridDBColumn
        DataBinding.FieldName = 'SummaRashod'
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 91
      end
      object cxGrid1DBTableView1SummaPlatP: TcxGridDBColumn
        DataBinding.FieldName = 'SummaPlatP'
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 79
      end
      object cxGrid1DBTableView1SummaRet: TcxGridDBColumn
        DataBinding.FieldName = 'SummaRet'
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 81
      end
      object cxGrid1DBTableView1Result: TcxGridDBColumn
        DataBinding.FieldName = 'Result'
        FooterAlignmentHorz = taRightJustify
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 78
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 96
    Top = 104
    object AcExecute: TAction
      Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      Hint = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 1
      OnExecute = AcExecuteExecute
    end
    object AcPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = AcPrintExecute
    end
    object AcExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = AcExitExecute
    end
    object AcActSverki: TAction
      Caption = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
      Hint = #1040#1082#1090' '#1089#1074#1077#1088#1082#1080
      ImageIndex = 6
      OnExecute = AcActSverkiExecute
    end
  end
  object spOborot361: TStoredProc
    OnCalcFields = spOborot361CalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.Oborot361'
    Left = 96
    Top = 160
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
        Value = '2006.01.01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '2006.01.01'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spOborot361OKPO: TStringField
      DisplayLabel = #1054#1050#1055#1054
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object spOborot361NamePost: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      FieldName = 'NamePost'
      FixedChar = True
      Size = 100
    end
    object spOborot361OstatokIn: TBCDField
      DisplayLabel = #1054#1089#1090#1072#1090#1086#1082' '#1085#1072' '#1085#1072#1095#1072#1083#1086
      FieldName = 'OstatokIn'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object spOborot361SummaRashod: TBCDField
      DisplayLabel = #1054#1090#1075#1088#1091#1079#1082#1072
      FieldName = 'SummaRashod'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object spOborot361SummaPlatP: TBCDField
      DisplayLabel = #1054#1087#1083#1072#1090#1072
      FieldName = 'SummaPlatP'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object spOborot361SummaRet: TBCDField
      DisplayLabel = #1042#1086#1079#1074#1088#1072#1090
      FieldName = 'SummaRet'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object spOborot361Result: TCurrencyField
      DisplayLabel = #1048#1090#1086#1075
      FieldKind = fkCalculated
      FieldName = 'Result'
      DisplayFormat = ',0.00'
      Calculated = True
    end
  end
  object qPoints: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select PointNo, PointName from Points')
    Left = 152
    Top = 112
    object qPointsPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.Points.PointNo'
    end
    object qPointsPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
  end
  object dsOborot361: TDataSource
    DataSet = spOborot361
    Left = 88
    Top = 208
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38948.512783668980000000
    ReportOptions.LastChange = 38948.601071886570000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 336
    Top = 112
    Datasets = <
      item
        DataSet = frxDBOborot361
        DataSetName = 'frxDBOborot361'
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
        Height = 128.504020000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333200000
        Stretched = True
        object Memo10: TfrxMemoView
          Left = 15.118120000000000000
          Width = 691.653990000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218#1056#1109#1057#1026#1057#8249' c [DateBegin] '#1056#1111#1056#1109' [DateEnd]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 11.338590000000000000
          Top = 30.236240000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#164#1056#1105#1056#187#1056#1105#1056#176#1056#187#1057#8249':')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Align = baWidth
          Top = 56.692950000000000000
          Width = 718.009912533333200000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[Points]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 11.338590000000000000
          Top = 79.370130000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111#1057#8249':')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Align = baWidth
          Top = 102.047310000000000000
          Width = 718.009912533333200000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[Buhs]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 52.913420000000000000
        Top = 170.078850000000000000
        Width = 718.009912533333200000
        object Memo2: TfrxMemoView
          Top = 3.779530000000000000
          Width = 226.771800000000000000
          Height = 49.133890000000000000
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
          Left = 226.771800000000000000
          Top = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#1113#1056#1119#1056#1115)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 306.141930000000000000
          Top = 3.779530000000000000
          Width = 79.370078740157480000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108' '#1056#1029#1056#176' '#1056#1029#1056#176#1057#8225#1056#176#1056#187#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 385.512060000000000000
          Top = 3.779530000000000000
          Width = 79.370078740157480000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 464.882190000000000000
          Top = 3.779530000000000000
          Width = 79.370078740000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#176', '#1056#1115#1056#1111#1056#187#1056#176#1057#8218#1056#176', '#1056#8217#1056#1109#1056#183#1056#1030#1057#1026#1056#176#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 544.252320000000000000
          Top = 3.779530000000000000
          Width = 79.370078740000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#183#1056#1030#1057#1026#1056#176#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 623.622450000000000000
          Top = 3.779530000000000000
          Width = 79.370078740000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#181#1056#183#1057#1107#1056#187#1057#1034#1057#8218#1056#176#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 283.464750000000000000
        Width = 718.009912533333200000
        DataSet = frxDBOborot361
        DataSetName = 'frxDBOborot361'
        RowCount = 0
        object Memo1: TfrxMemoView
          Left = 226.771800000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'OKPO'
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOborot361."OKPO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Width = 226.771800000000000000
          Height = 15.118120000000000000
          DataField = 'NamePost'
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOborot361."NamePost"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 306.141930000000000000
          Width = 79.370078740157480000
          Height = 15.118120000000000000
          DataField = 'OstatokIn'
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[frxDBOborot361."OstatokIn"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 385.512060000000000000
          Width = 79.370078740157480000
          Height = 15.118120000000000000
          DataField = 'SummaRashod'
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[frxDBOborot361."SummaRashod"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 464.882190000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'SummaPlatP'
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[frxDBOborot361."SummaPlatP"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 544.252320000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'SummaRet'
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[frxDBOborot361."SummaRet"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 623.622450000000000000
          Width = 79.370078740000000000
          Height = 15.118120000000000000
          DataField = 'Result'
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[frxDBOborot361."Result"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 359.055350000000000000
        Width = 718.009912533333200000
        object Memo9: TfrxMemoView
          Top = 3.779530000000000000
          Width = 306.141930000000000000
          Height = 18.897650000000000000
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 306.141930000000000000
          Top = 3.779530000000000000
          Width = 79.370078740157480000
          Height = 18.897650000000000000
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[SUM(<frxDBOborot361."OstatokIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 385.512060000000000000
          Top = 3.779530000000000000
          Width = 79.370078740157480000
          Height = 18.897650000000000000
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[SUM(<frxDBOborot361."SummaRashod">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 464.882190000000000000
          Top = 3.779530000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[SUM(<frxDBOborot361."SummaPlatP">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 544.252320000000000000
          Top = 3.779530000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[SUM(<frxDBOborot361."SummaRet">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 623.622450000000000000
          Top = 3.779530000000000000
          Width = 79.370078740000000000
          Height = 18.897650000000000000
          DataSet = frxDBOborot361
          DataSetName = 'frxDBOborot361'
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
            '[SUM(<frxDBOborot361."Result">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBOborot361: TfrxDBDataset
    UserName = 'frxDBOborot361'
    CloseDataSource = False
    DataSet = spOborot361
    Left = 416
    Top = 112
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 328
    Top = 216
    object N1: TMenuItem
      Action = AcActSverki
    end
  end
end
