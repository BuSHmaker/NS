object fmEditTPReCulcKoef: TfmEditTPReCulcKoef
  Left = 171
  Top = 206
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090#1099' '#1087#1077#1088#1077#1089#1095#1077#1090#1072
  ClientHeight = 377
  ClientWidth = 583
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 40
    Width = 583
    Height = 44
    Align = alTop
    TabOrder = 0
    object Label7: TLabel
      Left = 8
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
      Left = 229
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
    object RxDBLookupCombo3: TRxDBLookupCombo
      Left = 61
      Top = 10
      Width = 141
      Height = 23
      DropDownCount = 8
      DataField = 'MonthLC'
      DataSource = DataProject_ptp.dsTPReCulcKoef
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object RxDBCalcEdit1: TRxDBCalcEdit
      Left = 267
      Top = 10
      Width = 65
      Height = 20
      DataField = 'YearNo'
      DataSource = DataProject_ptp.dsTPReCulcKoef
      DecimalPlaces = 0
      DisplayFormat = '0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ButtonWidth = 0
      MaxValue = 2020.000000000000000000
      MinValue = 2000.000000000000000000
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
      ZeroEmpty = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 84
    Width = 583
    Height = 293
    Align = alClient
    TabOrder = 1
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 581
      Height = 291
      Align = alClient
      DataSource = DataProject_ptp.dsTPReCulcKoefDetail
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = aEditExecute
      OnKeyDown = DBGridEh1KeyDown
      OnKeyPress = DBGridEh1KeyPress
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'Number'
          Footers = <>
          Title.Caption = #8470
          Title.TitleButton = True
          Width = 54
        end
        item
          EditButtons = <>
          FieldName = 'NameTovar'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1085#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
          Title.TitleButton = True
          Width = 275
        end
        item
          EditButtons = <>
          FieldName = 'CompanyName'
          Footers = <>
          ReadOnly = True
          Title.Caption = #1073#1088#1077#1085#1076
          Title.TitleButton = True
          Width = 125
        end
        item
          EditButtons = <>
          FieldName = 'ReCulcKoef'
          Footers = <>
          Title.Caption = #1082#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090
          Width = 84
        end>
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 583
    Height = 40
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 67
    Caption = 'ToolBar1'
    Images = DataProject.ImageListForForms
    ShowCaptions = True
    TabOrder = 2
    object ToolButton1: TToolButton
      Left = 0
      Top = 2
      Action = aAdd
    end
    object ToolButton5: TToolButton
      Left = 67
      Top = 2
      Action = aFillTovar
    end
    object ToolButton8: TToolButton
      Left = 134
      Top = 2
      Action = aFillCompany
    end
    object ToolButton6: TToolButton
      Left = 201
      Top = 2
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 209
      Top = 2
      Action = aEdit
    end
    object ToolButton3: TToolButton
      Left = 276
      Top = 2
      Action = aDel
    end
    object ToolButton7: TToolButton
      Left = 343
      Top = 2
      Width = 8
      Caption = 'ToolButton7'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 351
      Top = 2
      Action = aExit
    end
  end
  object ActionList1: TActionList
    Images = DataProject.ImageListForForms
    Left = 104
    Top = 88
    object aAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 0
      ShortCut = 45
      OnExecute = aAddExecute
    end
    object aEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 1
      ShortCut = 115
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
    object aFillTovar: TAction
      Caption = #1042#1089#1077' '#1090#1086#1074#1072#1088#1099
      Hint = #1047#1072#1087#1086#1083#1085#1080#1090#1100' '#1087#1086' '#1085#1086#1084#1077#1085#1082#1083#1072#1090#1091#1088#1077
      ImageIndex = 8
      ShortCut = 16449
      OnExecute = aFillTovarExecute
    end
    object aFillCompany: TAction
      Caption = #1042#1089#1077' '#1073#1088#1101#1085#1076#1099
      Hint = #1047#1072#1087#1086#1083#1085#1077#1085#1080#1077' '#1087#1086' '#1073#1088#1077#1085#1076#1072#1084
      ImageIndex = 7
      ShortCut = 16455
      OnExecute = aFillCompanyExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N1: TMenuItem
      Action = aAdd
    end
    object N10: TMenuItem
      Action = aFillTovar
    end
    object aFillCompany1: TMenuItem
      Action = aFillCompany
    end
    object N9: TMenuItem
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
    object N5: TMenuItem
      Action = aExit
    end
  end
end
