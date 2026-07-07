object fmNaklM: TfmNaklM
  Left = 138
  Top = 193
  Width = 646
  Height = 495
  Caption = #1042#1085#1091#1090#1088#1077#1085#1085#1080#1077' '#1085#1072#1082#1083#1072#1076#1085#1099#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 41
    Width = 638
    Height = 421
    Align = alClient
    DataSource = dsNaklM
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = #1050#1086#1076
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #8470
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameSender'
        Title.Caption = #1054#1090#1087#1088#1072#1074#1080#1090#1077#1083#1100
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameReceiver'
        Title.Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOut'
        Title.Caption = #1057#1091#1084#1084#1072' '#1087#1088#1086#1076'.'
        Width = 90
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 638
    Height = 41
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 634
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 621
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Caption = 'ToolButton1'
        DropdownMenu = PopupMenuPrint
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton2: TToolButton
        Left = 40
        Top = 0
        Action = acExit
        AutoSize = True
      end
    end
  end
  object quNaklM: TRxQuery
    CachedUpdates = True
    BeforePost = quNaklMBeforePost
    BeforeDelete = quNaklMBeforeDelete
    OnNewRecord = quNaklMNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklNo,Nom,SummaOut,DateNakl,SkladNoReceiver,SkladNoSende' +
        'r,'
      '       s1.SkladName NameReceiver,s2.SkladName NameSender,'
      '       NaklM.Spravka,NaklM.Locked'
      'from NaklM,Sklads s1,Sklads s2'
      'where (NaklM.SkladNoReceiver=s1.SkladNo)  and'
      '      (NaklM.SkladNoSender=s2.SkladNo) and'
      '      %_where'
      'order by %_order'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'DateNakl,NaklNo'
      end>
    Left = 152
    Top = 64
    object quNaklMNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklM.NaklNo'
    end
    object quNaklMNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklM.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklMSummaOut: TBCDField
      FieldName = 'SummaOut'
      Origin = 'BASE.NaklM.SummaOut'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklMDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklM.DateNakl'
      OnChange = quNaklMDateNaklChange
      EditMask = '!99/99/0099;1;_'
    end
    object quNaklMSkladNoReceiver: TSmallintField
      FieldName = 'SkladNoReceiver'
      Origin = 'BASE.NaklM.SkladNoReceiver'
    end
    object quNaklMSkladNoSender: TSmallintField
      FieldName = 'SkladNoSender'
      Origin = 'BASE.NaklM.SkladNoSender'
    end
    object quNaklMNameReceiver: TStringField
      FieldName = 'NameReceiver'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quNaklMNameSender: TStringField
      FieldName = 'NameSender'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quNaklMNameReciverLC: TStringField
      FieldKind = fkLookup
      FieldName = 'NameReciverLC'
      LookupDataSet = quSklads
      LookupKeyFields = 'SkladNo'
      LookupResultField = 'SkladName'
      KeyFields = 'SkladNoReceiver'
      Lookup = True
    end
    object quNaklMNameSenderLC: TStringField
      FieldKind = fkLookup
      FieldName = 'NameSenderLC'
      LookupDataSet = quSklads
      LookupKeyFields = 'SkladNo'
      LookupResultField = 'SkladName'
      KeyFields = 'SkladNoSender'
      Lookup = True
    end
    object quNaklMSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.NaklM.Spravka'
      FixedChar = True
      Size = 100
    end
    object quNaklMLocked: TBooleanField
      FieldName = 'Locked'
      Origin = 'BASE.NaklM.Locked'
    end
  end
  object dsNaklM: TDataSource
    DataSet = quNaklM
    Left = 152
    Top = 128
  end
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklM'
      'set'
      '  NaklNo = :NaklNo,'
      '  Nom = :Nom,'
      '  DateNakl = :DateNakl,'
      '  SkladNoReceiver = :SkladNoReceiver,'
      '  SkladNoSender = :SkladNoSender,'
      '  Spravka = :Spravka,'
      '  Locked = :Locked'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklM'
      
        '  (NaklNo, Nom, DateNakl, SkladNoReceiver, SkladNoSender, Spravk' +
        'a, Locked)'
      'values'
      
        '  (:NaklNo, :Nom, :DateNakl, :SkladNoReceiver, :SkladNoSender, :' +
        'Spravka, '
      '   :Locked)')
    DeleteSQL.Strings = (
      'delete from NaklM'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 152
    Top = 184
  end
  object quMoves: TRxQuery
    CachedUpdates = True
    BeforePost = quMovesBeforePost
    AfterPost = quMovesAfterPost
    BeforeDelete = quMovesBeforeDelete
    AfterDelete = quMovesAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Moves.NaklNo,Moves.MoveNo,Moves.TovarNo,Moves.Kol,'
      '       Moves.PriceOut,'
      '       Tovar.NameTovar,Moves.PriceIn,Moves.PartyNo'
      'from Moves join Tovar on (Tovar.TovarNo=Moves.TovarNo)'
      'where NaklNo=:NaklNo'
      'order by %_order '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL2
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'MoveNo'
      end>
    Left = 352
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end>
    object quMovesNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quMovesMoveNo: TSmallintField
      FieldName = 'MoveNo'
    end
    object quMovesTovarNo: TIntegerField
      FieldName = 'TovarNo'
    end
    object quMovesNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'Tovar.NameTovar'
      Size = 30
    end
    object quMovesKol: TBCDField
      FieldName = 'Kol'
      Origin = 'Moves.Kol'
      DisplayFormat = '0.00#'
      Size = 3
    end
    object quMovesPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Moves.PriceOut'
      Precision = 18
      Size = 6
    end
    object quMovesPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'BASE.Moves.PriceIn'
      Precision = 18
    end
    object quMovesPartyNo: TStringField
      FieldName = 'PartyNo'
      Origin = 'BASE.Moves.PartyNo'
      FixedChar = True
    end
  end
  object dsMove: TDataSource
    DataSet = quMoves
    Left = 352
    Top = 152
  end
  object UpdateSQL2: TUpdateSQL
    ModifySQL.Strings = (
      'update Moves'
      'set'
      '  NaklNo = :NaklNo,'
      '  MoveNo = :MoveNo,'
      '  TovarNo = :TovarNo,'
      '  Kol = :Kol,'
      '  PriceOut = :PriceOut,'
      '  PriceIn = :PriceIn,'
      '  PartyNo = :PartyNo'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  MoveNo = :OLD_MoveNo')
    InsertSQL.Strings = (
      'insert into Moves'
      '  (NaklNo, MoveNo, TovarNo, Kol, PriceOut, PriceIn, PartyNo)'
      'values'
      
        '  (:NaklNo, :MoveNo, :TovarNo, :Kol, :PriceOut, :PriceIn, :Party' +
        'No)')
    DeleteSQL.Strings = (
      'delete from Moves'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  MoveNo = :OLD_MoveNo')
    Left = 352
    Top = 216
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 424
    Top = 96
  end
  object quSklads: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SkladNo,SkladName,Priority'
      'from Sklads'
      'where %_where'
      'order by SkladNo'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 256
    Top = 160
    object quSkladsSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.Sklads.SkladNo'
    end
    object quSkladsSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quSkladsPriority: TSmallintField
      FieldName = 'Priority'
      Origin = 'BASE.Sklads.Priority'
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 480
    Top = 152
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrintList: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintListExecute
    end
    object acPrintTovar: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1090#1086#1074#1072#1088#1072
      ImageIndex = 0
      ShortCut = 16468
      OnExecute = acPrintTovarExecute
    end
  end
  object PopupMenuPrint: TPopupMenu
    Left = 264
    Top = 104
    object acPrintList1: TMenuItem
      Action = acPrintList
    end
    object acPrintTovar1: TMenuItem
      Action = acPrintTovar
    end
  end
  object frxDBNaklM: TfrxDBDataset
    UserName = 'frxDBNaklM'
    OnCheckEOF = frxDBNaklMCheckEOF
    OnFirst = frxDBNaklMFirst
    OnNext = frxDBNaklMNext
    CloseDataSource = False
    DataSource = dsNaklM
    Left = 152
    Top = 240
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38730.714326331000000000
    ReportOptions.LastChange = 38743.498068287040000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 152
    Top = 304
    Datasets = <
      item
        DataSet = frxDBPrintTovar
        DataSetName = 'frxDBPrintTovar'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 22.677180000000000000
          Top = 3.779530000000001000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114#1056#181#1056#182#1057#1027#1056#1108#1056#187#1056#176#1056#1169#1057#1027#1056#1108#1056#1105#1056#181' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#181' ')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        DataSet = frxDBPrintTovar
        DataSetName = 'frxDBPrintTovar'
        RowCount = 0
        object Memo10: TfrxMemoView
          Left = 3.779530000000000000
          Width = 294.803340000000200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrintTovar."NameTovar"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 298.582870000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrintTovar."Kol"] ')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 389.291590000000000000
          Width = 94.488250000000000000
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
            '[frxDBPrintTovar."Summa"] ')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 3.779530000000000000
          Width = 294.803340000000200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 298.582870000000000000
          Width = 90.708720000000000000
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
        end
        object Memo6: TfrxMemoView
          Left = 389.291590000000000000
          Width = 94.488250000000000000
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
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 718.110700000000000000
        object Memo14: TfrxMemoView
          Left = 3.779530000000000000
          Top = -0.000000000000028422
          Width = 294.803340000000200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 298.582870000000000000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBPrintTovar."Kol">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          Left = 389.291590000000000000
          Width = 94.488250000000000000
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
            '[SUM(<frxDBPrintTovar."Summa">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object quPrintTovar: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tovar.NameTovar,'
      '       SUM(Moves.Kol) Kol,'
      '       SUM(Moves.Kol*Moves.PriceOut) Summa'
      'from Moves,Tovar'
      'where Moves.NaklNo in %nakls and'
      '      Moves.TovarNo=Tovar.TovarNo'
      'group by Tovar.NameTovar'
      'order by Tovar.NameTovar')
    Macros = <
      item
        DataType = ftString
        Name = 'nakls'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 416
    Top = 184
    object quPrintTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrintTovarSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quPrintTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
  end
  object dsPrintTovar: TDataSource
    DataSet = quPrintTovar
    Left = 416
    Top = 232
  end
  object frxDBPrintTovar: TfrxDBDataset
    UserName = 'frxDBPrintTovar'
    CloseDataSource = False
    DataSource = dsPrintTovar
    Left = 416
    Top = 296
  end
end
