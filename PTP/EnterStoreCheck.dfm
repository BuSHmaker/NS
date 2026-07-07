object fmEnterStoreCheck: TfmEnterStoreCheck
  Left = 152
  Top = 241
  BorderStyle = bsSingle
  Caption = #1057#1090#1086#1088#1095#1077#1082
  ClientHeight = 554
  ClientWidth = 853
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 853
    Height = 119
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 20
      Top = 10
      Width = 34
      Height = 17
      Caption = #1044#1072#1090#1072
    end
    object Label3: TLabel
      Left = 128
      Top = 10
      Width = 57
      Height = 17
      Caption = #1055#1072#1088#1090#1085#1077#1088
    end
    object Label2: TLabel
      Left = 414
      Top = 10
      Width = 40
      Height = 17
      Caption = #1040#1076#1088#1077#1089
    end
    object Label4: TLabel
      Left = 414
      Top = 59
      Width = 55
      Height = 17
      Caption = #1057#1087#1088#1072#1074#1082#1072
    end
    object Label12: TLabel
      Left = 20
      Top = 59
      Width = 103
      Height = 17
      Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1072#1075#1077#1085#1090
    end
    object deDateStore: TDBEdit
      Left = 20
      Top = 30
      Width = 90
      Height = 25
      AutoSelect = False
      DataField = 'DateStore'
      DataSource = fmStoreCheckList.dsStoreCheck
      TabOrder = 0
      OnExit = deDateStoreExit
    end
    object deNamePost: TDBEdit
      Left = 128
      Top = 30
      Width = 277
      Height = 25
      DataField = 'NamePost'
      DataSource = fmStoreCheckList.dsStoreCheck
      ReadOnly = True
      TabOrder = 1
      OnDblClick = deNamePostDblClick
      OnEnter = deNamePostEnter
    end
    object deAddress: TDBEdit
      Left = 414
      Top = 30
      Width = 414
      Height = 25
      DataField = 'Address'
      DataSource = fmStoreCheckList.dsStoreCheck
      ReadOnly = True
      TabOrder = 2
      OnDblClick = deNamePostDblClick
    end
    object deSpravka: TDBEdit
      Left = 414
      Top = 79
      Width = 414
      Height = 25
      DataField = 'Spravka'
      DataSource = fmStoreCheckList.dsStoreCheck
      TabOrder = 3
    end
    object lcSotrudName: TDBLookupComboBox
      Left = 20
      Top = 79
      Width = 198
      Height = 25
      DataField = 'SotrudName'
      DataSource = fmStoreCheckList.dsStoreCheck
      TabOrder = 4
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 503
    Width = 853
    Height = 51
    Align = alBottom
    TabOrder = 2
    object bbPrint: TBitBtn
      Left = 138
      Top = 10
      Width = 92
      Height = 31
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 1
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0777777777777770888888888888888F077777777777
        7770888888888888888F0000000000000000FFFFFFFFFFFFFFFF0F7F7F7F7F7F
        7F70888888888888888F07F7F7F7F7F7F9F0888888888888888F0F7F7F7F7F7F
        7F708888888888888F8F0000000000000000888888888888888F3330FFFFFFFF
        03333338F3FFFF3F8F333330F0000F0F03333338F88883838F333330FFFFFFFF
        03333338F3FF3FFF8F333330F00F000003333338F883888883333330FFFF0FF0
        33333338F3FF8F3833333330F07F0F0333333338F8838F8333333330FFFF0033
        33333338FFFF8833333333300000033333333338888883333333}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 276
      Top = 10
      Width = 92
      Height = 31
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 384
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 2
      Kind = bkCancel
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 119
    Width = 853
    Height = 384
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = DataProject.dsScheduleOfVisits
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'FIO'
        Footers = <>
        Title.Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082
        Width = 185
      end
      item
        EditButtons = <>
        FieldName = 'DayofWeekName'
        Footers = <>
        Title.Caption = #1044#1077#1085#1100' '#1085#1077#1076#1077#1083#1080
        Width = 246
      end>
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 119
    Width = 853
    Height = 384
    Align = alClient
    DataSource = dsStoreCheckDetail
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = #1041#1088#1077#1085#1076
        Width = 220
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1087#1086#1079#1080#1094#1080#1081' '#1085#1072' '#1090#1086#1095#1082#1077
        Visible = True
      end>
  end
  object UpdateStoreCheckDetail: TUpdateSQL
    ModifySQL.Strings = (
      'update StoreCheckD'
      'set'
      '  NaklNo = :NaklNo,'
      '  CompanyNo = :CompanyNo,'
      '  Kol = :Kol'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  CompanyNo = :OLD_CompanyNo')
    InsertSQL.Strings = (
      'insert into StoreCheckD'
      '  (NaklNo, CompanyNo, Kol)'
      'values'
      '  (:NaklNo, :CompanyNo, :Kol)')
    DeleteSQL.Strings = (
      'delete from StoreCheckD'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  CompanyNo = :OLD_CompanyNo')
    Left = 128
    Top = 264
  end
  object quStoreCheckD: TRxQuery
    CachedUpdates = True
    BeforePost = quStoreCheckDBeforePost
    BeforeDelete = quStoreCheckDBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklNo, SCD.CompanyNo, Kol, Company.CompanyName'
      
        'from StoreCheckD SCD join Company on SCD.CompanyNo=Company.Compa' +
        'nyNo'
      'where SCD.NaklNo=:NaklNo'
      'order by Company.CompanyName')
    UpdateObject = UpdateStoreCheckDetail
    Macros = <>
    Left = 128
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quStoreCheckDNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.StoreCheckD.NaklNo'
    end
    object quStoreCheckDCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
      Origin = 'BASE.StoreCheckD.CompanyNo'
    end
    object quStoreCheckDKol: TIntegerField
      FieldName = 'Kol'
      Origin = 'BASE.StoreCheckD.Kol'
    end
    object quStoreCheckDCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
  end
  object dsStoreCheckDetail: TDataSource
    DataSet = quStoreCheckD
    Left = 128
    Top = 200
  end
  object ActionList1: TActionList
    Left = 408
    Top = 208
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 45
      OnExecute = acAddExecute
      OnUpdate = acAddUpdate
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 46
      OnExecute = acDelExecute
      OnUpdate = acDelUpdate
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 408
    Top = 264
    object N1: TMenuItem
      Action = acAdd
    end
    object N2: TMenuItem
      Action = acDel
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 472
    Top = 144
  end
end
