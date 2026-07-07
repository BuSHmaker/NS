object fmUnitToHodka: TfmUnitToHodka
  Left = 96
  Top = 182
  Width = 869
  Height = 595
  Caption = #1057#1073#1086#1088#1082#1080' '#1076#1083#1103' '#1093#1086#1076#1086#1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 853
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 1
    object deDateBegin: TDateTimePicker
      Left = 16
      Top = 8
      Width = 81
      Height = 21
      Date = 37233.603969907410000000
      Time = 37233.603969907410000000
      TabOrder = 0
      OnExit = deDateBeginExit
    end
    object deDateEnd: TDateTimePicker
      Left = 112
      Top = 8
      Width = 81
      Height = 21
      Date = 37233.603969907410000000
      Time = 37233.603969907410000000
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 516
    Width = 853
    Height = 40
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      853
      40)
    object bbCancel: TBitBtn
      Left = 480
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbOk: TBitBtn
      Left = 350
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'OK'
      Default = True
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
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 41
    Width = 853
    Height = 475
    Align = alClient
    DataSource = dsSelectUnitToHodka
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    Columns = <
      item
        Expanded = False
        FieldName = 'UnitNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Spravka'
        Title.Caption = #1057#1087#1088#1072#1074#1082#1072
        Width = 350
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateUnit'
        Title.Caption = #1044#1072#1090#1072' '#1089#1073#1086#1088#1082#1080
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PalletFact'
        Title.Caption = #1055#1072#1083#1083#1077#1090' '#1092#1072#1082#1090
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PalletPlan'
        Title.Caption = #1055#1072#1083#1083#1077#1090' '#1087#1083#1072#1085
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'WeightUnit'
        Title.Caption = #1042#1077#1089', '#1082#1075
        Width = 100
        Visible = True
      end>
  end
  object spSelectUnitToHodka: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectUnit'
    UpdateObject = UpdateSQLSelectUnitToHodka
    Left = 152
    Top = 48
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
        Value = 'UnitNo'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end>
    object spSelectUnitToHodkaUnitNo: TIntegerField
      FieldName = 'UnitNo'
    end
    object spSelectUnitToHodkaDateUnit: TDateTimeField
      FieldName = 'DateUnit'
    end
    object spSelectUnitToHodkaSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 100
    end
    object spSelectUnitToHodkaLocked: TBooleanField
      FieldName = 'Locked'
    end
    object spSelectUnitToHodkaSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 3
    end
    object spSelectUnitToHodkaUserInsertNo: TSmallintField
      FieldName = 'UserInsertNo'
    end
    object spSelectUnitToHodkaUserLockedNo: TSmallintField
      FieldName = 'UserLockedNo'
    end
    object spSelectUnitToHodkaUserUpdateNo: TSmallintField
      FieldName = 'UserUpdateNo'
    end
    object spSelectUnitToHodkaUserUnLockedNo: TSmallintField
      FieldName = 'UserUnLockedNo'
    end
    object spSelectUnitToHodkaDateTimeInsert: TDateTimeField
      FieldName = 'DateTimeInsert'
    end
    object spSelectUnitToHodkaDateTimeLocked: TDateTimeField
      FieldName = 'DateTimeLocked'
    end
    object spSelectUnitToHodkaDateTimeUpdate: TDateTimeField
      FieldName = 'DateTimeUpdate'
    end
    object spSelectUnitToHodkaDateTimeUnLocked: TDateTimeField
      FieldName = 'DateTimeUnLocked'
    end
    object spSelectUnitToHodkaIsReadyToAssemble: TBooleanField
      FieldName = 'IsReadyToAssemble'
    end
    object spSelectUnitToHodkaIsReady: TBooleanField
      FieldName = 'IsReady'
    end
    object spSelectUnitToHodkaPalletPlan: TSmallintField
      FieldName = 'PalletPlan'
    end
    object spSelectUnitToHodkaPalletFact: TSmallintField
      FieldName = 'PalletFact'
    end
    object spSelectUnitToHodkaHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
    end
    object spSelectUnitToHodkaDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object spSelectUnitToHodkaCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object spSelectUnitToHodkaKolPoint: TIntegerField
      FieldName = 'KolPoint'
    end
    object spSelectUnitToHodkaKolKeg: TBCDField
      FieldName = 'KolKeg'
      Precision = 32
      Size = 3
    end
    object spSelectUnitToHodkaWeightUnit: TBCDField
      FieldName = 'WeightUnit'
      Precision = 32
      Size = 3
    end
  end
  object dsSelectUnitToHodka: TDataSource
    DataSet = spSelectUnitToHodka
    Left = 152
    Top = 104
  end
  object UpdateSQLSelectUnitToHodka: TUpdateSQL
    Left = 152
    Top = 152
  end
end
