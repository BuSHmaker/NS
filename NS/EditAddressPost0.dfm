object fmEditAddressPost: TfmEditAddressPost
  Left = 124
  Top = 247
  BorderStyle = bsDialog
  Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1090#1086#1095#1082#1080
  ClientHeight = 448
  ClientWidth = 784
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
  object RxDBGrid1: TDBGridEh
    Left = 0
    Top = 28
    Width = 784
    Height = 401
    Align = alClient
    AutoFitColWidths = True
    DataSource = fmPost.dsAddressPost
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        EditButtons = <>
        FieldName = 'AddressNo'
        Footers = <>
        Title.Caption = #8470
        Width = 33
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 360
      end
      item
        EditButtons = <>
        FieldName = 'RegionName'
        Footers = <>
        Title.Caption = #1056#1072#1081#1086#1085
        Width = 79
      end
      item
        EditButtons = <>
        FieldName = 'WorkTime'
        Footers = <>
        Title.Caption = #1042#1088#1077#1084#1103' '#1088#1072#1073#1086#1090#1099
        Width = 181
      end
      item
        EditButtons = <>
        FieldName = 'NotWork'
        Footers = <>
        Title.Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
        Width = 86
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 784
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 780
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 767
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acOK
      end
      object ToolButton1: TToolButton
        Left = 23
        Top = 0
        Action = acClose
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 429
    Width = 784
    Height = 19
    Panels = <>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 100
    Top = 88
    object acCopyAddressPost: TAction
      Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1090#1100
      OnExecute = acCopyAddressPostExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelExecute
    end
    object acClose: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acCloseExecute
    end
    object acOK: TAction
      Caption = 'acOK'
      ImageIndex = 15
      OnExecute = acOKExecute
    end
    object acIns: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acInsExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 192
    Top = 96
    object N3: TMenuItem
      Action = acIns
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDel
      ShortCut = 46
    end
    object N1: TMenuItem
      Action = acCopyAddressPost
    end
  end
end
