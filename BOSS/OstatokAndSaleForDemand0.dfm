object fmOstatokAndSaleForDemand: TfmOstatokAndSaleForDemand
  Left = 268
  Top = 200
  Width = 696
  Height = 480
  Caption = #1047#1072#1082#1091#1087#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 680
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 676
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 663
      Height = 38
      Anchors = [akTop, akRight]
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 64
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton4: TToolButton
        Left = 0
        Top = 0
        Action = acChanceTip
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton5: TToolButton
        Left = 64
        Top = 0
        Action = acChanceFormat
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton6: TToolButton
        Left = 128
        Top = 0
        Action = acCard
      end
      object ToolButton7: TToolButton
        Left = 192
        Top = 0
        Action = acAutoZakazX
        Caption = #1040#1074#1090#1086#1079#1072#1082#1072#1079
      end
      object ToolButton2: TToolButton
        Left = 256
        Top = 0
        Action = acRefresh
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton8: TToolButton
        Left = 320
        Top = 0
        Action = acSetPeriod
      end
      object ToolButton9: TToolButton
        Left = 384
        Top = 0
        Action = acPrint
      end
      object ToolButton3: TToolButton
        Left = 448
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 456
        Top = 0
        Action = acExit
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 67
    Width = 680
    Height = 374
    Align = alClient
    Ctl3D = False
    DataSource = dsOstatokAndSaleForDemand
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 5
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghRowHighlight, dghDblClickOptimizeColWidth, dghDialogFind]
    ParentCtl3D = False
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = DBGridEh1DblClick
    OnGetCellParams = DBGridEh1GetCellParams
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
  end
  object CoolBar2: TCoolBar
    Left = 0
    Top = 42
    Width = 680
    Height = 25
    AutoSize = True
    Bands = <
      item
        Control = cxChCBVidNaklR
        ImageIndex = -1
        MinHeight = 21
        Width = 676
      end>
    object cxChCBVidNaklR: TcxCheckComboBox
      Left = 9
      Top = 0
      Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
      Properties.Items = <>
      TabOrder = 0
      Width = 663
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnChange = ActionList1Change
    Left = 624
    Top = 64
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1047#1072#1082#1088#1099#1090#1100' '#1086#1082#1085#1086' '#1085#1072#1073#1086#1088#1072' '#1079#1072#1082#1091#1087#1082#1080
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100' '#1087#1088#1086#1089#1084#1072#1090#1088#1080#1074#1072#1077#1084#1084#1099#1077' '#1076#1072#1085#1085#1099#1077
      ImageIndex = 20
      ShortCut = 16466
      OnExecute = acRefreshExecute
    end
    object acChanceTip: TAction
      Caption = #1042#1077#1089#1100' '#1090#1086#1074#1072#1088
      Hint = #1042#1077#1089#1100' '#1089#1087#1080#1089#1086#1082' '#1090#1086#1074#1072#1088#1086#1074
      ImageIndex = 23
      ShortCut = 16468
      OnExecute = acChanceTipExecute
    end
    object acChanceFormat: TAction
      Caption = #1055#1086#1083#1085#1099#1081
      Hint = #1055#1086#1083#1085#1099#1081' '#1092#1086#1088#1084#1072#1090' '#1087#1088#1086#1089#1084#1086#1090#1088#1072
      ImageIndex = 7
      ShortCut = 16454
      OnExecute = acChanceFormatExecute
    end
    object acCard: TAction
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072
      ImageIndex = 6
      ShortCut = 16459
      OnExecute = acCardExecute
    end
    object acAutoZakazX: TAction
      Caption = #1040#1074#1090#1086#1079#1072#1082#1072#1079' ('#1055#1088#1072#1074#1080#1083#1086' 1,5)'
      ImageIndex = 16
      ShortCut = 16472
      OnExecute = acAutoZakazXExecute
    end
    object acSetPeriod: TAction
      Caption = #1055#1077#1088#1080#1086#1076
      ImageIndex = 15
      ShortCut = 16464
      OnExecute = acSetPeriodExecute
    end
    object acSetAllPeriods: TAction
      Caption = #1055#1077#1088#1080#1086#1076' '#1076#1083#1103' '#1074#1089#1077#1093' '#1092#1080#1083#1080#1072#1083#1086#1074
      ImageIndex = 14
      ShortCut = 16465
      OnExecute = acSetAllPeriodsExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 544
    Top = 64
    object N4: TMenuItem
      Action = acChanceTip
    end
    object N5: TMenuItem
      Action = acChanceFormat
    end
    object N6: TMenuItem
      Action = acCard
    end
    object N7: TMenuItem
      Action = acSetPeriod
    end
    object N8: TMenuItem
      Action = acSetAllPeriods
    end
    object N151: TMenuItem
      Action = acAutoZakazX
    end
    object N1: TMenuItem
      Action = acRefresh
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Action = acExit
    end
  end
  object spOstatokAndSaleForDemand: TStoredProc
    CachedUpdates = True
    AfterOpen = spOstatokAndSaleForDemandAfterOpen
    BeforePost = spOstatokAndSaleForDemandBeforePost
    AfterPost = spOstatokAndSaleForDemandAfterPost
    AfterScroll = spOstatokAndSaleForDemandAfterScroll
    OnCalcFields = spOstatokAndSaleForDemandCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OstatokAndSaleForDemand'
    UpdateObject = upOstatokAndSaleForDemand
    Left = 304
    Top = 192
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DateBeginDef'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEndDef'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@OrderBy'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Where'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Tip'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@TipFormat'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNakls'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@ServiceNo'
        ParamType = ptInput
      end>
  end
  object dsOstatokAndSaleForDemand: TDataSource
    DataSet = spOstatokAndSaleForDemand
    Left = 304
    Top = 240
  end
  object upOstatokAndSaleForDemand: TUpdateSQL
    ModifySQL.Strings = (
      '   ')
    Left = 304
    Top = 288
  end
  object quDemandRDate: TQuery
    CachedUpdates = True
    BeforePost = quDemandRDateBeforePost
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT NaklNo, PointNo, DateBeginSelect, DateEndSelect '
      'FROM DemandR'
      'WHERE NaklNo = :NaklNo')
    UpdateObject = upDemandRDate
    Left = 520
    Top = 232
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quDemandRDateNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.DemandR.NaklNo'
    end
    object quDemandRDatePointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.DemandR.PointNo'
    end
    object quDemandRDateDateBeginSelect: TDateTimeField
      FieldName = 'DateBeginSelect'
      Origin = 'BASE.DemandR.DateBeginSelect'
    end
    object quDemandRDateDateEndSelect: TDateTimeField
      FieldName = 'DateEndSelect'
      Origin = 'BASE.DemandR.DateEndSelect'
    end
  end
  object upDemandRDate: TUpdateSQL
    ModifySQL.Strings = (
      'update DemandR'
      'set'
      '  NaklNo = :NaklNo,'
      '  PointNo = :PointNo,'
      '  DateBeginSelect = :DateBeginSelect,'
      '  DateEndSelect = :DateEndSelect'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PointNo = :OLD_PointNo')
    InsertSQL.Strings = (
      'insert into DemandR'
      '  (NaklNo, PointNo, DateBeginSelect, DateEndSelect)'
      'values'
      '  (:NaklNo, :PointNo, :DateBeginSelect, :DateEndSelect)')
    DeleteSQL.Strings = (
      'delete from DemandR'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PointNo = :OLD_PointNo')
    Left = 512
    Top = 288
  end
  object DBSumList1: TDBSumList
    ExternalRecalc = False
    SumCollection = <>
    VirtualRecords = False
    Left = 360
    Top = 80
  end
  object quColTovar: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Sum(Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd' +
        ',0)) Kol'
      
        'FROM %Base.dbo.Rashod Rashod,%Base.dbo.NaklR NaklR,%Base.dbo.Skl' +
        'ads Sklads'
      'WHERE (NaklR.DateNakl >= :DateBegin)   and'
      '      (NaklR.DateNakl <= :DateEnd)     and'
      '      (NaklR.NaklNo=Rashod.NaklNo)     and'
      '      (Rashod.SkladNo=Sklads.SkladNo)  and'
      '      (Sklads.Priority<>0)             and'
      '      (NaklR.VidNaklNo IN %VidNakl)    and'
      '      (NaklR.Buh <> 4)                 and'
      '      (TovarNo = :TovarNo)')
    Macros = <
      item
        DataType = ftString
        Name = 'Base'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1,4,5,6)'
      end>
    Left = 280
    Top = 72
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quColTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
  end
  object quPointsAutoZak: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from points'
      'where %where')
    Macros = <
      item
        DataType = ftString
        Name = 'where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 112
    Top = 112
    object quPointsAutoZakPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.points.PointNo'
    end
    object quPointsAutoZakPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.points.PointName'
      FixedChar = True
      Size = 50
    end
    object quPointsAutoZakDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'BASE.points.DataBaseName'
      FixedChar = True
      Size = 50
    end
  end
end
