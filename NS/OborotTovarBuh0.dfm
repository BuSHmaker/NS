object fmOborotTovarBuh: TfmOborotTovarBuh
  Left = 115
  Top = 208
  Width = 766
  Height = 514
  Caption = 'fmOborotTovarBuh'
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
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 758
    Height = 434
    Align = alClient
    DataSource = OborotTovarParty
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        Title.Caption = #1050#1086#1076
        Width = 52
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 370
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolOst'
        Title.Caption = #1054#1089#1090#1072#1090#1086#1082
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PriceIn'
        Title.Caption = #1062#1077#1085#1072
        Width = 76
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PartyNo'
        Title.Caption = #1055#1072#1088#1090#1080#1103
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NamePost'
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateParty'
        Title.Caption = #1044#1072#1090#1072' '#1087#1072#1088#1090#1080#1080
        Width = 80
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 758
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 754
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 741
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      DesignSize = (
        741
        22)
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Action = acOk
      end
      object ToolButton1: TToolButton
        Left = 23
        Top = 0
        Action = acExit
      end
      object ToolButton2: TToolButton
        Left = 46
        Top = 0
        Width = 11
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object Label1: TLabel
        Left = 57
        Top = 0
        Width = 106
        Height = 22
        Anchors = [akLeft, akTop, akBottom]
        AutoSize = False
        Caption = 'Label1'
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 462
    Width = 758
    Height = 19
    Panels = <>
  end
  object OborotTovarParty: TDataSource
    DataSet = spOborotTovarBuh
    Left = 304
    Top = 240
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 592
    Top = 208
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acOk: TAction
      Caption = #1054#1050
      ImageIndex = 15
      OnExecute = acOkExecute
    end
    object acCountSumma: TAction
      Caption = #1057#1091#1084#1084#1072
      OnExecute = acCountSummaExecute
    end
    object acSetFilter: TAction
      Caption = #1060#1080#1083#1100#1090#1088' '#1087#1086' '#1087#1086#1089#1090#1072#1074#1097#1080#1082#1091
      OnExecute = acSetFilterExecute
    end
    object acDelFilter: TAction
      Caption = #1059#1073#1088#1072#1090#1100' '#1092#1080#1083#1100#1090#1088' '#1087#1086' '#1087#1086#1089#1090#1072#1074#1097#1080#1082#1091
      OnExecute = acDelFilterExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 352
    Top = 112
    object N1: TMenuItem
      Action = acCountSumma
    end
    object N2: TMenuItem
      Action = acSetFilter
    end
    object N3: TMenuItem
      Action = acDelFilter
    end
  end
  object spOborotTovarBuh: TStoredProc
    OnCalcFields = spOborotTovarBuhCalcFields
    DatabaseName = 'Base'
    OnFilterRecord = spOborotTovarBuhFilterRecord
    StoredProcName = 'dbo.OborotTovarBuh'
    Left = 304
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end>
    object spOborotTovarBuhTovarNo: TSmallintField
      FieldName = 'TovarNo'
      ReadOnly = True
    end
    object spOborotTovarBuhNameTovar: TStringField
      FieldName = 'NameTovar'
      ReadOnly = True
      Size = 50
    end
    object spOborotTovarBuhPartyNo: TStringField
      FieldName = 'PartyNo'
      ReadOnly = True
    end
    object spOborotTovarBuhKolPrih: TBCDField
      FieldName = 'KolPrih'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spOborotTovarBuhKolRas: TBCDField
      FieldName = 'KolRas'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spOborotTovarBuhKolPrihB: TBCDField
      FieldName = 'KolPrihB'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spOborotTovarBuhKolRasB: TBCDField
      FieldName = 'KolRasB'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spOborotTovarBuhKolOstC: TBCDField
      FieldName = 'KolOstC'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spOborotTovarBuhKolOstCB: TBCDField
      FieldName = 'KolOstCB'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spOborotTovarBuhPriceIn: TBCDField
      FieldName = 'PriceIn'
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object spOborotTovarBuhNamePost: TStringField
      FieldName = 'NamePost'
      ReadOnly = True
      Size = 30
    end
    object spOborotTovarBuhDateParty: TDateTimeField
      FieldName = 'DateParty'
      ReadOnly = True
    end
    object spOborotTovarBuhKolOst: TBCDField
      FieldKind = fkCalculated
      FieldName = 'KolOst'
      ReadOnly = True
      Size = 3
      Calculated = True
    end
    object spOborotTovarBuhTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object spOborotTovarBuhPriceInRound: TBCDField
      FieldName = 'PriceInRound'
      Precision = 18
      Size = 6
    end
  end
end
