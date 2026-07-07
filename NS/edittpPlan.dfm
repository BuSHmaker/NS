object fmEditTPPlan: TfmEditTPPlan
  Left = 78
  Top = 198
  Width = 959
  Height = 637
  BorderIcons = [biSystemMenu, biMinimize, biMaximize, biHelp]
  Caption = #1055#1083#1072#1085' '#1087#1086' '#1090#1086#1088#1075#1086#1074#1099#1084' '#1090#1086#1095#1082#1072#1084' '#1080' '#1090#1086#1074#1072#1088#1072#1084
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poMainFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 40
    Width = 943
    Height = 115
    Align = alTop
    TabOrder = 0
    object Label7: TLabel
      Left = 156
      Top = 12
      Width = 33
      Height = 13
      Caption = #1052#1077#1089#1103#1094
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 359
      Top = 12
      Width = 18
      Height = 13
      Caption = #1043#1086#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 8
      Top = 12
      Width = 88
      Height = 13
      Caption = #1055#1077#1088#1080#1086#1076' '#1076#1077#1081#1089#1090#1074#1080#1103
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 8
      Top = 45
      Width = 105
      Height = 13
      Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 182
      Top = 41
      Width = 6
      Height = 13
      Caption = #1089
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 365
      Top = 41
      Width = 12
      Height = 13
      Caption = #1087#1086
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 8
      Top = 77
      Width = 142
      Height = 13
      Caption = #1042#1080#1076#1099' '#1088#1072#1089#1093#1086#1076#1085#1099#1093' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object RxDBLookupCombo3: TRxDBLookupCombo
      Left = 208
      Top = 10
      Width = 138
      Height = 23
      DropDownCount = 12
      DataField = 'MonthLC'
      DataSource = DataProject_ptp.dsTPPlan
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object RxDBCalcEdit1: TRxDBCalcEdit
      Left = 390
      Top = 10
      Width = 138
      Height = 20
      DataField = 'YearNo'
      DataSource = DataProject_ptp.dsTPPlan
      DecimalPlaces = 0
      DisplayFormat = '0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ButtonWidth = 0
      MaxValue = 2040.000000000000000000
      MinValue = 2010.000000000000000000
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
      ZeroEmpty = False
    end
    object DBDateEdit1: TDBDateEdit
      Left = 208
      Top = 41
      Width = 138
      Height = 20
      DataField = 'PrevBeginData'
      DataSource = DataProject_ptp.dsTPPlan
      ButtonWidth = 17
      NumGlyphs = 2
      TabOrder = 2
    end
    object DBDateEdit2: TDBDateEdit
      Left = 390
      Top = 41
      Width = 138
      Height = 20
      DataField = 'PrevEndData'
      DataSource = DataProject_ptp.dsTPPlan
      ButtonWidth = 17
      NumGlyphs = 2
      TabOrder = 3
    end
    object dbceVidNaklR: TRxDBComboEdit
      Left = 208
      Top = 72
      Width = 320
      Height = 20
      DataField = 'VidRashNaklList'
      DataSource = DataProject_ptp.dsTPPlan
      ButtonWidth = 17
      NumGlyphs = 1
      TabOrder = 4
      OnButtonClick = dbceVidNaklRButtonClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 155
    Width = 943
    Height = 443
    Align = alClient
    TabOrder = 1
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 941
      Height = 441
      Align = alClient
      DataSource = DataProject_ptp.dsFillMonthPlanGroup
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = [fsBold]
      FooterRowCount = 1
      OptionsEh = [dghFixed3D, dghFooter3D, dghHighlightFocus, dghClearSelection, dghDialogFind]
      ParentFont = False
      ReadOnly = True
      SumList.Active = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnDblClick = aEditExecute
      OnKeyDown = DBGridEh1KeyDown
      OnKeyPress = DBGridEh1KeyPress
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'TovarNo'
          Footers = <>
          Title.Caption = #1050#1086#1076
          Title.TitleButton = True
          Width = 37
        end
        item
          EditButtons = <>
          FieldName = 'NameTovar'
          Footers = <>
          Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
          Title.TitleButton = True
          Width = 219
        end
        item
          EditButtons = <>
          FieldName = 'CompanyName'
          Footers = <>
          Title.Caption = #1041#1088#1077#1085#1076
          Title.TitleButton = True
          Width = 101
        end
        item
          EditButtons = <>
          FieldName = 'ReCulcKoef'
          Footer.Value = #1048#1058#1054#1043#1054':'
          Footer.ValueType = fvtStaticText
          Footers = <>
          Title.Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' '#1089#1077#1079#1086#1085#1085#1086#1089#1090#1080
          Width = 88
        end
        item
          EditButtons = <>
          FieldName = 'Kol'
          Footer.FieldName = 'Kol'
          Footer.ToolTips = True
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076'|'#1082#1086#1083'-'#1074#1086
          Width = 69
        end
        item
          EditButtons = <>
          FieldName = 'Summa'
          Footer.EndEllipsis = True
          Footer.FieldName = 'Summa'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076'|'#1089#1091#1084#1084#1072
          Width = 69
        end
        item
          EditButtons = <>
          FieldName = 'PlanCount'
          Footer.EndEllipsis = True
          Footer.FieldName = 'PlanCount'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1055#1083#1072#1085'|'#1082#1086#1083'-'#1074#1086
          Width = 70
        end
        item
          EditButtons = <>
          FieldName = 'PlanSumma'
          Footer.EndEllipsis = True
          Footer.FieldName = 'PlanSumma'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Caption = #1055#1083#1072#1085'|'#1089#1091#1084#1084#1072
          Width = 80
        end
        item
          EditButtons = <>
          FieldName = 'TradePointCount'
          Footers = <>
          Title.Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1090#1086#1088#1075#1086#1074#1099#1093' '#1090#1086#1095#1077#1082
          Width = 74
        end>
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 943
    Height = 40
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 105
    Caption = 'ToolBar1'
    Images = DataProject.ImageListForForms
    ShowCaptions = True
    TabOrder = 2
    object ToolButton1: TToolButton
      Left = 0
      Top = 2
      Action = aReCulc
      Caption = #1056#1072#1089#1095#1080#1090#1072#1090#1100' '#1087#1083#1072#1085
    end
    object ToolButton6: TToolButton
      Left = 105
      Top = 2
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton9: TToolButton
      Left = 113
      Top = 2
      Action = aAddTradePoint
    end
    object ToolButton10: TToolButton
      Left = 218
      Top = 2
      Action = aAddTovar
    end
    object ToolButton11: TToolButton
      Left = 323
      Top = 2
      Action = aReCulcPrice
    end
    object ToolButton2: TToolButton
      Left = 428
      Top = 2
      Action = aEdit
    end
    object ToolButton3: TToolButton
      Left = 533
      Top = 2
      Action = aDel
    end
    object ToolButton7: TToolButton
      Left = 638
      Top = 2
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton5: TToolButton
      Left = 646
      Top = 2
      Action = aDelAll
    end
    object ToolButton8: TToolButton
      Left = 751
      Top = 2
      Width = 8
      Caption = 'ToolButton8'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 759
      Top = 2
      Action = aExit
    end
  end
  object ActionList1: TActionList
    Images = DataProject.ImageListForForms
    Left = 328
    Top = 264
    object aReCulc: TAction
      Caption = #1056#1072#1089#1095#1080#1090#1072#1090#1100' '#1087#1083#1072#1085' '#1072#1074#1090#1086#1084#1072#1090#1080#1095#1077#1089#1082#1080
      ImageIndex = 6
      ShortCut = 45
      OnExecute = aReCulcExecute
    end
    object aEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 1
      ShortCut = 13
      OnExecute = aEditExecute
    end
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
    object aDelAll: TAction
      Caption = #1054#1095#1080#1089#1090#1080#1090#1100' '#1076#1086#1082#1091#1084#1077#1085#1090
      Hint = #1044#1086#1073#1072#1074#1080#1090#1100' '#1090#1086#1074#1072#1088
      ImageIndex = 0
      ShortCut = 16463
      OnExecute = aDelAllExecute
    end
    object aAddTradePoint: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1090#1086#1095#1082#1091
      Hint = #1044#1086#1073#1072#1074#1080#1090#1100' '#1090#1086#1088#1075#1086#1074#1091#1102' '#1090#1086#1095#1082#1091
      ImageIndex = 7
      ShortCut = 16464
      OnExecute = aAddTradePointExecute
    end
    object aAddTovar: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1090#1086#1074#1072#1088
      ImageIndex = 8
      ShortCut = 16468
      OnExecute = aAddTovarExecute
    end
    object aReCulcPrice: TAction
      Caption = #1055#1077#1088#1077#1089#1095#1080#1090#1072#1090#1100' '#1094#1077#1085#1091
      ImageIndex = 5
      ShortCut = 16466
      OnExecute = aReCulcPriceExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 264
    Top = 312
    object N1: TMenuItem
      Action = aReCulc
    end
    object N8: TMenuItem
      Action = aAddTradePoint
    end
    object N10: TMenuItem
      Action = aAddTovar
    end
    object N9: TMenuItem
      Caption = '-'
    end
    object N12: TMenuItem
      Action = aReCulcPrice
    end
    object N11: TMenuItem
      Caption = '-'
    end
    object N2: TMenuItem
      Action = aDel
    end
    object N3: TMenuItem
      Action = aEdit
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N7: TMenuItem
      Action = aDelAll
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = aExit
    end
  end
end
