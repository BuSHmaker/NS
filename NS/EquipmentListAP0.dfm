object fmEquipmentListAP: TfmEquipmentListAP
  Left = 103
  Top = 198
  Width = 841
  Height = 525
  Caption = #1054#1073#1086#1088#1091#1076#1086#1074#1072#1085#1080#1077' '#1085#1072' '#1090#1086#1095#1082#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 833
    Height = 42
    AutoSize = True
    ButtonHeight = 40
    ButtonWidth = 71
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 1
    object ToolButton3: TToolButton
      Left = 0
      Top = 0
      Action = acRefresh
      Visible = False
    end
    object ToolButton2: TToolButton
      Left = 71
      Top = 0
      Action = acPrint
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton1: TToolButton
      Left = 142
      Top = 0
      Action = acExit
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 42
    Width = 833
    Height = 41
    Align = alTop
    TabOrder = 2
    object Edit1: TEdit
      Left = 24
      Top = 8
      Width = 241
      Height = 25
      ReadOnly = True
      TabOrder = 0
      Text = 'Edit1'
    end
    object Edit2: TEdit
      Left = 296
      Top = 8
      Width = 505
      Height = 25
      ReadOnly = True
      TabOrder = 1
      Text = 'Edit2'
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 83
    Width = 833
    Height = 409
    Align = alClient
    AllowedOperations = [alopUpdateEh]
    AutoFitColWidths = True
    DataSource = dsTovar
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghAutoSortMarking, dghMultiSortMarking, dghDialogFind]
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = DBGridEh1KeyDown
    Columns = <
      item
        EditButtons = <>
        FieldName = 'IsPrint'
        Footers = <>
        Title.Caption = #1053#1072' '#1087#1077#1095#1072#1090#1100
      end
      item
        EditButtons = <>
        FieldName = 'NameTovar'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 300
      end
      item
        EditButtons = <>
        FieldName = 'Kol'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050#1086#1083'-'#1074#1086
      end
      item
        EditButtons = <>
        FieldName = 'PriceIn'
        Footers = <>
        Title.Caption = #1062#1077#1085#1072
      end
      item
        EditButtons = <>
        FieldName = 'TovarNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050#1086#1076' '#1090#1086#1074#1072#1088#1072
      end
      item
        EditButtons = <>
        FieldName = 'SeriesNumber'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1057#1077#1088#1080#1081#1085#1099#1081' '#8470
      end
      item
        EditButtons = <>
        FieldName = 'InventoryNumber'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1048#1085#1074#1077#1085#1090#1072#1088#1085#1099#1081' '#8470
      end
      item
        EditButtons = <>
        FieldName = 'PartyNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1072#1088#1090#1080#1103
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 624
    Top = 200
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100' '
      ImageIndex = 37
      ShortCut = 116
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
    object acSelect: TAction
      Caption = #1042#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077
      ImageIndex = 3
      OnExecute = acSelectExecute
    end
    object acUnSelect: TAction
      Caption = #1057#1085#1103#1090#1100' '#1074#1099#1076#1077#1083#1077#1085#1080#1077
      ImageIndex = 4
      OnExecute = acUnSelectExecute
    end
  end
  object mdTovar: TRxMemoryData
    FieldDefs = <>
    Left = 264
    Top = 224
    object mdTovarIsPrint: TBooleanField
      FieldName = 'IsPrint'
    end
    object mdTovarTovarNo: TIntegerField
      FieldName = 'TovarNo'
    end
    object mdTovarNameTovar: TStringField
      DisplayWidth = 300
      FieldName = 'NameTovar'
      Size = 300
    end
    object mdTovarKol: TBCDField
      FieldName = 'Kol'
      DisplayFormat = '0.000'
    end
    object mdTovarSeriesNumber: TStringField
      FieldName = 'SeriesNumber'
    end
    object mdTovarInventoryNumber: TStringField
      FieldName = 'InventoryNumber'
    end
    object mdTovarPartyNo: TStringField
      FieldName = 'PartyNo'
    end
    object mdTovarPriceIn: TBCDField
      FieldName = 'PriceIn'
    end
  end
  object dsTovar: TDataSource
    DataSet = mdTovar
    Left = 264
    Top = 288
  end
  object PopupMenu1: TPopupMenu
    Left = 624
    Top = 264
    object N1: TMenuItem
      Action = acSelect
    end
    object N2: TMenuItem
      Action = acUnSelect
    end
  end
end
