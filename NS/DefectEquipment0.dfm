object fmDefectEquipment: TfmDefectEquipment
  Left = 31
  Top = 202
  Width = 1149
  Height = 512
  Caption = #1053#1077#1080#1089#1087#1088#1072#1074#1085#1086#1077' '#1086#1073#1086#1088#1091#1076#1086#1074#1072#1085#1080#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1141
    Height = 24
    AutoSize = True
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    TabOrder = 0
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Action = acExcel
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton3: TToolButton
      Left = 23
      Top = 0
      Hint = #1055#1088#1080#1084#1077#1085#1080#1090#1100' '#1092#1080#1083#1100#1090#1088
      Action = acRefresh
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
    end
    object ToolButton1: TToolButton
      Left = 46
      Top = 0
      Hint = #1042#1099#1093#1086#1076
      Action = acExit
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 24
    Width = 1141
    Height = 168
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 20
      Top = 20
      Width = 229
      Height = 17
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1086#1073#1086#1088#1091#1076#1086#1074#1072#1085#1080#1103' '#1089#1086#1076#1077#1088#1078#1080#1090
    end
    object Label2: TLabel
      Left = 20
      Top = 91
      Width = 135
      Height = 17
      Caption = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081' '#1085#1086#1084#1077#1088
    end
    object Label3: TLabel
      Left = 20
      Top = 121
      Width = 112
      Height = 17
      Caption = #1057#1077#1088#1080#1081#1085#1099#1081' '#1085#1086#1084#1077#1088
    end
    object Label4: TLabel
      Left = 551
      Top = 121
      Width = 102
      Height = 17
      Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
    end
    object CEdit: TComboEdit
      Left = 20
      Top = 39
      Width = 621
      Height = 27
      GlyphKind = gkEllipsis
      ButtonWidth = 26
      NumGlyphs = 1
      TabOrder = 0
      OnButtonClick = CEditButtonClick
    end
    object Edit1: TEdit
      Left = 158
      Top = 85
      Width = 168
      Height = 25
      TabOrder = 1
    end
    object Edit2: TEdit
      Left = 158
      Top = 118
      Width = 168
      Height = 25
      TabOrder = 2
    end
    object GroupBox1: TGroupBox
      Left = 670
      Top = 17
      Width = 227
      Height = 93
      Caption = #1048#1089#1087#1088#1072#1074#1085#1086#1089#1090#1100
      TabOrder = 3
      object rbIsDefect_0: TRadioButton
        Left = 20
        Top = 39
        Width = 168
        Height = 21
        Caption = #1058#1086#1083#1100#1082#1086' '#1080#1089#1087#1088#1072#1074#1085#1099#1077
        TabOrder = 1
      end
      object rbIsDefect_1: TRadioButton
        Left = 20
        Top = 59
        Width = 168
        Height = 21
        Caption = #1058#1086#1083#1100#1082#1086' '#1085#1077#1080#1089#1087#1088#1072#1074#1085#1099#1077
        TabOrder = 2
      end
      object rbIsDefect_01: TRadioButton
        Left = 20
        Top = 20
        Width = 139
        Height = 21
        Caption = #1042#1089#1077
        TabOrder = 0
      end
    end
    object GroupBox2: TGroupBox
      Left = 926
      Top = 17
      Width = 198
      Height = 93
      Caption = #1057#1087#1080#1089#1072#1085#1086
      TabOrder = 4
      object rbIsOff_0: TRadioButton
        Left = 20
        Top = 39
        Width = 168
        Height = 21
        Caption = #1058#1086#1083#1100#1082#1086' '#1085#1077#1089#1087#1080#1089#1072#1085#1085#1099#1077
        TabOrder = 1
      end
      object rbIsOff_1: TRadioButton
        Left = 20
        Top = 59
        Width = 168
        Height = 21
        Caption = #1058#1086#1083#1100#1082#1086' '#1089#1087#1080#1089#1072#1085#1085#1099#1077
        TabOrder = 2
      end
      object rbIsOff_01: TRadioButton
        Left = 20
        Top = 20
        Width = 139
        Height = 21
        Caption = #1042#1089#1077
        TabOrder = 0
      end
    end
    object ccbCompany: TcxCheckComboBox
      Left = 670
      Top = 118
      EditValue = '0'
      Properties.EmptySelectionText = ' '
      Properties.DropDownRows = 70
      Properties.EditValueFormat = cvfStatesString
      Properties.Items = <
        item
          Description = '1'
        end>
      TabOrder = 5
      Width = 454
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 192
    Width = 1141
    Height = 268
    Align = alClient
    AllowedOperations = [alopUpdateEh]
    DataSource = dsEquip
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'TovarNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'NameTovar'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1086#1073#1086#1088#1091#1076#1086#1074#1072#1085#1080#1103
        Title.TitleButton = True
        Width = 492
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Title.TitleButton = True
        Width = 178
      end
      item
        EditButtons = <>
        FieldName = 'InventoryNumber'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081' '#1085#1086#1084#1077#1088
        Title.TitleButton = True
        Width = 147
      end
      item
        EditButtons = <>
        FieldName = 'SeriesNumber'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1057#1077#1088#1080#1081#1085#1099#1081' '#1085#1086#1084#1077#1088
        Title.TitleButton = True
        Width = 148
      end
      item
        EditButtons = <>
        FieldName = 'IsDefective'
        Footers = <>
        Title.Caption = #1053#1077#1080#1089#1087#1088#1072#1074#1085#1086
        Title.TitleButton = True
        Width = 86
      end
      item
        EditButtons = <>
        FieldName = 'IsOff'
        Footers = <>
        Title.Caption = #1057#1087#1080#1089#1072#1085#1086
        Title.TitleButton = True
        Width = 62
      end
      item
        EditButtons = <>
        FieldName = 'PartyNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1072#1088#1090#1080#1103
        Title.TitleButton = True
        Width = 123
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 460
    Width = 1141
    Height = 19
    Panels = <
      item
        Text = #1042#1089#1077#1075#1086':'
        Width = 90
      end
      item
        Width = 50
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 624
    Top = 200
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRefresh: TAction
      Caption = 'acRefresh'
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100' '
      ImageIndex = 37
      ShortCut = 116
      OnExecute = acRefreshExecute
    end
    object acExcel: TAction
      Caption = 'acExcel'
      ImageIndex = 22
      OnExecute = acExcelExecute
    end
  end
  object quEquip: TRxQuery
    CachedUpdates = True
    BeforePost = quEquipBeforePost
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select T.TovarNo , T.NameTovar ,   P.SeriesNumber , P.InventoryN' +
        'umber ,'
      
        '          P.PartyNo , P.IsDefective ,   P.NaklNo, P.PrihNo, P.Is' +
        'Off,'
      '          C.CompanyName'
      'from Prihod P  join Tovar T on P.TovarNo = T.TovarNo '
      
        '                       join Company C on C.CompanyNo= T.CompanyN' +
        'o'
      'where %_where'
      'order by %_orderBy')
    UpdateObject = uEquip
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_orderBy'
        ParamType = ptInput
        Value = 'NameTovar, PartyNo'
      end>
    Left = 456
    Top = 200
    object quEquipTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'TovarNo'
    end
    object quEquipNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quEquipSeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      Origin = 'SeriesNumber'
      FixedChar = True
    end
    object quEquipInventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      Origin = 'InventoryNumber'
      FixedChar = True
    end
    object quEquipPartyNo: TStringField
      FieldName = 'PartyNo'
      Origin = 'PartyNo'
      FixedChar = True
    end
    object quEquipIsDefective: TBooleanField
      FieldName = 'IsDefective'
      Origin = 'IsDefective'
    end
    object quEquipNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.Prihod.NaklNo'
    end
    object quEquipPrihNo: TSmallintField
      FieldName = 'PrihNo'
      Origin = 'BASE.Prihod.PrihNo'
    end
    object quEquipIsOff: TBooleanField
      FieldName = 'IsOff'
      Origin = 'IsOff'
    end
    object quEquipCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'CompanyName'
      FixedChar = True
    end
  end
  object dsEquip: TDataSource
    DataSet = quEquip
    Left = 456
    Top = 256
  end
  object uEquip: TUpdateSQL
    ModifySQL.Strings = (
      'update Prihod'
      'set'
      '  IsDefective = :IsDefective,'
      '  IsOff = :IsOff'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    InsertSQL.Strings = (
      'insert into Prihod'
      '  (IsDefective, IsOff)'
      'values'
      '  (:IsDefective, :IsOff)')
    DeleteSQL.Strings = (
      'delete from Prihod'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    Left = 456
    Top = 320
  end
  object quCompany: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    Filtered = True
    SQL.Strings = (
      'select CompanyNo,CompanyName,IsEquip'
      'from Company'
      'order by CompanyName')
    Macros = <>
    Left = 528
    Top = 200
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
      Origin = 'BASE.Company.CompanyNo'
    end
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
    object quCompanyIsEquip: TBooleanField
      FieldName = 'IsEquip'
      Origin = 'BASE.Company.IsEquip'
    end
  end
end
