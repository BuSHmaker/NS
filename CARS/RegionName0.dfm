object fmSelectRegionName: TfmSelectRegionName
  Left = 197
  Top = 185
  Width = 574
  Height = 471
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1089#1077#1082#1090#1086#1088' '#1076#1083#1103' '#1074#1099#1075#1088#1091#1079#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 566
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 562
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 549
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 59
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      DesignSize = (
        549
        36)
      object cbePoint: TComboEdit
        Left = 0
        Top = 0
        Width = 241
        Height = 36
        Hint = #1047#1072#1082#1072#1079#1095#1080#1082#1080
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbePoint'
      end
      object ToolButton5: TToolButton
        Left = 241
        Top = 0
        Action = acRefresh
      end
      object ToolButton1: TToolButton
        Left = 300
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object ToolButton7: TToolButton
        Left = 308
        Top = 0
        Action = acAllSelected
      end
      object ToolButton4: TToolButton
        Left = 367
        Top = 0
        Width = 9
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 376
        Top = 0
        Action = acChoice
      end
      object ToolButton6: TToolButton
        Left = 435
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 443
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 566
    Height = 395
    Align = alClient
    DataSource = dsRegionNameForLogistic
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'PointName'
        Footers = <>
        Title.Caption = #1054#1088#1075#1072#1085#1080#1079#1072#1094#1080#1103
        Width = 168
      end
      item
        EditButtons = <>
        FieldName = 'RegionName'
        Footers = <>
        Title.Caption = #1057#1077#1082#1090#1086#1088
        Width = 248
      end
      item
        EditButtons = <>
        FieldName = 'Mark'
        Footers = <>
        Title.Caption = #1054#1090#1084#1077#1090#1082#1072
        Width = 49
      end>
  end
  object clbPoint: TCheckListBox
    Left = 248
    Top = 96
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 1
    Visible = False
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 416
    Top = 136
    object acExit: TAction
      Caption = #1054#1090#1084#1077#1085#1072
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acChoice: TAction
      Caption = #1047#1072#1075#1088#1091#1079#1080#1090#1100
      ImageIndex = 15
      ShortCut = 13
      OnExecute = acChoiceExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 1
      ShortCut = 16466
      OnExecute = acRefreshExecute
    end
    object acAllSelected: TAction
      Caption = #1042#1089#1077
      ImageIndex = 3
      ShortCut = 16449
      OnExecute = acAllSelectedExecute
    end
  end
  object spRegionNameForLogistic: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.RegionNameForLogistic'
    UpdateObject = UpdateSQL1
    Left = 152
    Top = 96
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
        Value = '08.08.2006'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '08.08.2006'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spRegionNameForLogisticPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spRegionNameForLogisticPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spRegionNameForLogisticRegionName: TStringField
      FieldName = 'RegionName'
      FixedChar = True
      Size = 10
    end
    object spRegionNameForLogisticMark: TBooleanField
      FieldName = 'Mark'
    end
  end
  object dsRegionNameForLogistic: TDataSource
    DataSet = spRegionNameForLogistic
    Left = 192
    Top = 152
  end
  object UpdateSQL1: TUpdateSQL
    Left = 208
    Top = 232
  end
end
