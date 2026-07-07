object fmLoadDemandFromXML: TfmLoadDemandFromXML
  Left = 311
  Top = 210
  Width = 452
  Height = 266
  Caption = #1047#1072#1075#1088#1091#1079#1082#1072' '#1079#1072#1082#1091#1087#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 444
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 440
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 427
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acExit
      end
    end
  end
  object CoolBar2: TCoolBar
    Left = 0
    Top = 28
    Width = 444
    Height = 29
    AutoSize = True
    Bands = <
      item
        Control = ProgressBar1
        ImageIndex = -1
        Width = 440
      end>
    object ProgressBar1: TProgressBar
      Left = 9
      Top = 0
      Width = 427
      Height = 25
      TabOrder = 0
    end
  end
  object Memo1: TMemo
    Left = 0
    Top = 57
    Width = 444
    Height = 182
    Align = alClient
    ReadOnly = True
    TabOrder = 2
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 360
    Top = 104
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
  end
  object ADOQuery: TADOQuery
    Connection = dmDataModule.ADOConnection
    Parameters = <>
    Left = 288
    Top = 104
  end
  object OpenDialog: TOpenDialog
    DefaultExt = '*.zip'
    Filter = #1040#1088#1093#1080#1074#1099'|*.zip|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 184
    Top = 104
  end
  object ZipMaster1: TZipMaster
    Verbose = False
    Trace = False
    AddCompLevel = 9
    AddOptions = []
    ExtrOptions = []
    Unattended = False
    SFXPath = 'ZipSFX.bin'
    SFXOverWriteMode = OvrConfirm
    SFXCaption = 'Self-extracting Archive'
    KeepFreeOnDisk1 = 0
    VersionInfo = '1.52 M'
    Left = 184
    Top = 32
  end
  object quExistsDemand: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT CASE'
      '         WHEN EXISTS(SELECT *'
      '                     FROM DemandM'
      '                     WHERE GlobalDemandNo = :GlobalDemandNo)'
      '         THEN 1'
      '         ELSE 0'
      '       END ExistDemand              ')
    Left = 136
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'GlobalDemandNo'
        ParamType = ptInput
      end>
    object quExistsDemandExistDemand: TIntegerField
      FieldName = 'ExistDemand'
    end
  end
  object quInsertDemandD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'INSERT INTO DemandD(NaklNo, PrihNo, TovarNo, Kol, KolBreak, Pric' +
        'e, KolIn, NomNakl)'
      'VALUES(:NaklNo, :PrihNo, :TovarNo, :Kol, 0, :Price, :Kol, 1)')
    Left = 48
    Top = 128
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PrihNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'Kol'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'Price'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = 'Kol'
        ParamType = ptInput
      end>
  end
  object quInsertDemandM: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'INSERT INTO DemandM (NaklNo,  Nom,  PostNo,  DateNakl,  SkladNo,' +
        '  Buh,  DateInsert, ContractNo,  DateTimeBegin,  DateTimeEnd, Lo' +
        'cked, GlobalDemandNo, ServiceNo, DelayDay, AddressNo)'
      
        'VALUES(             :NaklNo, :Nom, :PostNo, :DateNakl, :SkladNo,' +
        '    2,  getdate(), :ContractNo, :DateTimeBegin, :DateTimeEnd,  0' +
        ', :GlobalDemandNo, :ServiceNo, :DelayDay, :AddressNo)')
    Left = 48
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Nom'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'SkladNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'ContractNo'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateTimeBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateTimeEnd'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'GlobalDemandNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'ServiceNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'DelayDay'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AddressNo'
        ParamType = ptInput
      end>
  end
  object quContract: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ContractNo, DateContract'
      'from Contracts'
      'where PostNo = :PostNo AND'
      '     TipContract = 1 '
      'ORDER BY DateContract DESC')
    Left = 136
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quContractContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.Contracts.ContractNo'
    end
    object quContractDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
  end
  object quInsertOrderM: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'INSERT INTO OrderM(NaklNo,  Nom,  DateNakl,  PostNo,  AddressNo,' +
        '   Closed, ServiceNo,  Buh, FromKPK, DateInsert,  DateOpl1, Skla' +
        'dNo)'
      
        'VALUES            (:NaklNo, :Nom, :DateNakl, :PostNo, :AddressNo' +
        ',       0, :ServiceNo, 2,   0,       GetDate() , :DateOpl1, -1)')
    Left = 240
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Nom'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'AddressNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'ServiceNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateOpl1'
        ParamType = ptInput
      end>
  end
  object quInsertOrderD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'INSERT INTO OrderD(NaklNo, RasNo, TovarNo, Kol, KolToNakl, Price' +
        'Out, ColnPrice, TovarTip, SurPrice)'
      
        'VALUES            (:NaklNo, :RasNo, :TovarNo, :Kol, :KolToNakl, ' +
        ':PriceOut,  :ColnPrice,         1,       0.01)')
    Left = 240
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'RasNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'Kol'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'KolToNakl'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PriceOut'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ColnPrice'
        ParamType = ptInput
      end>
  end
end
