object fmMain: TfmMain
  Left = 111
  Top = 241
  Width = 705
  Height = 159
  Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1090#1086#1095#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = mmMenu
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 79
    Width = 697
    Height = 22
    Panels = <
      item
        Text = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
        Width = 250
      end
      item
        Text = #1059#1088#1086#1074#1077#1085#1100' '#1076#1086#1089#1090#1091#1087#1072
        Width = 150
      end
      item
        Text = #1041#1072#1079#1072' '#1076#1072#1085#1085#1099#1093
        Width = 50
      end>
  end
  object DBChart1: TDBChart
    Left = 0
    Top = 0
    Width = 697
    Height = 79
    AllowPanning = pmNone
    AllowZoom = False
    BackWall.Brush.Color = clWhite
    BackWall.Brush.Style = bsClear
    BackWall.Pen.Visible = False
    Title.Text.Strings = (
      'TDBChart')
    AxisVisible = False
    ClipPoints = False
    Frame.Visible = False
    View3DOptions.Elevation = 315
    View3DOptions.Orthogonal = False
    View3DOptions.Perspective = 0
    View3DOptions.Rotation = 360
    View3DWalls = False
    Align = alClient
    TabOrder = 1
    Visible = False
    object Series1: TPieSeries
      Marks.ArrowLength = 8
      Marks.Visible = True
      DataSource = DataProject.quTypePopulatedPoint
      SeriesColor = clRed
      XLabelsSource = 'TypePopulatedPointName'
      OtherSlice.Text = 'Other'
      PieValues.DateTime = False
      PieValues.Name = 'Pie'
      PieValues.Multiplier = 1.000000000000000000
      PieValues.Order = loNone
      PieValues.ValueSource = 'TypePopulatedPointNo'
    end
  end
  object mmMenu: TMainMenu
    Left = 352
    Top = 8
    object topTradePoint: TMenuItem
      Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1090#1086#1095#1082#1080
      ImageIndex = 0
      object PopulatedPointList: TMenuItem
        Action = aTradePointList
      end
      object TypeTradepoint: TMenuItem
        Action = aTypeTradePoint
      end
      object N15: TMenuItem
        Caption = #1050#1072#1085#1072#1083#1099' '#1089#1073#1099#1090#1072
        OnClick = N15Click
      end
    end
    object N6: TMenuItem
      Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082#1080
      ImageIndex = 7
      object N7: TMenuItem
        Action = aListEmployee
      end
      object N8: TMenuItem
        Action = aGroupEmployee
      end
      object N9: TMenuItem
        Action = aJobTitle
      end
      object N13: TMenuItem
        Caption = #1055#1088#1080#1074#1103#1079#1082#1072' '#1090#1086#1095#1077#1082' '#1087#1086' '#1076#1085#1103#1084' '#1085#1077#1076#1077#1083#1080
        ShortCut = 16457
        OnClick = N13Click
      end
      object N14: TMenuItem
        Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1077' '#1087#1086#1089#1077#1097#1077#1085#1080#1081' '#1090#1086#1088#1075#1086#1074#1099#1093' '#1090#1086#1095#1077#1082
        ShortCut = 16466
        OnClick = N14Click
      end
    end
    object TerritorialFission: TMenuItem
      Caption = #1058#1077#1088#1088#1080#1090#1086#1088#1080#1103
      ImageIndex = 7
      ShortCut = 16463
      object N2: TMenuItem
        Action = aState
      end
      object TerritorialFissiondd: TMenuItem
        Action = aRegion
      end
      object N3: TMenuItem
        Action = aPopulatedPoint
      end
      object N4: TMenuItem
        Action = aTradeRegion
      end
      object N5: TMenuItem
        Action = aTypePopulatedPoint
      end
    end
    object References: TMenuItem
      Caption = #1057#1087#1088#1072#1074#1086#1095#1085#1080#1082#1080
      ImageIndex = 17
      object WeekDays: TMenuItem
        Action = aWeekDays
      end
      object PlanCategory: TMenuItem
        Action = aPlanCategory
      end
      object N10: TMenuItem
        Action = aGroupDistribution
      end
    end
    object N12: TMenuItem
      Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1072
      object N11: TMenuItem
        Action = aUsers
      end
      object aLogTable1: TMenuItem
        Action = aLogTable
      end
    end
    object N1: TMenuItem
      Action = aExit
    end
  end
  object ActionList1: TActionList
    Images = DataProject.ImageList
    Left = 480
    Top = 8
    object aPlanCategory: TAction
      Category = 'References'
      Caption = #1050#1072#1090#1077#1075#1086#1088#1080#1080' '#1087#1083#1072#1085#1080#1088#1086#1074#1072#1085#1080#1103
      ImageIndex = 1
      ShortCut = 16459
      OnExecute = aPlanCategoryExecute
    end
    object aWeekDays: TAction
      Category = 'References'
      Caption = #1044#1085#1080' '#1085#1077#1076#1077#1083#1080
      ImageIndex = 2
      ShortCut = 16462
      OnExecute = aWeekDaysExecute
    end
    object aState: TAction
      Category = 'TerritorialFission'
      Caption = #1054#1073#1083#1072#1089#1090#1080
      ImageIndex = 6
      ShortCut = 16463
      OnExecute = aStateExecute
    end
    object aRegion: TAction
      Category = 'TerritorialFission'
      Caption = #1056#1072#1081#1086#1085#1099
      ImageIndex = 7
      ShortCut = 16458
      OnExecute = aRegionExecute
    end
    object aPopulatedPoint: TAction
      Category = 'TerritorialFission'
      Caption = #1053#1072#1089#1077#1083#1077#1085#1085#1099#1077' '#1087#1091#1085#1082#1090#1099
      ImageIndex = 14
      ShortCut = 16464
      OnExecute = aPopulatedPointExecute
    end
    object aTradePointList: TAction
      Category = 'TradePoint'
      Caption = #1057#1087#1080#1089#1086#1082
      ImageIndex = 7
      ShortCut = 16467
      OnExecute = aTradePointListExecute
    end
    object aTypeTradePoint: TAction
      Category = 'TradePoint'
      Caption = #1058#1080#1087#1099
      ImageIndex = 18
      ShortCut = 16468
      OnExecute = aTypeTradePointExecute
    end
    object aTimetableOfDelivery: TAction
      Category = 'TradePoint'
      Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1077
      Enabled = False
      ImageIndex = 9
      ShortCut = 16466
      Visible = False
    end
    object aTradeRegion: TAction
      Category = 'TerritorialFission'
      Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1088#1077#1075#1080#1086#1085#1099
      ImageIndex = 13
      ShortCut = 16465
      OnExecute = aTradeRegionExecute
    end
    object aListEmployee: TAction
      Category = 'Employee'
      Caption = #1057#1087#1080#1089#1086#1082
      ImageIndex = 3
      ShortCut = 16453
      OnExecute = aListEmployeeExecute
    end
    object aGroupEmployee: TAction
      Category = 'Employee'
      Caption = #1043#1088#1091#1087#1087#1099
      ImageIndex = 17
      ShortCut = 16455
      OnExecute = aGroupEmployeeExecute
    end
    object aJobTitle: TAction
      Category = 'Employee'
      Caption = #1044#1086#1083#1078#1085#1086#1089#1090#1080
      ImageIndex = 11
      ShortCut = 16468
      OnExecute = aJobTitleExecute
    end
    object aExit: TAction
      Category = 'Exit'
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 19
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aTypePopulatedPoint: TAction
      Category = 'TerritorialFission'
      Caption = #1058#1080#1087#1099' '#1085#1072#1089#1077#1083#1077#1085#1085#1099#1093' '#1087#1091#1085#1082#1090#1086#1074
      ImageIndex = 3
      ShortCut = 16472
      OnExecute = aTypePopulatedPointExecute
    end
    object aUsers: TAction
      Category = 'System'
      Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1080
      ImageIndex = 3
      ShortCut = 16469
      OnExecute = aUsersExecute
    end
    object aLogTable: TAction
      Category = 'System'
      Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100#1089#1082#1072#1103' '#1072#1082#1090#1080#1074#1085#1086#1089#1090#1100
      ShortCut = 16460
      OnExecute = aLogTableExecute
    end
    object aGroupDistribution: TAction
      Category = 'References'
      Caption = #1043#1088#1091#1087#1087#1099' '#1076#1080#1089#1090#1088#1080#1073#1091#1094#1080#1080
      ShortCut = 16452
      OnExecute = aGroupDistributionExecute
    end
  end
end
