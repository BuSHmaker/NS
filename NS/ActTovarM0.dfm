object fmActTovar: TfmActTovar
  Left = 178
  Top = 215
  Width = 639
  Height = 551
  Caption = 'fmActTovar'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 631
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 627
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 614
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Caption = 'ToolButton2'
        DropdownMenu = PopupMenu2
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton1: TToolButton
        Left = 40
        Top = 0
        Action = acExit
      end
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 631
    Height = 490
    Align = alClient
    DataSource = dsActTovarM
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = acEditExecute
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ActNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateAct'
        Title.Caption = #1044#1072#1090#1072
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #8470
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OtdelName'
        Title.Caption = #1057#1082#1083#1072#1076
        Width = 154
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaIn'
        Title.Caption = #1057#1091#1084#1084#1072' '#1074#1093'.'
        Width = 90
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
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 136
    Top = 128
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 46
      OnExecute = acDelExecute
      OnUpdate = acDelUpdate
    end
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 45
      OnExecute = acAddExecute
    end
    object acEdit: TAction
      Caption = 'acEdit'
      OnExecute = acEditExecute
    end
    object acExitOK: TAction
      Caption = 'OK'
      OnExecute = acExitOKExecute
    end
    object acPrintList: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1072#1082#1090#1086#1074
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintListExecute
    end
    object acPrintTara: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1090#1072#1088#1099
      ImageIndex = 0
      ShortCut = 16468
      OnExecute = acPrintTaraExecute
    end
    object acPrintTovar: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1090#1086#1074#1072#1088#1072
      ImageIndex = 0
      ShortCut = 16469
      OnExecute = acPrintTovarExecute
    end
  end
  object quActTovarM: TRxQuery
    CachedUpdates = True
    AfterEdit = quActTovarMAfterEdit
    BeforePost = quActTovarMBeforePost
    BeforeDelete = quActTovarMBeforeDelete
    OnNewRecord = quActTovarMNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select ActTovarM.ActNo,ActTovarM.DateAct,ActTovarM.Tip,ActTovarM' +
        '.Nom,'
      '       ActTovarM.OtdelNo,ActTovarM.SummaIn,ActTovarM.SummaOut,'
      
        '       ActTovarM.Spravka,ActTovarM.IsAuto,Sklads.SkladName Otdel' +
        'Name,'
      '       ActTovarM.TaraOtdelNo, ActTovarM.UserNo'
      'from ActTovarM,Sklads'
      'where Tip=:Tip and'
      '      ActTovarM.OtdelNo=Sklads.SkladNo and'
      '      %_where'
      'order by %_OrderBy'
      ' '
      ' '
      ' ')
    UpdateObject = UpdateActTovarM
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
        Value = 'ActTovarM.DateAct'
      end>
    Left = 256
    Top = 112
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'Tip'
        ParamType = ptInput
      end>
    object quActTovarMActNo: TIntegerField
      FieldName = 'ActNo'
      Origin = 'ActTovarM.ActNo'
    end
    object quActTovarMDateAct: TDateTimeField
      FieldName = 'DateAct'
      Origin = 'ActTovarM.DateAct'
      OnChange = quActTovarMDateActChange
      EditMask = '!99/99/0099;1;_'
    end
    object quActTovarMTip: TSmallintField
      FieldName = 'Tip'
      Origin = 'BASE.ActTovarM.Tip'
    end
    object quActTovarMNom: TStringField
      FieldName = 'Nom'
      Origin = 'ActTovarM.Nom'
      FixedChar = True
      Size = 10
    end
    object quActTovarMOtdelNo: TSmallintField
      FieldName = 'OtdelNo'
      Origin = 'BASE.ActTovarM.OtdelNo'
    end
    object quActTovarMSummaIn: TBCDField
      FieldName = 'SummaIn'
      Origin = 'ActTovarM.SummaIn'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quActTovarMSummaOut: TBCDField
      FieldName = 'SummaOut'
      Origin = 'ActTovarM.SummaOut'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quActTovarMSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.ActTovarM.Spravka'
      FixedChar = True
      Size = 100
    end
    object quActTovarMIsAuto: TBooleanField
      FieldName = 'IsAuto'
      Origin = 'BASE.ActTovarM.IsAuto'
    end
    object quActTovarMOtdelName: TStringField
      FieldName = 'OtdelName'
      Origin = 'Sklads.SkladName'
      FixedChar = True
    end
    object quActTovarMOtdelNameLC: TStringField
      FieldKind = fkLookup
      FieldName = 'OtdelNameLC'
      LookupDataSet = quSklads
      LookupKeyFields = 'SkladNo'
      LookupResultField = 'SkladName'
      KeyFields = 'OtdelNo'
      Lookup = True
    end
    object quActTovarMTaraOtdelNo: TSmallintField
      FieldName = 'TaraOtdelNo'
      Origin = 'BASE.ActTovarM.TaraOtdelNo'
    end
    object quActTovarMTaraNameOtdel: TStringField
      FieldKind = fkLookup
      FieldName = 'TaraNameOtdel'
      LookupDataSet = dmDataModule.quSkladsTara
      LookupKeyFields = 'OtdelNo'
      LookupResultField = 'NameOtdel'
      KeyFields = 'TaraOtdelNo'
      Lookup = True
    end
    object quActTovarMUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.ActTovarM.UserNo'
    end
  end
  object dsActTovarM: TDataSource
    DataSet = quActTovarM
    Left = 256
    Top = 160
  end
  object UpdateActTovarM: TUpdateSQL
    ModifySQL.Strings = (
      'update ActTovarM'
      'set'
      '  ActNo = :ActNo,'
      '  DateAct = :DateAct,'
      '  Tip = :Tip,'
      '  Nom = :Nom,'
      '  OtdelNo = :OtdelNo,'
      '  Spravka = :Spravka,'
      '  IsAuto = :IsAuto,'
      '  TaraOtdelNo = :TaraOtdelNo,'
      '   UserNo = :UserNo'
      'where'
      '  ActNo = :OLD_ActNo')
    InsertSQL.Strings = (
      'insert into ActTovarM'
      
        '  (ActNo, DateAct, Tip, Nom, OtdelNo, Spravka, IsAuto, TaraOtdel' +
        'No, UserNo)'
      'values'
      
        '  (:ActNo, :DateAct, :Tip, :Nom, :OtdelNo, :Spravka, :IsAuto, :T' +
        'araOtdelNo, :UserNo)')
    DeleteSQL.Strings = (
      'delete from ActTovarM'
      'where'
      '  ActNo = :OLD_ActNo')
    Left = 256
    Top = 216
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 48
    Top = 128
    object N1: TMenuItem
      Action = acAdd
    end
    object acDel1: TMenuItem
      Action = acDel
    end
    object B1: TMenuItem
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
      OnClick = B1Click
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 504
    Top = 48
  end
  object quSklads: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SkladNo,SkladName'
      'from Sklads'
      'order by SkladNo'
      ' '
      ' ')
    Left = 328
    Top = 112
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
  object frxDBActTovarM: TfrxDBDataset
    UserName = 'frxDBActTovarM'
    OnCheckEOF = frxDBActTovarMCheckEOF
    OnFirst = frxDBActTovarMFirst
    OnNext = frxDBActTovarMNext
    CloseDataSource = False
    DataSource = dsActTovarM
    Left = 248
    Top = 280
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521867488400000000
    ReportOptions.LastChange = 38765.499366898150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 72
    Top = 392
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
          Left = 30.236240000000000000
          Top = -0.000000000000001273
          Width = 510.236550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Title]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 3.779530000000000000
          Top = -0.000000000000001485
          Width = 343.937230000000000000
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
          Left = 449.764070000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 347.716760000000000000
          Top = -0.000000000000001485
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
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 540.472790000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1030#1057#8230'.')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 718.110700000000000000
        DataSet = frxDBPrintTovar
        DataSetName = 'frxDBPrintTovar'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Top = 0.000000000000001693
          Width = 343.937230000000000000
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
        object Memo10: TfrxMemoView
          Left = 347.716760000000000000
          Top = 0.000000000000001693
          Width = 102.047310000000000000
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
            '[frxDBPrintTovar."Kol"] ')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 449.764070000000000000
          Width = 90.708720000000000000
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
        object Memo16: TfrxMemoView
          Left = 540.472790000000000000
          Width = 90.708720000000000000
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
            '[frxDBPrintTovar."SummaIn"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 306.141930000000000000
        Width = 718.110700000000000000
        object Memo12: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779529999999991000
          Width = 343.937230000000000000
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
        object Memo13: TfrxMemoView
          Left = 347.716760000000000000
          Top = 3.779529999999991000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBPrintTovar."Kol">,MasterData1)] ')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 449.764070000000000000
          Top = 3.779530000000000000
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
            '[SUM(<frxDBPrintTovar."Summa">,MasterData1)] ')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 540.472790000000000000
          Top = 3.779530000000000000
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
            '[SUM(<frxDBPrintTovar."SummaIn">,MasterData1)] ')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBPrintTovar."CompanyName"'
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 536.693260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrintTovar."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Width = 343.937230000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#8216#1057#1026#1056#181#1056#1029#1056#1169#1057#1107':')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 347.716760000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBPrintTovar."Kol">,MasterData1)] ')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 449.764070000000000000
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
            '[SUM(<frxDBPrintTovar."Summa">,MasterData1)] ')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 540.472790000000000000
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
            '[SUM(<frxDBPrintTovar."SummaIn">,MasterData1)] ')
          ParentFont = False
        end
      end
    end
  end
  object quPrintTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tara.NameTara,'
      '       SUM(ActTovarDTara.Kol) Kol,'
      '       SUM(ActTovarDTara.Kol*ActTovarDTara.PriceOut) Summa'
      'from ActTovarDTara,Tara'
      'where ActTovarDTara.ActNo in %acts and'
      '      ActTovarDTara.TaraNo=Tara.TaraNo'
      'group by Tara.NameTara'
      'order by Tara.NameTara')
    Macros = <
      item
        DataType = ftString
        Name = 'acts'
        ParamType = ptInput
        Value = '(0)'
      end>
    Left = 472
    Top = 112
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
      Size = 5
    end
  end
  object dsPrintTara: TDataSource
    DataSet = quPrintTara
    Left = 472
    Top = 160
  end
  object frxDBPrintTara: TfrxDBDataset
    UserName = 'frxDBPrintTara'
    CloseDataSource = False
    DataSource = dsPrintTara
    Left = 472
    Top = 208
  end
  object PopupMenu2: TPopupMenu
    Left = 48
    Top = 192
    object MenuItem1: TMenuItem
      Action = acPrintList
    end
    object N2: TMenuItem
      Action = acPrintTovar
    end
    object N3: TMenuItem
      Action = acPrintTara
    end
  end
  object quPrintTovar: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tovar.NameTovar,'
      '       Company.CompanyName,'
      '       SUM(ActTovarD.Kol) Kol,'
      '       SUM(ActTovarD.Kol*ActTovarD.PriceOut) Summa,'
      '       SUM(ActTovarD.Kol*ActTovarD.PriceIn) SummaIn'
      'from ActTovarD,Tovar,company'
      'where ActTovarD.ActNo in %acts and'
      '      Tovar.CompanyNo=Company.CompanyNo and'
      '      ActTovarD.TovarNo=Tovar.TovarNo'
      'group by Company.CompanyName, Tovar.NameTovar'
      'order by Company.CompanyName, Tovar.NameTovar')
    Macros = <
      item
        DataType = ftString
        Name = 'acts'
        ParamType = ptInput
        Value = '(0)'
      end>
    Left = 392
    Top = 112
    object quPrintTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrintTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPrintTovarSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 5
    end
    object quPrintTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quPrintTovarSummaIn: TBCDField
      FieldName = 'SummaIn'
      Precision = 32
      Size = 7
    end
  end
  object dsPrintTovar: TDataSource
    DataSet = quPrintTovar
    Left = 392
    Top = 160
  end
  object frxDBPrintTovar: TfrxDBDataset
    UserName = 'frxDBPrintTovar'
    CloseDataSource = False
    DataSource = dsPrintTovar
    Left = 392
    Top = 208
  end
end
