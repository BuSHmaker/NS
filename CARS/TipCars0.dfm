object fmTipCars: TfmTipCars
  Left = 688
  Top = 181
  BorderStyle = bsSingle
  Caption = #1058#1080#1087#1099' '#1072#1074#1090#1086#1084#1086#1073#1080#1083#1077#1081
  ClientHeight = 411
  ClientWidth = 359
  Color = clBtnFace
  Constraints.MaxHeight = 450
  Constraints.MaxWidth = 375
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 373
    Width = 359
    Height = 38
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 99
      Top = 8
      Width = 72
      Height = 23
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
      Left = 201
      Top = 8
      Width = 70
      Height = 23
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 359
    Height = 373
    Align = alClient
    DataSource = dsTipCars
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'TipNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TipName'
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Width = 250
        Visible = True
      end>
  end
  object quTipCars: TRxQuery
    CachedUpdates = True
    BeforePost = quTipCarsBeforePost
    BeforeDelete = quTipCarsBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from TipCars'
      'order by %_orderBy')
    UpdateObject = UpdateTipCars
    Macros = <
      item
        DataType = ftString
        Name = '_orderBy'
        ParamType = ptInput
        Value = 'TipNo'
      end>
    Left = 80
    Top = 48
    object quTipCarsTipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'BASE.TipCars.TipNo'
    end
    object quTipCarsTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.TipCars.TipName'
      FixedChar = True
      Size = 10
    end
    object quTipCarsTipCalc: TSmallintField
      FieldName = 'TipCalc'
      Origin = 'BASE.TipCars.TipCalc'
    end
    object quTipCarsFixCosts: TBCDField
      FieldName = 'FixCosts'
      Origin = 'BASE.TipCars.FixCosts'
      Precision = 18
      Size = 3
    end
    object quTipCarsVarCosts: TBCDField
      FieldName = 'VarCosts'
      Origin = 'BASE.TipCars.VarCosts'
      Precision = 18
      Size = 3
    end
    object quTipCarsSumWeight: TBCDField
      FieldName = 'SumWeight'
      Origin = 'BASE.TipCars.SumWeight'
      Precision = 18
      Size = 3
    end
    object quTipCarsSumPak: TIntegerField
      FieldName = 'SumPak'
      Origin = 'BASE.TipCars.SumPak'
    end
    object quTipCarsCarWeight: TIntegerField
      FieldName = 'CarWeight'
      Origin = 'BASE.TipCars.CarWeight'
    end
    object quTipCarsCarLength: TBCDField
      FieldName = 'CarLength'
      Origin = 'BASE.TipCars.CarLength'
      Precision = 10
      Size = 2
    end
    object quTipCarsCarWidth: TBCDField
      FieldName = 'CarWidth'
      Origin = 'BASE.TipCars.CarWidth'
      Precision = 10
      Size = 2
    end
    object quTipCarsCarHeight: TBCDField
      FieldName = 'CarHeight'
      Origin = 'BASE.TipCars.CarHeight'
      Precision = 10
      Size = 2
    end
  end
  object dsTipCars: TDataSource
    DataSet = quTipCars
    Left = 80
    Top = 120
  end
  object UpdateTipCars: TUpdateSQL
    ModifySQL.Strings = (
      'update TipCars'
      'set'
      '  TipNo = :TipNo,'
      '  TipName = :TipName,'
      '  TipCalc = :TipCalc,'
      '  FixCosts = :FixCosts,'
      '  VarCosts = :VarCosts,'
      '  SumWeight = :SumWeight,'
      '  SumPak = :SumPak,'
      '  CarWeight = :CarWeight,'
      '  CarLength = :CarLength,'
      '  CarWidth = :CarWidth,'
      '  CarHeight = :CarHeight'
      'where'
      '  TipNo = :OLD_TipNo')
    InsertSQL.Strings = (
      'insert into TipCars'
      
        '  (TipNo, TipName, TipCalc, FixCosts, VarCosts, SumWeight, SumPa' +
        'k, CarWeight, '
      '   CarLength, CarWidth, CarHeight)'
      'values'
      
        '  (:TipNo, :TipName, :TipCalc, :FixCosts, :VarCosts, :SumWeight,' +
        ' :SumPak, '
      '   :CarWeight, :CarLength, :CarWidth, :CarHeight)')
    DeleteSQL.Strings = (
      'delete from TipCars'
      'where'
      '  TipNo = :OLD_TipNo')
    Left = 80
    Top = 176
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 184
    Top = 48
  end
end
