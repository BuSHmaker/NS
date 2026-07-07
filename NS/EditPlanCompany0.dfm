object fmEditPlanCompany: TfmEditPlanCompany
  Left = 361
  Top = 252
  Width = 801
  Height = 568
  ActiveControl = RxDBGrid1
  Caption = 'fmEditPlanCompany'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 16
  object RxDBGrid1: TDBGridEh
    Left = 0
    Top = 123
    Width = 793
    Height = 393
    Align = alClient
    DataSource = dsPlanSotrudCompanyDetail
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    UseMultiTitle = True
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 263
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 308
      end
      item
        EditButtons = <>
        FieldName = 'SummaPred'
        Footers = <>
        Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081'|'#1057#1091#1084#1084#1072
        Width = 67
      end
      item
        DisplayFormat = '0.000##'
        EditButtons = <>
        FieldName = 'DalPred'
        Footers = <>
        Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081'|'#1044#1072#1083
        Width = 87
      end
      item
        EditButtons = <>
        FieldName = 'KolPosPred'
        Footers = <>
        Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081'|'#1050#1086#1083'. '#1087#1086#1079'.'
        Width = 66
      end
      item
        EditButtons = <>
        FieldName = 'SummaPlan'
        Footers = <>
        Title.Caption = #1055#1083#1072#1085'|'#1057#1091#1084#1084#1072
        Width = 67
      end
      item
        DisplayFormat = '0.000##'
        EditButtons = <>
        FieldName = 'DalPlan'
        Footers = <>
        Title.Caption = #1055#1083#1072#1085'|'#1044#1072#1083
        Width = 74
      end
      item
        EditButtons = <>
        FieldName = 'KolPosPlan'
        Footers = <>
        Title.Caption = #1055#1083#1072#1085'|'#1050#1086#1083'. '#1087#1086#1079'.'
        Width = 66
      end
      item
        EditButtons = <>
        FieldName = 'SummaCurr'
        Footers = <>
        Title.Caption = #1058#1077#1082#1091#1097#1080#1081'|'#1057#1091#1084#1084#1072
        Width = 67
      end
      item
        DisplayFormat = '0.000##'
        EditButtons = <>
        FieldName = 'DalCurr'
        Footers = <>
        Title.Caption = #1058#1077#1082#1091#1097#1080#1081'|'#1044#1072#1083
        Width = 73
      end
      item
        EditButtons = <>
        FieldName = 'KolPosCurr'
        Footers = <>
        Title.Caption = #1058#1077#1082#1091#1097#1080#1081'|'#1050#1086#1083'. '#1087#1086#1079'.'
        Width = 67
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 793
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 789
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 776
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acExit
      end
      object ToolButton2: TToolButton
        Left = 23
        Top = 0
        Caption = 'ToolButton2'
        ImageIndex = 0
        OnClick = ToolButton2Click
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 516
    Width = 793
    Height = 19
    Panels = <
      item
        Width = 150
      end
      item
        Width = 150
      end
      item
        Width = 150
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 28
    Width = 793
    Height = 95
    Align = alTop
    TabOrder = 3
    object Label1: TLabel
      Left = 10
      Top = 10
      Width = 173
      Height = 16
      Caption = #1057#1091#1084#1084#1072' '#1087#1083#1072#1085'('#1089#1091#1087#1077#1088#1074#1072#1081#1079#1077#1088')'
    end
    object Label2: TLabel
      Left = 197
      Top = 10
      Width = 118
      Height = 16
      Caption = #1057#1091#1084#1084#1072' '#1087#1083#1072#1085' '#1072#1075#1077#1085#1090
    end
    object dePlanSummaSupervisor: TDBEdit
      Left = 10
      Top = 30
      Width = 149
      Height = 24
      DataField = 'PlanSummaSupervisor'
      DataSource = fmInputPlanCompany2.dsPrint
      TabOrder = 0
    end
    object dePlanSumma: TDBEdit
      Left = 197
      Top = 30
      Width = 149
      Height = 24
      TabStop = False
      Color = clBtnFace
      DataField = 'PlanSumma'
      DataSource = fmInputPlanCompany2.dsPrint
      ReadOnly = True
      TabOrder = 1
    end
  end
  object UpdateSQL1: TUpdateSQL
    Left = 312
    Top = 304
  end
  object quUpdatePlanSotrudCompanyDetail: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists(select * from PlanSotrudCompanyDetail where DatePlan=:' +
        'DatePlan and SotrudNo=:SotrudNo and CompanyGroupNo=:CompanyGroup' +
        'No and PostNo=:PostNo and AddressNo=:AddressNo)'
      ' begin'
      '  update PlanSotrudCompanyDetail  set KolPos=:KolPos,'
      '                                      Summa=:Summa ,Dal=:Dal'
      '  where DatePlan=:DatePlan and'
      '        SotrudNo=:SotrudNo and'
      '        CompanyGroupNo=:CompanyGroupNo and'
      '        PostNo=:PostNo and'
      '        AddressNo=:AddressNo'
      ' end'
      'else'
      ' begin'
      '  insert into PlanSotrudCompanyDetail'
      
        '   ( DatePlan, SotrudNo, CompanyGroupNo, PostNo, AddressNo, KolP' +
        'os, Summa, Dal)'
      '    values'
      
        '   (:DatePlan,:SotrudNo,:CompanyGroupNo,:PostNo,:AddressNo,:KolP' +
        'os,:Summa, :Dal)'
      ' end'
      ' ')
    Left = 144
    Top = 272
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
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AddressNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolPos'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'Summa'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'Dal'
        ParamType = ptInput
        Value = '1'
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
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AddressNo'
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
        Name = 'CompanyGroupNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'AddressNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolPos'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'Summa'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'Dal'
        ParamType = ptInput
      end>
  end
  object dsPlanSotrudCompanyDetail: TDataSource
    DataSet = spInputPlanSotrudCompanyDetail
    Left = 312
    Top = 240
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 568
    Top = 64
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 15
      ShortCut = 27
      OnExecute = acExitExecute
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 40
    Top = 184
  end
  object spInputPlanSotrudCompanyDetail: TStoredProc
    CachedUpdates = True
    AfterPost = spInputPlanSotrudCompanyDetailAfterPost
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanSotrudCompanyDetail'
    UpdateObject = UpdateSQL1
    Left = 312
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@CompanyGroupNo'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNaklR'
        ParamType = ptInput
      end>
    object spInputPlanSotrudCompanyDetailName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spInputPlanSotrudCompanyDetailAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spInputPlanSotrudCompanyDetailSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spInputPlanSotrudCompanyDetailCompanyGroupNo: TSmallintField
      FieldName = 'CompanyGroupNo'
    end
    object spInputPlanSotrudCompanyDetailPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spInputPlanSotrudCompanyDetailAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spInputPlanSotrudCompanyDetailSummaPred: TBCDField
      FieldName = 'SummaPred'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyDetailKolPosPred: TIntegerField
      FieldName = 'KolPosPred'
    end
    object spInputPlanSotrudCompanyDetailSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyDetailKolPosCurr: TIntegerField
      FieldName = 'KolPosCurr'
    end
    object spInputPlanSotrudCompanyDetailSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      OnChange = spInputPlanSotrudCompanyDetailSummaPlanChange
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyDetailKolPosPlan: TIntegerField
      FieldName = 'KolPosPlan'
      OnChange = spInputPlanSotrudCompanyDetailSummaPlanChange
    end
    object spInputPlanSotrudCompanyDetailDalPred: TBCDField
      FieldName = 'DalPred'
      OnChange = spInputPlanSotrudCompanyDetailSummaPlanChange
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyDetailDalCurr: TBCDField
      FieldName = 'DalCurr'
      OnChange = spInputPlanSotrudCompanyDetailSummaPlanChange
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanSotrudCompanyDetailDalPlan: TBCDField
      FieldName = 'DalPlan'
      OnChange = spInputPlanSotrudCompanyDetailSummaPlanChange
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DataSet = frxDBDataset11
    DataSetName = 'frxDBDataset11'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39021.473578553200000000
    ReportOptions.LastChange = 39574.738526793980000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 480
    Top = 216
    Datasets = <
      item
        DataSet = frxDBDataset11
        DataSetName = 'frxDBDataset11'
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
      VGuides.Strings = (
        '986,45733'
        '918,42579'
        '786,14224')
      object MasterData1: TfrxMasterData
        Height = 52.913420000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        RowCount = 1
        object Memo1: TfrxMemoView
          Width = 192.756030000000000000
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
        object Memo2: TfrxMemoView
          Left = 192.756030000000000000
          Width = 257.008040000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 449.764070000000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#181#1056#1169#1057#8249#1056#1169#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 661.417750000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 846.614720000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 449.764070000000000000
          Top = 18.897650000000000000
          Width = 79.370130000000000000
          Height = 34.015770000000010000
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
        object Memo7: TfrxMemoView
          Left = 604.724800000000000000
          Top = 18.897650000000000000
          Width = 56.692950000000010000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'. '#1056#1111#1056#1109#1056#183'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 661.417750000000000000
          Top = 18.897650000000000000
          Width = 68.031540000000010000
          Height = 34.015770000000010000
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
        end
        object Memo9: TfrxMemoView
          Left = 786.142240000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'. '#1056#1111#1056#1109#1056#183'.')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 846.614720000000000000
          Top = 18.897650000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000010000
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
        end
        object Memo11: TfrxMemoView
          Left = 986.457330000000000000
          Top = 18.897650000000000000
          Width = 56.692950000000010000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'. '#1056#1111#1056#1109#1056#183'.')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 529.134199999999900000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 729.449290000000000000
          Top = 18.897650000000000000
          Width = 56.692950000000010000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 918.425790000000000000
          Top = 18.897650000000000000
          Width = 68.031540000000010000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1056#187)
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        Height = 18.897650000000000000
        Top = 94.488250000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset11
        DataSetName = 'frxDBDataset11'
        RowCount = 0
        Stretched = True
        object Memo12: TfrxMemoView
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'Name'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset11."Name"]')
        end
        object Memo13: TfrxMemoView
          Left = 192.756030000000000000
          Width = 257.008040000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'Address'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset11."Address"]')
        end
        object Memo14: TfrxMemoView
          Left = 449.764070000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaPred'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."SummaPred"]')
        end
        object Memo15: TfrxMemoView
          Left = 604.724800000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'KolPosPred'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."KolPosPred"]')
        end
        object Memo16: TfrxMemoView
          Left = 661.417750000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaPlan'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."SummaPlan"]')
        end
        object Memo17: TfrxMemoView
          Left = 786.142240000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'KolPosPlan'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."KolPosPlan"]')
        end
        object Memo18: TfrxMemoView
          Left = 846.614720000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaCurr'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."SummaCurr"]')
        end
        object Memo19: TfrxMemoView
          Left = 986.457330000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'KolPosCurr'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."KolPosCurr"]')
        end
        object Memo27: TfrxMemoView
          Left = 529.134199999999900000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'DalPred'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."DalPred"]')
        end
        object Memo30: TfrxMemoView
          Left = 729.449290000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'DalPlan'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."DalPlan"]')
        end
        object Memo32: TfrxMemoView
          Left = 918.425790000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'DalCurr'
          DataSet = frxDBDataset11
          DataSetName = 'frxDBDataset11'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset11."DalCurr"]')
        end
      end
      object Footer1: TfrxFooter
        Height = 18.897650000000000000
        Top = 136.063080000000000000
        Width = 1046.929810000000000000
        object Memo20: TfrxMemoView
          Left = 449.764070000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset11."SummaPred">,DetailData1)]')
        end
        object Memo21: TfrxMemoView
          Left = 661.417750000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset11."SummaPlan">,DetailData1)]')
        end
        object Memo22: TfrxMemoView
          Left = 846.614720000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset11."SummaCurr">,DetailData1)]')
        end
        object Memo23: TfrxMemoView
          Width = 449.764070000000000000
          Height = 18.897650000000000000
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
        object Memo24: TfrxMemoView
          Left = 604.724800000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo25: TfrxMemoView
          Left = 786.142240000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo26: TfrxMemoView
          Left = 986.457330000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo33: TfrxMemoView
          Left = 529.134199999999900000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset11."DalPred">,DetailData1)]')
        end
        object Memo34: TfrxMemoView
          Left = 729.449290000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset11."DalPlan">,DetailData1)]')
        end
        object Memo35: TfrxMemoView
          Left = 918.425790000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset11."DalCurr">,DetailData1)]')
        end
      end
    end
  end
  object frxDBDataset11: TfrxDBDataset
    UserName = 'frxDBDataset11'
    CloseDataSource = False
    DataSource = dsPlanSotrudCompanyDetail
    Left = 600
    Top = 216
  end
end
