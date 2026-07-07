object fmOborotPostAllAddress: TfmOborotPostAllAddress
  Left = 48
  Top = 69
  Width = 696
  Height = 480
  Caption = #1054#1073#1086#1088#1086#1090' '#1087#1086' '#1074#1089#1077#1084' '#1090#1086#1095#1082#1072#1084' '#1082#1083#1080#1077#1085#1090#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 29
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 684
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 671
      Height = 25
      AutoSize = True
      ButtonHeight = 23
      ButtonWidth = 24
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object cePost: TComboEdit
        Tag = -1
        Left = 0
        Top = 0
        Width = 281
        Height = 23
        Ctl3D = False
        GlyphKind = gkEllipsis
        NumGlyphs = 1
        ParentCtl3D = False
        TabOrder = 2
        OnButtonClick = cePostButtonClick
        OnKeyDown = cePostKeyDown
      end
      object DateBegin: TDateTimePicker
        Left = 281
        Top = 0
        Width = 89
        Height = 23
        Date = 38883.528537465280000000
        Time = 38883.528537465280000000
        TabOrder = 0
      end
      object DateEnd: TDateTimePicker
        Left = 370
        Top = 0
        Width = 88
        Height = 23
        Date = 38883.528558078700000000
        Time = 38883.528558078700000000
        TabOrder = 1
      end
      object ToolButton1: TToolButton
        Left = 458
        Top = 0
        Action = AcExec
      end
      object ToolButton2: TToolButton
        Left = 482
        Top = 0
        Action = AcPrint
      end
      object ToolButton3: TToolButton
        Left = 506
        Top = 0
        Action = AcExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 29
    Width = 688
    Height = 417
    Align = alClient
    DataSource = dsOborotPostAllAddress
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Times New Roman'
    Font.Style = []
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = RUSSIAN_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Times New Roman'
    TitleFont.Style = []
    UseMultiTitle = True
    OnGetCellParams = DBGridEh1GetCellParams
  end
  object spOborotPostAllAddress: TStoredProc
    DatabaseName = 'Base'
    OnFilterRecord = spOborotPostAllAddressFilterRecord
    StoredProcName = 'dbo.OborotPostAllAddress'
    Left = 272
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@PostNo'
        ParamType = ptInput
        Value = '1068'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.06.2006'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '15.06.2006'
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 248
    Top = 40
    object AcExec: TAction
      Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      Hint = #1042#1099#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 1
      OnExecute = AcExecExecute
    end
    object AcPrint: TAction
      Caption = #1042' Excel'
      Hint = #1042' Excel'
      ImageIndex = 22
      OnExecute = AcPrintExecute
    end
    object AcExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = AcExitExecute
    end
  end
  object dsOborotPostAllAddress: TDataSource
    DataSet = mdOborotPostAllAddress
    Left = 136
    Top = 136
  end
  object mdOborotPostAllAddress: TRxMemoryData
    FieldDefs = <>
    Left = 376
    Top = 184
  end
  object qAddressPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select AddressNo, Address from AddressPost'
      'Where PostNo   = :PostNo and'
      '            NotWork = 0'
      'Order by Address')
    Left = 464
    Top = 48
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object qAddressPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.AddressPost.AddressNo'
    end
    object qAddressPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
end
