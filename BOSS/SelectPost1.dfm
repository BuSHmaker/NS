object fmSelectPost1: TfmSelectPost1
  Left = 34
  Top = 199
  Width = 947
  Height = 480
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1087#1072#1088#1090#1085#1077#1088#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 939
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 935
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 922
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      DesignSize = (
        922
        22)
      object cbePoints: TComboEdit
        Left = 0
        Top = 0
        Width = 441
        Height = 22
        Hint = #1058#1080#1087#1099' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        Text = 'cbePoints'
      end
      object ToolButton3: TToolButton
        Left = 441
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 449
        Top = 0
        Action = acRefresh
      end
      object ToolButton1: TToolButton
        Left = 472
        Top = 0
        Action = acSelect
      end
      object ToolButton2: TToolButton
        Left = 495
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 28
    Width = 939
    Height = 419
    Align = alClient
    DataSource = dsSelectPost
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'OKPO'
        Footers = <>
        Title.Caption = #1054#1050#1055#1054
        Title.TitleButton = True
        Width = 90
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 301
      end
      item
        EditButtons = <>
        FieldName = 'NameLong'
        Footers = <>
        Title.Caption = #1055#1086#1083#1085#1086#1077' '#1085#1072#1079#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 500
      end
      item
        EditButtons = <>
        FieldName = 'PointName'
        Footers = <>
        Title.Caption = #1060#1080#1083#1080#1072#1083
        Title.TitleButton = True
        Width = 110
      end>
  end
  object clbPoints: TCheckListBox
    Left = 79
    Top = 177
    Width = 168
    Height = 139
    ItemHeight = 17
    TabOrder = 2
    Visible = False
  end
  object dsSelectPost: TDataSource
    DataSet = dmDataModule.spSelectPost
    Left = 144
    Top = 88
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 440
    Top = 208
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acSelect: TAction
      Caption = #1042#1099#1073#1086#1088
      ImageIndex = 15
      ShortCut = 13
      OnExecute = acSelectExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 20
      ShortCut = 16466
      OnExecute = acRefreshExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 360
    Top = 128
    object N1: TMenuItem
      Action = acRefresh
    end
    object N2: TMenuItem
      Action = acSelect
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Action = acExit
    end
  end
end
