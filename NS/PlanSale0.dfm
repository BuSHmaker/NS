object fmPlanSale: TfmPlanSale
  Left = 162
  Top = 162
  Width = 722
  Height = 461
  Caption = #1055#1083#1072#1085#1080#1088#1086#1074#1072#1085#1080#1077' '#1079#1072#1082#1091#1087#1086#1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 231
    Top = 26
    Height = 408
  end
  object DBGridEh1: TDBGridEh
    Left = 234
    Top = 26
    Width = 480
    Height = 408
    Align = alClient
    Ctl3D = False
    DataSource = DataSource1
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    FooterColor = clBtnFace
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clNavy
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    OptionsEh = [dghFooter3D, dghHighlightFocus, dghClearSelection, dghAutoSortMarking]
    ParentCtl3D = False
    ParentFont = False
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'DatePlan'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1087#1083#1072#1085#1080#1088#1086#1074#1072#1085#1080#1103
        Title.TitleButton = True
        Visible = False
        Width = 75
      end
      item
        EditButtons = <>
        FieldName = 'SotrudName'
        Footers = <>
        Title.Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1087#1088#1077#1076#1089#1090#1072#1074#1080#1090#1077#1083#1100
        Title.TitleButton = True
        Width = 106
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        Title.Caption = #1041#1088#1077#1085#1076
        Title.TitleButton = True
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'NameTovar'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1086#1074#1072#1088#1072
        Title.TitleButton = True
        Width = 173
      end
      item
        EditButtons = <>
        FieldName = 'Kol'
        Footer.EndEllipsis = True
        Footer.FieldName = 'Kol'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Title.TitleButton = True
        Width = 53
      end
      item
        EditButtons = <>
        FieldName = 'PriceOut'
        Footers = <>
        Title.Caption = #1062#1077#1085#1072
        Title.TitleButton = True
        Width = 52
      end
      item
        Alignment = taRightJustify
        EditButtons = <>
        FieldName = 'Sum'
        Footer.Alignment = taRightJustify
        Footer.EndEllipsis = True
        Footer.FieldName = 'Sum'
        Footer.ValueType = fvtSum
        Footers = <>
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1105#1088
        Title.TitleButton = True
        Width = 192
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089' '#1076#1086#1089#1090#1072#1074#1082#1080
        Width = 192
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 714
    Height = 26
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 712
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Ctl3D = False
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Action = AcInsert
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton4: TToolButton
        Left = 23
        Top = 0
        Action = AcEdit
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton5: TToolButton
        Left = 46
        Top = 0
        Action = AcDelete
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton6: TToolButton
        Left = 69
        Top = 0
        Action = AcCopyPlan
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton9: TToolButton
        Left = 92
        Top = 0
        Action = AcCopyPercent
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton10: TToolButton
        Left = 115
        Top = 0
        Action = acRakirovka
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 138
        Top = 0
        Width = 20
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object MBox: TComboBox
        Left = 158
        Top = 0
        Width = 145
        Height = 21
        Style = csDropDownList
        Ctl3D = True
        DropDownCount = 12
        ItemHeight = 13
        ParentCtl3D = False
        TabOrder = 0
        OnChange = MBoxChange
        Items.Strings = (
          #1071#1085#1074#1072#1088#1100
          #1060#1077#1074#1088#1072#1083#1100
          #1052#1072#1088#1090
          #1040#1087#1088#1077#1083#1100
          #1052#1072#1081
          #1048#1102#1085#1100
          #1048#1102#1083#1100
          #1040#1074#1075#1091#1089#1090
          #1057#1077#1085#1090#1103#1073#1088#1100
          #1054#1082#1090#1103#1073#1088#1100
          #1053#1086#1103#1073#1088#1100
          #1044#1077#1082#1072#1073#1088#1100)
      end
      object YEdit: TRxSpinEdit
        Left = 303
        Top = 0
        Width = 65
        Height = 22
        MaxValue = 2026.000000000000000000
        MinValue = 2004.000000000000000000
        Value = 2005.000000000000000000
        TabOrder = 1
        OnChange = MBoxChange
      end
      object ToolButton1: TToolButton
        Left = 368
        Top = 0
        Hint = #1054#1073#1085#1086#1074#1080#1090#1100
        Caption = 'ToolButton1'
        ImageIndex = 31
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton1Click
      end
      object ToolButton7: TToolButton
        Left = 391
        Top = 0
        Action = AcPrint
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton8: TToolButton
        Left = 414
        Top = 0
        Action = AcExit
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 26
    Width = 231
    Height = 408
    Align = alLeft
    TabOrder = 2
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 229
      Height = 406
      ActivePage = TabSheet1
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      HotTrack = True
      ParentFont = False
      TabOrder = 0
      object TabSheet1: TTabSheet
        Caption = #1055#1086' '#1058#1086#1088#1075#1086#1074#1086#1084#1091
        OnShow = TabSheet1Show
        object TreeView1: TTreeView
          Left = 0
          Top = 0
          Width = 221
          Height = 378
          Align = alClient
          Color = clInfoBk
          Ctl3D = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HotTrack = True
          Images = dmDataModule.ImageList1
          Indent = 19
          ParentCtl3D = False
          ParentFont = False
          PopupMenu = PopupMenu1
          ReadOnly = True
          TabOrder = 0
          OnChange = TreeView1Change
          Items.Data = {
            01000000230000001700000000000000FFFFFFFFFFFFFFFF0000000000000000
            0ACEE1F9E8E920EFEBE0ED}
        end
      end
      object TabSheet2: TTabSheet
        Caption = #1055#1086' '#1041#1088#1077#1085#1076#1091
        ImageIndex = 1
        OnShow = TabSheet2Show
        object TreeView2: TTreeView
          Left = 0
          Top = 0
          Width = 221
          Height = 378
          Align = alClient
          Color = clInfoBk
          Ctl3D = False
          HotTrack = True
          Images = dmDataModule.ImageList1
          Indent = 19
          ParentCtl3D = False
          ReadOnly = True
          TabOrder = 0
          OnChange = TreeView2Change
          Items.Data = {
            01000000230000001700000000000000FFFFFFFFFFFFFFFF0000000000000000
            0ACEE1F9E8E920EFEBE0ED}
        end
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = RxQuery1
    Left = 152
    Top = 328
  end
  object Query1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PlanSale.DatePlan,'
      '       Sotrud.SotrudName,'
      '       Post.Name,'
      '       AddressPost.Address,'
      '       Company.CompanyName,'
      '       Tovar.NameTovar,'
      '       PlanSale.Kol'
      'from PlanSale,Sotrud,Post,AddressPost,Company,Tovar'
      'where PlanSale.SotrudNo=Sotrud.SotrudNo and'
      '      PlanSale.PostNo=Post.PostNo and'
      '      PlanSale.PostNo=AddressPost.PostNo and '
      '      PlanSale.AddressNo=AddressPost.AddressNo and'
      '      PlanSale.TovarNo=Tovar.TovarNo and'
      '      Tovar.CompanyNo=Company.CompanyNo')
    Left = 176
    Top = 160
  end
  object QuWork: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Company.CompanyNo, Company.CompanyName from Company, Tova' +
        'r, PlanSale'
      ' WHERE PlanSale.TovarNo=Tovar.TovarNo and'
      '       Company.CompanyNo=Tovar.CompanyNo'
      ' Group By Company.CompanyNo,Company.CompanyName'
      ' ')
    Left = 29
    Top = 154
  end
  object RxQuery1: TRxQuery
    CachedUpdates = True
    AfterOpen = RxQuery1AfterOpen
    BeforeInsert = RxQuery1BeforeInsert
    BeforeDelete = RxQuery1BeforeDelete
    OnCalcFields = RxQuery1CalcFields
    DatabaseName = 'Base'
    Filtered = True
    SQL.Strings = (
      'select PlanSale.DatePlan,'
      '       PlanSale.SotrudNo,'
      '       PlanSale.PostNo,'
      '       PlanSale.AddressNo,'
      '       PlanSale.TovarNo,'
      '       PlanSale.PriceOut,'
      '       Sotrud.SotrudName,'
      '       Post.Name,'
      '       AddressPost.Address,'
      '       Company.CompanyName,'
      '       Company.CompanyNo,'
      '       Tovar.NameTovar,'
      '       PlanSale.Kol'
      'from PlanSale,Sotrud,Post,AddressPost,Company,Tovar'
      'where PlanSale.SotrudNo=Sotrud.SotrudNo and'
      '      PlanSale.PostNo=Post.PostNo and'
      '      PlanSale.PostNo=AddressPost.PostNo and'
      '      PlanSale.AddressNo=AddressPost.AddressNo and'
      '      PlanSale.TovarNo=Tovar.TovarNo and'
      '      Tovar.CompanyNo=Company.CompanyNo and'
      '      Year(PlanSale.DatePlan)=:Year and'
      '     Month(PlanSale.DatePlan)=:Month'
      'order by %_order')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'PlanSale.SotrudNo'
      end>
    Left = 149
    Top = 274
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Year'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'Month'
        ParamType = ptInput
        Value = 0
      end>
    object RxQuery1DatePlan: TDateTimeField
      FieldName = 'DatePlan'
    end
    object RxQuery1SotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object RxQuery1PostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object RxQuery1AddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object RxQuery1TovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object RxQuery1SotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object RxQuery1Name: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object RxQuery1Address: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object RxQuery1CompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object RxQuery1NameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object RxQuery1Kol: TBCDField
      FieldName = 'Kol'
      DisplayFormat = '0.00;-0.00'
      Precision = 10
      Size = 3
    end
    object RxQuery1Sum: TCurrencyField
      Alignment = taCenter
      DisplayLabel = #1057#1091#1084#1084#1072
      FieldKind = fkCalculated
      FieldName = 'Sum'
      DisplayFormat = '0.00;-0.00'
      Calculated = True
    end
    object RxQuery1PriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 10
      Size = 2
    end
    object RxQuery1CompanyNo: TSmallintField
      FieldName = 'CompanyNo'
      Origin = 'BASE.Company.CompanyNo'
    end
  end
  object QuWork2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.PostNo, Post.Name from post, PlanSale'
      ' WHERE PlanSale.PostNo=Post.PostNo'
      ' and PlanSale.SotrudNo=1'
      ' Group By Post.PostNo, Post.Name')
    Left = 29
    Top = 242
  end
  object QuWork3: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      '')
    Left = 29
    Top = 290
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 589
    Top = 200
    object AcEdit: TAction
      Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1090#1100' '#1087#1083#1072#1085
      Hint = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1090#1100' '#1087#1083#1072#1085
      ImageIndex = 30
      ShortCut = 115
      OnExecute = AcEditExecute
    end
    object AcInsert: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1087#1083#1072#1085
      Hint = #1044#1086#1073#1072#1074#1080#1090#1100' '#1087#1083#1072#1085
      ImageIndex = 28
      ShortCut = 45
      OnExecute = AcInsertExecute
    end
    object AcDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1087#1083#1072#1085
      Hint = #1059#1076#1072#1083#1080#1090#1100' '#1087#1083#1072#1085
      ImageIndex = 29
      OnExecute = AcDeleteExecute
    end
    object AcApply: TAction
      Caption = #1055#1088#1080#1085#1103#1090#1100
      Hint = #1055#1088#1080#1085#1103#1090#1100
      ImageIndex = 32
      OnExecute = AcApplyExecute
    end
    object AcCencel: TAction
      Caption = #1054#1090#1084#1077#1085#1080#1090#1100
      Hint = #1054#1090#1084#1077#1085#1080#1090#1100
      ImageIndex = 33
      OnExecute = AcCencelExecute
    end
    object AcCopyPlan: TAction
      Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1090#1100' '#1087#1083#1072#1085
      Hint = #1050#1086#1087#1080#1088#1086#1074#1072#1090#1100' '#1087#1083#1072#1085
      ImageIndex = 34
      ShortCut = 8237
      OnExecute = AcCopyPlanExecute
    end
    object AcPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 35
      OnExecute = AcPrintExecute
    end
    object AcExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = AcExitExecute
    end
    object AcNoBLOCK: TAction
      Caption = 'AcNoBLOCK'
      ShortCut = 16507
      OnExecute = AcNoBLOCKExecute
    end
    object AcCopyPercent: TAction
      Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1085#1080#1077' '#1089' '#1082#1086#1101#1092#1080#1094#1080#1077#1085#1090#1086#1084
      Hint = #1050#1086#1087#1080#1088#1086#1074#1072#1085#1080#1077' '#1089' '#1082#1086#1101#1092#1080#1094#1080#1077#1085#1090#1086#1084
      ImageIndex = 36
      OnExecute = AcCopyPercentExecute
    end
    object AcOkCopyPercent: TAction
      Caption = #1055#1088#1080#1085#1103#1090#1100
      Hint = #1055#1088#1080#1085#1103#1090#1100
      ImageIndex = 32
      OnExecute = AcOkCopyPercentExecute
    end
    object AcOkCopyPercentAll: TAction
      Caption = #1055#1088#1080#1085#1103#1090#1100
      Hint = #1055#1088#1080#1085#1103#1090#1100
      ImageIndex = 32
      OnExecute = AcOkCopyPercentAllExecute
    end
    object acRakirovka: TAction
      Caption = #1056#1086#1082#1080#1088#1086#1074#1082#1072' '#1073#1088#1077#1085#1076#1086#1074
      Hint = #1056#1086#1082#1080#1088#1086#1074#1082#1072' '#1073#1088#1077#1085#1076#1086#1074
      ImageIndex = 38
      OnExecute = acRakirovkaExecute
    end
  end
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'update PlanSale'
      'set'
      '  DatePlan = :DatePlan,'
      '  SotrudNo = :SotrudNo,'
      '  PostNo = :PostNo,'
      '  AddressNo = :AddressNo,'
      '  TovarNo = :TovarNo,'
      '  Kol = :Kol'
      'where'
      '  DatePlan = :OLD_DatePlan and'
      '  SotrudNo = :OLD_SotrudNo and'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo and'
      '  TovarNo = :OLD_TovarNo')
    InsertSQL.Strings = (
      'insert into PlanSale'
      '  (DatePlan, SotrudNo, PostNo, AddressNo, TovarNo, Kol)'
      'values'
      '  (:DatePlan, :SotrudNo, :PostNo, :AddressNo, :TovarNo, :Kol)')
    DeleteSQL.Strings = (
      'delete from PlanSale'
      'where'
      '  DatePlan = :OLD_DatePlan and'
      '  SotrudNo = :OLD_SotrudNo and'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo and'
      '  TovarNo = :OLD_TovarNo')
    Left = 149
    Top = 378
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 312
    Top = 56
    object N1: TMenuItem
      Action = AcInsert
    end
    object N2: TMenuItem
      Action = AcEdit
    end
    object N3: TMenuItem
      Action = AcDelete
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522988541700000000
    ReportOptions.LastChange = 38755.754239641200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 376
    Top = 56
    Datasets = <
      item
        DataSet = frxDBPlanSale
        DataSetName = 'frxDBPlanSale'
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
        Height = 45.354360000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 41.574830000000000000
          Top = 22.677180000000000000
          Width = 574.488560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Title]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 275.905690000000000000
          Top = 3.779530000000001000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029#1056#1105#1057#1026#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 37.795300000000000000
        Top = 166.299320000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBPlanSale."SotrudName"'
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
          Top = 0.000000000000028422
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1114#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026)
        end
        object Memo4: TfrxMemoView
          Left = 143.622140000000000000
          Top = 0.000000000000028422
          Width = 502.677490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBPlanSale."SotrudName"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Top = 18.897650000000000000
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
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 196.535560000000000000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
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
        object Memo13: TfrxMemoView
          Left = 272.126160000000000000
          Top = 18.897650000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 336.378170000000000000
          Top = 18.897650000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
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
        object Memo5: TfrxMemoView
          Left = 404.409710000000000000
          Top = 18.897650000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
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
        end
        object Memo7: TfrxMemoView
          Left = 536.693260000000000000
          Top = 18.897650000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027#1057#1027' '#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#1105)
          ParentFont = False
        end
      end
      object GroupHeader4: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 124.724490000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBPlanSale."CompanyName"'
        object Memo9: TfrxMemoView
          Left = 7.559060000000000000
          Top = 0.000000000000028422
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8216#1057#1026#1056#181#1056#1029#1056#1169)
        end
        object Memo10: TfrxMemoView
          Left = 143.622140000000000000
          Top = 0.000000000000028422
          Width = 502.677490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBPlanSale."CompanyName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        DataSet = frxDBPlanSale
        DataSetName = 'frxDBPlanSale'
        RowCount = 0
        object Memo15: TfrxMemoView
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPlanSale."NameTovar"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 196.535560000000000000
          Width = 75.590600000000000000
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
            '[frxDBPlanSale."Kol"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 272.126160000000000000
          Width = 64.252010000000000000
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
            '[frxDBPlanSale."PriceOut"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 336.378170000000000000
          Width = 68.031539999999900000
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
            '[frxDBPlanSale."Sum"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 404.409710000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPlanSale."Name"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 536.693260000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPlanSale."Address"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 309.921460000000000000
        Width = 718.110700000000000000
        object Memo19: TfrxMemoView
          Left = -132.283550000000000000
          Width = 328.819110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#8216#1057#1026#1056#181#1056#1029#1056#1169#1057#1107)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 196.535560000000000000
          Width = 75.590600000000000000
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
            '[SUM(<frxDBPlanSale."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 336.378170000000000000
          Width = 68.031539999999900000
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
            '[SUM(<frxDBPlanSale."Sum">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 268.346630000000000000
        Width = 718.110700000000000000
        object Memo28: TfrxMemoView
          Left = -132.283550000000000000
          Width = 328.819110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1112#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026#1057#1107)
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 196.535560000000000000
          Width = 75.590600000000000000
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
            '[SUM(<frxDBPlanSale."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 336.378170000000000000
          Width = 68.031539999999900000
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
            '[SUM(<frxDBPlanSale."Sum">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 26.456710000000000000
        Top = 389.291590000000000000
        Width = 718.110700000000000000
        object Memo31: TfrxMemoView
          Left = 11.338590000000000000
          Top = 7.559059999999988000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1109#1057#8218#1057#8225#1057#8216#1057#8218#1057#1107)
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 196.535560000000000000
          Top = 7.559059999999988000
          Width = 75.590600000000000000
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
            '[sum1]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 336.378170000000000000
          Top = 7.559059999999988000
          Width = 68.031540000000000000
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
            '[sum2]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBPlanSale: TfrxDBDataset
    UserName = 'frxDBPlanSale'
    CloseDataSource = False
    DataSource = DataSource1
    Left = 432
    Top = 56
  end
  object DBSumList1: TDBSumList
    DataSet = RxQuery1
    ExternalRecalc = False
    SumCollection = <
      item
        FieldName = 'kol'
        GroupOperation = goSum
      end
      item
        FieldName = 'sum'
        GroupOperation = goSum
      end>
    VirtualRecords = False
    Left = 320
    Top = 288
  end
  object spKPK_GetPriceOutForPost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.KPK_GetPriceOutForPost'
    Left = 328
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@PostNo'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
        Value = 0
      end>
    object spKPK_GetPriceOutForPostPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 10
      Size = 2
    end
    object spKPK_GetPriceOutForPostSurPrice: TBCDField
      FieldName = 'SurPrice'
      Precision = 10
      Size = 2
    end
    object spKPK_GetPriceOutForPostTip: TSmallintField
      FieldName = 'Tip'
    end
    object spKPK_GetPriceOutForPostColnPrice: TSmallintField
      FieldName = 'ColnPrice'
    end
  end
  object spMovingTovarOnPeriodFromAgent: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.MovingTovarOnPeriodFromAgent'
    Left = 328
    Top = 200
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
        Value = '01.01.2006'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.2006'
      end
      item
        DataType = ftString
        Name = '@Companyes'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = '@SotrudNo'
        ParamType = ptInput
        Value = '106'
      end
      item
        DataType = ftString
        Name = '@OrderBy'
        ParamType = ptInput
        Value = 'Tovar.TovarNo'
      end>
    object spMovingTovarOnPeriodFromAgentNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spMovingTovarOnPeriodFromAgentTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spMovingTovarOnPeriodFromAgentCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spMovingTovarOnPeriodFromAgentCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spMovingTovarOnPeriodFromAgentKolRash: TBCDField
      FieldName = 'KolRash'
      Precision = 10
      Size = 2
    end
    object spMovingTovarOnPeriodFromAgentPostNo: TIntegerField
      FieldName = 'PostNo'
    end
    object spMovingTovarOnPeriodFromAgentAddressNo: TIntegerField
      FieldName = 'AddressNo'
    end
  end
end
