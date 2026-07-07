object fmUnitA: TfmUnitA
  Left = 80
  Top = 237
  Width = 1112
  Height = 574
  Caption = #1057#1073#1086#1088#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1096
    Height = 121
    Align = alTop
    TabOrder = 1
    object Panel2: TPanel
      Left = 337
      Top = 1
      Width = 758
      Height = 119
      Align = alClient
      TabOrder = 0
      object RadioGroup1: TRadioGroup
        Left = 264
        Top = 8
        Width = 185
        Height = 105
        Caption = #1060#1080#1083#1100#1090#1088
        Items.Strings = (
          #1042#1089#1077' '#1089#1073#1086#1088#1082#1080
          #1057#1073#1086#1088#1082#1080' '#1074' '#1093#1086#1076#1082#1072#1093
          #1057#1073#1086#1088#1082#1080' '#1085#1077' '#1074' '#1093#1086#1076#1082#1072#1093)
        TabOrder = 0
      end
      object GroupBox1: TGroupBox
        Left = 8
        Top = 8
        Width = 241
        Height = 81
        Caption = #1055#1077#1088#1080#1086#1076
        TabOrder = 1
        object Label1: TLabel
          Left = 4
          Top = 35
          Width = 8
          Height = 13
          Caption = #1089
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 118
          Top = 35
          Width = 15
          Height = 13
          Caption = #1087#1086
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DateTimePicker1: TDateTimePicker
          Left = 15
          Top = 31
          Width = 99
          Height = 21
          Date = 42265.000000000000000000
          Time = 42265.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object DateTimePicker2: TDateTimePicker
          Left = 135
          Top = 31
          Width = 98
          Height = 21
          Date = 39115.000000000000000000
          Time = 39115.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 336
      Height = 119
      Align = alLeft
      TabOrder = 1
      object ToolBar1: TToolBar
        Left = 1
        Top = 1
        Width = 334
        Height = 40
        AutoSize = True
        ButtonHeight = 36
        ButtonWidth = 97
        Caption = 'ToolBar1'
        EdgeBorders = [ebLeft, ebRight, ebBottom]
        Images = dmDataModule.ImageList1
        ParentShowHint = False
        ShowCaptions = True
        ShowHint = True
        TabOrder = 0
        object ToolButton5: TToolButton
          Left = 0
          Top = 2
          Width = 8
          Caption = 'ToolButton5'
          ImageIndex = 3
          Style = tbsSeparator
        end
        object ToolButton2: TToolButton
          Left = 8
          Top = 2
          Action = acRefresh
        end
        object ToolButton3: TToolButton
          Left = 105
          Top = 2
          Action = acExit
        end
      end
    end
  end
  object HeaderControl2: THeaderControl
    Left = 0
    Top = 500
    Width = 1096
    Height = 8
    Align = alBottom
    Sections = <>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 508
    Width = 1096
    Height = 19
    Panels = <
      item
        Bevel = pbNone
        Width = 50
      end>
  end
  object HeaderControl1: THeaderControl
    Left = 0
    Top = 527
    Width = 1096
    Height = 8
    Align = alBottom
    Sections = <>
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 121
    Width = 1096
    Height = 379
    Align = alClient
    DataSource = dsUnitM
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = acEditExecute
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'UnitNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'DateUnit'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1089#1073#1086#1088#1082#1080
        Title.TitleButton = True
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'Spravka'
        Footers = <>
        Title.Caption = #1057#1087#1088#1072#1074#1082#1072
        Width = 250
      end
      item
        EditButtons = <>
        FieldName = 'IsReady'
        Footers = <>
        Title.Caption = #1057#1086#1073#1088#1072#1085' '#1085#1072' '#1089#1082#1083#1072#1076#1077
        Title.TitleButton = True
        Width = 50
        WordWrap = True
      end
      item
        EditButtons = <>
        FieldName = 'IsReadyToAssemble'
        Footers = <>
        Title.Caption = #1043#1086#1090#1086#1074' '#1082' '#1089#1073#1086#1088#1082#1077
        Title.TitleButton = True
        Width = 40
      end
      item
        EditButtons = <>
        FieldName = 'Locked'
        Footers = <>
        Title.Caption = #1041#1083#1086#1082
        Title.TitleButton = True
        Width = 40
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'WeightUnit'
        Footers = <>
        Title.Caption = #1042#1077#1089', '#1082#1075
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'KolPoint'
        Footers = <>
        Title.Caption = #1058#1086#1095#1077#1082
        Title.TitleButton = True
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'KolKeg'
        Footers = <>
        Title.Caption = #1050#1045#1043
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'PalletPlan'
        Footers = <>
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1087#1086#1076#1076#1086#1085#1086#1074'|'#1055#1083#1072#1085
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'PalletFact'
        Footers = <>
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1087#1086#1076#1076#1086#1085#1086#1074'|'#1060#1072#1082#1090
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'HodkaNo'
        Footers = <>
        Title.Caption = #1061#1086#1076#1082#1072'|'#1050#1086#1076
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'DateHodka'
        Footers = <>
        Title.Caption = #1061#1086#1076#1082#1072'|'#1044#1072#1090#1072
        Title.TitleButton = True
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'CarName'
        Footers = <>
        Title.Caption = #1061#1086#1076#1082#1072'|'#1040#1074#1090#1086#1084#1086#1073#1080#1083#1100
        Title.TitleButton = True
      end>
  end
  object quUnitM: TStoredProc
    CachedUpdates = True
    BeforePost = quUnitMBeforePost
    AfterPost = quUnitMAfterPost
    BeforeDelete = quUnitMBeforeDelete
    OnNewRecord = quUnitMNewRecord
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectUnit'
    UpdateObject = UpdateUnitM
    Left = 112
    Top = 192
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
        Value = 'UnitM.UnitNo'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '2000-01-01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '2000-01-01'
      end>
    object quUnitMUnitNo: TIntegerField
      FieldName = 'UnitNo'
    end
    object quUnitMDateUnit: TDateTimeField
      FieldName = 'DateUnit'
      EditMask = '!99/99/0000;1;_'
    end
    object quUnitMSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 100
    end
    object quUnitMLocked: TBooleanField
      FieldName = 'Locked'
    end
    object quUnitMSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 3
    end
    object quUnitMUserInsertNo: TSmallintField
      FieldName = 'UserInsertNo'
    end
    object quUnitMUserLockedNo: TSmallintField
      FieldName = 'UserLockedNo'
    end
    object quUnitMUserUpdateNo: TSmallintField
      FieldName = 'UserUpdateNo'
    end
    object quUnitMUserUnLockedNo: TSmallintField
      FieldName = 'UserUnLockedNo'
    end
    object quUnitMDateTimeInsert: TDateTimeField
      FieldName = 'DateTimeInsert'
    end
    object quUnitMDateTimeLocked: TDateTimeField
      FieldName = 'DateTimeLocked'
    end
    object quUnitMDateTimeUpdate: TDateTimeField
      FieldName = 'DateTimeUpdate'
    end
    object quUnitMDateTimeUnLocked: TDateTimeField
      FieldName = 'DateTimeUnLocked'
    end
    object quUnitMIsReadyToAssemble: TBooleanField
      FieldName = 'IsReadyToAssemble'
    end
    object quUnitMIsReady: TBooleanField
      FieldName = 'IsReady'
    end
    object quUnitMHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
    end
    object quUnitMDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object quUnitMCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object quUnitMKolPoint: TIntegerField
      FieldName = 'KolPoint'
    end
    object quUnitMKolKeg: TBCDField
      FieldName = 'KolKeg'
      Precision = 32
      Size = 3
    end
    object quUnitMWeightUnit: TBCDField
      FieldName = 'WeightUnit'
      Precision = 32
      Size = 3
    end
    object quUnitMPalletPlan: TSmallintField
      FieldName = 'PalletPlan'
    end
    object quUnitMPalletFact: TSmallintField
      FieldName = 'PalletFact'
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 624
    Top = 224
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100' '#1076#1072#1085#1085#1099#1077
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100' '#1076#1072#1085#1085#1099#1077
      ImageIndex = 21
      OnExecute = acRefreshExecute
    end
    object acInsert: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      Enabled = False
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acInsertExecute
    end
    object acEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 15
      ShortCut = 13
      OnExecute = acEditExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDeleteExecute
    end
  end
  object dsUnitM: TDataSource
    DataSet = quUnitM
    Left = 112
    Top = 256
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 320
    Top = 208
  end
  object PopupMenu1: TPopupMenu
    Left = 624
    Top = 288
    object N1: TMenuItem
      Action = acInsert
    end
    object N2: TMenuItem
      Action = acEdit
    end
  end
  object UpdateUnitM: TUpdateSQL
    ModifySQL.Strings = (
      'update UnitM'
      'set'
      '  UnitNo = :UnitNo,'
      '  DateUnit = :DateUnit,'
      '  Spravka = :Spravka,'
      '  Locked = :Locked,'
      '  Summa = :Summa,'
      '  UserInsertNo = :UserInsertNo,'
      '  UserLockedNo = :UserLockedNo,'
      '  UserUpdateNo = :UserUpdateNo,'
      '  UserUnLockedNo = :UserUnLockedNo,'
      '  DateTimeInsert = :DateTimeInsert,'
      '  DateTimeLocked = :DateTimeLocked,'
      '  DateTimeUpdate = :DateTimeUpdate,'
      '  DateTimeUnLocked = :DateTimeUnLocked,'
      '  IsReadyToAssemble = :IsReadyToAssemble,'
      '  IsReady = :IsReady,'
      '  PalletPlan = :PalletPlan,'
      '  PalletFact = :PalletFact,'
      '  HodkaNo = :HodkaNo'
      'where'
      '  UnitNo = :OLD_UnitNo')
    InsertSQL.Strings = (
      'insert into UnitM'
      
        '  (UnitNo, DateUnit, Spravka, Locked, Summa, UserInsertNo, UserL' +
        'ockedNo, '
      
        '   UserUpdateNo, UserUnLockedNo, DateTimeInsert, DateTimeLocked,' +
        ' '
      'DateTimeUpdate, '
      
        '   DateTimeUnLocked, IsReadyToAssemble, IsReady, PalletPlan, Pal' +
        'letFact, '
      '   HodkaNo)'
      'values'
      
        '  (:UnitNo, :DateUnit, :Spravka, :Locked, :Summa, :UserInsertNo,' +
        ' :UserLockedNo, '
      
        '   :UserUpdateNo, :UserUnLockedNo, :DateTimeInsert, :DateTimeLoc' +
        'ked, '
      ':DateTimeUpdate, '
      
        '   :DateTimeUnLocked, :IsReadyToAssemble, :IsReady, :PalletPlan,' +
        ' '
      ':PalletFact,:HodkaNo)')
    DeleteSQL.Strings = (
      'delete from UnitM'
      'where'
      '  UnitNo = :OLD_UnitNo')
    Left = 112
    Top = 312
  end
end
