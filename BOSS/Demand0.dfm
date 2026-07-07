object fmDemand: TfmDemand
  Left = 28
  Top = 245
  Width = 812
  Height = 491
  Caption = #1047#1072#1082#1091#1087#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 804
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 800
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 787
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 58
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acInsert
      end
      object ToolButton2: TToolButton
        Left = 58
        Top = 0
        Action = acEdit
      end
      object ToolButton3: TToolButton
        Left = 116
        Top = 0
        Action = acDelete
      end
      object ToolButton6: TToolButton
        Left = 174
        Top = 0
        Action = acPrint
      end
      object ToolButton4: TToolButton
        Left = 232
        Top = 0
        Width = 19
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton5: TToolButton
        Left = 251
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 804
    Height = 421
    Align = alClient
    DataSource = dsSelectListDemand
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    TitleImages = dmDataModule.ImageList1
    UseMultiTitle = True
    OnDblClick = acEditExecute
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NaklNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 57
      end
      item
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        Title.Caption = #8470
        Title.TitleButton = True
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'DateNakl'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1087#1086#1089#1090#1072#1074#1082#1080
        Title.TitleButton = True
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
        Title.TitleButton = True
        Width = 191
      end
      item
        EditButtons = <>
        FieldName = 'Summa'
        Footers = <>
        Title.Caption = #1057#1091#1084#1084#1072
        Title.TitleButton = True
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'Spravka'
        Footers = <>
        Title.Caption = #1057#1087#1088#1072#1074#1082#1072
        Title.TitleButton = True
        Width = 152
      end
      item
        EditButtons = <>
        FieldName = 'PointList'
        Footers = <>
        Title.Caption = #1060#1080#1083#1080#1072#1083#1099
        Width = 229
      end
      item
        EditButtons = <>
        FieldName = 'Saved'
        Footers = <>
        Title.Caption = #1055#1086#1083#1085#1086#1089#1090#1100#1102' '#1089#1073#1088#1086#1096#1077#1085
        Width = 59
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 328
    Top = 240
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acInsert: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acInsertExecute
    end
    object acEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acEditExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDeleteExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 320
    Top = 184
    object N1: TMenuItem
      Action = acInsert
    end
    object N2: TMenuItem
      Action = acEdit
    end
    object N3: TMenuItem
      Action = acDelete
    end
    object N6: TMenuItem
      Action = acPrint
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = acExit
    end
  end
  object spSelectListDemand: TStoredProc
    CachedUpdates = True
    BeforePost = spSelectListDemandBeforePost
    BeforeDelete = spSelectListDemandBeforeDelete
    OnNewRecord = spSelectListDemandNewRecord
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectListDemand'
    UpdateObject = upSelectListDemand
    Left = 160
    Top = 160
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.01.2001'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.2001'
      end>
    object spSelectListDemandOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object spSelectListDemandName: TStringField
      FieldName = 'Name'
      Origin = '#Tmp.Name'
      FixedChar = True
      Size = 30
    end
    object spSelectListDemandNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object spSelectListDemandNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'DemandM.NaklNo'
    end
    object spSelectListDemandDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'DemandM.DateNakl'
    end
    object spSelectListDemandNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'DemandM.Nom'
    end
    object spSelectListDemandSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'DemandM.Summa'
      Precision = 18
      Size = 2
    end
    object spSelectListDemandUserNo: TSmallintField
      FieldName = 'UserNo'
    end
    object spSelectListDemandDateInsert: TDateTimeField
      FieldName = 'DateInsert'
    end
    object spSelectListDemandDateNeedOplat: TDateTimeField
      FieldName = 'DateNeedOplat'
    end
    object spSelectListDemandContractNo: TSmallintField
      FieldName = 'ContractNo'
      OnChange = spSelectListDemandContractNoChange
    end
    object spSelectListDemandTipTara: TSmallintField
      FieldName = 'TipTara'
    end
    object spSelectListDemandLocked: TBooleanField
      FieldName = 'Locked'
    end
    object spSelectListDemandUserNoLocked: TSmallintField
      FieldName = 'UserNoLocked'
    end
    object spSelectListDemandDateTimeLastUpdate: TDateTimeField
      FieldName = 'DateTimeLastUpdate'
    end
    object spSelectListDemandUserNoLastUpdate: TSmallintField
      FieldName = 'UserNoLastUpdate'
    end
    object spSelectListDemandSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'DemandM.Spravka'
      FixedChar = True
      Size = 50
    end
    object spSelectListDemandDateForPlan: TDateTimeField
      FieldName = 'DateForPlan'
    end
    object spSelectListDemandPointList: TStringField
      FieldName = 'PointList'
      FixedChar = True
      Size = 255
    end
    object spSelectListDemandServiceNo: TSmallintField
      FieldName = 'ServiceNo'
    end
    object spSelectListDemandDelayDay: TSmallintField
      FieldName = 'DelayDay'
    end
    object spSelectListDemandCreateUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'CreateUserName'
      LookupDataSet = dmDataModule.quUsers
      LookupKeyFields = 'UserNo'
      LookupResultField = 'UserName'
      KeyFields = 'UserNo'
      Lookup = True
    end
    object spSelectListDemandSaved: TBooleanField
      FieldName = 'Saved'
    end
    object spSelectListDemandEmail: TStringField
      FieldName = 'Email'
      FixedChar = True
      Size = 255
    end
  end
  object upSelectListDemand: TUpdateSQL
    ModifySQL.Strings = (
      'update DemandM'
      'set'
      '  NaklNo = :NaklNo,'
      '  Nom = :Nom,'
      '  DateNakl = :DateNakl,'
      '  OKPO = :OKPO,'
      '  UserNo = :UserNo,'
      '  TipTara = :TipTara,'
      '  DateInsert = :DateInsert,'
      '  DateNeedOplat = :DateNeedOplat,'
      '  ContractNo = :ContractNo,'
      '  Locked = :Locked,'
      '  UserNoLocked = :UserNoLocked,'
      '  UserNoLastUpdate = :UserNoLastUpdate,'
      '  DateTimeLastUpdate = :DateTimeLastUpdate,'
      '  Spravka = :Spravka,'
      '  DateForPlan = :DateForPlan,'
      '  ServiceNo = :ServiceNo,'
      '  DelayDay = :DelayDay'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into DemandM'
      
        '  (NaklNo, Nom, DateNakl, OKPO, UserNo, TipTara, DateInsert, Dat' +
        'eNeedOplat, '
      
        '   ContractNo, Locked, UserNoLocked, UserNoLastUpdate, DateTimeL' +
        'astUpdate, '
      '   Spravka, DateForPlan, ServiceNo, DelayDay)'
      'values'
      
        '  (:NaklNo, :Nom, :DateNakl, :OKPO, :UserNo, :TipTara, :DateInse' +
        'rt, :DateNeedOplat, '
      
        '   :ContractNo, :Locked, :UserNoLocked, :UserNoLastUpdate, :Date' +
        'TimeLastUpdate, '
      '   :Spravka, :DateForPlan, :ServiceNo, :DelayDay)')
    DeleteSQL.Strings = (
      'delete from DemandM'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 160
    Top = 280
  end
  object dsSelectListDemand: TDataSource
    DataSet = spSelectListDemand
    Left = 160
    Top = 216
  end
  object quPointList: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT dbo.PointsForDemand(:NaklNo) PointList')
    Left = 448
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPointListPointList: TStringField
      FieldName = 'PointList'
      FixedChar = True
      Size = 255
    end
  end
  object quGetDefDelayDay: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select DelayDay'
      'from Contracts'
      'where ContractNo= :contractNo')
    Left = 552
    Top = 112
    ParamData = <
      item
        DataType = ftInteger
        Name = 'contractNo'
        ParamType = ptInput
      end>
    object quGetDefDelayDayDelayDay: TSmallintField
      FieldName = 'DelayDay'
      Origin = 'BASE.Contracts.DelayDay'
    end
  end
end
