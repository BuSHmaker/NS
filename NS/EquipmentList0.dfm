object fmEquipmentList: TfmEquipmentList
  Left = 131
  Top = 203
  Width = 850
  Height = 570
  Caption = #1057#1087#1080#1089#1086#1082' '#1090#1086#1095#1077#1082' '#1089' '#1086#1073#1086#1088#1091#1076#1086#1074#1072#1085#1080#1077#1084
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 842
    Height = 42
    AutoSize = True
    ButtonHeight = 40
    ButtonWidth = 71
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton3: TToolButton
      Left = 0
      Top = 0
      Action = acRefresh
    end
    object ToolButton2: TToolButton
      Left = 71
      Top = 0
      Action = acExcel
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton1: TToolButton
      Left = 142
      Top = 0
      Action = acExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 83
    Width = 842
    Height = 454
    Align = alClient
    AllowedOperations = [alopUpdateEh]
    AutoFitColWidths = True
    DataSource = dsAddressPost
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghAutoSortMarking, dghMultiSortMarking, dghDialogFind]
    SortLocal = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'PostNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'PostName'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 250
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089' '#1076#1086#1089#1090#1072#1074#1082#1080
        Title.TitleButton = True
        Width = 465
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 42
    Width = 842
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label4: TLabel
      Left = 47
      Top = 8
      Width = 102
      Height = 17
      Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
    end
    object ccbCompany: TcxCheckComboBox
      Left = 164
      Top = 8
      EditValue = '0'
      Properties.EmptySelectionText = ' '
      Properties.DropDownRows = 70
      Properties.EditValueFormat = cvfStatesString
      Properties.Items = <
        item
          Description = '1'
        end>
      TabOrder = 0
      Width = 493
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 624
    Top = 200
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100' '
      ImageIndex = 37
      ShortCut = 116
      OnExecute = acRefreshExecute
    end
    object acExcel: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 22
      OnExecute = acExcelExecute
    end
  end
  object quCompany: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    Filtered = True
    SQL.Strings = (
      'select CompanyNo,CompanyName,IsEquip'
      'from Company'
      'where  IsEquip = 1'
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
  object spLocationEquipment: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.LocationEquipment'
    Left = 360
    Top = 200
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Companies'
        ParamType = ptInput
        Value = '(40)'
      end
      item
        DataType = ftDateTime
        Name = '@Date'
        ParamType = ptInput
        Value = '2079-01-01'
      end>
    object spLocationEquipmentTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spLocationEquipmentBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object spLocationEquipmentAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spLocationEquipmentNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spLocationEquipmentPostName: TStringField
      FieldName = 'PostName'
      FixedChar = True
      Size = 30
    end
    object spLocationEquipmentAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 200
    end
    object spLocationEquipmentKol: TBCDField
      FieldName = 'Kol'
      Precision = 10
      Size = 2
    end
    object spLocationEquipmentSeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      FixedChar = True
    end
    object spLocationEquipmentInventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      FixedChar = True
    end
    object spLocationEquipmentSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spLocationEquipmentPartyNo: TStringField
      FieldName = 'PartyNo'
      FixedChar = True
    end
    object spLocationEquipmentInputPostName: TStringField
      FieldName = 'InputPostName'
      FixedChar = True
      Size = 30
    end
    object spLocationEquipmentNomContract: TStringField
      FieldName = 'NomContract'
      FixedChar = True
      Size = 32
    end
    object spLocationEquipmentPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spLocationEquipmentBDEDesigner: TIntegerField
      FieldName = #1053#1077#1080#1089#1087#1088#1072#1074#1085#1086
    end
    object spLocationEquipmentBDEDesigner2: TIntegerField
      FieldName = #1057#1087#1080#1089#1072#1085#1086
    end
    object spLocationEquipmentPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 18
      Size = 6
    end
  end
  object dsAddressPost: TDataSource
    DataSet = quAddressPost
    Left = 208
    Top = 416
  end
  object quAddressPost: TRxMemoryData
    FieldDefs = <>
    Left = 208
    Top = 352
    object quAddressPostPostNo: TIntegerField
      FieldName = 'PostNo'
    end
    object quAddressPostAddressNo: TIntegerField
      FieldName = 'AddressNo'
    end
    object quAddressPostPostName: TStringField
      DisplayWidth = 100
      FieldName = 'PostName'
      Size = 100
    end
    object quAddressPostAddress: TStringField
      DisplayWidth = 300
      FieldName = 'Address'
      Size = 300
    end
  end
end
