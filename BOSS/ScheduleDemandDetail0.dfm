object fmScheduleDemandDetail: TfmScheduleDemandDetail
  Left = 127
  Top = 188
  Width = 696
  Height = 480
  Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1077' '#1079#1072#1082#1091#1087#1086#1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 16
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 41
    AutoSize = True
    ButtonHeight = 39
    ButtonWidth = 70
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    PopupMenu = PopupMenu1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Action = aAdd
      ImageIndex = 3
    end
    object ToolButton2: TToolButton
      Left = 70
      Top = 0
      Caption = #1042' Excel'
      ImageIndex = 21
      OnClick = ToolButton2Click
    end
    object ToolButton4: TToolButton
      Left = 140
      Top = 0
      Action = aExit
      ImageIndex = 2
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 41
    Width = 688
    Height = 50
    Bands = <>
    object DBText2: TDBText
      Left = 167
      Top = 10
      Width = 71
      Height = 21
      DataField = 'YearNo'
      DataSource = fmScheduleDemand.dsScDemand
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText3: TDBText
      Left = 20
      Top = 10
      Width = 139
      Height = 21
      Align = alRight
      Alignment = taRightJustify
      DataField = 'MonthName'
      DataSource = fmScheduleDemand.dsScDemand
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 236
      Top = 10
      Width = 26
      Height = 16
      Caption = #1075#1086#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 91
    Width = 688
    Height = 356
    Align = alClient
    AllowedOperations = [alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsMonthScheduleDemand
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FrozenCols = 1
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghEnterAsTab, dghDialogFind]
    PopupMenu = PopupMenu1
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        DropDownBox.ColumnDefValues.Title.TitleButton = True
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
        Width = 353
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'd1'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '1'
        Width = 48
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'd2'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '2'
        Width = 48
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'd3'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '3'
        Width = 48
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'd4'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '4'
        Width = 48
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'd5'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '5'
        Width = 48
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'd6'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '6'
        Width = 48
      end
      item
        Checkboxes = True
        EditButtons = <>
        EditMask = '0'
        FieldName = 'd7'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '7'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd8'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '8'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd9'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '9'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd10'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '10'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd11'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '11'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd12'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '12'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd13'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '13'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd14'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '14'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd15'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '15'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd16'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '16'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd17'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '17'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd18'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '18'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd19'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '19'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd20'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '20'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd21'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '21'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd22'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '22'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd23'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '23'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd24'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '24'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd25'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '25'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd26'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '26'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd27'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '27'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd28'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '28'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd29'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '29'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd30'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '30'
        Width = 48
      end
      item
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'd31'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '31'
        Width = 48
      end>
  end
  object ActionList1: TActionList
    Left = 160
    Top = 160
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
    end
    object aReculc: TAction
      Caption = #1055#1077#1088#1077#1079#1072#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 7
      ShortCut = 16463
    end
    object acPrintlist: TAction
      Caption = #1057#1087#1080#1089#1086#1082' '#1087#1086#1089#1077#1097#1077#1085#1080#1081
      ImageIndex = 4
      ShortCut = 16460
    end
    object acPrintlistWide: TAction
      Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1077
      ShortCut = 16471
    end
    object acDelTP: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1090#1086#1088#1075#1086#1074#1091#1102' '#1090#1086#1095#1082#1091' '#1080#1079' '#1088#1072#1089#1087#1080#1089#1072#1085#1080#1103
      ImageIndex = 7
      ShortCut = 8238
    end
  end
  object spMonthScheduleDemand: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.MonthScheduleDemand'
    UpdateObject = UpdateSQL1
    Left = 296
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@ScheduleDemandNo'
        ParamType = ptInput
      end>
    object spMonthScheduleDemandName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spMonthScheduleDemandd1: TBooleanField
      FieldName = 'd1'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd2: TBooleanField
      FieldName = 'd2'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd3: TBooleanField
      FieldName = 'd3'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd4: TBooleanField
      FieldName = 'd4'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd5: TBooleanField
      FieldName = 'd5'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd6: TBooleanField
      FieldName = 'd6'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd7: TBooleanField
      FieldName = 'd7'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd8: TBooleanField
      FieldName = 'd8'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd9: TBooleanField
      FieldName = 'd9'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd10: TBooleanField
      FieldName = 'd10'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd11: TBooleanField
      FieldName = 'd11'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd12: TBooleanField
      FieldName = 'd12'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd13: TBooleanField
      FieldName = 'd13'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd14: TBooleanField
      FieldName = 'd14'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd15: TBooleanField
      FieldName = 'd15'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd16: TBooleanField
      FieldName = 'd16'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd17: TBooleanField
      FieldName = 'd17'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd18: TBooleanField
      FieldName = 'd18'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd19: TBooleanField
      FieldName = 'd19'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd20: TBooleanField
      FieldName = 'd20'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd21: TBooleanField
      FieldName = 'd21'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd22: TBooleanField
      FieldName = 'd22'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd23: TBooleanField
      FieldName = 'd23'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd24: TBooleanField
      FieldName = 'd24'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd25: TBooleanField
      FieldName = 'd25'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd26: TBooleanField
      FieldName = 'd26'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd27: TBooleanField
      FieldName = 'd27'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd28: TBooleanField
      FieldName = 'd28'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd29: TBooleanField
      FieldName = 'd29'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd30: TBooleanField
      FieldName = 'd30'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandd31: TBooleanField
      FieldName = 'd31'
      OnChange = spMonthScheduleDemandd1Change
    end
    object spMonthScheduleDemandOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
  end
  object dsMonthScheduleDemand: TDataSource
    DataSet = spMonthScheduleDemand
    Left = 296
    Top = 240
  end
  object UpdateSQL1: TUpdateSQL
    Left = 304
    Top = 304
  end
  object PopupMenu1: TPopupMenu
    Left = 152
    Top = 256
    object N2: TMenuItem
      Action = aAdd
    end
    object N1: TMenuItem
      Action = aExit
    end
  end
  object quUpdate: TQuery
    DatabaseName = 'Base'
    Left = 504
    Top = 176
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 40733.493244432900000000
    ReportOptions.LastChange = 42367.693942743070000000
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
    Left = 432
    Top = 216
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
        '249,44898'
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
          Width = 861.732840000000000000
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
          Left = 37.795300000000000000
          Width = 94.488249999999990000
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
          Left = 226.771800000000000000
          Width = 22.677180000000000000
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
            '[IIF(<frxDBDataset1."d1">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          DataField = 'Name'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."Name"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 249.448980000000000000
          Width = 22.677180000000000000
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
            '[IIF(<frxDBDataset1."d2">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 272.126160000000000000
          Width = 22.677180000000000000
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
            '[IIF(<frxDBDataset1."d3">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 294.803340000000000000
          Width = 22.677180000000000000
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
            '[IIF(<frxDBDataset1."d4">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 317.480520000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d5">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 340.157700000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d6">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 362.834880000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d7">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 385.512060000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d8">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 408.189240000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d9">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 430.866420000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d10">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 453.543600000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d11">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 476.220780000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d12">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 498.897960000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d13">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 521.575140000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d14">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 544.252320000000100000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d15">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 566.929500000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d16">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 589.606680000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d17">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 612.283860000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d18">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 634.961040000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d19">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 657.638220000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d20">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 680.315400000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d21">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 702.992580000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d22">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 725.669760000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d23">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 748.346940000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d24">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 771.024120000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d25">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 793.701299999999900000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d26">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 816.378480000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d27">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 839.055660000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d28">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 861.732840000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d29">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 884.410020000000000000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d30">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 907.087200000000100000
          Width = 22.677165350000000000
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
            '[IIF(<frxDBDataset1."d31">,'#39'+'#39','#39#39')]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 26.456710000000000000
        Top = 68.031540000000010000
        Width = 1851.969700000000000000
        object Memo19: TfrxMemoView
          Width = 226.771800000000000000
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
          Left = 226.771800000000000000
          Width = 22.677180000000000000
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
          Left = 249.448980000000000000
          Width = 22.677180000000000000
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
          Left = 272.126160000000000000
          Width = 22.677180000000000000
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
          Left = 294.803340000000000000
          Width = 22.677180000000000000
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
          Left = 317.480520000000000000
          Width = 22.677180000000000000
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
          Left = 340.157700000000000000
          Width = 22.677180000000000000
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
          Left = 362.834880000000000000
          Width = 22.677180000000000000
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
          Left = 385.512060000000000000
          Width = 22.677180000000000000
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
          Left = 408.189240000000000000
          Width = 22.677180000000000000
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
          Left = 430.866420000000000000
          Width = 22.677180000000000000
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
          Left = 453.543600000000000000
          Width = 22.677180000000000000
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
          Left = 476.220780000000000000
          Width = 22.677180000000000000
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
          Left = 498.897960000000000000
          Width = 22.677180000000000000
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
          Left = 521.575140000000000000
          Width = 22.677180000000000000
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
          Left = 544.252320000000100000
          Width = 22.677180000000000000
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
          Left = 566.929500000000000000
          Width = 22.677180000000000000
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
          Left = 589.606680000000000000
          Width = 22.677180000000000000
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
          Left = 612.283860000000000000
          Width = 22.677180000000000000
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
          Left = 634.961040000000000000
          Width = 22.677180000000000000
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
          Left = 657.638220000000000000
          Width = 22.677180000000000000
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
          Left = 680.315400000000000000
          Width = 22.677180000000000000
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
          Left = 702.992580000000000000
          Width = 22.677180000000000000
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
          Left = 725.669760000000000000
          Width = 22.677180000000000000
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
          Left = 748.346940000000000000
          Width = 22.677180000000000000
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
          Left = 771.024120000000000000
          Width = 22.677180000000000000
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
          Left = 793.701299999999900000
          Width = 22.677180000000000000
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
          Left = 816.378480000000000000
          Width = 22.677180000000000000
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
          Left = 839.055660000000000000
          Width = 22.677180000000000000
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
          Left = 861.732840000000000000
          Width = 22.677180000000000000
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
          Left = 884.410020000000000000
          Width = 22.677180000000000000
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
          Left = 907.087200000000100000
          Width = 22.677180000000000000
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
    DataSource = dsMonthScheduleDemand
    Left = 432
    Top = 272
  end
  object frxXLSExport1: TfrxXLSExport
    UseFileCache = True
    ShowProgress = True
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = True
    EmptyLines = True
    Left = 440
    Top = 328
  end
end
