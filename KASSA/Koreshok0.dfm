object fmKoreshok: TfmKoreshok
  Left = 13
  Top = 218
  Width = 800
  Height = 429
  Caption = #1050#1086#1088#1077#1096#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 792
    Height = 42
    AutoSize = True
    ButtonHeight = 40
    ButtonWidth = 86
    Caption = #1050#1086#1088#1077#1096#1082#1080
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton4: TToolButton
      Left = 0
      Top = 0
      Action = acIns
    end
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Action = acDel
    end
    object ToolButton5: TToolButton
      Left = 172
      Top = 0
      Action = acPeriod
    end
    object ToolButton1: TToolButton
      Left = 258
      Top = 0
      Action = acPrint
    end
    object ToolButton6: TToolButton
      Left = 344
      Top = 0
      Action = acPrintList
    end
    object ToolButton7: TToolButton
      Left = 430
      Top = 0
      Action = acPrintForExpeditors
    end
    object ToolButton8: TToolButton
      Left = 516
      Top = 0
      Action = acVedomostForExpedition
    end
    object ToolButton9: TToolButton
      Left = 602
      Top = 0
      Action = acOtchetPoKoreshkam
    end
    object ToolButton2: TToolButton
      Left = 688
      Top = 0
      Action = acExit
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 42
    Width = 792
    Height = 354
    ActivePage = tsKoreshok
    Align = alClient
    MultiLine = True
    TabOrder = 1
    OnChange = PageControl1Change
    object tsKoreshok: TTabSheet
      Caption = #1050#1086#1088#1077#1096#1082#1080
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 784
        Height = 322
        Align = alClient
        DataSource = dsKoreshok
        Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -14
        TitleFont.Name = 'Microsoft Sans Serif'
        TitleFont.Style = []
        OnKeyDown = RxDBGrid1KeyDown
        OnKeyPress = RxDBGrid1KeyPress
        ClearSelection = False
        MultiSelect = True
        TitleButtons = True
        OnTitleBtnClick = RxDBGrid1TitleBtnClick
        Columns = <
          item
            Expanded = False
            FieldName = 'KoreshokNo'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #8470
            Width = 54
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateKoreshok'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1044#1072#1090#1072' '#1074#1099#1076#1072#1095#1080
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateInsert'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1044#1072#1090#1072' '#1089#1086#1079#1076#1072#1085#1080#1103
            Width = 135
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Name'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1055#1072#1088#1090#1085#1077#1088
            Width = 150
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaZayavki'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1047#1072#1103#1074#1083#1077#1085#1086
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaPolucheno'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = 'Microsoft Sans Serif'
            Font.Style = []
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1055#1086#1083#1091#1095#1077#1085#1086
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DatePolucheno'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1044#1072#1090#1072' '#1074#1086#1079#1074#1088#1072#1090#1072
            Width = 135
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SotrudName'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082
            Width = 130
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TipS'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1058#1080#1087
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cond'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1057#1086#1089#1090#1086#1103#1085#1080#1077
            Width = 60
            Visible = True
          end>
      end
    end
    object tsNakl: TTabSheet
      Caption = #1053#1072#1082#1083#1072#1076#1085#1099#1077
      ImageIndex = 1
      object DBGridEh1: TDBGridEh
        Left = 0
        Top = 0
        Width = 784
        Height = 322
        Align = alClient
        AllowedSelections = [gstRecordBookmarks, gstRectangle, gstAll]
        DataSource = dsKoreshokNakl
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -14
        FooterFont.Name = 'Microsoft Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        OptionsEh = [dghFixed3D, dghHighlightFocus]
        SumList.Active = True
        TabOrder = 0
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
            EditButtons = <>
            FieldName = 'NaklNo'
            Footers = <>
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1050#1086#1076
            Title.TitleButton = True
            Width = 91
          end
          item
            EditButtons = <>
            FieldName = 'Nom'
            Footers = <>
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #8470
            Title.TitleButton = True
            Width = 91
          end
          item
            EditButtons = <>
            FieldName = 'DateNakl'
            Footers = <>
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1044#1072#1090#1072
            Title.TitleButton = True
            Width = 124
          end
          item
            EditButtons = <>
            FieldName = 'TipName'
            Footers = <>
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1058#1080#1087
            Title.TitleButton = True
            Width = 92
          end
          item
            EditButtons = <>
            FieldName = 'SummaDolg'
            Footer.FieldName = 'SummaDolg'
            Footer.Font.Charset = DEFAULT_CHARSET
            Footer.Font.Color = clWindowText
            Footer.Font.Height = -15
            Footer.Font.Name = 'MS Sans Serif'
            Footer.Font.Style = [fsBold]
            Footer.ValueType = fvtSum
            Footers = <>
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1044#1086#1083#1075
            Title.TitleButton = True
            Width = 105
          end
          item
            EditButtons = <>
            FieldName = 'SummaZayavki'
            Footer.FieldName = 'SummaZayavki'
            Footer.Font.Charset = DEFAULT_CHARSET
            Footer.Font.Color = clWindowText
            Footer.Font.Height = -15
            Footer.Font.Name = 'MS Sans Serif'
            Footer.Font.Style = [fsBold]
            Footer.ValueType = fvtSum
            Footers = <>
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1047#1072#1103#1074#1083#1077#1085#1086
            Title.TitleButton = True
            Width = 99
          end
          item
            Color = clAqua
            EditButtons = <>
            FieldName = 'SummaPolucheno'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -14
            Font.Name = 'Microsoft Sans Serif'
            Font.Style = []
            Footer.FieldName = 'SummaPolucheno'
            Footer.Font.Charset = DEFAULT_CHARSET
            Footer.Font.Color = clMaroon
            Footer.Font.Height = -15
            Footer.Font.Name = 'MS Sans Serif'
            Footer.Font.Style = [fsBold]
            Footer.ValueType = fvtSum
            Footers = <>
            Title.Alignment = taCenter
            Title.Caption = #1055#1086#1083#1091#1095#1077#1085#1086
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clMaroon
            Title.Font.Height = -15
            Title.Font.Name = 'MS Sans Serif'
            Title.Font.Style = []
            Title.TitleButton = True
            Width = 116
          end
          item
            EditButtons = <>
            FieldName = 'SotrudName'
            Footers = <>
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #1052#1077#1085#1077#1076#1078#1077#1088
            Title.TitleButton = True
            Width = 263
          end>
      end
    end
  end
  object dsKoreshok: TDataSource
    DataSet = quKoreshok
    Left = 164
    Top = 209
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 720
    Top = 112
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1050#1086#1088#1077#1096#1086#1082
      Hint = #1055#1077#1095#1072#1090#1100' '#1082#1086#1088#1077#1096#1082#1072
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 40
      ShortCut = 46
      OnExecute = acDelExecute
    end
    object acIns: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 41
      ShortCut = 45
      OnExecute = acInsExecute
    end
    object acPeriod: TAction
      Caption = #1055#1077#1088#1080#1086#1076
      ImageIndex = 39
      ShortCut = 16468
      OnExecute = acPeriodExecute
    end
    object acSotrud: TAction
      Caption = #1060#1080#1083#1100#1090#1088' '#1087#1086' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1091
      ImageIndex = 5
      ShortCut = 16467
      OnExecute = acSotrudExecute
    end
    object acPost: TAction
      Caption = #1060#1080#1083#1100#1090#1088' '#1087#1086' '#1087#1072#1088#1090#1085#1077#1088#1072#1084
      ShortCut = 16466
      OnExecute = acPostExecute
    end
    object acCondition: TAction
      Caption = #1060#1080#1083#1100#1090#1088' '#1087#1086' '#1089#1086#1089#1090#1086#1103#1085#1080#1102
      ShortCut = 16451
      OnExecute = acConditionExecute
    end
    object acDelFilters: TAction
      Caption = #1059#1073#1088#1072#1090#1100' '#1092#1080#1083#1100#1090#1088
      ShortCut = 16452
      OnExecute = acDelFiltersExecute
    end
    object acPrintList: TAction
      Caption = #1057#1087#1080#1089#1086#1082
      ImageIndex = 0
      ShortCut = 16460
      OnExecute = acPrintListExecute
    end
    object acAutoPolucheno: TAction
      Caption = #1042#1089#1077' '#1087#1086#1083#1091#1095#1077#1085#1086
      ShortCut = 13
      Visible = False
      OnExecute = acAutoPoluchenoExecute
    end
    object acPrintForExpeditors: TAction
      Caption = #1069#1082#1089#1087#1077#1076#1080#1094#1080#1103
      ImageIndex = 0
      ShortCut = 16453
      OnExecute = acPrintForExpeditorsExecute
    end
    object acVedomostForExpedition: TAction
      Caption = #1042#1077#1076#1086#1084#1086#1089#1090#1100
      ImageIndex = 0
      ShortCut = 16470
      OnExecute = acVedomostForExpeditionExecute
    end
    object acOtchetPoKoreshkam: TAction
      Caption = #1054#1090#1095#1077#1090
      ImageIndex = 0
      ShortCut = 16458
      OnExecute = acOtchetPoKoreshkamExecute
    end
    object acHistory: TAction
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1082#1086#1088#1077#1096#1082#1072
      ImageIndex = 6
      ShortCut = 16456
      OnExecute = acHistoryExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 652
    Top = 112
    object N4: TMenuItem
      Action = acIns
    end
    object N5: TMenuItem
      Action = acDel
    end
    object acAutoPolucheno1: TMenuItem
      Action = acAutoPolucheno
    end
    object N6: TMenuItem
      Action = acPeriod
    end
    object acHistory1: TMenuItem
      Action = acHistory
    end
    object N13: TMenuItem
      Caption = '-'
    end
    object N10: TMenuItem
      Action = acSotrud
    end
    object N7: TMenuItem
      Action = acPost
    end
    object N8: TMenuItem
      Action = acCondition
    end
    object N9: TMenuItem
      Action = acDelFilters
    end
    object N12: TMenuItem
      Caption = '-'
    end
    object N11: TMenuItem
      Action = acPrintList
    end
    object N14: TMenuItem
      Action = acPrintForExpeditors
    end
    object N1: TMenuItem
      Action = acPrint
    end
    object N15: TMenuItem
      Action = acVedomostForExpedition
    end
    object N16: TMenuItem
      Action = acOtchetPoKoreshkam
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
  object quKoreshok: TRxQuery
    CachedUpdates = True
    BeforePost = quKoreshokBeforePost
    OnNewRecord = quKoreshokNewRecord
    AutoRefresh = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'Select Koreshok.KoreshokNo,Koreshok.DateKoreshok,Koreshok.Sotrud' +
        'No,'
      
        '           Koreshok.SotrudTip,Koreshok.SummaZayavki, Koreshok.Su' +
        'mmaPolucheno,'
      
        '          Koreshok.DatePolucheno, Koreshok.PostNo, Post.Name, Ko' +
        'reshok.Condition,'
      '          Koreshok.CreateUserNo, Koreshok.PoluchenoUserNo, '
      '          (Case WHEN   Koreshok.Condition = 1 THEN '#39#1086#1090#1082#1088#1099#1090#39
      '                     WHEN  Koreshok.Condition = 2 THEN '#39#1079#1072#1082#1088#1099#1090#39
      '                     WHEN  Koreshok.Condition = 3 THEN '#39#1091#1076#1072#1083#1077#1085#39
      '            End) as Cond,'
      '          (Case WHEN  Koreshok.SotrudTip = 1 THEN '#39#1084#1077#1085#1077#1076#1078#1077#1088#39
      
        '                     WHEN  Koreshok.SotrudTip = 2 THEN '#39#1101#1082#1089#1087#1077#1076#1080#1090 +
        #1086#1088#39
      '            End) as TipS,'
      
        '          (Case WHEN  Koreshok.SotrudTip = 1 THEN  Sotrud.Sotrud' +
        'Name '
      
        '                     WHEN  Koreshok.SotrudTip = 2 THEN '#39#1101#1082#1089#1087#1077#1076#1080#1090 +
        #1086#1088#39
      
        '            End) as SotrudName,  Koreshok.CountPrint, Koreshok.D' +
        'ateTimeLastUpdate, Koreshok.DateInsert'
      
        'From  Koreshok left outer join Sotrud on (Sotrud.SotrudNo = Kore' +
        'shok.SotrudNo)'
      
        '          left outer join Post on (Post.PostNo =  Koreshok.PostN' +
        'o)'
      'Where %_where '
      'order by %_OrderBy      ')
    UpdateObject = UpdateSQLKoreshok
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'Koreshok.KoreshokNo'
      end>
    Left = 164
    Top = 158
    object quKoreshokKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
      Origin = 'Koreshok.KoreshokNo'
    end
    object quKoreshokSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'Koreshok.SotrudNo'
    end
    object quKoreshokSotrudTip: TSmallintField
      FieldName = 'SotrudTip'
      Origin = 'Koreshok.SotrudTip'
    end
    object quKoreshokDatePolucheno: TDateTimeField
      FieldName = 'DatePolucheno'
      Origin = 'Koreshok.DatePolucheno'
    end
    object quKoreshokPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'Koreshok.PostNo'
    end
    object quKoreshokName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      FixedChar = True
      Size = 30
    end
    object quKoreshokTipS: TStringField
      FieldName = 'TipS'
      Origin = 'TipS, SotrudName'
      FixedChar = True
      Size = 10
    end
    object quKoreshokSummaZayavki: TBCDField
      FieldName = 'SummaZayavki'
      Origin = 'Koreshok.SummaZayavki DESC'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quKoreshokSummaPolucheno: TBCDField
      FieldName = 'SummaPolucheno'
      Origin = 'Koreshok.SummaPolucheno DESC'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quKoreshokSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'SotrudName'
      FixedChar = True
      Size = 50
    end
    object quKoreshokCondition: TSmallintField
      FieldName = 'Condition'
    end
    object quKoreshokCond: TStringField
      FieldName = 'Cond'
      Origin = 'Koreshok.Condition'
      FixedChar = True
      Size = 6
    end
    object quKoreshokCreateUserNo: TSmallintField
      FieldName = 'CreateUserNo'
    end
    object quKoreshokPoluchenoUserNo: TSmallintField
      FieldName = 'PoluchenoUserNo'
    end
    object quKoreshokDateKoreshok: TDateTimeField
      FieldName = 'DateKoreshok'
      Origin = 'Koreshok.DateKoreshok'
    end
    object quKoreshokCountPrint: TSmallintField
      FieldName = 'CountPrint'
    end
    object quKoreshokDateTimeLastUpdate: TDateTimeField
      FieldName = 'DateTimeLastUpdate'
    end
    object quKoreshokDateInsert: TDateTimeField
      FieldName = 'DateInsert'
      Origin = 'Koreshok.DateInsert'
    end
    object quKoreshokCreateUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'CreateUserName'
      LookupDataSet = dmDataModule.quUsersKassa
      LookupKeyFields = 'UserNo'
      LookupResultField = 'UserName'
      KeyFields = 'CreateUserNo'
      Lookup = True
    end
    object quKoreshokUpdateUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'UpdateUserName'
      LookupDataSet = dmDataModule.quUsersKassa
      LookupKeyFields = 'UserNo'
      LookupResultField = 'UserName'
      KeyFields = 'PoluchenoUserNo'
      Lookup = True
    end
  end
  object UpdateSQLKoreshok: TUpdateSQL
    ModifySQL.Strings = (
      'update Koreshok'
      'set'
      '  KoreshokNo = :KoreshokNo,'
      '  DateKoreshok = :DateKoreshok,'
      '  SotrudNo = :SotrudNo,'
      '  SotrudTip = :SotrudTip,'
      '  DatePolucheno = :DatePolucheno,'
      '  PostNo = :PostNo,'
      '  Condition = :Condition,'
      '  CreateUserNo = :CreateUserNo,'
      '  PoluchenoUserNo = :PoluchenoUserNo,'
      '  CountPrint = :CountPrint,'
      '  DateTimeLastUpdate = :DateTimeLastUpdate,'
      '  DateInsert = :DateInsert'
      'where'
      '  KoreshokNo = :OLD_KoreshokNo')
    InsertSQL.Strings = (
      'insert into Koreshok'
      '  (KoreshokNo, DateKoreshok, SotrudNo, SotrudTip,  '
      
        '   DatePolucheno, PostNo, Condition, CreateUserNo, PoluchenoUser' +
        'No, CountPrint, '
      '   DateTimeLastUpdate, DateInsert)'
      'values'
      '  (:KoreshokNo, :DateKoreshok, :SotrudNo, :SotrudTip, '
      
        '   :DatePolucheno, :PostNo, :Condition, :CreateUserNo, :Poluchen' +
        'oUserNo, '
      '   :CountPrint, :DateTimeLastUpdate, :DateInsert)')
    DeleteSQL.Strings = (
      'delete from Koreshok'
      'where'
      '  KoreshokNo = :OLD_KoreshokNo')
    Left = 164
    Top = 110
  end
  object quKoreshokNakl: TRxQuery
    CachedUpdates = True
    BeforePost = quKoreshokNaklBeforePost
    AfterPost = quKoreshokNaklAfterPost
    OnNewRecord = quKoreshokNaklNewRecord
    AutoRefresh = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select KoreshokNakl.KoreshokNo, KoreshokNakl.NaklNo, '
      
        '          KoreshokNakl.SummaZayavki, KoreshokNakl.SummaPolucheno' +
        ','
      '          NaklR.DateNakl,NaklR.Nom,NaklR.SummaDolg, '
      '          Sotrud.SotrudName, TipNakl.TipName'
      'from KoreshokNakl, NaklR, Sotrud, TipNakl, Koreshok'
      
        'Where   Sotrud.SotrudNo = NaklR.SotrudNo                        ' +
        '  and '
      
        '             KoreshokNakl.NaklNo =  NaklR.NaklNo                ' +
        '    and'
      '             KoreshokNakl.KoreshokNo = Koreshok.KoreshokNo and'
      
        '             NaklR.Buh=TipNakl.TipNo                            ' +
        '             and '
      '    %_where'
      'order by %_OrderBy')
    UpdateObject = UpdateSQLKoreshokNakl
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'KoreshokNakl.KoreshokNo,  KoreshokNakl.NaklNo'
      end>
    Left = 252
    Top = 166
    object quKoreshokNaklKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
      Origin = 'KoreshokNakl.KoreshokNo'
    end
    object quKoreshokNaklNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'KoreshokNakl.NaklNo'
    end
    object quKoreshokNaklSummaZayavki: TBCDField
      FieldName = 'SummaZayavki'
      Origin = 'KoreshokNakl.SummaZayavki DESC'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quKoreshokNaklSummaPolucheno: TBCDField
      FieldName = 'SummaPolucheno'
      Origin = 'KoreshokNakl.SummaPolucheno DESC'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quKoreshokNaklDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'NaklR.DateNakl'
    end
    object quKoreshokNaklNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'NaklR.Nom'
    end
    object quKoreshokNaklSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'NaklR.SummaDolg DESC'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quKoreshokNaklSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quKoreshokNaklTipName: TStringField
      FieldName = 'TipName'
      Origin = 'TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
  end
  object UpdateSQLKoreshokNakl: TUpdateSQL
    ModifySQL.Strings = (
      'update KoreshokNakl'
      'set'
      '  KoreshokNo = :KoreshokNo,'
      '  NaklNo = :NaklNo,'
      '  SummaZayavki = :SummaZayavki,'
      '  SummaPolucheno = :SummaPolucheno'
      'where'
      '  KoreshokNo = :OLD_KoreshokNo and'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into KoreshokNakl'
      '  (KoreshokNo, NaklNo, SummaZayavki, SummaPolucheno)'
      'values'
      '  (:KoreshokNo, :NaklNo, :SummaZayavki, :SummaPolucheno)')
    DeleteSQL.Strings = (
      'delete from KoreshokNakl'
      'where'
      '  KoreshokNo = :OLD_KoreshokNo ')
    Left = 476
    Top = 118
  end
  object dsKoreshokNakl: TDataSource
    DataSet = quKoreshokNakl
    Left = 252
    Top = 214
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.503656932900000000
    ReportOptions.LastChange = 38994.718238750000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 92
    Top = 326
    Datasets = <
      item
        DataSet = frxDBKoreshok
        DataSetName = 'frxDBKoreshok'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 18.897650000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 45.354360000000000000
          Width = 585.827150000000000000
          Height = 18.897650000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 60.472480000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779530000000001000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 56.692950000000000000
          Top = 3.779530000000001000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1030#1057#8249#1056#1169#1056#176#1057#8225#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 154.960730000000000000
          Top = 3.779530000000001000
          Width = 222.992270000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 377.953000000000000000
          Top = 3.779530000000001000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1057#1039#1056#1030#1056#187#1056#181#1056#1029#1056#1029#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 453.543600000000000000
          Top = 3.779530000000001000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#181#1056#1029#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 529.134200000000000000
          Top = 3.779530000000001000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176' '#1056#1111#1056#1109#1056#187#1057#1107#1057#8225#1056#181#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 627.401980000000000000
          Top = 3.779530000000001000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1057#1027#1057#8218#1056#1109#1057#1039#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 181.417440000000000000
        Width = 718.110700000000000000
        DataSet = frxDBKoreshok
        DataSetName = 'frxDBKoreshok'
        RowCount = 0
        Stretched = True
        object Memo9: TfrxMemoView
          Left = 11.338590000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshok."KoreshokNo"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 56.692950000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshok."DateKoreshok"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 154.960730000000000000
          Width = 222.992270000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshok."Name"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 377.953000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshok."SummaZayavki"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 453.543600000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshok."SummaPolucheno"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 529.134199999999900000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBKoreshok."DatePolucheno"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 627.401980000000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshok."Cond"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 139.842610000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBKoreshok."SotrudName"'
        object Memo16: TfrxMemoView
          Left = 11.338590000000000000
          Width = 676.535870000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshok."SotrudName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 219.212740000000000000
        Width = 718.110700000000000000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 279.685220000000000000
        Width = 718.110700000000000000
        object Memo19: TfrxMemoView
          Left = 154.960730000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 377.953000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshok."SummaZayavki">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 453.543600000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshok."SummaPolucheno">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBKoreshok: TfrxDBDataset
    UserName = 'frxDBKoreshok'
    CloseDataSource = False
    DataSource = dsKoreshok
    Left = 164
    Top = 254
  end
  object quKoreshokForReports: TRxQuery
    CachedUpdates = True
    BeforePost = quKoreshokBeforePost
    AutoRefresh = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select Koreshok.SotrudNo, Koreshok.SotrudTip,'
      '          (SUM(Koreshok.SummaZayavki)) as AllSum,         '
      '          (COUNT(Koreshok.SummaZayavki)) as AllCount,         '
      
        '          (SUM(CASE WHEN Koreshok.Condition = 1 THEN 1 ELSE 0 EN' +
        'D)) as OpenCount, '
      
        '          (SUM(CASE WHEN Koreshok.Condition = 2 THEN 1 ELSE 0 EN' +
        'D )) as CloseCount,'
      
        '          (SUM(CASE WHEN Koreshok.Condition = 3 THEN 1 ELSE 0 EN' +
        'D)) as LostCount,          (SUM(CASE WHEN Koreshok.Condition = 1' +
        ' THEN Koreshok.SummaZayavki ELSE 0 END )) as OpenSum, '
      
        '          (SUM(CASE WHEN Koreshok.PostNo is null THEN 1 ELSE 0 E' +
        'ND)) as BlankCount,'
      
        '          (SUM(CASE WHEN Koreshok.Condition = 2 THEN Koreshok.Su' +
        'mmaPolucheno ELSE 0 END )) as CloseSum,'
      
        '          (SUM(CASE WHEN Koreshok.Condition = 3 THEN Koreshok.Su' +
        'mmaZayavki ELSE 0 END )) as LostSum,'
      '          (Case WHEN  Koreshok.SotrudTip = 1 THEN '#39#1052#1045#1053#1045#1044#1046#1045#1056#1067#39
      
        '                     WHEN  Koreshok.SotrudTip = 2 THEN '#39#1069#1050#1057#1055#1045#1044#1048#1058 +
        #1054#1056#1067#39
      '            End) as TipS,'
      '          (Case WHEN  Koreshok.SotrudTip = 1 THEN '
      '                               (Select Sotrud.SotrudName '
      '                                From Sotrud '
      
        '                                WHERE Sotrud.SotrudNo = Koreshok' +
        '.SotrudNo)'
      '                     WHEN  Koreshok.SotrudTip = 2 THEN '
      
        '                                (Select Expeditors.ExpeditorName' +
        ' '
      '                                 From Expeditors'
      
        '                                 WHERE Expeditors.ExpeditorNo = ' +
        'Koreshok.SotrudNo)'
      '            End) as SotrudName,'
      '          (Case WHEN  Koreshok.SotrudTip = 1 THEN '
      '                                GroupSotrud.GroupSotrudName '
      
        '                     WHEN  Koreshok.SotrudTip = 2 THEN '#39#1069#1082#1089#1087#1077#1076#1080#1090 +
        #1086#1088#1099#39
      '            End) as GroupName, Sotrud.GroupNo'
      
        'From (Koreshok left outer join Sotrud on (Sotrud.SotrudNo = Kore' +
        'shok.SotrudNo))'
      
        '               left outer join GroupSotrud on (GroupSotrud.Group' +
        'SotrudNo = Sotrud.GroupNo)'
      'WHERE  Koreshok.DateKoreshok>=:DateBegin and'
      '       Koreshok.DateKoreshok<=:DateEnd'
      '                and %_where '
      
        'GROUP BY Koreshok.SotrudNo, Koreshok.SotrudTip, GroupSotrud.Grou' +
        'pSotrudName, Sotrud.GroupNo '
      'ORDER BY %_OrderBy      '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'GroupName,SotrudName'
      end>
    Left = 356
    Top = 166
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
      end>
    object quKoreshokForReportsSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quKoreshokForReportsSotrudTip: TSmallintField
      FieldName = 'SotrudTip'
    end
    object quKoreshokForReportsAllSum: TBCDField
      FieldName = 'AllSum'
      Precision = 32
      Size = 6
    end
    object quKoreshokForReportsAllCount: TIntegerField
      FieldName = 'AllCount'
    end
    object quKoreshokForReportsOpenCount: TIntegerField
      FieldName = 'OpenCount'
    end
    object quKoreshokForReportsCloseCount: TIntegerField
      FieldName = 'CloseCount'
    end
    object quKoreshokForReportsLostCount: TIntegerField
      FieldName = 'LostCount'
    end
    object quKoreshokForReportsOpenSum: TBCDField
      FieldName = 'OpenSum'
      Precision = 32
      Size = 6
    end
    object quKoreshokForReportsCloseSum: TBCDField
      FieldName = 'CloseSum'
      Precision = 32
      Size = 6
    end
    object quKoreshokForReportsLostSum: TBCDField
      FieldName = 'LostSum'
      Precision = 32
      Size = 6
    end
    object quKoreshokForReportsTipS: TStringField
      FieldName = 'TipS'
      FixedChar = True
      Size = 10
    end
    object quKoreshokForReportsSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 50
    end
    object quKoreshokForReportsGroupName: TStringField
      FieldName = 'GroupName'
      FixedChar = True
      Size = 50
    end
    object quKoreshokForReportsBlankCount: TIntegerField
      FieldName = 'BlankCount'
    end
    object quKoreshokForReportsGroupNo: TSmallintField
      FieldName = 'GroupNo'
    end
  end
  object dsKoreshokForReports: TDataSource
    DataSet = quKoreshokForReports
    Left = 356
    Top = 214
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.503656932900000000
    ReportOptions.LastChange = 38741.410135486100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 148
    Top = 326
    Datasets = <
      item
        DataSet = frxDBKoreshokForReports
        DataSetName = 'frxDBKoreshokForReports'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 60.472480000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 90.708720000000000000
          Top = 7.559059999999999000
          Width = 532.913730000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 30.236240000000000000
        Top = 102.047310000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 188.976500000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1057#1026#1057#8249#1057#8218#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 188.976500000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 249.448980000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1030' '#1057#8218'.'#1057#8225'. '#1056#177#1056#187#1056#176#1056#1029#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 351.496290000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1057#1026#1057#8249#1057#8218#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 351.496290000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 411.968770000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 472.441250000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1032#1056#1169#1056#176#1056#187#1057#8216#1056#1029#1056#1029#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 472.441250000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 532.913730000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 593.386210000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 593.386210000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 653.858690000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBKoreshokForReports."GroupName"'
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 710.551640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."GroupName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 234.330860000000000000
        Width = 718.110700000000000000
        DataSet = frxDBKoreshokForReports
        DataSetName = 'frxDBKoreshokForReports'
        RowCount = 0
        object Memo17: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."SotrudName"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 188.976500000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."OpenCount"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 249.448980000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."OpenSum"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."BlankCount"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 351.496290000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."CloseCount"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 411.968770000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."CloseSum"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 472.441250000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."LostCount"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."LostSum"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 593.386210000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."AllCount"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 653.858690000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."AllSum"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1110#1057#1026#1057#1107#1056#1111#1056#1111#1056#181':')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 188.976500000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."OpenCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 249.448980000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."OpenSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."BlankCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 351.496290000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."CloseCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 411.968770000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."CloseSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 472.441250000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."LostCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."LostSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 593.386210000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."AllCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 653.858690000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."AllSum">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 355.275820000000000000
        Width = 718.110700000000000000
        object Memo37: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 188.976500000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."OpenCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 249.448980000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."OpenSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."BlankCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 351.496290000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."CloseCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 411.968770000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."CloseSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 472.441250000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."LostCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."LostSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 593.386210000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."AllCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 653.858690000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."AllSum">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBKoreshokForReports: TfrxDBDataset
    UserName = 'frxDBKoreshokForReports'
    CloseDataSource = False
    DataSource = dsKoreshokForReports
    Left = 356
    Top = 262
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.503656932900000000
    ReportOptions.LastChange = 38741.412276585600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 204
    Top = 326
    Datasets = <
      item
        DataSet = frxDBKoreshokForReports
        DataSetName = 'frxDBKoreshokForReports'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 60.472480000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 90.708720000000000000
          Top = 7.559059999999999000
          Width = 532.913730000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 30.236240000000000000
        Top = 102.047310000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 188.976500000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1057#1026#1057#8249#1057#8218#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 188.976500000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 249.448980000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1030' '#1057#8218'.'#1057#8225'. '#1056#177#1056#187#1056#176#1056#1029#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 351.496290000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1057#1026#1057#8249#1057#8218#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 351.496290000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 411.968770000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 472.441250000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1032#1056#1169#1056#176#1056#187#1057#8216#1056#1029#1056#1029#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 472.441250000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 532.913730000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 593.386210000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 593.386210000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 653.858690000000000000
          Top = 15.118120000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Top = 234.330860000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBKoreshokForReports."GroupName"'
      end
      object MasterData1: TfrxMasterData
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        DataSet = frxDBKoreshokForReports
        DataSetName = 'frxDBKoreshokForReports'
        RowCount = 0
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 279.685220000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1110#1057#1026#1057#1107#1056#1111#1056#1111#1056#181':')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 188.976500000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."OpenCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 249.448980000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."OpenSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."BlankCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 351.496290000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."CloseCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 411.968770000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."CloseSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 472.441250000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."LostCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."LostSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 593.386210000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."AllCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 653.858690000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."AllSum">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 49.133890000000000000
        Top = 381.732530000000000000
        Width = 718.110700000000000000
        object Memo37: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 188.976500000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."OpenCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 249.448980000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."OpenSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."BlankCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 351.496290000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."CloseCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 411.968770000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."CloseSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 472.441250000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."LostCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."LostSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 593.386210000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."AllCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 653.858690000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForReports."AllSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 3.779530000000000000
          Top = 22.677180000000020000
          Width = 260.787570000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#1109#1056#1112#1056#181' '#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#1111#1056#187#1056#176#1057#8225#1056#181#1056#1029#1057#8249#1056#181' '#1056#177#1056#181#1056#183' '#1056#1108#1056#1109#1057#1026#1056#181#1057#8364#1056#1108#1056#1109#1056#1030':')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 264.567100000000000000
          Top = 22.677180000000020000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[OplatWOKoreshok]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBKoreshokForReports."TipS"'
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 710.551640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokForReports."TipS"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Top = 321.260050000000000000
        Width = 718.110700000000000000
      end
    end
  end
  object quKoreshokForExpeditos: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select Koreshok.KoreshokNo,Koreshok.DateKoreshok,'
      '       Koreshok.SummaZayavki, Post.Name,'
      '       AddressPost.Address, Expeditors.ExpeditorName,'
      '       Koreshok.SummaPolucheno,'
      '          (Case WHEN   Koreshok.Condition = 1 THEN  1'
      '                     ELSE 0 '
      '          End) as Cond1,'
      '          (Case WHEN   Koreshok.Condition = 2 THEN  1'
      '                     ELSE 0 '
      '          End) as Cond2,'
      '          (Case WHEN   Koreshok.Condition = 3 THEN  1'
      '                     ELSE 0 '
      '          End) as Cond3,'
      '          (Case WHEN   Koreshok.Condition = 1 THEN '#39#1086#1090#1082#1088#1099#1090#39
      '                     WHEN  Koreshok.Condition = 2 THEN '#39#1079#1072#1082#1088#1099#1090#39
      '                     WHEN  Koreshok.Condition = 3 THEN '#39#1091#1076#1072#1083#1077#1085#39
      '            End) as Cond'
      
        'From Koreshok,KoreshokNakl, Post, AddressPost, HodkaM, HodkaD, E' +
        'xpeditors, NaklR'
      'Where Post.PostNo =  Koreshok.PostNo and'
      '      NaklR.NaklNo = KoreshokNakl.NaklNo and'
      '      NaklR.AddressNo = AddressPost.AddressNo and'
      '      KoreshokNakl.KoreshokNo = Koreshok.KoreshokNo and'
      '      Post.PostNo =  AddressPost.PostNo and'
      '      HodkaD.NaklNo = KoreshokNakl.NaklNo and'
      '      HodkaD.HodkaNo = HodkaM.HodkaNo and'
      '      Expeditors.ExpeditorNo = HodkaM.ExpeditorNo and'
      '      Koreshok.SotrudTip = 2 and'
      '      Koreshok.DateKoreshok >= :DateBegin and'
      '      Koreshok.DateKoreshok <= :DateEnd and'
      '       %_where'
      'group by Koreshok.KoreshokNo,Koreshok.DateKoreshok,'
      '       Koreshok.SummaZayavki, Post.Name, '
      
        '       AddressPost.Address, Expeditors.ExpeditorName,Koreshok.Su' +
        'mmaPolucheno,'
      '       Koreshok.Condition'
      'order by %_OrderBy'
      ''
      ''
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'Expeditors.ExpeditorName'
      end>
    Left = 476
    Top = 166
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
      end>
    object quKoreshokForExpeditosKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
      Origin = 'Koreshok.KoreshokNo'
    end
    object quKoreshokForExpeditosDateKoreshok: TDateTimeField
      FieldName = 'DateKoreshok'
      Origin = 'Koreshok.DateKoreshok'
    end
    object quKoreshokForExpeditosSummaZayavki: TBCDField
      FieldName = 'SummaZayavki'
      Origin = 'Koreshok.SummaZayavki'
      Precision = 18
      Size = 6
    end
    object quKoreshokForExpeditosName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      FixedChar = True
      Size = 30
    end
    object quKoreshokForExpeditosExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      Origin = 'Expeditors.ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object quKoreshokForExpeditosAddress: TStringField
      FieldName = 'Address'
      Origin = 'AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quKoreshokForExpeditosCond1: TIntegerField
      FieldName = 'Cond1'
    end
    object quKoreshokForExpeditosCond2: TIntegerField
      FieldName = 'Cond2'
    end
    object quKoreshokForExpeditosCond3: TIntegerField
      FieldName = 'Cond3'
    end
    object quKoreshokForExpeditosCond: TStringField
      FieldName = 'Cond'
      FixedChar = True
      Size = 6
    end
    object quKoreshokForExpeditosSummaPolucheno: TBCDField
      FieldName = 'SummaPolucheno'
      Precision = 18
      Size = 6
    end
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.503656932900000000
    ReportOptions.LastChange = 38831.569431516200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport4GetValue
    Left = 260
    Top = 326
    Datasets = <
      item
        DataSet = frxDBKoreshokForExpeditos
        DataSetName = 'frxDBKoreshokForExpeditos'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportSummary1: TfrxReportSummary
        Height = 136.063080000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        object Memo16: TfrxMemoView
          Left = 124.724490000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 325.039580000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForExpeditos."SummaZayavki">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 396.850650000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForExpeditos."SummaPolucheno">,MasterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 120.944960000000000000
          Top = 26.456710000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1057#1026#1057#8249#1057#8218#1056#1109' '#1056#1108#1056#1109#1057#1026#1056#181#1057#8364#1056#1108#1056#1109#1056#1030':')
        end
        object Memo20: TfrxMemoView
          Left = 257.008040000000000000
          Top = 26.456710000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxDBKoreshokForExpeditos
          DataSetName = 'frxDBKoreshokForExpeditos'
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForExpeditos."Cond2">,MasterData1)]')
        end
        object Memo21: TfrxMemoView
          Left = 321.260050000000000000
          Top = 26.456709999999990000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1116#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107':')
        end
        object Memo22: TfrxMemoView
          Left = 389.291590000000000000
          Top = 26.456710000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBKoreshokForExpeditos."Cond2">*<frxDBKoreshokForExpedi' +
              'tos."SummaZayavki">)]')
        end
        object Memo23: TfrxMemoView
          Left = 120.944960000000000000
          Top = 49.133890000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1057#1026#1057#8249#1057#8218#1057#8249#1057#8230' '#1056#1108#1056#1109#1057#1026#1056#181#1057#8364#1056#1108#1056#1109#1056#1030':')
        end
        object Memo24: TfrxMemoView
          Left = 257.008040000000000000
          Top = 49.133890000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForExpeditos."Cond1">,MasterData1)]')
        end
        object Memo25: TfrxMemoView
          Left = 321.260050000000000000
          Top = 49.133889999999980000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1116#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107':')
        end
        object Memo26: TfrxMemoView
          Left = 389.291590000000000000
          Top = 49.133890000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBKoreshokForExpeditos."Cond1">*<frxDBKoreshokForExpedi' +
              'tos."SummaZayavki">)]')
        end
        object Memo27: TfrxMemoView
          Left = 120.944960000000000000
          Top = 71.811070000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1032#1056#1169#1056#176#1056#187#1056#181#1056#1029#1057#8249#1057#8230' '#1056#1108#1056#1109#1057#1026#1056#181#1057#8364#1056#1108#1056#1109#1056#1030':')
        end
        object Memo28: TfrxMemoView
          Left = 257.008040000000000000
          Top = 71.811070000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshokForExpeditos."Cond3">,MasterData1)]')
        end
        object Memo29: TfrxMemoView
          Left = 321.260050000000000000
          Top = 71.811070000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1116#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107':')
        end
        object Memo30: TfrxMemoView
          Left = 389.291590000000000000
          Top = 71.811070000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBKoreshokForExpeditos."Cond3">*<frxDBKoreshokForExpedi' +
              'tos."SummaZayavki">)]')
        end
        object Memo31: TfrxMemoView
          Left = 7.559060000000000000
          Top = 113.385900000000000000
          Width = 442.205010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1027#1056#1111#1056#181#1057#8218#1057#8225#1056#181#1057#1026' __________________________ /_______________/')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 52.913420000000000000
          Top = 3.779530000000001000
          Width = 619.842920000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 151.181200000000000000
        Width = 718.110700000000000000
        DataSet = frxDBKoreshokForExpeditos
        DataSetName = 'frxDBKoreshokForExpeditos'
        RowCount = 0
        Stretched = True
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokForExpeditos."KoreshokNo"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 56.692950000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokForExpeditos."DateKoreshok"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 124.724490000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[<frxDBKoreshokForExpeditos."Name">] ([<frxDBKoreshokForExpedito' +
              's."Address">])')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 325.039580000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForExpeditos."SummaZayavki"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 396.850650000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBKoreshokForExpeditos."SummaPolucheno"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 468.661720000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokForExpeditos."ExpeditorName"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 589.606680000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokForExpeditos."Cond"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 26.456710000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779529999999994000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 56.692950000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 124.724490000000000000
          Top = 3.779529999999994000
          Width = 200.315090000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026' ('#1056#1106#1056#1169#1057#1026#1056#181#1057#1027')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 325.039580000000000000
          Top = 3.779529999999994000
          Width = 71.811070000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1057#1039#1056#1030#1056#187#1056#181#1056#1029#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 396.850650000000000000
          Top = 3.779529999999994000
          Width = 71.811070000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#181#1056#1029#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 468.661720000000000000
          Top = 3.779529999999994000
          Width = 120.944960000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#1108#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 589.606680000000000000
          Top = 3.779529999999994000
          Width = 120.944960000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1057#1027#1057#8218#1056#1109#1057#1039#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBKoreshokForExpeditos: TfrxDBDataset
    UserName = 'frxDBKoreshokForExpeditos'
    CloseDataSource = False
    DataSet = quKoreshokForExpeditos
    Left = 476
    Top = 262
  end
  object dsKoreshokForExpeditos: TDataSource
    DataSet = quKoreshokForExpeditos
    Left = 476
    Top = 214
  end
  object quKoreshoks: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select KoreshokNakl.SummaZayavki Zayavka,'
      'Koreshok.SummaZayavki Summa, NaklR.Nom,'
      'Koreshok.KoreshokNo,Koreshok.DateKoreshok,'
      'NaklR.DateNakl,NaklR.SummaDolg,Post.NameLong,'
      '          (Case WHEN  Koreshok.SotrudTip = 1 THEN'
      
        '                                                                ' +
        '     (Select Sotrud.SotrudName'
      
        '                                                                ' +
        '      From Sotrud'
      
        '                                                                ' +
        '      WHERE Sotrud.SotrudNo = Koreshok.SotrudNo)'
      '                     WHEN  Koreshok.SotrudTip = 2 THEN'
      
        '                                                                ' +
        '        '#39#1069#1082#1089#1087#1077#1076#1080#1094#1080#1103#39
      '            End) as SotrudName, NaklR.Buh, AddressPost.Address'
      'from Koreshok,NaklR, Post, KoreshokNakl, AddressPost'
      'where KoreshokNakl.KoreshokNo=Koreshok.KoreshokNo   and'
      '      Koreshok.PostNo= Post.PostNo and'
      '      NaklR.NaklNo=KoreshokNakl.NaklNo and'
      '      NaklR.AddressNo = AddressPost.AddressNo and'
      '      NaklR.PostNo = AddressPost.PostNo and'
      '      NaklR.SummaDolg > 0 and'
      '      Koreshok.Condition = 1 and'
      '      %_where'
      'order by %_OrderBy')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'Koreshok.KoreshokNo'
      end>
    Left = 576
    Top = 168
    object quKoreshoksZayavka: TBCDField
      FieldName = 'Zayavka'
      Origin = 'KoreshokNakl.SummaZayavki'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quKoreshoksSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'Koreshok.SummaZayavki'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quKoreshoksNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'NaklR.Nom'
    end
    object quKoreshoksDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'NaklR.DateNakl'
    end
    object quKoreshoksSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'NaklR.SummaDolg'
      Precision = 18
      Size = 2
    end
    object quKoreshoksNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quKoreshoksSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 50
    end
    object quKoreshoksKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
    end
    object quKoreshoksBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quKoreshoksDateKoreshok: TDateTimeField
      FieldName = 'DateKoreshok'
    end
    object quKoreshoksAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
  end
  object frxReport5: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.503657106500000000
    ReportOptions.LastChange = 39036.555439988430000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport5GetValue
    Left = 316
    Top = 326
    Datasets = <
      item
        DataSet = frxDBKoreshoks
        DataSetName = 'frxDBKoreshoks'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      ColumnWidth = 190.000000000000000000
      ColumnPositions.Strings = (
        '0')
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 128.504020000000000000
        Width = 718.110700000000000000
        DataSet = frxDBKoreshoks
        DataSetName = 'frxDBKoreshoks'
        KeepChild = True
        KeepFooter = True
        KeepHeader = True
        RowCount = 0
        object Memo10: TfrxMemoView
          Width = 15.790036444444400000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 15.790036444444400000
          Width = 59.212636666666700000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBKoreshoks."Nom"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 75.002673111111100000
          Width = 15.790036444444400000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 90.792709555555600000
          Width = 63.160145777777800000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBKoreshoks."DateNakl"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 153.952855333333000000
          Width = 31.580072888888900000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 185.532928222222000000
          Width = 63.160145777777800000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBKoreshoks."SummaDolg"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 248.693074000000000000
          Width = 39.475091110000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 288.168165110000000000
          Width = 67.107654890000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBKoreshoks."Zayavka"]')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Left = 359.055350000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft]
        end
        object Memo32: TfrxMemoView
          Left = 362.834880000000000000
          Width = 15.790036440000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 378.624916440000000000
          Width = 59.212636670000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBKoreshoks."Nom"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 437.837553110000000000
          Width = 15.790036440000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 453.627589560000000000
          Width = 63.160145780000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBKoreshoks."DateNakl"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 516.787735330000000000
          Width = 31.580072890000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 548.367808220000000000
          Width = 63.160145780000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBKoreshoks."SummaDolg"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 611.527954000000000000
          Width = 39.475091110000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 651.003045110000000000
          Width = 67.107654890000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBKoreshoks."Zayavka"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 86.929190000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBKoreshoks."KoreshokNo"'
        KeepChild = True
        KeepTogether = True
        Stretched = True
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Top = 15.118120000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1057#1026#1056#181#1057#8364#1056#1109#1056#1108' '#1074#8222#8211)
        end
        object Memo2: TfrxMemoView
          Left = 79.370130000000000000
          Top = 15.118120000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[KoreshokNo]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 143.622140000000000000
          Top = 15.118120000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1109#1057#8218)
        end
        object Memo4: TfrxMemoView
          Left = 162.519790000000000000
          Top = 15.118120000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DateKoreshok]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 298.582870000000000000
          Top = 15.118120000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[Metka]')
        end
        object Memo6: TfrxMemoView
          Left = 7.559060000000000000
          Top = 34.015770000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 7.559060000000000000
          Top = 49.133890000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1169#1056#176#1056#187)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 60.472480000000000000
          Top = 34.015770000000000000
          Width = 287.244280000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[SotrudName]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 60.472480000000000000
          Top = 49.133890000000000000
          Width = 287.244280000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[NameLong]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Left = 359.055350000000000000
          Height = 86.929190000000000000
          Frame.Typ = [ftLeft]
        end
        object Memo23: TfrxMemoView
          Left = 366.614410000000000000
          Top = 15.118120000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1057#1026#1056#181#1057#8364#1056#1109#1056#1108' '#1074#8222#8211)
        end
        object Memo24: TfrxMemoView
          Left = 442.205010000000000000
          Top = 15.118120000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[KoreshokNo]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 506.457020000000000000
          Top = 15.118120000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1109#1057#8218)
        end
        object Memo26: TfrxMemoView
          Left = 525.354670000000000000
          Top = 15.118120000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DateKoreshok]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 661.417750000000000000
          Top = 15.118120000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[Metka]')
        end
        object Memo28: TfrxMemoView
          Left = 370.393940000000000000
          Top = 34.015770000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187)
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 370.393940000000000000
          Top = 49.133890000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1169#1056#176#1056#187)
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 423.307360000000000000
          Top = 34.015770000000000000
          Width = 287.244280000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[SotrudName]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 423.307360000000000000
          Top = 49.133890000000000000
          Width = 287.244280000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[NameLong]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 7.559060000000000000
          Top = 68.031540000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 60.472480000000000000
          Top = 68.031540000000000000
          Width = 287.244280000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[Address]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 370.393940000000000000
          Top = 68.031540000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 423.307360000000000000
          Top = 68.031540000000000000
          Width = 287.244280000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[Address]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 113.385900000000000000
        Top = 170.078850000000000000
        Width = 718.110700000000000000
        KeepChild = True
        object Memo18: TfrxMemoView
          Left = 249.448980000000000000
          Width = 39.475091110000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 288.947695110000000000
          Width = 67.107654890000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshoks."Zayavka">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 37.795300000000000000
          Top = 30.236240000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#1029#1057#1034#1056#1110#1056#1105'_________________')
          ParentFont = False
        end
        object Line3: TfrxLineView
          Left = 359.055350000000000000
          Height = 113.385900000000000000
          Frame.Typ = [ftLeft]
        end
        object Memo40: TfrxMemoView
          Left = 612.283860000000000000
          Width = 39.475091110000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 651.782575110000000000
          Width = 67.107654890000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[SUM(<frxDBKoreshoks."Zayavka">,MasterData1)]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          Left = 7.559060000000000000
          Top = 113.385900000000000000
          Width = 680.315400000000000000
          Frame.Typ = [ftTop]
        end
        object Memo45: TfrxMemoView
          Left = 7.559060000000000000
          Top = 15.118120000000000000
          Width = 54.593211110000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1056#1169#1056#176#1056#187)
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 181.417440000000000000
          Top = 30.236240000000000000
          Width = 22.677180000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 211.653680000000000000
          Top = 30.236240000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034'_________________')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 37.795300000000000000
          Top = 60.472480000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1057#1107' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107'__________')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 181.417440000000000000
          Top = 60.472480000000000000
          Width = 22.677180000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 211.653680000000000000
          Top = 60.472480000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034'_________________')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 7.559060000000000000
          Top = 86.929190000000000000
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187'_________________')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 396.850650000000000000
          Top = 30.236240000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#1029#1057#1034#1056#1110#1056#1105'_________________')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 366.614410000000000000
          Top = 15.118120000000000000
          Width = 54.593211110000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1056#1169#1056#176#1056#187)
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 540.472790000000000000
          Top = 30.236240000000000000
          Width = 22.677180000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 570.709030000000000000
          Top = 30.236240000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034'_________________')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 396.850650000000000000
          Top = 60.472480000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1057#1107' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107'__________')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 540.472790000000000000
          Top = 60.472480000000000000
          Width = 22.677180000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 570.709030000000000000
          Top = 60.472480000000000000
          Width = 139.842610000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034'_________________')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 366.614410000000000000
          Top = 86.929190000000000000
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#1105#1056#187'_________________')
          ParentFont = False
        end
      end
    end
  end
  object frxDBKoreshoks: TfrxDBDataset
    UserName = 'frxDBKoreshoks'
    CloseDataSource = False
    DataSource = dsKoreshoks
    Left = 580
    Top = 262
  end
  object dsKoreshoks: TDataSource
    DataSet = quKoreshoks
    Left = 580
    Top = 214
  end
  object quKoreshokForVedomost: TRxQuery
    CachedUpdates = True
    BeforePost = quKoreshokBeforePost
    OnNewRecord = quKoreshokNewRecord
    AutoRefresh = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select Koreshok.KoreshokNo,Koreshok.DateKoreshok,'
      
        '       Koreshok.SotrudTip,Koreshok.SummaZayavki SummaZayavkiInKo' +
        'reshok,'
      '       Koreshok.DatePolucheno, Koreshok.PostNo, Post.Name,'
      '       Koreshok.Condition, KoreshokNakl.SummaZayavki,'
      '       NaklR.DateNakl,NaklR.Nom,NaklR.SummaDolg,NaklR.Buh,'
      '       Sotrud.SotrudName, TipNakl.TipName, AddressPost.Address'
      
        'From  Post, KoreshokNakl, TipNakl, NaklR, AddressPost,Koreshok l' +
        'eft outer join Sotrud on (Sotrud.SotrudNo = Koreshok.SotrudNo)'
      'Where Post.PostNo =  Koreshok.PostNo and'
      '      Koreshok.KoreshokNo = KoreshokNakl.KoreshokNo and'
      '      NaklR.NaklNo = KoreshokNakl.NaklNo and'
      '      AddressPost.PostNo = NaklR.PostNo and'
      '      AddressPost.AddressNo = NaklR.AddressNo and'
      '      Koreshok.Condition = 1 and'
      '      TipNakl.TipNo  = NaklR.Buh and'
      '      Koreshok.SotrudNo = :SotrudNo and'
      '      Koreshok.DateKoreshok <= :DateEnd'
      'order by NaklR.Buh, Koreshok.DateKoreshok, NaklR.DateNakl'
      ' '
      ' '
      ' ')
    Macros = <>
    Left = 60
    Top = 166
    ParamData = <
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quKoreshokForVedomostKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
      Origin = 'Koreshok.KoreshokNo'
    end
    object quKoreshokForVedomostDateKoreshok: TDateTimeField
      FieldName = 'DateKoreshok'
      Origin = 'Koreshok.DateKoreshok'
    end
    object quKoreshokForVedomostSotrudTip: TSmallintField
      FieldName = 'SotrudTip'
      Origin = 'Koreshok.SotrudTip'
    end
    object quKoreshokForVedomostSummaZayavkiInKoreshok: TBCDField
      FieldName = 'SummaZayavkiInKoreshok'
      Origin = 'Koreshok.SummaZayavki'
      Precision = 18
      Size = 6
    end
    object quKoreshokForVedomostDatePolucheno: TDateTimeField
      FieldName = 'DatePolucheno'
      Origin = 'Koreshok.DatePolucheno'
    end
    object quKoreshokForVedomostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'Koreshok.PostNo'
    end
    object quKoreshokForVedomostName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      FixedChar = True
      Size = 30
    end
    object quKoreshokForVedomostCondition: TSmallintField
      FieldName = 'Condition'
      Origin = 'Koreshok.Condition'
    end
    object quKoreshokForVedomostDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'NaklR.DateNakl'
    end
    object quKoreshokForVedomostNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'NaklR.Nom'
    end
    object quKoreshokForVedomostSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'NaklR.SummaDolg'
      Precision = 18
      Size = 2
    end
    object quKoreshokForVedomostBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'NaklR.Buh'
    end
    object quKoreshokForVedomostSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quKoreshokForVedomostTipName: TStringField
      FieldName = 'TipName'
      Origin = 'TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
    object quKoreshokForVedomostAddress: TStringField
      FieldName = 'Address'
      Origin = 'AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quKoreshokForVedomostSummaZayavki: TBCDField
      FieldName = 'SummaZayavki'
      Origin = 'KoreshokNakl.SummaZayavki'
      Precision = 18
      Size = 6
    end
  end
  object frxDBKoreshokForVedomost: TfrxDBDataset
    UserName = 'frxDBKoreshokForVedomost'
    CloseDataSource = False
    DataSource = dsKoreshokForVedomost
    Left = 60
    Top = 254
  end
  object dsKoreshokForVedomost: TDataSource
    DataSet = quKoreshokForVedomost
    Left = 60
    Top = 209
  end
  object quSumOplatWOKoreshok: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT SUM(PlatToNakl.SUMMA) SUMMA'
      'FROM PlatP_, PlatToNakl'
      'WHERE  PlatP_.DatePlat>=:DateBegin and'
      '       PlatP_.DatePlat<=:DateEnd and'
      '       PlatP_.PlatNo = PlatToNakl.PlatNo and'
      '       PlatToNakl.Tip = 1 and'
      '       PlatP_.Buh = 3 and'
      '       (not exists (SELECT * FROM KoreshokNakl'
      
        '                             WHERE KoreshokNakl.NaklNo = PlatToN' +
        'akl.NaklNo))'
      ''
      ' '
      ' ')
    Left = 700
    Top = 166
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
      end>
    object quSumOplatWOKoreshokSUMMA: TBCDField
      FieldName = 'SUMMA'
      Precision = 32
      Size = 2
    end
  end
end
