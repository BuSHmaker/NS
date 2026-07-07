object fmReestrNalogNakl: TfmReestrNalogNakl
  Left = 118
  Top = 80
  Width = 551
  Height = 440
  ActiveControl = RxDBGrid1
  Caption = #1056#1077#1077#1089#1090#1088
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 42
    Width = 543
    Height = 371
    Align = alClient
    DataSource = dsReestrNaklM
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ReestrNo'
        Title.Caption = #1050#1086#1076
        Width = 54
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NalogNom'
        Title.Caption = #8470' '#1085#1072#1082#1083
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateReestr'
        Title.Caption = #1044#1072#1090#1072
        Width = 71
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaNDS'
        Title.Caption = #1057#1091#1084#1084#1072' '#1053#1044#1057
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 543
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 539
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 526
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 43
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acPrint
      end
      object ToolButton2: TToolButton
        Left = 43
        Top = 0
        Action = acExit
      end
    end
  end
  object quReestrNaklM: TRxQuery
    CachedUpdates = True
    BeforePost = quReestrNaklMBeforePost
    BeforeDelete = quReestrNaklMBeforeDelete
    OnNewRecord = quReestrNaklMNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select R.ReestrNo,R.NalogNom,R.DateReestr,R.PostNo,Post.Name,R.T' +
        'ipDocNo,'
      '       R.Summa,R.SummaNDS,R.IsExport,R.IsCorrect,R.TipReestr '
      'from ReestrNalogNaklM R,Post'
      'where (R.PostNo=Post.PostNo) and'
      '      (%_where)'
      'order by %_order'
      ' ')
    UpdateObject = UpdateReestrNaklM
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
        Value = 'DateReestr'
      end>
    Left = 104
    Top = 48
    object quReestrNaklMReestrNo: TIntegerField
      FieldName = 'ReestrNo'
    end
    object quReestrNaklMNalogNom: TStringField
      FieldName = 'NalogNom'
      Size = 10
    end
    object quReestrNaklMPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quReestrNaklMName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quReestrNaklMTipDocNo: TSmallintField
      FieldName = 'TipDocNo'
    end
    object quReestrNaklMTipDocName: TStringField
      FieldKind = fkLookup
      FieldName = 'TipDocName'
      LookupDataSet = quTipDoc
      LookupKeyFields = 'TipDocNo'
      LookupResultField = 'TipDocName'
      KeyFields = 'TipDocNo'
      Lookup = True
    end
    object quReestrNaklMSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Size = 2
    end
    object quReestrNaklMSummaNDS: TBCDField
      FieldName = 'SummaNDS'
      DisplayFormat = '0.00'
      Size = 2
    end
    object quReestrNaklMDateReestr: TDateTimeField
      FieldName = 'DateReestr'
      Origin = 'ReestrNalogNaklM.DateReestr'
      EditMask = '!99/99/0099;1;_'
    end
    object quReestrNaklMIsExport: TBooleanField
      FieldName = 'IsExport'
      Origin = 'ReestrNalogNaklM.ReestrNo'
    end
    object quReestrNaklMIsCorrect: TBooleanField
      FieldName = 'IsCorrect'
      Origin = 'ReestrNalogNaklM.ReestrNo'
    end
    object quReestrNaklMTipReestr: TSmallintField
      FieldName = 'TipReestr'
      Origin = 'BASE.ReestrNalogNaklM.TipReestr'
    end
  end
  object dsReestrNaklM: TDataSource
    DataSet = quReestrNaklM
    Left = 104
    Top = 96
  end
  object UpdateReestrNaklM: TUpdateSQL
    ModifySQL.Strings = (
      'update ReestrNalogNaklM'
      'set'
      '  ReestrNo = :ReestrNo,'
      '  NalogNom = :NalogNom,'
      '  DateReestr = :DateReestr,'
      '  PostNo = :PostNo,'
      '  TipDocNo = :TipDocNo,'
      '  Summa = :Summa,'
      '  SummaNDS = :SummaNDS,'
      '  IsExport = :IsExport,'
      '  IsCorrect = :IsCorrect,'
      '  TipReestr = :TipReestr'
      'where'
      '  ReestrNo = :OLD_ReestrNo')
    InsertSQL.Strings = (
      'insert into ReestrNalogNaklM'
      
        '  (ReestrNo, NalogNom, DateReestr, PostNo, TipDocNo, Summa, Summ' +
        'aNDS, IsExport, '
      '   IsCorrect, TipReestr)'
      'values'
      
        '  (:ReestrNo, :NalogNom, :DateReestr, :PostNo, :TipDocNo, :Summa' +
        ', :SummaNDS, '
      '   :IsExport, :IsCorrect, :TipReestr)')
    DeleteSQL.Strings = (
      'delete from ReestrNalogNaklM'
      'where'
      '  ReestrNo = :OLD_ReestrNo')
    Left = 104
    Top = 208
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 184
    Top = 56
  end
  object quTipDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipDocNo,TipDocName'
      'from TipDoc'
      'union all'
      
        'select CONVERT(SmallInt,-1) TipDocNo,'#39#1056#1091#1095#1085#1086#1077' '#1092#1086#1088#1084#1080#1088#1086#1074#1072#1085#1080#1077#39' TipDo' +
        'cName'
      'order by TipDocNo'
      ' ')
    Left = 248
    Top = 56
    object quTipDocTipDocNo: TSmallintField
      FieldName = 'TipDocNo'
    end
    object quTipDocTipDocName: TStringField
      FieldName = 'TipDocName'
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.518186932900000000
    ReportOptions.LastChange = 38819.596170428200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 208
    Top = 112
    Datasets = <
      item
        DataSet = frxDBReestrNaklM
        DataSetName = 'frxDBReestrNaklM'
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
          Width = 668.976810000000000000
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
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 7.559060000000000000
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
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 102.047310000000000000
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
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 162.519790000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 457.323130000000000000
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
          Left = 548.031850000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        DataSet = frxDBReestrNaklM
        DataSetName = 'frxDBReestrNaklM'
        RowCount = 0
        Stretched = True
        object Memo7: TfrxMemoView
          Left = 7.559060000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBReestrNaklM."DateReestr"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 102.047310000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBReestrNaklM."NalogNom"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 162.519790000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBReestrNaklM."Name"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 457.323130000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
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
            '[frxDBReestrNaklM."Summa"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 548.031850000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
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
            '[frxDBReestrNaklM."SummaNDS"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 718.110700000000000000
        object Memo12: TfrxMemoView
          Left = 7.559060000000000000
          Width = 449.764070000000000000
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
          Left = 457.323130000000000000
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
            '[SUM(<frxDBReestrNaklM."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 548.031850000000000000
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
            '[SUM(<frxDBReestrNaklM."SummaNDS">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBReestrNaklM: TfrxDBDataset
    UserName = 'frxDBReestrNaklM'
    CloseDataSource = False
    DataSource = dsReestrNaklM
    Left = 104
    Top = 144
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 400
    Top = 120
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 248
    Top = 232
    object N1: TMenuItem
      Action = acAdd
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDel
      ShortCut = 46
    end
  end
end
