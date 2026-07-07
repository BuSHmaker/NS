object frmOborotTovarBuh: TfrmOborotTovarBuh
  Left = 245
  Top = 226
  Width = 717
  Height = 435
  Caption = #1041#1091#1093#1075#1072#1083#1090#1077#1088#1089#1082#1080#1077' '#1086#1089#1090#1072#1090#1082#1080' '#1090#1086#1074#1072#1088#1072' '#1085#1072' '#1076#1072#1090#1091
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 709
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 705
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 692
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Ctl3D = False
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object DateEd: TDateTimePicker
        Left = 0
        Top = 0
        Width = 89
        Height = 22
        Date = 38741.473870671300000000
        Time = 38741.473870671300000000
        TabOrder = 0
      end
      object ToolButton2: TToolButton
        Left = 89
        Top = 0
        Action = AcExec
      end
      object ToolButton3: TToolButton
        Left = 112
        Top = 0
        Action = AcPrint
      end
      object ToolButton1: TToolButton
        Left = 135
        Top = 0
        Action = AcExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 28
    Width = 709
    Height = 380
    Align = alClient
    Ctl3D = False
    DataSource = dsOborotTovarBuh
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    ParentCtl3D = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'PointNo'
        Footers = <>
        Width = 45
      end
      item
        EditButtons = <>
        FieldName = 'TovarNo'
        Footers = <>
        Width = 63
      end
      item
        EditButtons = <>
        FieldName = 'NameTovar'
        Footers = <>
        Width = 253
      end
      item
        EditButtons = <>
        FieldName = 'PartyNo'
        Footers = <>
      end
      item
        EditButtons = <>
        FieldName = 'PriceIn'
        Footers = <>
        Width = 66
      end
      item
        EditButtons = <>
        FieldName = 'DateParty'
        Footers = <>
        Width = 77
      end
      item
        EditButtons = <>
        FieldName = 'KolOstBuh'
        Footers = <>
        Width = 66
      end
      item
        EditButtons = <>
        FieldName = 'SumOst'
        Footers = <>
      end>
  end
  object dsOborotTovarBuh: TDataSource
    DataSet = spOborotTovarBuh
    Left = 128
    Top = 152
  end
  object spOborotTovarBuh: TStoredProc
    OnCalcFields = spOborotTovarBuhCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OborotTovarBuh'
    Left = 128
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = 38741d
      end>
    object spOborotTovarBuhPointNo: TSmallintField
      DisplayLabel = #1050#1086#1076
      FieldName = 'PointNo'
    end
    object spOborotTovarBuhTovarNo: TSmallintField
      DisplayLabel = #1050#1086#1076' '#1090#1086#1074#1072#1088#1072
      FieldName = 'TovarNo'
    end
    object spOborotTovarBuhNameTovar: TStringField
      DisplayLabel = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1086#1074#1072#1088#1072
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 100
    end
    object spOborotTovarBuhPartyNo: TStringField
      DisplayLabel = #8470' '#1087#1072#1088#1090#1080#1080
      FieldName = 'PartyNo'
      FixedChar = True
    end
    object spOborotTovarBuhPriceIn: TBCDField
      DisplayLabel = #1062#1077#1085#1072' '#1074#1093'.'
      FieldName = 'PriceIn'
      Precision = 18
    end
    object spOborotTovarBuhDateParty: TDateTimeField
      DisplayLabel = #1044#1072#1090#1072' '#1087#1088#1080#1093#1086#1076#1072
      FieldName = 'DateParty'
    end
    object spOborotTovarBuhKolOstBuh: TBCDField
      DisplayLabel = #1054#1089#1090#1072#1090#1086#1082
      FieldName = 'KolOstBuh'
      Precision = 32
      Size = 3
    end
    object spOborotTovarBuhSumOst: TCurrencyField
      DisplayLabel = #1057#1091#1084#1084#1072
      FieldKind = fkCalculated
      FieldName = 'SumOst'
      Calculated = True
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 264
    Top = 104
    object AcExec: TAction
      Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      Hint = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 1
      OnExecute = AcExecExecute
    end
    object AcExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = AcExitExecute
    end
    object AcPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = AcPrintExecute
    end
  end
end
