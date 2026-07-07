object fmCompany: TfmCompany
  Left = 88
  Top = 184
  ActiveControl = RxDBGrid1
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
  ClientHeight = 516
  ClientWidth = 712
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 712
    Height = 488
    Align = alClient
    DataSource = dmDataModule.dsCompany
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'CompanyNo'
        Title.Caption = #1050#1086#1076
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 247
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OrderColn'
        Title.Caption = #1055#1088#1072#1081#1089
        Width = 52
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyGroupName'
        Title.Caption = #1043#1088#1091#1087#1087#1072
        Width = 170
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 712
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 708
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 695
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acUP
        ImageIndex = 20
      end
      object ToolButton2: TToolButton
        Left = 23
        Top = 0
        Action = acUP
      end
      object ToolButton3: TToolButton
        Left = 46
        Top = 0
        Action = acOk
      end
      object ToolButton4: TToolButton
        Left = 69
        Top = 0
        Action = acExit
      end
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 312
    Top = 88
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 213
    Top = 87
    object acUP: TAction
      Caption = 'acUP'
      Hint = #1055#1077#1088#1077#1076#1074#1080#1085#1091#1090#1100' '#1085#1072' '#1089#1090#1088#1086#1095#1082#1091' '#1074#1074#1077#1088#1093' '#1074' '#1087#1088#1072#1081#1089'-'#1083#1080#1089#1090#1077
      ImageIndex = 21
      OnExecute = acUPExecute
    end
    object acDown: TAction
      Caption = 'acDown'
      Hint = #1055#1077#1088#1077#1076#1074#1080#1085#1091#1090#1100' '#1085#1072' '#1089#1090#1088#1086#1095#1082#1091' '#1074#1085#1080#1079' '#1074' '#1087#1088#1072#1081#1089'-'#1083#1080#1089#1090#1077
      ImageIndex = 20
      OnExecute = acDownExecute
    end
    object acExit: TAction
      Caption = 'acExit'
      Hint = #1042#1099#1093#1086#1076'('#1054#1090#1084#1077#1085#1072')'
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acOk: TAction
      Caption = 'acOk'
      Hint = #1054#1050
      ImageIndex = 15
      OnExecute = acOkExecute
    end
  end
end
