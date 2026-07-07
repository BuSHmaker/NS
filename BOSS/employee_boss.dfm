object fmEmployee_boss: TfmEmployee_boss
  Left = 685
  Top = 366
  Width = 745
  Height = 575
  Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082#1080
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
    Width = 737
    Height = 26
    AutoSize = True
    ButtonHeight = 24
    ButtonWidth = 56
    Caption = 'ToolBar1'
    Flat = True
    ShowCaptions = True
    TabOrder = 0
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Caption = #1060#1080#1083#1100#1090#1088
      DropdownMenu = PopupMenu2
      ImageIndex = 5
      Style = tbsDropDown
    end
    object ToolButton4: TToolButton
      Left = 75
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      OnClick = aExitExecute
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 26
    Width = 737
    Height = 411
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsEmployee
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghFrozen3D, dghFooter3D, dghData3D, dghHighlightFocus, dghDialogFind]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'EmployeeNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'FIO'
        Footers = <>
        Title.Caption = #1060#1072#1084#1080#1083#1080#1103' '#1080' '#1080#1085#1080#1094#1080#1072#1083#1099' '
        Width = 187
      end
      item
        EditButtons = <>
        FieldName = 'JobTitleName'
        Footers = <>
        Title.Caption = #1044#1086#1083#1078#1085#1086#1089#1090#1100
        Width = 174
      end
      item
        EditButtons = <>
        FieldName = 'GroupEmployeeName'
        Footers = <>
        Title.Caption = #1043#1088#1091#1087#1087#1072
        Width = 176
      end
      item
        EditButtons = <>
        FieldName = 'NotWork'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
        Width = 82
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 437
    Width = 737
    Height = 19
    Panels = <
      item
        Alignment = taRightJustify
        Text = #1060#1080#1083#1100#1090#1088
        Width = 70
      end
      item
        Width = 100
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 456
    Width = 737
    Height = 65
    Align = alBottom
    TabOrder = 3
    object BitBtn1: TBitBtn
      Left = 384
      Top = 16
      Width = 89
      Height = 33
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 256
      Top = 16
      Width = 89
      Height = 33
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object ActionList1: TActionList
    Left = 160
    Top = 72
    object aFilterNotWork: TAction
      Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1102#1097#1080#1077
      OnExecute = aFilterNotWorkExecute
    end
    object aFilterWork: TAction
      Caption = #1056#1072#1073#1086#1090#1072#1102#1097#1080#1077
      OnExecute = aFilterWorkExecute
    end
    object aFilterAllEmployee: TAction
      Caption = #1042#1089#1077' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1080
      Checked = True
      OnExecute = aFilterAllEmployeeExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N10: TMenuItem
      Caption = #1060#1080#1083#1100#1090#1088
      object N11: TMenuItem
        Action = aFilterNotWork
      end
      object N12: TMenuItem
        Action = aFilterWork
      end
      object N13: TMenuItem
        Action = aFilterAllEmployee
      end
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnClick = aExitExecute
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 296
    Top = 144
    object N6: TMenuItem
      Action = aFilterNotWork
    end
    object N7: TMenuItem
      Action = aFilterWork
    end
    object N8: TMenuItem
      Action = aFilterAllEmployee
    end
  end
  object quEmployee: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      
        'SELECT EmployeeNo, LastName, FirstName, PatronymicName, INN, Job' +
        'TitleNo, GroupEmployeeNo, NotWork, '
      'JobTitleName, GroupEmployeeName, FIO '
      'FROM Employee'
      'where %_Where'
      'ORDER BY %_OrderBy')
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
        Value = 'FIO'
      end>
    Left = 496
    Top = 88
    object quEmployeeEmployeeNo: TIntegerField
      FieldName = 'EmployeeNo'
      Origin = 'EmployeeNo'
    end
    object quEmployeeLastName: TStringField
      FieldName = 'LastName'
      Origin = 'LastName'
      FixedChar = True
      Size = 150
    end
    object quEmployeeFirstName: TStringField
      FieldName = 'FirstName'
      Origin = 'FirstName'
      FixedChar = True
      Size = 150
    end
    object quEmployeePatronymicName: TStringField
      FieldName = 'PatronymicName'
      Origin = 'PatronymicName'
      FixedChar = True
      Size = 150
    end
    object quEmployeeINN: TStringField
      FieldName = 'INN'
      Origin = 'INN'
      FixedChar = True
      Size = 100
    end
    object quEmployeeJobTitleNo: TSmallintField
      FieldName = 'JobTitleNo'
    end
    object quEmployeeGroupEmployeeNo: TSmallintField
      FieldName = 'GroupEmployeeNo'
    end
    object quEmployeeNotWork: TBooleanField
      FieldName = 'NotWork'
      Origin = 'NotWork'
    end
    object quEmployeeJobTitleName: TStringField
      FieldName = 'JobTitleName'
      Origin = 'JobTitleName,  FIO'
      FixedChar = True
      Size = 250
    end
    object quEmployeeGroupEmployeeName: TStringField
      FieldName = 'GroupEmployeeName'
      Origin = 'GroupEmployeeName, FIO'
      FixedChar = True
      Size = 250
    end
    object quEmployeeFIO: TStringField
      FieldName = 'FIO'
      Origin = 'FIO'
      FixedChar = True
      Size = 155
    end
  end
  object dsEmployee: TDataSource
    DataSet = quEmployee
    Left = 496
    Top = 152
  end
end
