object fmShowCarsForLogistic: TfmShowCarsForLogistic
  Left = 0
  Top = 229
  Width = 1021
  Height = 480
  Caption = #1055#1088#1080#1074#1103#1079#1082#1072' '#1084#1072#1096#1080#1085' '#1075#1083#1086#1073#1072#1083#1100#1085#1099#1093' '#1093#1086#1076#1086#1082' '#1080' '#1082#1072#1088#1090#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 1013
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 1009
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 996
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 57
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton4: TToolButton
        Left = 0
        Top = 0
        Action = acInsert
      end
      object ToolButton7: TToolButton
        Left = 57
        Top = 0
        Action = acDelete
      end
      object ToolButton3: TToolButton
        Left = 114
        Top = 0
        Action = acEdit
      end
      object ToolButton5: TToolButton
        Left = 171
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 179
        Top = 0
        Action = acCar
      end
      object ToolButton6: TToolButton
        Left = 236
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 244
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 1013
    Height = 404
    Align = alClient
    DataSource = dsShowCarsForLogistic
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'CarId'
        Footers = <>
        Title.Caption = #1050#1072#1088#1090#1072'|'#1050#1086#1076
        Title.TitleButton = True
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'Type'
        Footers = <>
        Title.Caption = #1050#1072#1088#1090#1072'|'#1058#1080#1087
        Title.TitleButton = True
        Width = 102
      end
      item
        EditButtons = <>
        FieldName = 'Number'
        Footers = <>
        Title.Caption = #1050#1072#1088#1090#1072'|'#1043#1086#1089#1085#1086#1084#1077#1088
        Title.TitleButton = True
        Width = 62
      end
      item
        EditButtons = <>
        FieldName = 'NomHodka'
        Footers = <>
        Title.Caption = #1050#1072#1088#1090#1072'|'#8470' '#1093#1086#1076#1082#1080
        Title.TitleButton = True
        Width = 48
      end
      item
        EditButtons = <>
        FieldName = 'Comment'
        Footers = <>
        Title.Caption = #1050#1072#1088#1090#1072'|'#1054#1087#1080#1089#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 211
      end
      item
        Color = 10930928
        EditButtons = <>
        Footers = <>
        Title.Color = 10930928
        Width = 6
      end
      item
        EditButtons = <>
        FieldName = 'CarNo'
        Footers = <>
        Title.Caption = #1043#1083#1086#1073#1072#1083#1100#1085#1099#1077' '#1093#1086#1076#1082#1080'|'#1050#1086#1076
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'CarName'
        Footers = <>
        Title.Caption = #1043#1083#1086#1073#1072#1083#1100#1085#1099#1077' '#1093#1086#1076#1082#1080'|'#1053#1072#1079#1074#1072#1085#1080#1077' '#1084#1072#1096#1080#1085#1099
        Title.TitleButton = True
        Width = 218
      end
      item
        EditButtons = <>
        FieldName = 'Description'
        Footers = <>
        Title.Caption = #1043#1083#1086#1073#1072#1083#1100#1085#1099#1077' '#1093#1086#1076#1082#1080'|'#1054#1087#1080#1089#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 143
      end
      item
        EditButtons = <>
        FieldName = 'Tonnage'
        Footers = <>
        Title.Caption = #1043#1083#1086#1073#1072#1083#1100#1085#1099#1077' '#1093#1086#1076#1082#1080'|'#1058#1086#1085#1072#1078
        Title.TitleButton = True
        Width = 59
      end>
  end
  object spShowCarsForLogistic: TStoredProc
    CachedUpdates = True
    BeforePost = spShowCarsForLogisticBeforePost
    BeforeDelete = spShowCarsForLogisticBeforeDelete
    OnNewRecord = spShowCarsForLogisticNewRecord
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ShowCarsForLogistic'
    UpdateObject = UpdateSQL1
    Left = 320
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
        Value = '1'
      end>
    object spShowCarsForLogisticCarId: TStringField
      FieldName = 'CarId'
      Origin = 'BCars.CarId'
      FixedChar = True
      Size = 10
    end
    object spShowCarsForLogisticDriver: TStringField
      FieldName = 'Driver'
      Origin = 'BCars.Driver'
      FixedChar = True
      Size = 30
    end
    object spShowCarsForLogisticCapacity: TIntegerField
      FieldName = 'Capacity'
      Origin = 'BCars.Capacity'
    end
    object spShowCarsForLogisticNumber: TStringField
      FieldName = 'Number'
      Origin = 'BCars.Number'
      FixedChar = True
      Size = 10
    end
    object spShowCarsForLogisticType: TStringField
      FieldName = 'Type'
      Origin = 'BCars.Type'
      FixedChar = True
    end
    object spShowCarsForLogisticColour: TStringField
      FieldName = 'Colour'
      Origin = 'BCars.Colour'
      FixedChar = True
    end
    object spShowCarsForLogisticComment: TStringField
      FieldName = 'Comment'
      Origin = 'BCars.Comment'
      FixedChar = True
      Size = 50
    end
    object spShowCarsForLogisticbReturn: TBooleanField
      FieldName = 'bReturn'
      Origin = 'BCars.bReturn'
    end
    object spShowCarsForLogisticMaxPoint: TIntegerField
      FieldName = 'MaxPoint'
      Origin = 'BCars.MaxPoint'
    end
    object spShowCarsForLogisticFuelCons: TBCDField
      FieldName = 'FuelCons'
      Origin = 'BCars.FuelCons'
      Precision = 18
      Size = 0
    end
    object spShowCarsForLogisticUseInDst: TBooleanField
      FieldName = 'UseInDst'
      Origin = 'BCars.UseInDst'
    end
    object spShowCarsForLogisticRaceDate: TDateTimeField
      FieldName = 'RaceDate'
      Origin = 'BCars.RaceDate'
    end
    object spShowCarsForLogisticMidSpeed: TIntegerField
      FieldName = 'MidSpeed'
      Origin = 'BCars.MidSpeed'
    end
    object spShowCarsForLogisticCarOptim: TBooleanField
      FieldName = 'CarOptim'
      Origin = 'BCars.CarOptim'
    end
    object spShowCarsForLogisticCarNo: TSmallintField
      FieldName = 'CarNo'
      Origin = 'Cars.CarNo'
    end
    object spShowCarsForLogisticCarName: TStringField
      FieldName = 'CarName'
      Origin = 'Cars.CarName'
      FixedChar = True
      Size = 50
    end
    object spShowCarsForLogisticPhone: TStringField
      FieldName = 'Phone'
      Origin = 'Cars.Phone'
      FixedChar = True
    end
    object spShowCarsForLogisticDescription: TStringField
      FieldName = 'Description'
      Origin = 'Cars.Description'
      FixedChar = True
      Size = 50
    end
    object spShowCarsForLogisticOur: TBooleanField
      FieldName = 'Our'
      Origin = 'Cars.Our'
    end
    object spShowCarsForLogisticTipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'Cars.TipNo'
    end
    object spShowCarsForLogisticPin: TStringField
      FieldName = 'Pin'
      Origin = 'Cars.Pin'
      FixedChar = True
      Size = 30
    end
    object spShowCarsForLogisticCalculation: TBooleanField
      FieldName = 'Calculation'
      Origin = 'Cars.Calculation'
    end
    object spShowCarsForLogisticTrays: TBCDField
      FieldName = 'Trays'
      Origin = 'Cars.Trays'
      Precision = 18
      Size = 3
    end
    object spShowCarsForLogisticTonnage: TBCDField
      FieldName = 'Tonnage'
      Origin = 'Cars.Tonnage'
      Precision = 18
      Size = 3
    end
    object spShowCarsForLogisticTipFuelNo: TSmallintField
      FieldName = 'TipFuelNo'
      Origin = 'Cars.TipFuelNo'
    end
    object spShowCarsForLogisticKFuel: TBCDField
      FieldName = 'KFuel'
      Origin = 'Cars.KFuel'
      Precision = 18
      Size = 3
    end
    object spShowCarsForLogisticKAge: TBCDField
      FieldName = 'KAge'
      Origin = 'Cars.KAge'
      Precision = 18
      Size = 3
    end
    object spShowCarsForLogisticNotCar: TBooleanField
      FieldName = 'NotCar'
      Origin = 'Cars.NotCar'
    end
    object spShowCarsForLogisticNomHodka: TIntegerField
      FieldName = 'NomHodka'
    end
  end
  object dsShowCarsForLogistic: TDataSource
    DataSet = spShowCarsForLogistic
    Left = 320
    Top = 216
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 320
    Top = 88
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acEdit: TAction
      Caption = #1042' '#1082#1072#1088#1090#1077
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acEditExecute
    end
    object acCar: TAction
      Caption = #1042' '#1093#1086#1076#1082#1072#1093
      ImageIndex = 8
      ShortCut = 115
      OnExecute = acCarExecute
    end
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
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'update BLogist_NS_Khark.dbo.Cars'
      'set'
      '  CarId = :CarId,'
      '  Driver = :Driver,'
      '  Capacity = :Capacity,'
      '  Number = :Number,'
      '  Type = :Type,'
      '  Colour = :Colour,'
      '  Comment = :Comment,'
      '  bReturn = :bReturn,'
      '  MaxPoint = :MaxPoint,'
      '  FuelCons = :FuelCons,'
      '  UseInDst = :UseInDst,'
      '  RaceDate = :RaceDate,'
      '  MidSpeed = :MidSpeed,'
      '  CarOptim = :CarOptim'
      'where'
      '  CarId = :OLD_CarId')
    InsertSQL.Strings = (
      'insert into BLogist_NS_Khark.dbo.Cars'
      
        '  (CarId, Driver, Capacity, Number, Type, Colour, Comment, bRetu' +
        'rn, MaxPoint, '
      '   FuelCons, UseInDst, RaceDate, MidSpeed, CarOptim)'
      'values'
      
        '  (:CarId, :Driver, :Capacity, :Number, :Type, :Colour, :Comment' +
        ', :bReturn, '
      
        '   :MaxPoint, :FuelCons, :UseInDst, :RaceDate, :MidSpeed, :CarOp' +
        'tim)')
    DeleteSQL.Strings = (
      'delete from BLogist_NS_Khark.dbo.Cars'
      'where'
      '  CarId = :OLD_CarId')
    Left = 320
    Top = 272
  end
end
