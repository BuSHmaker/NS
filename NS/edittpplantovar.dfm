object fmEditTPPlanTovar: TfmEditTPPlanTovar
  Left = 491
  Top = 300
  Width = 1146
  Height = 637
  BorderIcons = [biSystemMenu, biMinimize, biMaximize, biHelp]
  Caption = #1055#1083#1072#1085' '#1087#1086' '#1090#1086#1074#1072#1088#1091' '#1074' '#1090#1086#1088#1075#1086#1074#1099#1093' '#1090#1086#1095#1082#1072#1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poMainFormCenter
  OnClose = FormClose
  PixelsPerInch = 120
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 43
    Width = 1138
    Height = 142
    Align = alTop
    TabOrder = 0
    object Label7: TLabel
      Left = 190
      Top = 15
      Width = 41
      Height = 16
      Caption = #1052#1077#1089#1103#1094
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 434
      Top = 15
      Width = 23
      Height = 16
      Caption = #1043#1086#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 10
      Top = 15
      Width = 114
      Height = 16
      Caption = #1055#1077#1088#1080#1086#1076' '#1076#1077#1081#1089#1090#1074#1080#1103
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 10
      Top = 55
      Width = 135
      Height = 16
      Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 224
      Top = 51
      Width = 7
      Height = 16
      Caption = #1089
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 441
      Top = 51
      Width = 16
      Height = 16
      Caption = #1087#1086
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 10
      Top = 95
      Width = 41
      Height = 16
      Caption = #1058#1086#1074#1072#1088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBText1: TDBText
      Left = 256
      Top = 15
      Width = 177
      Height = 26
      DataField = 'MonthLC'
      DataSource = DataProject_ptp.dsTPPlan
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText2: TDBText
      Left = 480
      Top = 15
      Width = 169
      Height = 26
      DataField = 'YearNo'
      DataSource = DataProject_ptp.dsTPPlan
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText3: TDBText
      Left = 256
      Top = 51
      Width = 177
      Height = 22
      DataField = 'PrevBeginData'
      DataSource = DataProject_ptp.dsTPPlan
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText4: TDBText
      Left = 480
      Top = 51
      Width = 169
      Height = 22
      DataField = 'PrevEndData'
      DataSource = DataProject_ptp.dsTPPlan
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText5: TDBText
      Left = 72
      Top = 95
      Width = 489
      Height = 26
      DataField = 'NameTovar'
      DataSource = DataProject_ptp.dsFillMonthPlanTovar
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 578
      Top = 95
      Width = 173
      Height = 16
      Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' '#1089#1077#1079#1086#1085#1085#1086#1089#1090#1080
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBText6: TDBText
      Left = 760
      Top = 96
      Width = 105
      Height = 25
      DataField = 'ReCulcKoef'
      DataSource = DataProject_ptp.dsFillMonthPlanGroup
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 185
    Width = 1138
    Height = 398
    Align = alClient
    TabOrder = 1
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 1136
      Height = 396
      Align = alClient
      DataSource = DataProject_ptp.dsFillMonthPlanTovar
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -13
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = [fsBold]
      FooterRowCount = 1
      OptionsEh = [dghFixed3D, dghFooter3D, dghHighlightFocus, dghClearSelection, dghDialogFind]
      ParentFont = False
      SumList.Active = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnKeyDown = DBGridEh1KeyDown
      OnKeyPress = DBGridEh1KeyPress
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          Color = cl3DLight
          EditButtons = <>
          FieldName = 'TradePointNo'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1050#1086#1076
          Title.TitleButton = True
          Width = 46
        end
        item
          Color = cl3DLight
          EditButtons = <>
          FieldName = 'Address'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1040#1076#1088#1077#1089
          Title.TitleButton = True
          Width = 197
        end
        item
          Color = cl3DLight
          EditButtons = <>
          FieldName = 'MainOrganization'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1102#1088#1080#1076#1080#1095#1077#1089#1082#1086#1075#1086' '#1083#1080#1094#1072
          Title.TitleButton = True
          Width = 187
        end
        item
          Color = cl3DLight
          EditButtons = <>
          FieldName = 'PlanCategoryName'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1050#1072#1090#1077#1075#1086#1088#1080#1103' '#1087#1083#1072#1085#1080#1088#1086#1074#1072#1085#1080#1103
          Title.TitleButton = True
          Width = 108
        end
        item
          Color = cl3DLight
          EditButtons = <>
          FieldName = 'PlanMatrix'
          Footer.Value = #1048#1058#1054#1043#1054':'
          Footer.ValueType = fvtStaticText
          Footers = <>
          ReadOnly = True
          Title.Caption = #1055#1083#1072#1085#1080#1088#1091#1077#1084#1086#1077' '#1082#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1087#1086' '#1084#1072#1090#1088#1080#1094#1077
          Width = 109
        end
        item
          Color = cl3DLight
          EditButtons = <>
          FieldName = 'Kol'
          Footer.FieldName = 'Kol'
          Footer.ToolTips = True
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076'|'#1082#1086#1083'-'#1074#1086
          Width = 85
        end
        item
          Color = cl3DLight
          EditButtons = <>
          FieldName = 'Summa'
          Footer.EndEllipsis = True
          Footer.FieldName = 'Summa'
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076'|'#1089#1091#1084#1084#1072
          Width = 97
        end
        item
          Color = clWhite
          EditButtons = <>
          FieldName = 'PlanCount'
          Footer.Color = cl3DLight
          Footer.EndEllipsis = True
          Footer.FieldName = 'PlanCount'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1055#1083#1072#1085'|'#1082#1086#1083'-'#1074#1086
          Width = 78
        end
        item
          Color = clWhite
          EditButtons = <>
          FieldName = 'AVGPrice'
          Footer.Color = cl3DLight
          Footer.FieldName = 'AVGPrice'
          Footer.ValueType = fvtAvg
          Footers = <>
          Title.Caption = #1055#1083#1072#1085'|'#1089#1088#1077#1076#1085#1103#1103' '#1094#1077#1085#1072
          Width = 75
        end
        item
          Color = cl3DLight
          EditButtons = <>
          FieldName = 'PlanSumma'
          Footer.EndEllipsis = True
          Footer.FieldName = 'PlanSumma'
          Footer.ValueType = fvtSum
          Footers = <>
          ReadOnly = True
          Title.Caption = #1055#1083#1072#1085'|'#1089#1091#1084#1084#1072
          Width = 82
        end>
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1138
    Height = 43
    AutoSize = True
    ButtonHeight = 39
    ButtonWidth = 128
    Caption = 'ToolBar1'
    Images = DataProject.ImageListForForms
    ShowCaptions = True
    TabOrder = 2
    object ToolButton6: TToolButton
      Left = 0
      Top = 2
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton3: TToolButton
      Left = 8
      Top = 2
      Action = aDel
    end
    object ToolButton2: TToolButton
      Left = 136
      Top = 2
      Action = aReCulcAVGPrice
    end
    object ToolButton7: TToolButton
      Left = 264
      Top = 2
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 272
      Top = 2
      Action = aExit
    end
  end
  object ActionList1: TActionList
    Images = DataProject.ImageListForForms
    Left = 328
    Top = 264
    object aDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 2
      ShortCut = 46
      OnExecute = aDelExecute
    end
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aReCulcAVGPrice: TAction
      Caption = #1055#1077#1088#1077#1089#1095#1080#1090#1072#1090#1100' '#1094#1077#1085#1091
      ImageIndex = 5
      ShortCut = 16466
      OnExecute = aReCulcAVGPriceExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 264
    Top = 312
    object N2: TMenuItem
      Action = aDel
    end
    object N3: TMenuItem
      Action = aReCulcAVGPrice
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = aExit
    end
  end
end
