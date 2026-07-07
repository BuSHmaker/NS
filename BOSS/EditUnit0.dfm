object fmEditUnit: TfmEditUnit
  Left = 66
  Top = 166
  Width = 1253
  Height = 720
  Caption = #1057#1073#1086#1088#1082#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1237
    Height = 177
    Align = alTop
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 8
      Top = 8
      Width = 89
      Height = 49
      Caption = #1053#1086#1084#1077#1088
      TabOrder = 1
      object deNom: TDBEdit
        Left = 8
        Top = 16
        Width = 73
        Height = 21
        TabStop = False
        DataField = 'UnitNo'
        DataSource = fmUnitA.dsUnitM
        ReadOnly = True
        TabOrder = 0
      end
    end
    object GroupBox2: TGroupBox
      Left = 104
      Top = 8
      Width = 89
      Height = 49
      Caption = #1044#1072#1090#1072
      TabOrder = 0
      object deDateUnit: TDBEdit
        Left = 8
        Top = 16
        Width = 73
        Height = 21
        DataField = 'DateUnit'
        DataSource = fmUnitA.dsUnitM
        TabOrder = 0
      end
    end
    object GroupBox7: TGroupBox
      Left = 200
      Top = 9
      Width = 273
      Height = 49
      Caption = ' '#1055#1088#1080#1084#1077#1095#1072#1085#1080#1077' '
      TabOrder = 2
      object deSpravka: TDBEdit
        Left = 7
        Top = 16
        Width = 258
        Height = 21
        DataField = 'Spravka'
        DataSource = fmUnitA.dsUnitM
        TabOrder = 0
      end
    end
    object GroupBox3: TGroupBox
      Left = 8
      Top = 64
      Width = 465
      Height = 89
      Caption = #1061#1086#1076#1082#1072
      TabOrder = 3
      object Label1: TLabel
        Left = 8
        Top = 24
        Width = 19
        Height = 13
        Caption = #1050#1086#1076
      end
      object Label2: TLabel
        Left = 104
        Top = 24
        Width = 58
        Height = 13
        Caption = #1044#1072#1090#1072' '#1093#1086#1076#1082#1080
      end
      object Label3: TLabel
        Left = 200
        Top = 24
        Width = 62
        Height = 13
        Caption = #1040#1074#1090#1086#1084#1086#1073#1080#1083#1100
      end
      object deHodkaNo: TDBEdit
        Left = 8
        Top = 40
        Width = 73
        Height = 21
        TabStop = False
        DataField = 'HodkaNo'
        DataSource = fmUnitA.dsUnitM
        ReadOnly = True
        TabOrder = 0
      end
      object deDateHodka: TDBEdit
        Left = 104
        Top = 40
        Width = 73
        Height = 21
        TabStop = False
        DataField = 'DateHodka'
        DataSource = fmUnitA.dsUnitM
        ReadOnly = True
        TabOrder = 1
      end
      object deCarName: TDBEdit
        Left = 200
        Top = 40
        Width = 257
        Height = 21
        TabStop = False
        DataField = 'CarName'
        DataSource = fmUnitA.dsUnitM
        ReadOnly = True
        TabOrder = 2
      end
    end
    object cbLocked: TDBCheckBox
      Left = 787
      Top = 21
      Width = 48
      Height = 17
      TabStop = False
      Caption = #1041#1083#1086#1082
      DataField = 'Locked'
      DataSource = fmUnitA.dsUnitM
      TabOrder = 4
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object GroupBox4: TGroupBox
      Left = 488
      Top = 8
      Width = 273
      Height = 49
      Caption = #1055#1086#1076#1076#1086#1085#1099' ('#1082#1086#1083'-'#1074#1086')'
      TabOrder = 5
      object Label4: TLabel
        Left = 8
        Top = 20
        Width = 26
        Height = 13
        Caption = #1055#1083#1072#1085
      end
      object Label5: TLabel
        Left = 136
        Top = 20
        Width = 28
        Height = 13
        Caption = #1060#1072#1082#1090
      end
      object dePalletPlan: TDBEdit
        Left = 56
        Top = 16
        Width = 73
        Height = 21
        DataField = 'PalletPlan'
        DataSource = fmUnitA.dsUnitM
        TabOrder = 1
      end
      object dePalletFact: TDBEdit
        Left = 184
        Top = 16
        Width = 73
        Height = 21
        TabStop = False
        DataField = 'PalletFact'
        DataSource = fmUnitA.dsUnitM
        ReadOnly = True
        TabOrder = 0
      end
    end
    object cbReadyToAssemble: TDBCheckBox
      Left = 787
      Top = 45
      Width = 110
      Height = 17
      TabStop = False
      Caption = #1043#1086#1090#1086#1074' '#1082' '#1089#1073#1086#1088#1082#1077
      DataField = 'IsReadyToAssemble'
      DataSource = fmUnitA.dsUnitM
      TabOrder = 6
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object DBCheckBox1: TDBCheckBox
      Left = 787
      Top = 69
      Width = 110
      Height = 17
      TabStop = False
      Caption = #1057#1086#1073#1088#1072#1085' '#1085#1072' '#1089#1082#1083#1072#1076#1077
      DataField = 'IsReady'
      DataSource = fmUnitA.dsUnitM
      ReadOnly = True
      TabOrder = 7
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object GroupBox5: TGroupBox
      Left = 488
      Top = 64
      Width = 273
      Height = 89
      Caption = #1055#1086#1082#1072#1079#1072#1090#1077#1083#1080
      TabOrder = 8
      object Label6: TLabel
        Left = 8
        Top = 28
        Width = 36
        Height = 13
        Caption = #1042#1077#1089', '#1082#1075
      end
      object Label7: TLabel
        Left = 8
        Top = 60
        Width = 35
        Height = 13
        Caption = #1054#1073#1098#1077#1084
      end
      object Label8: TLabel
        Left = 136
        Top = 28
        Width = 34
        Height = 13
        Caption = #1057#1091#1084#1084#1072
      end
      object Label9: TLabel
        Left = 136
        Top = 56
        Width = 41
        Height = 13
        Caption = #1071#1097#1080#1082#1086#1074
      end
      object ceVolume: TCurrencyEdit
        Left = 56
        Top = 54
        Width = 73
        Height = 21
        AutoSize = False
        DecimalPlaces = 4
        DisplayFormat = '0.####'
        ReadOnly = True
        TabOrder = 0
      end
      object ceWeight: TCurrencyEdit
        Left = 56
        Top = 22
        Width = 73
        Height = 21
        AutoSize = False
        DisplayFormat = ',0;-,0'
        ReadOnly = True
        TabOrder = 1
      end
      object ceKolPak: TCurrencyEdit
        Left = 184
        Top = 55
        Width = 73
        Height = 20
        AutoSize = False
        DisplayFormat = ',0;-,0'
        ReadOnly = True
        TabOrder = 2
      end
      object ceSumma: TCurrencyEdit
        Left = 184
        Top = 23
        Width = 73
        Height = 20
        AutoSize = False
        DisplayFormat = ',0.00;-,0.00'
        ReadOnly = True
        TabOrder = 3
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 632
    Width = 1237
    Height = 49
    Align = alBottom
    TabOrder = 2
    object bbOk: TBitBtn
      Left = 312
      Top = 12
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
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
    object bbCancel: TBitBtn
      Left = 456
      Top = 12
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 177
    Width = 1237
    Height = 455
    Align = alClient
    DataSource = dsUnitD
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'OrderNo'
        Footers = <>
        Title.Caption = #8470' '#1087'/'#1087
        Width = 40
      end
      item
        EditButtons = <>
        FieldName = 'ShortName'
        Footers = <>
        Title.Caption = #1047#1072#1082#1072#1079#1095#1080#1082
      end
      item
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        Title.Caption = #8470' '#1085#1072#1082#1083'.'
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
        Width = 250
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 400
      end
      item
        EditButtons = <>
        FieldName = 'WorkTime'
        Footers = <>
        Title.Caption = #1042#1088#1077#1084#1103' '#1088#1072#1073#1086#1090#1099
        Width = 100
      end
      item
        EditButtons = <>
        FieldName = 'KolPak'
        Footers = <>
        Title.Caption = #1071#1097#1080#1082#1086#1074
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'Weight'
        Footers = <>
        Title.Caption = #1042#1077#1089', '#1082#1075
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'Volume'
        Footers = <>
        Title.Caption = #1054#1073#1098#1077#1084
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'TimeDelivery'
        Footers = <>
        Title.Caption = #1042#1088#1077#1084#1103' '#1076#1086#1089#1090
        Width = 65
      end
      item
        EditButtons = <>
        FieldName = 'RegionName'
        Footers = <>
        Title.Caption = #1056#1072#1081#1086#1085
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'GroupSotrudName'
        Footers = <>
        Title.Caption = #1043#1088#1091#1087#1087#1072' '#1072#1075#1077#1085#1090#1086#1074
        Width = 130
      end
      item
        EditButtons = <>
        FieldName = 'SotrudName'
        Footers = <>
        Title.Caption = #1040#1075#1077#1085#1090
        Width = 150
      end
      item
        EditButtons = <>
        FieldName = 'SpravDostavka'
        Footers = <>
        Title.Caption = #1048#1085#1092#1086#1088#1084#1072#1094#1080#1103' '#1086' '#1076#1086#1089#1090#1072#1074#1082#1077
        Width = 150
      end
      item
        EditButtons = <>
        FieldName = 'Spravka'
        Footers = <>
        Title.Caption = #1057#1087#1088#1072#1074#1082#1072
        Width = 400
      end>
  end
  object PopupMenu1: TPopupMenu
    Left = 296
    Top = 352
    object N1: TMenuItem
      Action = acInsert
    end
    object N2: TMenuItem
      Action = acDelete
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 296
    Top = 288
    object acInsert: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acInsertExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDeleteExecute
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 432
    Top = 288
  end
  object quInsertUnitD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'INSERT INTO UnitD(UnitNo, DetailNo, PointNo, NaklNo, OrderNo)'
      'VALUES(:UnitNo,:DetailNo,  :PointNo,:NaklNo, :OrderNo)')
    Left = 428
    Top = 353
    ParamData = <
      item
        DataType = ftInteger
        Name = 'UnitNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'DetailNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PointNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'OrderNo'
        ParamType = ptInput
      end>
  end
  object DBSumList1: TDBSumList
    DataSet = quUnitD
    ExternalRecalc = False
    SumCollection = <
      item
        FieldName = 'KolPak'
        GroupOperation = goSum
      end
      item
        FieldName = 'Weight'
        GroupOperation = goSum
      end
      item
        FieldName = 'KolTrays'
        GroupOperation = goSum
      end
      item
        FieldName = 'Volume'
        GroupOperation = goSum
      end
      item
        FieldName = 'Summa'
        GroupOperation = goSum
      end>
    VirtualRecords = False
    OnAfterRecalcAll = DBSumList1AfterRecalcAll
    Left = 300
    Top = 409
  end
  object spCalcUnitFields: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CalcUnitFields'
    Left = 432
    Top = 416
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@UnitNo'
        ParamType = ptInput
      end>
    object spCalcUnitFieldsKolPoint: TIntegerField
      FieldName = 'KolPoint'
    end
    object spCalcUnitFieldsKolKeg: TBCDField
      FieldName = 'KolKeg'
      Precision = 32
      Size = 3
    end
  end
  object quUnitD: TStoredProc
    CachedUpdates = True
    BeforePost = quUnitDBeforePost
    BeforeDelete = quUnitDBeforeDelete
    AutoRefresh = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectItemUnit'
    UpdateObject = UpdateUnitD
    Left = 120
    Top = 288
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@UnitNo'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
        Value = 'UnitD.UnitNo'
      end>
    object quUnitDNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quUnitDPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quUnitDName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quUnitDNom: TIntegerField
      FieldName = 'Nom'
    end
    object quUnitDAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 200
    end
    object quUnitDKolPak: TBCDField
      FieldName = 'KolPak'
      Precision = 18
      Size = 3
    end
    object quUnitDVolume: TBCDField
      FieldName = 'Volume'
      Precision = 18
      Size = 6
    end
    object quUnitDWeight: TBCDField
      FieldName = 'Weight'
      Precision = 18
      Size = 3
    end
    object quUnitDRegionName: TStringField
      FieldName = 'RegionName'
      FixedChar = True
      Size = 10
    end
    object quUnitDTimeDelivery: TDateTimeField
      FieldName = 'TimeDelivery'
    end
    object quUnitDPrintCondition: TSmallintField
      FieldName = 'PrintCondition'
    end
    object quUnitDDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quUnitDKolTrays: TBCDField
      FieldName = 'KolTrays'
      Precision = 18
      Size = 9
    end
    object quUnitDSpravDostavka: TStringField
      FieldName = 'SpravDostavka'
      FixedChar = True
      Size = 50
    end
    object quUnitDSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quUnitDWorkTime: TStringField
      FieldName = 'WorkTime'
      FixedChar = True
      Size = 50
    end
    object quUnitDGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quUnitDTradePointNo: TIntegerField
      FieldName = 'TradePointNo'
    end
    object quUnitDSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 200
    end
    object quUnitDUnitNo: TIntegerField
      FieldName = 'UnitNo'
    end
    object quUnitDDetailNo: TSmallintField
      FieldName = 'DetailNo'
    end
    object quUnitDOrderNo: TSmallintField
      FieldName = 'OrderNo'
    end
    object quUnitDShortName: TStringField
      FieldName = 'ShortName'
      FixedChar = True
      Size = 5
    end
    object quUnitDSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
  end
  object dsUnitD: TDataSource
    DataSet = quUnitD
    Left = 120
    Top = 352
  end
  object UpdateUnitD: TUpdateSQL
    ModifySQL.Strings = (
      'update UnitD'
      'set'
      '  UnitNo = :UnitNo,'
      '  DetailNo = :DetailNo,'
      '  NaklNo = :NaklNo,'
      '  PointNo = :PointNo,'
      '  OrderNo = :OrderNo,'
      '  Spravka = :Spravka'
      'where'
      '  UnitNo = :OLD_UnitNo and'
      '  DetailNo = :OLD_DetailNo'
      '')
    InsertSQL.Strings = (
      'insert into UnitD'
      '  (UnitNo, DetailNo,  NaklNo, PointNo, OrderNo, Spravka)'
      'values'
      '  (:UnitNo, :DetailNo,  :NaklNo, :PointNo, :OrderNo, :Spravka)')
    DeleteSQL.Strings = (
      'delete from UnitD'
      'where'
      '  UnitNo = :OLD_UnitNo and'
      '  DetailNo = :OLD_DetailNo')
    Left = 120
    Top = 408
  end
end
