object fmNaklMTara: TfmNaklMTara
  Left = 73
  Top = 211
  Width = 827
  Height = 476
  Caption = #1042#1085#1091#1090#1088#1077#1085#1085#1080#1077' '#1090#1072#1088#1085#1099#1077' '#1085#1072#1082#1083#1072#1076#1085#1099#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 819
    Height = 415
    Align = alClient
    DataSource = dsNaklMTara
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
        FieldName = 'NameOtdelOut'
        Title.Caption = #1054#1090#1087#1088#1072#1074#1080#1090#1077#1083#1100
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameOtdelIn'
        Title.Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Spravka'
        Title.Caption = #1054#1089#1085#1086#1074#1072#1085#1080#1077
        Width = 450
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 819
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 815
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 802
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acPrintListNakl
        DropdownMenu = PopupMenu1
        Style = tbsDropDown
      end
      object ToolButton1: TToolButton
        Left = 40
        Top = 0
        Action = acExit
      end
    end
  end
  object quNaklMTara: TRxQuery
    CachedUpdates = True
    BeforePost = quNaklMTaraBeforePost
    BeforeDelete = quNaklMTaraBeforeDelete
    OnNewRecord = quNaklMTaraNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklNo,Nom,Summa,DateNakl,OtdelNoIn,OtdelNoOut,Spravka'
      'from NaklMTara'
      'where %_where'
      'order by %_order'
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateNaklMTara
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
        Value = 'DateNakl'
      end>
    Left = 152
    Top = 64
    object quNaklMTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklMTara.NaklNo'
    end
    object quNaklMTaraNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklMTara.Nom'
    end
    object quNaklMTaraSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklMTara.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklMTaraDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklMTara.DateNakl'
      OnChange = quNaklMTaraDateNaklChange
      EditMask = '!99/99/0099;1;_'
    end
    object quNaklMTaraOtdelNoIn: TSmallintField
      FieldName = 'OtdelNoIn'
      Origin = 'BASE.NaklMTara.OtdelNoIn'
    end
    object quNaklMTaraOtdelNoOut: TSmallintField
      FieldName = 'OtdelNoOut'
      Origin = 'BASE.NaklMTara.OtdelNoOut'
    end
    object quNaklMTaraNameOtdelIn: TStringField
      FieldKind = fkLookup
      FieldName = 'NameOtdelIn'
      LookupDataSet = dmDataModule.quSkladsTara
      LookupKeyFields = 'OtdelNo'
      LookupResultField = 'NameOtdel'
      KeyFields = 'OtdelNoIn'
      Lookup = True
    end
    object quNaklMTaraNameOtdelOut: TStringField
      FieldKind = fkLookup
      FieldName = 'NameOtdelOut'
      LookupDataSet = dmDataModule.quSkladsTara
      LookupKeyFields = 'OtdelNo'
      LookupResultField = 'NameOtdel'
      KeyFields = 'OtdelNoOut'
      Lookup = True
    end
    object quNaklMTaraSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.NaklMTara.Spravka'
      FixedChar = True
      Size = 100
    end
  end
  object dsNaklMTara: TDataSource
    DataSet = quNaklMTara
    Left = 152
    Top = 128
  end
  object UpdateNaklMTara: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklMTara'
      'set'
      '  NaklNo = :NaklNo,'
      '  Nom = :Nom,'
      '  Summa = :Summa,'
      '  DateNakl = :DateNakl,'
      '  OtdelNoIn = :OtdelNoIn,'
      '  OtdelNoOut = :OtdelNoOut,'
      '  Spravka = :Spravka'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklMTara'
      '  (NaklNo, Nom, Summa, DateNakl, OtdelNoIn, OtdelNoOut, Spravka)'
      'values'
      
        '  (:NaklNo, :Nom, :Summa, :DateNakl, :OtdelNoIn, :OtdelNoOut, :S' +
        'pravka)')
    DeleteSQL.Strings = (
      'delete from NaklMTara'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 152
    Top = 184
  end
  object quMovesTara: TRxQuery
    CachedUpdates = True
    BeforePost = quMovesTaraBeforePost
    AfterPost = quMovesTaraAfterPost
    BeforeDelete = quMovesTaraBeforeDelete
    AfterDelete = quMovesTaraAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select MovesTara.NaklNo,MovesTara.MoveNo,MovesTara.TaraNo,MovesT' +
        'ara.Kol,'
      '       MovesTara.Price,Tara.NameTara'
      'from MovesTara join Tara on (Tara.TaraNo=MovesTara.TaraNo)'
      'where NaklNo=:NaklNo'
      ' ')
    UpdateObject = UpdateMovesTara
    Macros = <>
    Left = 344
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
        Value = 1
      end>
    object quMovesTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.MovesTara.NaklNo'
    end
    object quMovesTaraMoveNo: TSmallintField
      FieldName = 'MoveNo'
      Origin = 'BASE.MovesTara.MoveNo'
    end
    object quMovesTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.MovesTara.TaraNo'
    end
    object quMovesTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.MovesTara.Kol'
      Precision = 18
      Size = 3
    end
    object quMovesTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.MovesTara.Price'
      Precision = 18
      Size = 6
    end
    object quMovesTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object dsMove: TDataSource
    DataSet = quMovesTara
    Left = 344
    Top = 152
  end
  object UpdateMovesTara: TUpdateSQL
    ModifySQL.Strings = (
      'update MovesTara'
      'set'
      '  NaklNo = :NaklNo,'
      '  MoveNo = :MoveNo,'
      '  TaraNo = :TaraNo,'
      '  Kol = :Kol,'
      '  Price = :Price'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  MoveNo = :OLD_MoveNo')
    InsertSQL.Strings = (
      'insert into MovesTara'
      '  (NaklNo, MoveNo, TaraNo, Kol, Price)'
      'values'
      '  (:NaklNo, :MoveNo, :TaraNo, :Kol, :Price)')
    DeleteSQL.Strings = (
      'delete from MovesTara'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  MoveNo = :OLD_MoveNo')
    Left = 344
    Top = 216
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 424
    Top = 96
  end
  object frxDBNaklMTara: TfrxDBDataset
    UserName = 'frxDBNaklMTara'
    OnCheckEOF = frxDBNaklMTaraCheckEOF
    OnFirst = frxDBNaklMTaraFirst
    OnNext = frxDBNaklMTaraNext
    CloseDataSource = False
    DataSet = quNaklMTara
    Left = 144
    Top = 256
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.514136550900000000
    ReportOptions.LastChange = 38743.736519988420000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 144
    Top = 320
    Datasets = <
      item
        DataSet = frxDBNaklMTara
        DataSetName = 'frxDBNaklMTara'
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
      VGuides.Strings = (
        '480,00031')
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 15.118120000000000000
          Top = 3.779530000000001000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114#1056#181#1056#182#1057#1027#1056#1108#1056#187#1056#176#1056#1169#1057#1027#1056#1108#1056#1105#1056#181' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#181' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Top = 3.779529999999994000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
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
        end
        object Memo3: TfrxMemoView
          Left = 71.811070000000000000
          Top = 3.779529999999994000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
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
        end
        object Memo4: TfrxMemoView
          Left = 124.724490000000000000
          Top = 3.779529999999994000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1111#1057#1026#1056#176#1056#1030#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 260.787570000000000000
          Top = 3.779529999999994000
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
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 377.953000000000000000
          Top = 3.779529999999994000
          Width = 102.047310000000000000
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
        object Memo7: TfrxMemoView
          Left = 480.000310000000000000
          Top = 3.779529999999994000
          Width = 238.110390000000200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 718.110700000000000000
        DataSet = frxDBNaklMTara
        DataSetName = 'frxDBNaklMTara'
        RowCount = 0
        Stretched = True
        object Memo8: TfrxMemoView
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."DateNakl"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 71.811070000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."Nom"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 124.724490000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."NameOtdelOut"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 260.787570000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."NameOtdelIn"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 377.953000000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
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
            '[frxDBNaklMTara."Summa"] ')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 480.000310000000000000
          Width = 238.110390000000200000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."Spravka"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        object Memo14: TfrxMemoView
          Width = 377.953000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 377.953000000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa] ')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 480.000310000000000000
          Top = 0.000000000000028422
          Width = 238.110390000000200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 616
    Top = 152
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrintListNakl: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
      ImageIndex = 0
      OnExecute = acPrintListNaklExecute
    end
    object acPrintListTara: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1090#1072#1088#1099
      OnExecute = acPrintListTaraExecute
    end
  end
  object quPrintTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tara.NameTara,'
      '       SUM(MovesTara.Kol) Kol,'
      '       SUM(MovesTara.Kol*MovesTara.Price) Summa'
      'from MovesTara,Tara'
      'where MovesTara.NaklNo in %nakls and'
      '      MovesTara.TaraNo=Tara.TaraNo'
      'group by Tara.NameTara'
      'order by Tara.NameTara')
    Macros = <
      item
        DataType = ftString
        Name = 'nakls'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 584
    Top = 272
    object quPrintTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quPrintTaraKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrintTaraSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 288
    Top = 144
    object N1: TMenuItem
      Action = acPrintListNakl
    end
    object N2: TMenuItem
      Action = acPrintListTara
    end
  end
  object frxDBPrintTara: TfrxDBDataset
    UserName = 'frxDBPrintTara'
    CloseDataSource = False
    DataSet = quPrintTara
    Left = 584
    Top = 384
  end
  object dsPrintTara: TDataSource
    DataSet = quPrintTara
    Left = 584
    Top = 336
  end
end
