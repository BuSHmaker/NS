object fmPlanScheduleOfVisitsDetail: TfmPlanScheduleOfVisitsDetail
  Left = 220
  Top = 204
  Width = 743
  Height = 483
  Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1077' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1072' '#1085#1072' '#1084#1077#1089#1103#1094
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 735
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 110
    Caption = 'ToolBar1'
    Flat = True
    Images = DataProject.ImageListForForms
    ShowCaptions = True
    TabOrder = 0
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Action = aReculc
    end
    object ToolButton1: TToolButton
      Left = 110
      Top = 0
      Action = aAdd
    end
    object ToolButton2: TToolButton
      Left = 220
      Top = 0
      Action = aEdit
    end
    object ToolButton6: TToolButton
      Left = 330
      Top = 0
      Caption = #1045#1082#1089#1087#1086#1088#1090' '#1074' Excel'
      DropdownMenu = PopupMenu2
      ImageIndex = 9
      Style = tbsDropDown
    end
    object ToolButton3: TToolButton
      Left = 453
      Top = 0
      Action = aDel
    end
    object ToolButton4: TToolButton
      Left = 563
      Top = 0
      Action = aExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 79
    Width = 735
    Height = 377
    Align = alClient
    AllowedOperations = [alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsMonthScheduleEmployee
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FrozenCols = 1
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghEnterAsTab, dghDialogFind]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        DropDownBox.ColumnDefValues.Title.TitleButton = True
        EditButtons = <>
        FieldName = 'TradePointName'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1058#1086#1088#1075#1086#1074#1072#1103' '#1090#1086#1095#1082#1072
        Width = 287
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd1'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '1'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd2'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '2'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd3'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '3'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd4'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '4'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd5'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '5'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd6'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '6'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd7'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '7'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd8'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '8'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd9'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '9'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd10'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '10'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd11'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '11'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd12'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '12'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd13'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '13'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd14'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '14'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd15'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '15'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd16'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '16'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd17'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '17'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd18'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '18'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd19'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '19'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd20'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '20'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd21'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '21'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd22'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '22'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd23'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '23'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd24'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '24'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd25'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '25'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd26'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '26'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd27'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '27'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd28'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '28'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd29'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '29'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd30'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '30'
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd31'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '31'
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 38
    Width = 735
    Height = 41
    Bands = <>
    object DBText1: TDBText
      Left = 232
      Top = 8
      Width = 345
      Height = 17
      DataField = 'FIO'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText2: TDBText
      Left = 136
      Top = 8
      Width = 57
      Height = 17
      DataField = 'YearNo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText3: TDBText
      Left = 16
      Top = 8
      Width = 113
      Height = 17
      Align = alRight
      Alignment = taRightJustify
      DataField = 'TPMonthName'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 192
      Top = 8
      Width = 21
      Height = 13
      Caption = #1075#1086#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object ActionList1: TActionList
    Left = 160
    Top = 72
    object aAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 0
      ShortCut = 45
      OnExecute = aAddExecute
    end
    object aEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 1
      ShortCut = 13
      Visible = False
      OnExecute = aEditExecute
    end
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
      ImageIndex = 2
      ShortCut = 46
      OnExecute = aDelExecute
    end
    object aReculc: TAction
      Caption = #1055#1077#1088#1077#1079#1072#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 7
      ShortCut = 16463
      OnExecute = aReculcExecute
    end
    object acPrintlist: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1087#1086#1089#1077#1097#1077#1085#1080#1081
      ImageIndex = 4
      ShortCut = 16460
      OnExecute = acPrintlistExecute
    end
    object acPrintlistWide: TAction
      Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1077
      ShortCut = 16471
      OnExecute = acPrintlistWideExecute
    end
    object acDelTP: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1090#1086#1088#1075#1086#1074#1091#1102' '#1090#1086#1095#1082#1091' '#1080#1079' '#1088#1072#1089#1087#1080#1089#1072#1085#1080#1103
      ImageIndex = 7
      ShortCut = 8238
      OnExecute = acDelTPExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N6: TMenuItem
      Action = aReculc
    end
    object N1: TMenuItem
      Action = aAdd
    end
    object N3: TMenuItem
      Action = aEdit
    end
    object N2: TMenuItem
      Action = aDel
    end
    object N9: TMenuItem
      Caption = '-'
    end
    object N11: TMenuItem
      Action = acDelTP
    end
    object N10: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = aExit
    end
    object N4: TMenuItem
      Caption = '-'
    end
  end
  object spMonthScheduleEmployee: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base2'
    SessionName = 'Default'
    StoredProcName = 'dbo.MonthScheduleEmployee'
    UpdateObject = UpdateSQL1
    Left = 320
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@PlanScheduleOfVisitsNo'
        ParamType = ptInput
        Value = 7
      end>
    object spMonthScheduleEmployeeTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
    end
    object spMonthScheduleEmployeeTradePointName: TStringField
      FieldName = 'TradePointName'
      Origin = 'TradePointName'
      FixedChar = True
      Size = 100
    end
    object spMonthScheduleEmployeed1: TStringField
      FieldName = 'd1'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed2: TStringField
      FieldName = 'd2'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed3: TStringField
      FieldName = 'd3'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed4: TStringField
      FieldName = 'd4'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed5: TStringField
      FieldName = 'd5'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed6: TStringField
      FieldName = 'd6'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed7: TStringField
      FieldName = 'd7'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed8: TStringField
      FieldName = 'd8'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed9: TStringField
      FieldName = 'd9'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed10: TStringField
      FieldName = 'd10'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed11: TStringField
      FieldName = 'd11'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed12: TStringField
      FieldName = 'd12'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed13: TStringField
      FieldName = 'd13'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed14: TStringField
      FieldName = 'd14'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed15: TStringField
      FieldName = 'd15'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed16: TStringField
      FieldName = 'd16'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed17: TStringField
      FieldName = 'd17'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed18: TStringField
      FieldName = 'd18'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed19: TStringField
      FieldName = 'd19'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed20: TStringField
      FieldName = 'd20'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed21: TStringField
      FieldName = 'd21'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed22: TStringField
      FieldName = 'd22'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed23: TStringField
      FieldName = 'd23'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed24: TStringField
      FieldName = 'd24'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed25: TStringField
      FieldName = 'd25'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed26: TStringField
      FieldName = 'd26'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed27: TStringField
      FieldName = 'd27'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed28: TStringField
      FieldName = 'd28'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed29: TStringField
      FieldName = 'd29'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed30: TStringField
      FieldName = 'd30'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
    object spMonthScheduleEmployeed31: TStringField
      FieldName = 'd31'
      OnChange = spMonthScheduleEmployeed1Change
      FixedChar = True
      Size = 5
    end
  end
  object dsMonthScheduleEmployee: TDataSource
    DataSet = spMonthScheduleEmployee
    Left = 320
    Top = 192
  end
  object UpdateSQL1: TUpdateSQL
    Left = 320
    Top = 232
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 40733.493244432900000000
    ReportOptions.LastChange = 42367.653460127320000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'procedure ReportTitle1OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'procedure Memo66OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '//Memo66.Memo[0] := Memo1.Memo[0];'
      ' if Memo1.Memo[0]= '#39'30'#39
      '  then'
      '  begin'
      '    Memo65.Visible := False;'
      '    Memo66.Visible := False;'
      '   end;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    OnStartReport = 'frxReport1OnStartReport'
    Left = 472
    Top = 160
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 500.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      VGuides.Strings = (
        '264,5671'
        '226,7718')
      OnAfterPrint = 'Page1OnAfterPrint'
      OnBeforePrint = 'Page1OnBeforePrint'
      object ReportTitle1: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 1851.969700000000000000
        OnAfterPrint = 'ReportTitle1OnAfterPrint'
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Width = 1549.607300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 75.590600000000000000
          Top = 3.779530000000001000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Visible = False
          OnAfterData = 'Memo1OnAfterData'
          Memo.UTF8 = (
            '[CountDaysinMonth]')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 154.960730000000000000
        Width = 1851.969700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo4: TfrxMemoView
          Left = 491.338900000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d1"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Width = 491.338900000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."TradePointName"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 529.134199999999900000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d2"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 566.929499999999900000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d3"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 604.724800000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d4"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 642.520100000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d5"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 680.315400000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d6"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 718.110700000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d7"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 755.906000000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d8"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 793.701300000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d9"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 831.496600000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d10"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 869.291900000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d11"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 907.087200000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d12"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 944.882500000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d13"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 982.677800000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d14"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 1020.473100000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d15"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 1058.268400000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d16"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 1096.063700000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d17"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 1133.859000000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d18"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 1171.654300000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d19"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 1209.449600000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d20"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 1247.244900000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d21"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 1285.040200000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d22"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 1322.835500000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d23"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 1360.630800000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d24"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 1398.426100000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d25"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 1436.221400000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d26"]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 1474.016700000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d27"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 1511.812000000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d28"]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 1549.607300000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d29"]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 1587.402600000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d30"]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 1625.197900000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."d31"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 26.456710000000000000
        Top = 68.031540000000010000
        Width = 1851.969700000000000000
        object Memo19: TfrxMemoView
          Width = 491.338900000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#1109#1056#8470' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 491.338900000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 529.134199999999900000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 566.929499999999900000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 604.724800000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 642.520100000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '5')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 680.315400000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '6')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 718.110700000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '7')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 755.906000000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '8')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 793.701300000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '9')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 831.496600000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '10')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 869.291900000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '11')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 907.087200000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '12')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 944.882500000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '13')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 982.677800000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '14')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 1020.473100000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '15')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 1058.268400000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '16')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 1096.063700000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '17')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 1133.859000000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '18')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 1171.654300000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '19')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 1209.449600000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '20')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 1247.244900000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '21')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 1285.040200000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '22')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 1322.835500000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '23')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 1360.630800000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '24')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Left = 1398.426100000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '25')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          Left = 1436.221400000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '26')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          Left = 1474.016700000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '27')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          Left = 1511.812000000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '28')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          Left = 1549.607300000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[d29]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          Left = 1587.402600000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[d30]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo66: TfrxMemoView
          Left = 1625.197900000000000000
          Width = 37.795300000000000000
          Height = 26.456710000000000000
          OnBeforePrint = 'Memo66OnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[d31]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = dsMonthScheduleEmployee
    Left = 472
    Top = 208
  end
  object frxXLSExport1: TfrxXLSExport
    UseFileCache = True
    ShowProgress = True
    OpenExcelAfterExport = True
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = True
    EmptyLines = True
    Left = 536
    Top = 160
  end
  object PopupMenu2: TPopupMenu
    Left = 184
    Top = 216
    object N7: TMenuItem
      Action = acPrintlistWide
    end
    object N8: TMenuItem
      Action = acPrintlist
    end
  end
end
