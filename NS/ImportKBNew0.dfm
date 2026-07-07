object fmImportKBNew: TfmImportKBNew
  Left = 0
  Top = 0
  Width = 800
  Height = 566
  Caption = #1048#1084#1087#1086#1088#1090' '#1076#1072#1085#1085#1099#1093' '#1080#1079' '#1082#1083#1080#1077#1085#1090'-'#1073#1072#1085#1082#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefault
  WindowState = wsMaximized
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 513
    Width = 792
    Height = 19
    Panels = <
      item
        Width = 300
      end
      item
        Width = 50
      end>
    object ProgressBar1: TProgressBar
      Left = 0
      Top = 2
      Width = 300
      Height = 17
      TabOrder = 0
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 792
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 788
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 775
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Label1: TLabel
        Left = 0
        Top = 0
        Width = 32
        Height = 22
        AutoSize = False
        Caption = #1041#1072#1085#1082
      end
      object ToolButton5: TToolButton
        Left = 32
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object cbBanks: TComboBox
        Left = 40
        Top = 0
        Width = 201
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = cbBanksChange
      end
      object ToolButton4: TToolButton
        Left = 241
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object Label2: TLabel
        Left = 249
        Top = 0
        Width = 24
        Height = 22
        AutoSize = False
        Caption = #1056'/'#1057
      end
      object ToolButton6: TToolButton
        Left = 273
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object cbRS: TComboBox
        Left = 281
        Top = 0
        Width = 192
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = cbRSChange
      end
      object ToolButton2: TToolButton
        Left = 473
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 481
        Top = 0
        Action = acOpenImport
        AutoSize = True
      end
      object ToolButton1: TToolButton
        Left = 504
        Top = 0
        Action = acExit
        AutoSize = True
      end
    end
  end
  object RxDBGrid1: TDBGridEh
    Left = 0
    Top = 28
    Width = 792
    Height = 485
    Align = alClient
    DataSource = dsImport
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = acEditExecute
    OnGetCellParams = RxDBGrid1GetCellParams
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NameTip'
        Footers = <>
        Title.Caption = #1058#1080#1087
        Width = 22
      end
      item
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        Title.Caption = #8470' '#1076#1086#1082'-'#1090#1072
      end
      item
        EditButtons = <>
        FieldName = 'DatePlat'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072
      end
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088'('#1073#1072#1085#1082')'
        Width = 230
      end
      item
        EditButtons = <>
        FieldName = 'NamePostSelf'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 230
      end
      item
        EditButtons = <>
        FieldName = 'Summa'
        Footers = <>
        Title.Caption = #1057#1091#1084#1084#1072
      end
      item
        EditButtons = <>
        FieldName = 'NP'
        Footers = <>
        Title.Caption = #1053#1072#1079#1085#1072#1095#1077#1085#1080#1077' '#1087#1083#1072#1090#1077#1078#1072
        Width = 329
      end
      item
        EditButtons = <>
        FieldName = 'OKPO'
        Footers = <>
        Title.Caption = #1054#1050#1055#1054
      end
      item
        EditButtons = <>
        FieldName = 'RSSelf'
        Footers = <>
        Title.Caption = #1056'/'#1057
      end>
  end
  object taImport: TRxMemoryData
    FieldDefs = <
      item
        Name = 'Tip'
        DataType = ftSmallint
      end
      item
        Name = 'Nom'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'NamePost'
        DataType = ftString
        Size = 40
      end
      item
        Name = 'DatePlat'
        DataType = ftDate
      end
      item
        Name = 'Summa'
        DataType = ftBCD
        Size = 2
      end
      item
        Name = 'Spravka'
        DataType = ftString
        Size = 250
      end>
    OnCalcFields = taImportCalcFields
    OnFilterRecord = taImportFilterRecord
    Left = 216
    Top = 144
    object taImportTip: TSmallintField
      FieldName = 'Tip'
    end
    object taImportNom: TStringField
      FieldName = 'Nom'
      Size = 10
    end
    object taImportNamePost: TStringField
      FieldName = 'NamePost'
      Size = 40
    end
    object taImportDatePlat: TDateField
      FieldName = 'DatePlat'
    end
    object taImportSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object taImportNameTip: TStringField
      FieldKind = fkCalculated
      FieldName = 'NameTip'
      Size = 10
      Calculated = True
    end
    object taImportNP: TStringField
      FieldName = 'NP'
      Size = 250
    end
    object taImportOKPO: TStringField
      FieldName = 'OKPO'
      Size = 10
    end
    object taImportNamePostSelf: TStringField
      FieldKind = fkLookup
      FieldName = 'NamePostSelf'
      LookupDataSet = quPost
      LookupKeyFields = 'OKPO'
      LookupResultField = 'Name'
      KeyFields = 'OKPO'
      Size = 50
      Lookup = True
    end
    object taImportPostNo: TSmallintField
      FieldKind = fkLookup
      FieldName = 'PostNo'
      LookupDataSet = quPost
      LookupKeyFields = 'OKPO'
      LookupResultField = 'PostNo'
      KeyFields = 'OKPO'
      Lookup = True
    end
    object taImportRSSelf: TStringField
      FieldName = 'RSSelf'
      Size = 14
    end
  end
  object dsImport: TDataSource
    DataSet = taImport
    Left = 216
    Top = 200
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 416
    Top = 144
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acSetPost: TAction
      Caption = #1055#1086#1076#1086#1073#1088#1072#1090#1100' '#1087#1072#1088#1090#1085#1077#1088#1072
      OnExecute = acSetPostExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100'('#1085#1077' '#1086#1073#1088#1072#1073#1072#1090#1099#1074#1072#1090#1100')'
      OnExecute = acDeleteExecute
    end
    object acOpenImport: TAction
      Caption = #1054#1090#1082#1088#1099#1090#1100
      Hint = #1057#1095#1080#1090#1072#1090#1100' '#1076#1072#1085#1085#1099#1077
      ImageIndex = 8
      OnExecute = acOpenImportExecute
    end
    object acEdit: TAction
      Caption = #1056#1072#1079#1085#1077#1089#1090#1080
      OnExecute = acEditExecute
    end
  end
  object quPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PostNo,Name,OKPO'
      'from Post'
      'where OKPO is not null'
      'order by OKPO')
    Left = 336
    Top = 80
    object quPostPostNo: TIntegerField
      FieldName = 'PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quPostOKPO: TStringField
      FieldName = 'OKPO'
      Size = 10
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 312
    Top = 208
    object N2: TMenuItem
      Action = acSetPost
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object N4: TMenuItem
      Action = acDelete
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 128
    Top = 248
  end
end
