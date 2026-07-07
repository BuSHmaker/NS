object fmInputPlanSotrud: TfmInputPlanSotrud
  Left = 122
  Top = 170
  Width = 688
  Height = 450
  Caption = 'fmInputPlanSotrud'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  ScreenSnap = True
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 366
    Width = 680
    Height = 51
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      680
      51)
    object bbOk: TBitBtn
      Left = 699
      Top = 10
      Width = 92
      Height = 31
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333377F3333333333000033334224333333333333
        337337F3333333330000333422224333333333333733337F3333333300003342
        222224333333333373333337F3333333000034222A22224333333337F337F333
        7F33333300003222A3A2224333333337F3737F337F33333300003A2A333A2224
        33333337F73337F337F33333000033A33333A222433333337333337F337F3333
        0000333333333A222433333333333337F337F33300003333333333A222433333
        333333337F337F33000033333333333A222433333333333337F337F300003333
        33333333A222433333333333337F337F00003333333333333A22433333333333
        3337F37F000033333333333333A223333333333333337F730000333333333333
        333A333333333333333337330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object bbPrint: TBitBtn
      Left = 561
      Top = 10
      Width = 93
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 1
      OnClick = bbPrintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 680
    Height = 366
    Align = alClient
    AutoFitColWidths = True
    DataSource = dsInputPlanSotrud
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    RowHeight = 2
    RowLines = 1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    UseMultiTitle = True
    Columns = <
      item
        EditButtons = <>
        FieldName = 'SotrudName'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1052#1077#1085#1077#1076#1078#1077#1088
        Width = 185
      end
      item
        EditButtons = <>
        FieldName = 'SummaPrev'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1075#1088#1091#1079#1082#1080' '#1079#1072' '#1087#1088#1077#1076'. '#1084#1077#1089#1103#1094'|'#1052#1077#1089#1103#1094
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'SummaPrevWeek'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1075#1088#1091#1079#1082#1080' '#1079#1072' '#1087#1088#1077#1076'. '#1084#1077#1089#1103#1094'|'#1053#1077#1076#1077#1083#1103
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'SummaPrevDay'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1075#1088#1091#1079#1082#1080' '#1079#1072' '#1087#1088#1077#1076'. '#1084#1077#1089#1103#1094'|'#1044#1077#1085#1100
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'SummaCurr'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1075#1088#1091#1079#1082#1080' '#1079#1072' '#1090#1077#1082'. '#1084#1077#1089#1103#1094'|'#1052#1077#1089#1103#1094
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'SummaCurrWeek'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1075#1088#1091#1079#1082#1080' '#1079#1072' '#1090#1077#1082'. '#1084#1077#1089#1103#1094'|'#1053#1077#1076#1077#1083#1103
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'SummaCurrDay'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1054#1075#1088#1091#1079#1082#1080' '#1079#1072' '#1090#1077#1082'. '#1084#1077#1089#1103#1094'|'#1044#1077#1085#1100
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'SummaPlan'
        Footers = <>
        Title.Caption = #1055#1083#1072#1085'|'#1052#1077#1089#1103#1094
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'SummaPlanWeek'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1083#1072#1085'|'#1053#1077#1076#1077#1083#1103
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'SummaPlanDay'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1083#1072#1085'|'#1044#1077#1085#1100
        Width = 80
      end>
  end
  object spInputPlanSotrud: TStoredProc
    CachedUpdates = True
    OnCalcFields = spInputPlanSotrudCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanSotrud'
    UpdateObject = UpdateSQL1
    Left = 168
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Groups'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
      end>
    object spInputPlanSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spInputPlanSotrudSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spInputPlanSotrudSummaPrev: TBCDField
      FieldName = 'SummaPrev'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object spInputPlanSotrudSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object spInputPlanSotrudSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      OnChange = spInputPlanSotrudSummaPlanChange
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object spInputPlanSotrudSummaPrevDay: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaPrevDay'
      Calculated = True
    end
    object spInputPlanSotrudSummaPrevWeek: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaPrevWeek'
      Size = 2
      Calculated = True
    end
    object spInputPlanSotrudSummaCurrWeek: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaCurrWeek'
      Size = 2
      Calculated = True
    end
    object spInputPlanSotrudSummaCurrDay: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaCurrDay'
      Size = 2
      Calculated = True
    end
    object spInputPlanSotrudSummaPlanWeek: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaPlanWeek'
      Size = 2
      Calculated = True
    end
    object spInputPlanSotrudSummaPlanDay: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaPlanDay'
      Size = 2
      Calculated = True
    end
    object spInputPlanSotrudGroupNo: TSmallintField
      FieldName = 'GroupNo'
    end
    object spInputPlanSotrudPercentOtPlan: TBCDField
      FieldKind = fkCalculated
      FieldName = 'PercentOtPlan'
      Size = 2
      Calculated = True
    end
    object spInputPlanSotrudSummaNeed: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaNeed'
      Size = 2
      Calculated = True
    end
  end
  object dsInputPlanSotrud: TDataSource
    DataSet = spInputPlanSotrud
    Left = 168
    Top = 152
  end
  object UpdateSQL1: TUpdateSQL
    Left = 168
    Top = 208
  end
  object quUpdatePlanSotrud: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists(select * from PlanSotrud where DatePlan=:DatePlan and ' +
        'SotrudNo=:SotrudNo)'
      ' begin'
      '  update PlanSotrud set Summa=:Summa'
      '  where DatePlan=:DatePlan and'
      '        SotrudNo=:SotrudNo'
      ' end'
      'else'
      ' begin'
      '  insert into PlanSotrud'
      '   (DatePlan,SotrudNo,Summa)'
      '  values'
      '   (:DatePlan,:SotrudNo,:Summa)'
      ' end'
      ' '
      ' ')
    Left = 384
    Top = 136
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Summa'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SotrudNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Summa'
        ParamType = ptUnknown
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
    ReportOptions.CreateDate = 38727.517720532400000000
    ReportOptions.LastChange = 38755.749284375000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 256
    Top = 304
    Datasets = <
      item
        DataSet = frxDBInputPlanSotrud
        DataSetName = 'frxDBInputPlanSotrud'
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
          Left = 11.338590000000000000
          Top = 3.779530000000001000
          Width = 994.016390000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 64.252010000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 207.874150000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 211.653680000000000000
          Width = 233.858418750000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#1105' '#1056#183#1056#176' '#1056#1111#1057#1026#1056#181#1056#1169#1057#8249#1056#1169#1057#1107#1057#8240#1056#1105#1056#8470' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 211.653680000000000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1057#1027#1057#1039#1057#8224)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 289.606486250000000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#181#1056#187#1057#1039)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 367.559292500000000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#1029#1057#1034)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 445.512098750000000000
          Width = 4.330711458333340000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 449.842810208334000000
          Width = 233.858418750000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 449.842810208334000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1057#1027#1057#1039#1057#8224)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 527.795616458334000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#181#1056#187#1057#1039)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 605.748422708333100000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#1029#1057#1034)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 683.701228958334000000
          Width = 4.330711458333340000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 688.031940416667000000
          Width = 233.858418750000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#1105' '#1056#183#1056#176' '#1057#8218#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 688.031940416667000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1057#1027#1057#1039#1057#8224)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 765.984746666667000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#181#1056#187#1057#1039)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 843.937552916667000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#1029#1057#1034)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 921.890359166667000000
          Width = 43.307114583333300000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '%')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 965.197473750000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1106#1056#8221#1056#1115'!')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 965.197473750000000000
          Top = 18.897650000000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[PercentCalc]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBInputPlanSotrud."GroupNo"'
        object Memo20: TfrxMemoView
          Left = 3.779530000000000000
          Top = -0.000000000000028422
          Width = 1039.370750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBInputPlanSotrud
        DataSetName = 'frxDBInputPlanSotrud'
        RowCount = 0
        object Memo21: TfrxMemoView
          Left = 3.779530000000000000
          Top = -0.000000000000028422
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBInputPlanSotrud."SotrudName"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 211.653680000000000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaPrev"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 289.606486250000000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaPrevWeek"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 367.559292500000000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaPrevDay"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 445.512098750000000000
          Top = -0.000000000000028422
          Width = 4.330711458333340000
          Height = 18.897650000000000000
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
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 449.842810208334000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaPlan"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 527.795616458334000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaPlanWeek"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 605.748422708333100000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaPlanDay"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 683.701228958334000000
          Top = -0.000000000000028422
          Width = 4.330711458333340000
          Height = 18.897650000000000000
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
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 688.031940416667000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaCurr"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 765.984746666667000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaCurrWeek"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 843.937552916667000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaCurrDay"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 921.890359166667000000
          Top = -0.000000000000028422
          Width = 43.307114583333300000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."PercentOtPlan"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 965.197473750000000000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[frxDBInputPlanSotrud."SummaNeed"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 245.669450000000000000
        Width = 1046.929810000000000000
        object Memo35: TfrxMemoView
          Left = 3.779530000000000000
          Top = -0.000000000000028422
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 211.653680000000000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPrev">,MasterData1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 289.606486250000000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPrevWeek">,MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 367.559292500000000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPrevDay">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 445.512098750000000000
          Top = -0.000000000000028422
          Width = 4.330711458333340000
          Height = 18.897650000000000000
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
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 449.842810208334000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPlan">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 527.795616458334000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPlanWeek">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 605.748422708333100000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPlanDay">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 683.701228958334000000
          Top = -0.000000000000028422
          Width = 4.330711458333340000
          Height = 18.897650000000000000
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
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 688.031940416667000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaCurr">,MasterData1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 765.984746666667000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaCurrWeek">,MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 843.937552916667000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaCurrDay">,MasterData1)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 921.890359166667000000
          Top = -0.000000000000028422
          Width = 43.307114583333300000
          Height = 18.897650000000000000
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
            
              '[(<SUM(<frxDBInputPlanSotrud."SummaCurr">,MasterData1)> / IIF(<S' +
              'UM(<frxDBInputPlanSotrud."SummaPlan">,MasterData1)> <> 0, <SUM(<' +
              'frxDBInputPlanSotrud."SummaPlan">,MasterData1)>,999999999999))*1' +
              '00]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 965.197473750000000000
          Top = -0.000000000000028422
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaNeed">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 26.456710000000000000
        Top = 325.039580000000000000
        Width = 1046.929810000000000000
        object Memo49: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779529999999965000
          Width = 207.874150000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115':')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 211.653680000000000000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPrev">,MasterData1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 289.606486250000000000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPrevWeek">,MasterData1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 367.559292500000000000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPrevDay">,MasterData1)]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 445.512098750000000000
          Top = 3.779529999999965000
          Width = 4.330711458333340000
          Height = 18.897650000000000000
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
        end
        object Memo54: TfrxMemoView
          Left = 449.842810208334000000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPlan">,MasterData1)]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 527.795616458334000000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPlanWeek">,MasterData1)]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 605.748422708333100000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaPlanDay">,MasterData1)]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 683.701228958334000000
          Top = 3.779529999999965000
          Width = 4.330711458333340000
          Height = 18.897650000000000000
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
        end
        object Memo58: TfrxMemoView
          Left = 688.031940416667000000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaCurr">,MasterData1)]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 765.984746666667000000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaCurrWeek">,MasterData1)]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 843.937552916667000000
          Top = 3.779529999999965000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaCurrDay">,MasterData1)]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 921.890359166667000000
          Top = 3.779529999999965000
          Width = 43.307114583333300000
          Height = 18.897650000000000000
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
            
              '[IIF(<SUM(<frxDBInputPlanSotrud."SummaPlan">,MasterData1)> <> 0,' +
              '(<SUM(<frxDBInputPlanSotrud."SummaCurr">,MasterData1)> / <SUM(<f' +
              'rxDBInputPlanSotrud."SummaPlan">,MasterData1)>)*100,0)]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 965.197473750000000000
          Top = 3.779530000000022000
          Width = 77.952806250000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBInputPlanSotrud."SummaNeed">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBInputPlanSotrud: TfrxDBDataset
    UserName = 'frxDBInputPlanSotrud'
    CloseDataSource = False
    DataSource = dsInputPlanSotrud
    Left = 168
    Top = 264
  end
end
