object fmEditGroupSotrud: TfmEditGroupSotrud
  Left = 292
  Top = 152
  Width = 510
  Height = 684
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = #1043#1088#1091#1087#1087#1072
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
  object Panel2: TPanel
    Left = 0
    Top = 601
    Width = 502
    Height = 50
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 235
      Top = 10
      Width = 92
      Height = 31
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 375
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 502
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 498
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 485
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acIns
      end
      object ToolButton2: TToolButton
        Left = 23
        Top = 0
        Action = acDel
      end
      object ToolButton3: TToolButton
        Left = 46
        Top = 0
        Action = acPrint
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 28
    Width = 502
    Height = 125
    Align = alTop
    TabOrder = 2
    object Label4: TLabel
      Left = 20
      Top = 10
      Width = 25
      Height = 17
      Caption = #1050#1086#1076
    end
    object Label6: TLabel
      Left = 108
      Top = 10
      Width = 64
      Height = 17
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077
    end
    object Label1: TLabel
      Left = 17
      Top = 61
      Width = 47
      Height = 16
      Caption = #1043#1088#1091#1087#1087#1072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBEdit1: TDBEdit
      Left = 20
      Top = 30
      Width = 80
      Height = 25
      TabStop = False
      Color = clBtnFace
      DataField = 'GroupSotrudNo'
      DataSource = fmGroupSotrud.dsGroupSotrud
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 108
      Top = 30
      Width = 366
      Height = 25
      AutoSelect = False
      DataField = 'GroupSotrudName'
      DataSource = fmGroupSotrud.dsGroupSotrud
      TabOrder = 1
    end
    object ComboEdit1: TComboEdit
      Left = 18
      Top = 84
      Width = 345
      Height = 25
      DirectInput = False
      NumGlyphs = 1
      TabOrder = 2
      OnButtonClick = ComboEdit1ButtonClick
      OnKeyDown = ComboEdit1KeyDown
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 153
    Width = 502
    Height = 448
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 3
    object TabSheet1: TTabSheet
      Caption = #1041#1088#1077#1085#1076#1099
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 0
        Width = 494
        Height = 416
        Align = alClient
        DataSource = dsCompanyToGroupSotrud
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'CompanyNo'
            Title.Caption = #1050#1086#1076
            Width = 51
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CompanyName'
            Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
            Width = 282
            Visible = True
          end>
      end
    end
    object TabSheet2: TTabSheet
      Caption = #1058#1086#1087' '#1087#1086#1079#1080#1094#1080#1080
      ImageIndex = 1
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 489
        Height = 346
        Align = alClient
        DataSource = dsTovarToGroupSotrud
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'TovarNo'
            ReadOnly = True
            Title.Caption = #1050#1086#1076
            Width = 51
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NameTovar'
            ReadOnly = True
            Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
            Width = 259
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Kol'
            Title.Caption = #1050#1086#1083
            Width = 50
            Visible = True
          end>
      end
    end
  end
  object quCompanyToGroupSotrud: TQuery
    CachedUpdates = True
    BeforeDelete = quCompanyToGroupSotrudBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CompanyToGroupSotrud.GroupSotrudNo,CompanyToGroupSotrud.C' +
        'ompanyNo,Company.CompanyName'
      'from CompanyToGroupSotrud,Company'
      'where CompanyToGroupSotrud.GroupSotrudNo=:GroupSotrudNo and'
      '      CompanyToGroupSotrud.CompanyNo=Company.CompanyNo'
      'order by Company.CompanyName      ')
    UpdateObject = UpdateCompanyToGroupSotrud
    Left = 80
    Top = 168
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'GroupSotrudNo'
        ParamType = ptInput
      end>
    object quCompanyToGroupSotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.CompanyToGroupSotrud.GroupSotrudNo'
    end
    object quCompanyToGroupSotrudCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
      Origin = 'BASE.CompanyToGroupSotrud.CompanyNo'
    end
    object quCompanyToGroupSotrudCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
  end
  object dsCompanyToGroupSotrud: TDataSource
    DataSet = quCompanyToGroupSotrud
    Left = 80
    Top = 232
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 312
    Top = 64
    object acIns: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      Hint = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 16
      OnExecute = acInsExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      Hint = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 17
      OnExecute = acDelExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 240
    Top = 64
    object N1: TMenuItem
      Action = acIns
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDel
      ShortCut = 46
    end
  end
  object quInsert: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into CompanyToGroupSotrud(GroupSotrudNo,CompanyNo)'
      'select :GroupSotrudNo,Company.CompanyNo'
      'from Company'
      
        'where CompanyNo not in (select CompanyNo from CompanyToGroupSotr' +
        'ud where CompanyToGroupSotrud.GroupSotrudNo=:GroupSotrudNo) and'
      '      CompanyNo in %Companyes')
    Macros = <
      item
        DataType = ftString
        Name = 'Companyes'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 312
    Top = 168
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'GroupSotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'GroupSotrudNo'
        ParamType = ptInput
      end>
  end
  object UpdateCompanyToGroupSotrud: TUpdateSQL
    ModifySQL.Strings = (
      'update CompanyToGroupSotrud'
      'set'
      '  GroupSotrudNo = :GroupSotrudNo,'
      '  CompanyNo = :CompanyNo'
      'where'
      '  GroupSotrudNo = :OLD_GroupSotrudNo and'
      '  CompanyNo = :OLD_CompanyNo')
    InsertSQL.Strings = (
      'insert into CompanyToGroupSotrud'
      '  (GroupSotrudNo, CompanyNo)'
      'values'
      '  (:GroupSotrudNo, :CompanyNo)')
    DeleteSQL.Strings = (
      'delete from CompanyToGroupSotrud'
      'where'
      '  GroupSotrudNo = :OLD_GroupSotrudNo and'
      '  CompanyNo = :OLD_CompanyNo')
    Left = 72
    Top = 280
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522709143520000000
    ReportOptions.LastChange = 38727.698427696760000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 216
    Top = 332
    Datasets = <
      item
        DataSet = frxDB1
        DataSetName = 'frxDB1'
      end
      item
        DataSet = frxDB2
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
        Width = 718.009912533333400000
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
        Width = 718.009912533333400000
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
        Width = 718.009912533333400000
        DataSet = frxDB1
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
  object frxDB1: TfrxDBDataset
    UserName = 'frxDB1'
    CloseDataSource = False
    DataSet = quCompanyToGroupSotrud
    Left = 328
    Top = 340
  end
  object frxDB2: TfrxDBDataset
    UserName = 'frxDB2'
    CloseDataSource = False
    DataSet = fmGroupSotrud.quGroupSotrud
    Left = 280
    Top = 332
  end
  object quTovarToGroupSotrud: TQuery
    CachedUpdates = True
    BeforePost = quTovarToGroupSotrudBeforePost
    BeforeDelete = quTovarToGroupSotrudBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select TovarToGroupSotrud.GroupSotrudNo,TovarToGroupSotrud.Tovar' +
        'No,Tovar.NameTovar, Kol'
      'from TovarToGroupSotrud,Tovar'
      'where TovarToGroupSotrud.GroupSotrudNo=:GroupSotrudNo and'
      '      TovarToGroupSotrud.TovarNo=Tovar.TovarNo'
      'order by Tovar.NameTovar      ')
    UpdateObject = UpdateTovarToGroupSotrud
    Left = 208
    Top = 168
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'GroupSotrudNo'
        ParamType = ptInput
      end>
    object quTovarToGroupSotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.TovarToGroupSotrud.GroupSotrudNo'
    end
    object quTovarToGroupSotrudTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.TovarToGroupSotrud.TovarNo'
    end
    object quTovarToGroupSotrudNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quTovarToGroupSotrudKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.TovarToGroupSotrud.Kol'
      DisplayFormat = '0'
      Precision = 10
      Size = 3
    end
  end
  object dsTovarToGroupSotrud: TDataSource
    DataSet = quTovarToGroupSotrud
    Left = 208
    Top = 224
  end
  object UpdateTovarToGroupSotrud: TUpdateSQL
    ModifySQL.Strings = (
      'update TovarToGroupSotrud'
      'set'
      '  GroupSotrudNo = :GroupSotrudNo,'
      '  TovarNo = :TovarNo,'
      '   Kol =:Kol'
      'where'
      '  GroupSotrudNo = :OLD_GroupSotrudNo and'
      '  TovarNo = :OLD_TovarNo')
    InsertSQL.Strings = (
      'insert into TovarToGroupSotrud'
      '  (GroupSotrudNo, TovarNo)'
      'values'
      '  (:GroupSotrudNo, :TovarNo)')
    DeleteSQL.Strings = (
      'delete from TovarToGroupSotrud'
      'where'
      '  GroupSotrudNo = :OLD_GroupSotrudNo and'
      '  TovarNo = :OLD_TovarNo')
    Left = 220
    Top = 281
  end
end
