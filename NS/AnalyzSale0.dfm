object fmAnalyzSale: TfmAnalyzSale
  Left = 26
  Top = 36
  Width = 728
  Height = 481
  Caption = #1040#1085#1072#1083#1080#1079' '#1087#1088#1086#1076#1072#1078
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 435
    Width = 720
    Height = 19
    Panels = <>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 720
    Height = 55
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 716
      end
      item
        Control = ToolBar2
        ImageIndex = -1
        Width = 716
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 703
      Height = 24
      AutoSize = True
      ButtonWidth = 24
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object Label1: TLabel
        Left = 0
        Top = 0
        Width = 38
        Height = 22
        AutoSize = False
        Caption = #1055#1077#1088#1080#1086#1076
      end
      object ToolButton1: TToolButton
        Left = 38
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object deDateBegin: TDateEdit
        Left = 46
        Top = 0
        Width = 89
        Height = 22
        NumGlyphs = 2
        TabOrder = 0
      end
      object deDateEnd: TDateEdit
        Left = 135
        Top = 0
        Width = 89
        Height = 22
        NumGlyphs = 2
        TabOrder = 1
      end
      object ToolButton2: TToolButton
        Left = 224
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object Label2: TLabel
        Left = 232
        Top = 0
        Width = 82
        Height = 22
        AutoSize = False
        Caption = #1048#1085#1090#1077#1088#1074#1072#1083' ('#1076#1085#1077#1081')'
      end
      object ToolButton3: TToolButton
        Left = 314
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object seDay: TSpinEdit
        Left = 322
        Top = 0
        Width = 57
        Height = 22
        MaxValue = 100
        MinValue = 1
        TabOrder = 2
        Value = 7
      end
      object ToolButton4: TToolButton
        Left = 379
        Top = 0
        Action = acShowCriteria
      end
      object ToolButton5: TToolButton
        Left = 403
        Top = 0
        Action = acStart
      end
      object ToolButton8: TToolButton
        Left = 427
        Top = 0
        Action = acPrint
      end
      object ToolButton6: TToolButton
        Left = 451
        Top = 0
        Action = acExit
      end
    end
    object ToolBar2: TToolBar
      Left = 9
      Top = 26
      Width = 703
      Height = 25
      ButtonHeight = 21
      Caption = 'ToolBar2'
      TabOrder = 1
      object ComboEdit1: TComboEdit
        Left = 0
        Top = 2
        Width = 161
        Height = 21
        GlyphKind = gkDropDown
        NumGlyphs = 1
        TabOrder = 0
        Text = 'ComboEdit1'
        OnButtonClick = ComboEdit1ButtonClick
      end
      object ToolButton7: TToolButton
        Left = 161
        Top = 2
        Width = 8
        Caption = 'ToolButton7'
        Style = tbsSeparator
      end
      object ComboEdit2: TComboEdit
        Left = 169
        Top = 2
        Width = 152
        Height = 21
        GlyphKind = gkDropDown
        NumGlyphs = 1
        TabOrder = 1
        Text = 'ComboEdit2'
        OnButtonClick = ComboEdit2ButtonClick
      end
    end
  end
  object DBChart1: TDBChart
    Left = 0
    Top = 55
    Width = 720
    Height = 380
    BackWall.Brush.Color = clWhite
    Title.Text.Strings = (
      'TDBChart')
    Title.Visible = False
    Legend.Alignment = laTop
    Legend.LegendStyle = lsSeries
    View3D = False
    View3DOptions.Elevation = 315
    View3DOptions.Orthogonal = False
    View3DOptions.Perspective = 0
    View3DOptions.Rotation = 360
    Align = alClient
    TabOrder = 2
    OnClick = DBChart1Click
  end
  object clbBuh: TCheckListBox
    Left = 16
    Top = 64
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 0
    Visible = False
    OnExit = clbBuhExit
  end
  object clbVidNakl: TCheckListBox
    Left = 184
    Top = 64
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 4
    Visible = False
    OnExit = clbVidNaklExit
  end
  object mdCriteria: TRxMemoryData
    FieldDefs = <
      item
        Name = 'NameCriteria'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'CrNo'
        DataType = ftSmallint
      end
      item
        Name = 'Tip'
        DataType = ftSmallint
      end>
    OnNewRecord = mdCriteriaNewRecord
    Left = 352
    Top = 40
    object mdCriteriaNameCriteria: TStringField
      FieldName = 'NameCriteria'
      Size = 100
    end
    object mdCriteriaCrNo: TSmallintField
      FieldName = 'CrNo'
    end
    object mdCriteriaTip: TSmallintField
      FieldName = 'Tip'
    end
  end
  object dsCriteria: TDataSource
    DataSet = mdCriteria
    Left = 352
    Top = 96
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 632
    Top = 64
    object acAddCriteria: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1082#1088#1080#1090#1077#1088#1080#1081
      OnExecute = acAddCriteriaExecute
    end
    object acDelCriteria: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1082#1088#1080#1090#1077#1088#1080#1081
      OnExecute = acDelCriteriaExecute
    end
    object acEditCriteria: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100' '#1082#1088#1080#1090#1077#1088#1080#1081
      OnExecute = acEditCriteriaExecute
    end
    object acShowCriteria: TAction
      Caption = 'acShowCriteria'
      Hint = #1050#1088#1080#1090#1077#1088#1080#1080
      ImageIndex = 24
      OnExecute = acShowCriteriaExecute
    end
    object acStart: TAction
      Caption = 'acStart'
      Hint = #1057#1092#1086#1088#1084#1080#1088#1086#1074#1072#1090#1090#1100
      ImageIndex = 1
      OnExecute = acStartExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = 'acPrint'
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
  end
  object mdCriteriaDetail: TRxMemoryData
    FieldDefs = <
      item
        Name = 'CrNo'
        DataType = ftSmallint
      end
      item
        Name = 'ItemNo'
        DataType = ftSmallint
      end
      item
        Name = 'ItemName'
        DataType = ftString
        Size = 50
      end>
    OnFilterRecord = mdCriteriaDetailFilterRecord
    Left = 424
    Top = 40
    object mdCriteriaDetailCrNo: TSmallintField
      FieldName = 'CrNo'
    end
    object mdCriteriaDetailItemNo: TSmallintField
      FieldName = 'ItemNo'
    end
    object mdCriteriaDetailItemName: TStringField
      FieldName = 'ItemName'
      Size = 50
    end
  end
  object dsCriteriaDetail: TDataSource
    DataSet = mdCriteriaDetail
    Left = 424
    Top = 96
  end
  object mdResult: TRxMemoryData
    FieldDefs = <>
    Left = 224
    Top = 140
  end
  object quQuery: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 312
    Top = 292
  end
end
