object fmGroupSotrud: TfmGroupSotrud
  Left = 214
  Top = 196
  ActiveControl = RxDBGrid1
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1043#1088#1091#1087#1087#1099' '#1072#1075#1077#1085#1090#1086#1074
  ClientHeight = 428
  ClientWidth = 490
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 490
    Height = 381
    Align = alClient
    DataSource = dsGroupSotrud
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = acEditExecute
    Columns = <
      item
        Expanded = False
        FieldName = 'GroupSotrudNo'
        Title.Caption = #1050#1086#1076
        Width = 38
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'GroupSotrudName'
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 490
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 486
      end>
    Images = dmDataModule.ImageList1
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 473
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Caption = #1042#1077#1089#1100' '#1089#1087#1080#1089#1086#1082
        DropdownMenu = PopupMenuPrint
        ImageIndex = 0
        Style = tbsDropDown
        OnClick = acPrintAllExecute
      end
      object ToolButton1: TToolButton
        Left = 40
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 409
    Width = 490
    Height = 19
    Panels = <>
  end
  object quGroupSotrud: TRxQuery
    CachedUpdates = True
    BeforePost = quGroupSotrudBeforePost
    BeforeDelete = quGroupSotrudBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'select GroupSotrudNo,GroupSotrudName, GroupEmployeeNo'
      'from GroupSotrud'
      'order by %_order'
      ' ')
    UpdateObject = UpdateGroupSotrud
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'GroupSotrudNo'
      end>
    Left = 96
    Top = 176
    object quGroupSotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object quGroupSotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quGroupSotrudGroupEmployeeNo: TSmallintField
      FieldName = 'GroupEmployeeNo'
      Origin = 'BASE.GroupSotrud.GroupEmployeeNo'
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 320
    Top = 16
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acEdit: TAction
      Caption = 'acEdit'
      OnExecute = acEditExecute
    end
    object acInsert: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acInsertExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelExecute
    end
    object acPrintAll: TAction
      Caption = #1042#1077#1089#1100' '#1089#1087#1080#1089#1086#1082
      ImageIndex = 0
      ShortCut = 16449
      OnExecute = acPrintAllExecute
    end
    object acPrintCompany: TAction
      Caption = #1055#1086' '#1074#1099#1073#1088#1072#1085#1085#1099#1084' '#1087#1086#1089#1090#1072#1074#1097#1080#1082#1072#1084
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintCompanyExecute
    end
    object acPrintGroup: TAction
      Caption = #1055#1086' '#1074#1099#1073#1088#1072#1085#1085#1099#1084' '#1075#1088#1091#1087#1087#1072#1084
      ImageIndex = 0
      ShortCut = 16455
      OnExecute = acPrintGroupExecute
    end
    object acPrintSotrudGroup: TAction
      Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082#1080' '#1087#1086' '#1075#1088#1091#1087#1087#1072#1084
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acPrintSotrudGroupExecute
    end
  end
  object dsGroupSotrud: TDataSource
    DataSet = quGroupSotrud
    Left = 120
    Top = 104
  end
  object UpdateGroupSotrud: TUpdateSQL
    ModifySQL.Strings = (
      'update GroupSotrud'
      'set'
      '  GroupSotrudNo = :GroupSotrudNo,'
      '  GroupSotrudName = :GroupSotrudName,'
      '  GroupEmployeeNo = :GroupEmployeeNo'
      'where'
      '  GroupSotrudNo = :OLD_GroupSotrudNo')
    InsertSQL.Strings = (
      'insert into GroupSotrud'
      '  (GroupSotrudNo, GroupSotrudName, GroupEmployeeNo)'
      'values'
      '  (:GroupSotrudNo, :GroupSotrudName, :GroupEmployeeNo)')
    DeleteSQL.Strings = (
      'delete from GroupSotrud'
      'where'
      '  GroupSotrudNo = :OLD_GroupSotrudNo')
    Left = 200
    Top = 56
  end
  object PopupMenu1: TPopupMenu
    Left = 16
    Top = 40
    object N1: TMenuItem
      Action = acInsert
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDel
      ShortCut = 46
    end
  end
  object quGroupCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  GroupSotrud.GroupSotrudNo, GroupSotrud.GroupSotrudName, ' +
        'Company.CompanyName '
      'from GroupSotrud, Company, CompanyToGroupSotrud'
      
        'where GroupSotrud.GroupSotrudNo =  CompanyToGroupSotrud.GroupSot' +
        'rudNo and'
      '      Company.CompanyNo =  CompanyToGroupSotrud.CompanyNo and '
      '      %_where'
      'order by GroupSotrud.GroupSotrudNo ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 232
    Top = 97
    object quGroupCompanyGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
    object quGroupCompanyGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quGroupCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
  end
  object frDBdsGroupCompany: TfrxDBDataset
    UserName = 'frDBdsGroupCompany'
    CloseDataSource = False
    DataSet = quGroupCompany
    Left = 240
    Top = 184
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522709143500000000
    ReportOptions.LastChange = 38727.699916053200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 160
    Top = 264
    Datasets = <
      item
        DataSet = fmContracts.frxDB1
        DataSetName = 'frxDB1'
      end
      item
        DataSet = fmPrintPost.frxDB2
        DataSetName = 'frxDB2'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 11.338590000000000000
          Width = 619.842920000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#8216#1057#1026#1057#1036#1056#1029#1056#1169#1057#8249' '#1056#183#1056#176#1056#1108#1057#1026#1056#181#1056#1111#1056#187#1056#181#1056#1029#1056#1029#1057#8249#1056#181' '#1056#183#1056#176' [frxDB2."GroupSotrudN' +
              'ame"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779530000000000000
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
            #1074#8222#8211#1056#1111'/'#1056#1111)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 79.370130000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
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
        end
        object Memo4: TfrxMemoView
          Left = 173.858380000000000000
          Top = 3.779530000000000000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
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
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 718.110700000000000000
        DataSet = fmContracts.frxDB1
        DataSetName = 'frxDB1'
        RowCount = 0
        object Memo5: TfrxMemoView
          Left = 11.338590000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Line#]')
        end
        object Memo6: TfrxMemoView
          Left = 79.370130000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDB1."CompanyNo"]')
        end
        object Memo7: TfrxMemoView
          Left = 173.858380000000000000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDB1."CompanyName"]')
        end
      end
    end
  end
  object dsGroupCompany: TDataSource
    DataSet = quGroupCompany
    Left = 240
    Top = 136
  end
  object PopupMenuPrint: TPopupMenu
    Left = 16
    Top = 88
    object N3: TMenuItem
      Action = acPrintAll
    end
    object N4: TMenuItem
      Action = acPrintCompany
    end
    object N5: TMenuItem
      Action = acPrintGroup
    end
    object N6: TMenuItem
      Action = acPrintSotrudGroup
    end
  end
  object quSotrudGroup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  GroupSotrud.GroupSotrudNo, GroupSotrud.GroupSotrudName, ' +
        'Sotrud.SotrudName'
      'from GroupSotrud,  Sotrud'
      'where GroupSotrud.GroupSotrudNo =  Sotrud.GroupNo and'
      '      %_where'
      'order by GroupSotrud.GroupSotrudNo, Sotrud.SotrudName ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 320
    Top = 81
    object quSotrudGroupGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object quSotrudGroupGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quSotrudGroupSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object dsSotrudGroup: TDataSource
    DataSet = quSotrudGroup
    Left = 320
    Top = 136
  end
  object frDBdsSotrudGroup: TfrxDBDataset
    UserName = 'frDBdsSotrudGroup'
    CloseDataSource = False
    DataSource = dsSotrudGroup
    Left = 320
    Top = 184
  end
end
