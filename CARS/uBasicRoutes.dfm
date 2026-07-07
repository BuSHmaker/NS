object fmBasicRoutes: TfmBasicRoutes
  Left = 358
  Top = 192
  Width = 870
  Height = 301
  Caption = #1041#1072#1079#1086#1074#1099#1077' '#1084#1072#1088#1096#1088#1091#1090#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 224
    Width = 854
    Height = 38
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      854
      38)
    object bbCancel: TBitBtn
      Left = 347
      Top = 8
      Width = 165
      Height = 23
      Anchors = [akLeft, akRight, akBottom]
      Cancel = True
      Caption = #1054#1090#1084#1077#1085#1072
      ModalResult = 2
      TabOrder = 1
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object bbOk: TBitBtn
      Left = 211
      Top = 8
      Width = 70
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
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 854
    Height = 224
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsBasicRoutes
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnDrawColumnCell = DBGridEh1DrawColumnCell
    OnKeyDown = DBGridEh1KeyDown
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'RouteID'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 38
      end
      item
        EditButtons = <>
        FieldName = 'Enabled'
        Footers = <>
        Title.Caption = #1040#1082#1090#1080#1074#1077#1085
        Width = 48
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1084#1072#1088#1096#1088#1091#1090#1072
        Width = 244
      end
      item
        EditButtons = <>
        FieldName = 'Comment'
        Footers = <>
        Title.Caption = #1050#1086#1084#1077#1085#1090#1072#1088#1080#1081
        Width = 237
      end
      item
        EditButtons = <>
        FieldName = 'optMon'
        Footers = <>
        Title.Caption = #1055#1085
        Width = 37
      end
      item
        EditButtons = <>
        FieldName = 'optTue'
        Footers = <>
        Title.Caption = #1042#1090
        Width = 37
      end
      item
        EditButtons = <>
        FieldName = 'optWed'
        Footers = <>
        Title.Caption = #1057#1088
        Width = 37
      end
      item
        EditButtons = <>
        FieldName = 'optThu'
        Footers = <>
        Title.Caption = #1063#1090
        Width = 36
      end
      item
        EditButtons = <>
        FieldName = 'optFri'
        Footers = <>
        Title.Caption = #1055#1090
        Width = 37
      end
      item
        EditButtons = <>
        FieldName = 'optSat'
        Footers = <>
        Title.Caption = #1057#1073
        Width = 37
      end
      item
        EditButtons = <>
        FieldName = 'optSun'
        Footers = <>
        Title.Caption = #1042#1089
        Width = 36
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'PlanTimeBegin'
        Footers = <>
        Title.Caption = #1053#1072#1095#1072#1083#1086
        Width = 46
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'PlanTimeEnd'
        Footers = <>
        Title.Caption = #1050#1086#1085#1077#1094
        Width = 46
      end
      item
        EditButtons = <>
        FieldName = 'PlanDistanceKM'
        Footers = <>
        Title.Caption = #1055#1088#1086#1073#1077#1075', '#1082#1084
        Width = 61
      end>
  end
  object quBasicRoutes: TRxQuery
    CachedUpdates = True
    BeforePost = quBasicRoutesBeforePost
    BeforeDelete = quBasicRoutesBeforeDelete
    OnNewRecord = quBasicRoutesNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from BasicRoutes'
      'where %_where'
      'order by %_orderBy')
    UpdateObject = UpdateBasicRoutes
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_orderBy'
        ParamType = ptInput
        Value = 'Name'
      end>
    Left = 80
    Top = 40
    object quBasicRoutesRouteID: TIntegerField
      FieldName = 'RouteID'
      Origin = 'RouteID'
    end
    object quBasicRoutesName: TStringField
      FieldName = 'Name'
      Origin = 'Name'
      FixedChar = True
      Size = 100
    end
    object quBasicRoutesComment: TStringField
      FieldName = 'Comment'
      Origin = 'Comment'
      FixedChar = True
      Size = 250
    end
    object quBasicRoutesEnabled: TBooleanField
      FieldName = 'Enabled'
      Origin = 'Enabled'
    end
    object quBasicRoutesoptSun: TBooleanField
      FieldName = 'optSun'
      Origin = 'optSun'
    end
    object quBasicRoutesoptMon: TBooleanField
      FieldName = 'optMon'
      Origin = 'optMon'
    end
    object quBasicRoutesoptTue: TBooleanField
      FieldName = 'optTue'
      Origin = 'optTue'
    end
    object quBasicRoutesoptWed: TBooleanField
      FieldName = 'optWed'
      Origin = 'optWed'
    end
    object quBasicRoutesoptThu: TBooleanField
      FieldName = 'optThu'
      Origin = 'optThu'
    end
    object quBasicRoutesoptFri: TBooleanField
      FieldName = 'optFri'
      Origin = 'optFri'
    end
    object quBasicRoutesoptSat: TBooleanField
      FieldName = 'optSat'
      Origin = 'optSat'
    end
    object quBasicRoutesPlanTimeBegin: TDateTimeField
      FieldName = 'PlanTimeBegin'
      Origin = 'BASE.BasicRoutes.PlanTimeBegin'
      DisplayFormat = 'hh:mm'
    end
    object quBasicRoutesPlanTimeEnd: TDateTimeField
      FieldName = 'PlanTimeEnd'
      Origin = 'BASE.BasicRoutes.PlanTimeEnd'
      DisplayFormat = 'hh:mm'
    end
    object quBasicRoutesPlanDistanceKM: TBCDField
      FieldName = 'PlanDistanceKM'
      Origin = 'BASE.BasicRoutes.PlanDistanceKM'
      Precision = 18
      Size = 3
    end
  end
  object dsBasicRoutes: TDataSource
    DataSet = quBasicRoutes
    Left = 80
    Top = 96
  end
  object UpdateBasicRoutes: TUpdateSQL
    ModifySQL.Strings = (
      'update BasicRoutes'
      'set'
      '  RouteID = :RouteID,'
      '  Name = :Name,'
      '  Comment = :Comment,'
      '  Enabled = :Enabled,'
      '  optSun = :optSun,'
      '  optMon = :optMon,'
      '  optTue = :optTue,'
      '  optWed = :optWed,'
      '  optThu = :optThu,'
      '  optFri = :optFri,'
      '  optSat = :optSat,'
      '  PlanTimeBegin = :PlanTimeBegin,'
      '  PlanTimeEnd = :PlanTimeEnd,'
      '  PlanDistanceKM = :PlanDistanceKM'
      'where'
      '  RouteID = :OLD_RouteID')
    InsertSQL.Strings = (
      'insert into BasicRoutes'
      
        '  (RouteID, Name, Comment, Enabled, optSun, optMon, optTue, optW' +
        'ed, optThu, '
      '   optFri, optSat, PlanTimeBegin, PlanTimeEnd, PlanDistanceKM)'
      'values'
      
        '  (:RouteID, :Name, :Comment, :Enabled, :optSun, :optMon, :optTu' +
        'e, :optWed, '
      
        '   :optThu, :optFri, :optSat, :PlanTimeBegin, :PlanTimeEnd, :Pla' +
        'nDistanceKM)')
    DeleteSQL.Strings = (
      'delete from BasicRoutes'
      'where'
      '  RouteID = :OLD_RouteID')
    Left = 80
    Top = 152
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 312
    Top = 72
  end
  object PopupMenu1: TPopupMenu
    Left = 488
    Top = 80
    object N1: TMenuItem
      Action = acAdd
    end
    object N2: TMenuItem
      Action = acDel
    end
  end
  object ActionList1: TActionList
    Left = 520
    Top = 152
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 46
      OnExecute = acDelExecute
    end
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 45
      OnExecute = acAddExecute
    end
  end
end
