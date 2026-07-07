object fmDemand: TfmDemand
  Left = 48
  Top = 203
  Width = 853
  Height = 502
  Caption = #1047#1072#1082#1091#1087#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 17
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 845
    Height = 46
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 42
        Width = 841
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 828
      Height = 42
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 114
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acInsert
        AutoSize = True
      end
      object ToolButton2: TToolButton
        Left = 75
        Top = 0
        Action = acUpdate
      end
      object ToolButton3: TToolButton
        Left = 189
        Top = 0
        Action = acDelete
      end
      object ToolButton4: TToolButton
        Left = 303
        Top = 0
        Action = acPrint
      end
      object ToolButton8: TToolButton
        Left = 417
        Top = 0
        Width = 17
        Caption = 'ToolButton8'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton7: TToolButton
        Left = 434
        Top = 0
        Action = acLoadFromXML
        Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100' '#1072#1088#1093#1080#1074
        Enabled = False
      end
      object ToolButton9: TToolButton
        Left = 548
        Top = 0
        Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100' XML'
        ImageIndex = 8
        OnClick = ToolButton9Click
      end
      object ToolButton6: TToolButton
        Left = 662
        Top = 0
        Width = 25
        Caption = 'ToolButton6'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object ToolButton5: TToolButton
        Left = 687
        Top = 0
        Action = acExit
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 46
    Width = 845
    Height = 423
    Align = alClient
    TabOrder = 1
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 843
      Height = 421
      Align = alClient
      DataSource = dsDenandM
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -14
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      PopupMenu = PopupMenu1
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnDblClick = DBGridEh1DblClick
      OnGetCellParams = DBGridEh1GetCellParams
      OnKeyDown = DBGridEh1KeyDown
      OnKeyPress = DBGridEh1KeyPress
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'NaklNo1'
          Footers = <>
          Title.Caption = #1050#1086#1076
          Title.TitleButton = True
          Width = 70
        end
        item
          EditButtons = <>
          FieldName = 'Nom'
          Footers = <>
          Title.TitleButton = True
          Width = 70
        end
        item
          EditButtons = <>
          FieldName = 'DateTimeBegin'
          Footers = <>
          Title.TitleButton = True
          Width = 110
        end
        item
          EditButtons = <>
          FieldName = 'DateTimeFact'
          Footers = <>
          Title.TitleButton = True
          Width = 110
        end
        item
          EditButtons = <>
          FieldName = 'Name'
          Footers = <>
          Title.TitleButton = True
          Width = 270
        end
        item
          EditButtons = <>
          FieldName = 'SummaIn'
          Footers = <>
          Title.TitleButton = True
          Width = 105
        end
        item
          EditButtons = <>
          FieldName = 'Summa'
          Footers = <>
          Title.TitleButton = True
          Width = 105
        end
        item
          EditButtons = <>
          FieldName = 'SkladNameLC'
          Footers = <>
          Title.TitleButton = True
          Width = 100
        end
        item
          EditButtons = <>
          FieldName = 'NaklPNom'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#8470
          Width = 65
        end
        item
          EditButtons = <>
          FieldName = 'NaklPDateNakl'
          Footers = <>
          Title.Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103'|'#1044#1072#1090#1072
          Width = 91
        end
        item
          EditButtons = <>
          FieldName = 'CountFoto'
          Footers = <>
          Title.Caption = #1060#1086#1090#1086
          Width = 48
        end>
    end
  end
  object quDemandM: TRxQuery
    CachedUpdates = True
    BeforePost = quDemandMBeforePost
    BeforeDelete = quDemandMBeforeDelete
    OnNewRecord = quDemandMNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT DemandM.NaklNo, DemandM.Nom, DemandM.PostNo,'
      '       DemandM.DateNakl, DemandM.SkladNo, DemandM.Summa,'
      '       DemandM.SummaBreak, DemandM.SummaTara, DemandM.Buh,'
      '       DemandM.UserNo, DemandM.ServiceNo, DemandM.TipTara,'
      '       DemandM.DateInsert, DemandM.DateNeedOplat,'
      '       DemandM.ContractNo, DemandM.SummaIn, Post.Name, '
      '       DemandM.DateTimeBegin, DemandM.DateTimeEnd, '
      '       DemandM.DateTimeFact, DemandM.Locked, Sklads.SkladName,'
      '       DemandM.UserNoLocked,Users.ColorLocked, DemandM.NaklPNo,'
      '       NaklP.UserNo NaklPUserNo, '
      '       NaklP.DateInsert NaklPDateInsert, '
      '       NaklP.DateNakl NaklPDateNakl, NaklP.Nom NaklPNom, '
      '       NaklP.Summa NaklPSumma,'
      '       DemandM.NaklNo NaklNo1,'
      
        '       CASE WHEN ISNULL(Foto.CountFoto,0) >0 THEN CONVERT(bit,1)' +
        ' ELSE CONVERT(bit,0) END   CountFoto'
      ''
      
        'FROM   DemandM left outer join Post on (DemandM.PostNo = Post.Po' +
        'stNo)'
      
        '             left outer join  Sklads  on (Sklads.SkladNo = Deman' +
        'dM.SkladNo)'
      
        '             left outer join Users on (DemandM.UserNoLocked=User' +
        's.UserNo)'
      
        '             left outer join NaklP on (DemandM.NaklPNo=NaklP.Nak' +
        'lNo)'
      
        '             left outer join (select DocNo, count(*) CountFoto f' +
        'rom DocFoto where  TipDocNo=7 GROUP By DocNo) as Foto  on  (Dema' +
        'ndM.NaklNo = Foto.DocNo)'
      ''
      'WHERE %_Where'
      'ORDER BY %_OrderBy'
      ' '
      ' '
      ' ')
    UpdateObject = UpdateDemandM
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'DemandM.DateTimeBegin'
      end>
    Left = 144
    Top = 109
    object quDemandMNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.DemandM.NaklNo'
    end
    object quDemandMNom: TIntegerField
      DisplayLabel = #8470
      FieldName = 'Nom'
      Origin = 'DemandM.Nom'
    end
    object quDemandMPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.DemandM.PostNo'
    end
    object quDemandMDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.DemandM.DateNakl'
    end
    object quDemandMSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.DemandM.SkladNo'
    end
    object quDemandMSumma: TBCDField
      DisplayLabel = #1057#1091#1084#1084#1072'|'#1060#1072#1082#1090
      FieldName = 'Summa'
      Origin = 'DemandM.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quDemandMSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Origin = 'BASE.DemandM.SummaBreak'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quDemandMSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.DemandM.SummaTara'
      Precision = 18
      Size = 2
    end
    object quDemandMBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.DemandM.Buh'
    end
    object quDemandMUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.DemandM.UserNo'
    end
    object quDemandMServiceNo: TSmallintField
      FieldName = 'ServiceNo'
      Origin = 'BASE.DemandM.ServiceNo'
    end
    object quDemandMTipTara: TSmallintField
      FieldName = 'TipTara'
      Origin = 'BASE.DemandM.TipTara'
    end
    object quDemandMDateInsert: TDateTimeField
      FieldName = 'DateInsert'
      Origin = 'BASE.DemandM.DateInsert'
    end
    object quDemandMDateNeedOplat: TDateTimeField
      FieldName = 'DateNeedOplat'
      Origin = 'BASE.DemandM.DateNeedOplat'
    end
    object quDemandMContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.DemandM.ContractNo'
    end
    object quDemandMSummaIn: TBCDField
      DisplayLabel = #1057#1091#1084#1084#1072'|'#1055#1083#1072#1085
      FieldName = 'SummaIn'
      Origin = 'DemandM.SummaIn'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 3
    end
    object quDemandMName: TStringField
      DisplayLabel = #1055#1086#1089#1090#1072#1074#1097#1080#1082
      FieldName = 'Name'
      Origin = 'Post.Name'
      FixedChar = True
      Size = 30
    end
    object quDemandMDateTimeBegin: TDateTimeField
      DisplayLabel = #1044#1072#1090#1072'|'#1055#1083#1072#1085
      FieldName = 'DateTimeBegin'
      Origin = 'DemandM.DateTimeBegin'
      DisplayFormat = 'DD.MM.YY hh:mm'
    end
    object quDemandMDateTimeEnd: TDateTimeField
      FieldName = 'DateTimeEnd'
      Origin = 'BASE.DemandM.DateTimeEnd'
    end
    object quDemandMDateTimeFact: TDateTimeField
      DisplayLabel = #1044#1072#1090#1072'|'#1060#1072#1082#1090
      FieldName = 'DateTimeFact'
      Origin = 'DemandM.DateTimeFact'
      DisplayFormat = 'DD.MM.YY hh:mm'
    end
    object quDemandMSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quDemandMSkladNameLC: TStringField
      DisplayLabel = #1057#1082#1083#1072#1076
      FieldKind = fkLookup
      FieldName = 'SkladNameLC'
      LookupDataSet = quSklads
      LookupKeyFields = 'SkladNo'
      LookupResultField = 'SkladName'
      KeyFields = 'SkladNo'
      Origin = 'Sklads.SkladName'
      Lookup = True
    end
    object quDemandMPostNameLC: TStringField
      DisplayLabel = #1055#1086#1089#1090#1072#1074#1097#1080#1082
      FieldKind = fkLookup
      FieldName = 'PostNameLC'
      LookupDataSet = quPost
      LookupKeyFields = 'PostNo'
      LookupResultField = 'Name'
      KeyFields = 'PostNo'
      Origin = 'Post.Name'
      Lookup = True
    end
    object quDemandMBuhName: TStringField
      FieldKind = fkLookup
      FieldName = 'BuhName'
      LookupDataSet = quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'Buh'
      Size = 15
      Lookup = True
    end
    object quDemandMLocked: TBooleanField
      FieldName = 'Locked'
      Origin = 'BASE.DemandM.Locked'
      OnChange = quDemandMLockedChange
    end
    object quDemandMUserNoLocked: TSmallintField
      FieldName = 'UserNoLocked'
      Origin = 'BASE.DemandM.UserNoLocked'
    end
    object quDemandMColorLocked: TIntegerField
      FieldName = 'ColorLocked'
    end
    object quDemandMNaklPUserNo: TSmallintField
      FieldName = 'NaklPUserNo'
    end
    object quDemandMNaklPDateInsert: TDateTimeField
      FieldName = 'NaklPDateInsert'
    end
    object quDemandMNaklPDateNakl: TDateTimeField
      FieldName = 'NaklPDateNakl'
    end
    object quDemandMNaklPNom: TIntegerField
      FieldName = 'NaklPNom'
    end
    object quDemandMNaklPSumma: TBCDField
      FieldName = 'NaklPSumma'
      Precision = 18
      Size = 2
    end
    object quDemandMNaklPNo: TIntegerField
      FieldName = 'NaklPNo'
    end
    object quDemandMNaklPUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'NaklPUserName'
      LookupDataSet = dmDataModule.quUsers
      LookupKeyFields = 'UserNo'
      LookupResultField = 'UserName'
      KeyFields = 'NaklPUserNo'
      Lookup = True
    end
    object quDemandMUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'UserName'
      LookupDataSet = quUserInsert
      LookupKeyFields = 'UserNo'
      LookupResultField = 'UserName'
      KeyFields = 'UserNo'
      Lookup = True
    end
    object quDemandMNaklNo1: TIntegerField
      FieldName = 'NaklNo1'
      Origin = 'DemandM.NaklNo'
    end
    object quDemandMCountFoto: TBooleanField
      FieldName = 'CountFoto'
    end
  end
  object quSklads: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT SkladNo, SkladName'
      'FROM Sklads ')
    Left = 64
    Top = 109
    object quSkladsSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.Sklads.SkladNo'
    end
    object quSkladsSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
  end
  object quPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT PostNo, Post.Name'
      'FROM Post')
    Left = 224
    Top = 109
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
  object dsDenandM: TDataSource
    DataSet = quDemandM
    Left = 144
    Top = 157
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 736
    Top = 213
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
    object acUpdate: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acUpdateExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acLoadFromXML: TAction
      Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100
      ImageIndex = 8
      ShortCut = 16460
      OnExecute = acLoadFromXMLExecute
    end
    object acShowFoto: TAction
      Caption = #1060#1086#1090#1086' '#1076#1086#1082#1091#1084#1077#1085#1090#1086#1074
      ImageIndex = 13
      ShortCut = 123
      OnExecute = acShowFotoExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 736
    Top = 290
    object N1: TMenuItem
      Action = acInsert
    end
    object N2: TMenuItem
      Action = acUpdate
    end
    object N3: TMenuItem
      Action = acDelete
    end
    object N5: TMenuItem
      Action = acPrint
    end
    object N4: TMenuItem
      Action = acShowFoto
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object N7: TMenuItem
      Action = acExit
    end
  end
  object UpdateDemandM: TUpdateSQL
    ModifySQL.Strings = (
      'update DemandM'
      'set'
      '  NaklNo = :NaklNo,'
      '  Nom = :Nom,'
      '  PostNo = :PostNo,'
      '  DateNakl = :DateNakl,'
      '  SkladNo = :SkladNo,'
      '  Summa = :Summa,'
      '  SummaBreak = :SummaBreak,'
      '  SummaTara = :SummaTara,'
      '  Buh = :Buh,'
      '  UserNo = :UserNo,'
      '  ServiceNo = :ServiceNo,'
      '  TipTara = :TipTara,'
      '  DateInsert = :DateInsert,'
      '  DateNeedOplat = :DateNeedOplat,'
      '  ContractNo = :ContractNo,'
      '  SummaIn = :SummaIn,'
      '  DateTimeBegin = :DateTimeBegin,'
      '  DateTimeEnd = :DateTimeEnd,'
      '  DateTimeFact = :DateTimeFact,'
      '  Locked = :Locked,'
      '  UserNoLocked = :UserNoLocked'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into DemandM'
      
        '  (NaklNo, Nom, PostNo, DateNakl, SkladNo, Summa, SummaBreak, Su' +
        'mmaTara, '
      
        '   Buh, UserNo, ServiceNo, TipTara, DateInsert, DateNeedOplat, C' +
        'ontractNo, '
      
        '   SummaIn, DateTimeBegin, DateTimeEnd, DateTimeFact, Locked, Us' +
        'erNoLocked)'
      'values'
      
        '  (:NaklNo, :Nom, :PostNo, :DateNakl, :SkladNo, :Summa, :SummaBr' +
        'eak, '
      ':SummaTara, '
      
        '   :Buh, :UserNo, :ServiceNo, :TipTara, :DateInsert, :DateNeedOp' +
        'lat, :ContractNo, '
      
        '   :SummaIn, :DateTimeBegin, :DateTimeEnd, :DateTimeFact, :Locke' +
        'd, '
      ':UserNoLocked)')
    DeleteSQL.Strings = (
      'delete from DemandM'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 144
    Top = 58
  end
  object quTipNakl: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipNo,TipName'
      'from TipNakl'
      'order by TipNo')
    Left = 580
    Top = 105
    object quTipNaklTipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'BASE.TipNakl.TipNo'
    end
    object quTipNaklTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 736
    Top = 106
  end
  object quDemandProblem: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name, DemandM.Nom, DemandM.DateNakl,'
      '       DemandM.DateTimeBegin, DemandM.DateTimeFact,'
      '       DemandM.DateTimeEnd,'
      '       ISNULL(Sum(DemandD.Kol),0) K,'
      
        '       ISNULL(Sum(DemandD.KolBreak),0) KBreak, ISNULL(DemandM.Su' +
        'mmaBreak,0) SBreak,'
      '       ISNULL(DemandM.SummaIn,0) SIn,'
      
        '       ISNULL(DemandM.Summa,0) S, ISNULL(Sum(DemandD.KolIn),0) K' +
        'In,'
      '       ISNULL(SUM(case'
      '          when (DemandD.Kol-DemandD.KolIn) > 0'
      '          then  (DemandD.Kol-DemandD.KolIn)'
      '          else 0'
      '       end),0) KolAdd,'
      '       ISNULL(SUM(case'
      '          when (DemandD.KolIn-DemandD.Kol) > 0'
      '          then  (DemandD.KolIn-DemandD.Kol)'
      '          else 0'
      '       end),0) KolSub,'
      '       ISNULL(SUM(case'
      '          when (DemandD.KolIn-DemandD.Kol) > 0'
      '          then  (Price*(DemandD.KolIn-DemandD.Kol))'
      '          else 0'
      '       end),0) SSub,'
      '       ISNULL(SUM(case'
      '          when (DemandD.Kol-DemandD.KolIn) > 0'
      '          then  (Price*(DemandD.Kol-DemandD.KolIn))'
      '          else 0'
      '       end),0) SAdd'
      'FROM DemandM, DemandD,Post'
      'WHERE (DemandM.PostNo=Post.PostNo) and'
      '       (DemandM.NaklNo = DemandD.NaklNo) and'
      '      ((DemandD.KolIn <> DemandD.Kol) OR (DemandD.KolBreak>0) OR'
      '        (DemandM.DateTimeBegin > DemandM.DateTimeFact) OR'
      '        (DemandM.DateTimeEnd < DemandM.DateTimeFact))  and'
      '       (DemandM.DateNakl >= :BeginDate) and'
      '       (DemandM.DateNakl <= :EndDate) and'
      '      %_where'
      
        'GROUP BY Post.Name, DemandM.Nom, DemandM.DateNakl, DemandM.Summa' +
        'Break,DemandM.SummaIn ,DemandM.Summa,'
      
        '         DemandM.DateTimeBegin, DemandM.DateTimeFact, DemandM.Da' +
        'teTimeEnd'
      'ORDER BY Post.Name, DemandM.DateNakl'
      ''
      ''
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 488
    Top = 106
    ParamData = <
      item
        DataType = ftDate
        Name = 'BeginDate'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'EndDate'
        ParamType = ptInput
      end>
    object quDemandProblemName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quDemandProblemNom: TIntegerField
      FieldName = 'Nom'
    end
    object quDemandProblemDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quDemandProblemKBreak: TBCDField
      FieldName = 'KBreak'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object quDemandProblemSBreak: TBCDField
      FieldName = 'SBreak'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object quDemandProblemSIn: TBCDField
      FieldName = 'SIn'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object quDemandProblemS: TBCDField
      FieldName = 'S'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object quDemandProblemKolAdd: TBCDField
      FieldName = 'KolAdd'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object quDemandProblemKolSub: TBCDField
      FieldName = 'KolSub'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object quDemandProblemK: TBCDField
      FieldName = 'K'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object quDemandProblemKIn: TBCDField
      FieldName = 'KIn'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object quDemandProblemSSub: TBCDField
      FieldName = 'SSub'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
    object quDemandProblemDateTimeBegin: TDateTimeField
      FieldName = 'DateTimeBegin'
    end
    object quDemandProblemDateTimeFact: TDateTimeField
      FieldName = 'DateTimeFact'
    end
    object quDemandProblemDateTimeEnd: TDateTimeField
      FieldName = 'DateTimeEnd'
    end
    object quDemandProblemSAdd: TBCDField
      FieldName = 'SAdd'
      Precision = 32
      Size = 9
    end
  end
  object dsDemandProblem: TDataSource
    DataSet = quDemandProblem
    Left = 488
    Top = 154
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521555347200000000
    ReportOptions.LastChange = 38735.650016666700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 144
    Top = 298
    Datasets = <
      item
        DataSet = frxDBDemandProblem
        DataSetName = 'frxDBDemandProblem'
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
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Top = 11.338590000000000000
          Width = 714.331170000000000000
          Height = 41.574830000000000000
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
        Height = 37.795300000000000000
        Top = 109.606370000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Width = 45.354360000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 45.354360000000000000
          Width = 56.692950000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 102.047310000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029#1056#1105#1057#1026#1057#1107#1056#181#1056#1112#1057#8249#1056#8470' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 102.047310000000000000
          Top = 18.897650000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1057#8225#1056#176#1056#187#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 185.196970000000000000
          Top = 18.897650000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#1108#1056#1109#1056#1029#1057#8225#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 268.346630000000000000
          Width = 90.708720000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#176#1057#1039' '#1056#1169#1056#176#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 359.055350000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 359.055350000000000000
          Top = 18.897650000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 423.307360000000000000
          Top = 18.897650000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 480.000310000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 480.000310000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 540.472790000000000000
          Top = 18.897650000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 597.165740000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 597.165740000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
          Left = 657.638220000000000000
          Top = 18.897650000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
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
        Height = 22.677180000000000000
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDemandProblem."Name"'
        object Memo17: TfrxMemoView
          Top = 3.779530000000000000
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBDemandProblem."Name"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 253.228510000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDemandProblem
        DataSetName = 'frxDBDemandProblem'
        RowCount = 0
        object Memo18: TfrxMemoView
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandProblem."Nom"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 45.354360000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandProblem."DateNakl"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 102.047310000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandProblem."DateTimeBegin"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 185.196970000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandProblem."DateTimeEnd"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 268.346630000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDemandProblem."DateTimeFact"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 359.055350000000000000
          Width = 64.252010000000000000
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
            '[frxDBDemandProblem."KBreak"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 423.307360000000000000
          Width = 56.692950000000000000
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
            '[frxDBDemandProblem."SBreak"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 480.000310000000000000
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
            '[frxDBDemandProblem."KolSub"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 540.472790000000000000
          Width = 56.692950000000000000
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
            '[frxDBDemandProblem."SSub"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 597.165740000000000000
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
            '[frxDBDemandProblem."KolAdd"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 657.638220000000000000
          Width = 56.692950000000000000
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
            '[frxDBDemandProblem."SAdd"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 294.803340000000000000
        Width = 718.110700000000000000
        object Memo38: TfrxMemoView
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108#1057#1107':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 359.055350000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."KBreak">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 423.307360000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."SBreak">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 480.000310000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."KolSub">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 540.472790000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."SSub">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 597.165740000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."KolAdd">,MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 657.638220000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."SAdd">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 374.173470000000000000
        Width = 718.110700000000000000
        object Memo45: TfrxMemoView
          Width = 359.055350000000000000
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
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 359.055350000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."KBreak">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 423.307360000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."SBreak">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 480.000310000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."KolSub">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 540.472790000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."SSub">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 597.165740000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."KolAdd">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 657.638220000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDemandProblem."SAdd">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDemandProblem: TfrxDBDataset
    UserName = 'frxDBDemandProblem'
    CloseDataSource = False
    DataSource = dsDemandProblem
    Left = 488
    Top = 210
  end
  object quUserInsert: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from users')
    Left = 656
    Top = 106
    object quUserInsertUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.users.UserNo'
    end
    object quUserInsertUserName: TStringField
      FieldName = 'UserName'
      Origin = 'BASE.users.UserName'
      FixedChar = True
    end
    object quUserInsertCodeAccess: TSmallintField
      FieldName = 'CodeAccess'
      Origin = 'BASE.users.CodeAccess'
    end
    object quUserInsertPassword: TStringField
      FieldName = 'Password'
      Origin = 'BASE.users.Password'
      FixedChar = True
      Size = 8
    end
    object quUserInsertPassword2: TStringField
      FieldName = 'Password2'
      Origin = 'BASE.users.Password2'
      FixedChar = True
      Size = 8
    end
    object quUserInsertColorLocked: TIntegerField
      FieldName = 'ColorLocked'
      Origin = 'BASE.users.ColorLocked'
    end
    object quUserInsertFIO: TStringField
      FieldName = 'FIO'
      Origin = 'BASE.users.FIO'
      FixedChar = True
      Size = 30
    end
    object quUserInsertNotWork: TBooleanField
      FieldName = 'NotWork'
      Origin = 'BASE.users.NotWork'
    end
    object quUserInsertDateNotWork: TDateTimeField
      FieldName = 'DateNotWork'
      Origin = 'BASE.users.DateNotWork'
    end
    object quUserInsertEnableEditPost: TBooleanField
      FieldName = 'EnableEditPost'
      Origin = 'BASE.users.EnableEditPost'
    end
    object quUserInsertEnableEditCode: TBooleanField
      FieldName = 'EnableEditCode'
      Origin = 'BASE.users.EnableEditCode'
    end
    object quUserInsertEnableOpenDay: TBooleanField
      FieldName = 'EnableOpenDay'
      Origin = 'BASE.users.EnableOpenDay'
    end
    object quUserInsertEnableCloseDay: TBooleanField
      FieldName = 'EnableCloseDay'
      Origin = 'BASE.users.EnableCloseDay'
    end
    object quUserInsertEnableNewDay: TBooleanField
      FieldName = 'EnableNewDay'
      Origin = 'BASE.users.EnableNewDay'
    end
    object quUserInsertGroupNo: TSmallintField
      FieldName = 'GroupNo'
      Origin = 'BASE.users.GroupNo'
    end
    object quUserInsertEnableUnlock: TBooleanField
      FieldName = 'EnableUnlock'
      Origin = 'BASE.users.EnableUnlock'
    end
    object quUserInsertEnableChangePrice: TBooleanField
      FieldName = 'EnableChangePrice'
      Origin = 'BASE.users.EnableChangePrice'
    end
    object quUserInsertEnableNaklRForDebtor: TBooleanField
      FieldName = 'EnableNaklRForDebtor'
      Origin = 'BASE.users.EnableNaklRForDebtor'
    end
    object quUserInsertEnableDiscount: TBooleanField
      FieldName = 'EnableDiscount'
      Origin = 'BASE.users.EnableDiscount'
    end
  end
  object quDemandTovarProblem: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name, DemandM.Nom, DemandM.DateNakl,'
      '       DemandM.DateTimeBegin, DemandM.DateTimeFact,'
      '       DemandM.DateTimeEnd, DemandM.PostNo, DemandM.NaklNo,'
      '       ISNULL(DemandD.Kol,0) K,'
      
        '       ISNULL(DemandD.KolBreak,0) KBreak, ISNULL(DemandM.SummaBr' +
        'eak,0) SBreak,'
      '       ISNULL(DemandM.SummaIn,0) SIn,'
      '       ISNULL(DemandM.Summa,0) S, ISNULL(DemandD.KolIn,0) KIn,'
      '       (case'
      '          when DemandD.Kol-DemandD.KolIn > 0'
      '          then  DemandD.Kol-DemandD.KolIn'
      '          else 0'
      '       end) KolAdd,'
      '       (case'
      '          when DemandD.KolIn-DemandD.Kol > 0'
      '          then  DemandD.KolIn-DemandD.Kol'
      '          else 0'
      '       end) KolSub,'
      '       (case'
      '          when (DemandD.KolIn-DemandD.Kol) > 0'
      '          then  (Price*(DemandD.KolIn-DemandD.Kol))'
      '          else 0'
      '       end) SSub,'
      '       (case'
      '          when (DemandD.Kol-DemandD.KolIn) > 0'
      '          then  (Price*(DemandD.Kol-DemandD.KolIn))'
      '          else 0'
      '       end) SAdd, Tovar.NameTovar'
      'FROM DemandM, DemandD,Post, Tovar'
      'WHERE (DemandM.PostNo         = Post.PostNo)                and'
      '      (DemandM.NaklNo         = DemandD.NaklNo)             and'
      '      ((DemandD.KolIn        <> DemandD.Kol)          OR'
      '       (DemandD.KolBreak      > 0))                         and '
      '       (DemandM.DateNakl     >= :BeginDate)                 and'
      '       (DemandM.DateNakl     <= :EndDate)                   and'
      '       (DemandD.TovarNo       = Tovar.TovarNo)              and'
      '      %_where'
      'ORDER BY Post.Name, DemandM.DateNakl, Tovar.NameTovar'
      ''
      ''
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 336
    Top = 106
    ParamData = <
      item
        DataType = ftDate
        Name = 'BeginDate'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'EndDate'
        ParamType = ptInput
      end>
    object StringField1: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object IntegerField1: TIntegerField
      FieldName = 'Nom'
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DateNakl'
    end
    object BCDField1: TBCDField
      FieldName = 'KBreak'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object BCDField2: TBCDField
      FieldName = 'SBreak'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object BCDField3: TBCDField
      FieldName = 'SIn'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object BCDField4: TBCDField
      FieldName = 'S'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object BCDField5: TBCDField
      FieldName = 'KolAdd'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object BCDField6: TBCDField
      FieldName = 'KolSub'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object BCDField7: TBCDField
      FieldName = 'K'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object BCDField8: TBCDField
      FieldName = 'KIn'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object BCDField9: TBCDField
      FieldName = 'SSub'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DateTimeBegin'
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'DateTimeFact'
    end
    object DateTimeField4: TDateTimeField
      FieldName = 'DateTimeEnd'
    end
    object BCDField10: TBCDField
      FieldName = 'SAdd'
      Precision = 32
      Size = 9
    end
    object quDemandTovarProblemNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quDemandTovarProblemPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quDemandTovarProblemNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
  end
  object frxDBDemandTovarProblem: TfrxDBDataset
    UserName = 'frxDBDemandTovarProblem'
    CloseDataSource = False
    DataSource = dsDemandTovarProblem
    Left = 336
    Top = 202
  end
  object dsDemandTovarProblem: TDataSource
    DataSet = quDemandTovarProblem
    Left = 336
    Top = 154
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'xml'
    Filter = 'XML '#1092#1072#1081#1083#1099'|*.xml|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 320
    Top = 376
  end
  object quLoadDemand: TADOQuery
    Connection = dmDataModule.ADOConnection
    Parameters = <>
    Left = 424
    Top = 378
  end
  object quContract: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ContractNo, DateContract'
      'from Contracts'
      'where PostNo = :PostNo AND'
      '     TipContract = 1 '
      'ORDER BY DateContract DESC')
    Left = 520
    Top = 384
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
  object quInsertDemandD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'INSERT INTO DemandD(NaklNo, PrihNo, TovarNo, Kol, KolBreak, Pric' +
        'e, KolIn)'
      'VALUES(:NaklNo, :PrihNo, :TovarNo, :Kol, 0, :Price, :Kol)')
    Left = 616
    Top = 384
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
  object quTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TovarNo'
      'from Tovar '
      'where TovarNo = :TovarNo')
    Left = 704
    Top = 386
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end>
  end
end
