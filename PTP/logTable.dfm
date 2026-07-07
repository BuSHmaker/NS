object fmLog: TfmLog
  Left = 94
  Top = 150
  BorderStyle = bsDialog
  Caption = #1051#1086#1075#1080#1088#1086#1074#1072#1085#1080#1077' '#1087#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100#1089#1082#1086#1081' '#1072#1082#1090#1080#1074#1085#1086#1089#1090#1080
  ClientHeight = 580
  ClientWidth = 1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 16
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1099
    Height = 24
    ButtonHeight = 23
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Flat = True
    Images = DataProject.ImageListForForms
    TabOrder = 0
    object RxLabel3: TRxLabel
      Left = 0
      Top = 0
      Width = 104
      Height = 23
      Caption = ' '#1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1080' '
    end
    object lcUser: TRxDBLookupCombo
      Left = 104
      Top = 0
      Width = 112
      Height = 23
      DropDownCount = 8
      LookupField = 'UserName'
      LookupSource = DataProject.dsLogUser
      TabOrder = 2
    end
    object RxLabel5: TRxLabel
      Left = 216
      Top = 0
      Width = 66
      Height = 23
      Caption = ' '#1054#1073#1098#1077#1082#1090#1099' '
    end
    object lcObject: TRxDBLookupCombo
      Left = 282
      Top = 0
      Width = 90
      Height = 23
      DropDownCount = 8
      LookupField = 'logObjectName'
      LookupSource = DataProject.dsLogObject
      TabOrder = 4
    end
    object RxLabel4: TRxLabel
      Left = 372
      Top = 0
      Width = 70
      Height = 23
      Caption = ' '#1044#1077#1081#1089#1090#1074#1080#1103' '
    end
    object lcAction: TRxDBLookupCombo
      Left = 442
      Top = 0
      Width = 105
      Height = 23
      DropDownCount = 8
      LookupField = 'logActionName'
      LookupSource = DataProject.dsLogAction
      TabOrder = 3
    end
    object RxLabel2: TRxLabel
      Left = 547
      Top = 0
      Width = 15
      Height = 23
      Caption = ' '#1089' '
    end
    object DateEditStart: TDateEdit
      Left = 562
      Top = 0
      Width = 121
      Height = 23
      NumGlyphs = 2
      TabOrder = 1
    end
    object RxLabel1: TRxLabel
      Left = 683
      Top = 0
      Width = 24
      Height = 23
      Caption = ' '#1087#1086' '
    end
    object DateEditEnd: TDateEdit
      Left = 707
      Top = 0
      Width = 121
      Height = 23
      NumGlyphs = 2
      TabOrder = 0
    end
    object ToolButton1: TToolButton
      Left = 828
      Top = 0
      Action = aFilter
    end
    object ToolButton4: TToolButton
      Left = 867
      Top = 0
      Action = aExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 24
    Width = 1099
    Height = 556
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = DataProject.dsLogTable
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'logTableNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 66
      end
      item
        DropDownBox.ColumnDefValues.Title.TitleButton = True
        EditButtons = <>
        FieldName = 'UserName'
        Footers = <>
        Title.Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
        Width = 224
      end
      item
        EditButtons = <>
        FieldName = 'logActionName'
        Footers = <>
        Title.Caption = #1044#1077#1081#1089#1090#1074#1080#1077
        Width = 239
      end
      item
        EditButtons = <>
        FieldName = 'logObjectName'
        Footers = <>
        Title.Caption = #1054#1073#1098#1077#1082#1090
        Width = 208
      end
      item
        EditButtons = <>
        FieldName = 'DateTimeInsert'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1080' '#1074#1088#1077#1084#1103
        Width = 298
      end>
  end
  object ActionList1: TActionList
    Images = DataProject.ImageListForForms
    Left = 160
    Top = 72
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aFilter: TAction
      Caption = #1060#1080#1083#1100#1090#1088
      ImageIndex = 5
      ShortCut = 13
      OnExecute = aFilterExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N1: TMenuItem
      Action = aFilter
    end
    object N5: TMenuItem
      Action = aExit
    end
  end
end
