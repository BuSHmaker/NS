object fmSelectTovar: TfmSelectTovar
  Left = 69
  Top = 194
  Width = 790
  Height = 471
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1090#1086#1074#1072#1088#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 782
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 778
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 765
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      DesignSize = (
        765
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
      object ToolButton1: TToolButton
        Left = 441
        Top = 0
        Action = acRefresh
      end
      object ToolButton4: TToolButton
        Left = 464
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 472
        Top = 0
        Action = acSelect
      end
      object ToolButton3: TToolButton
        Left = 495
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 28
    Width = 782
    Height = 410
    Align = alClient
    DataSource = dsSelectTovar
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghDialogFind]
    PopupMenu = PopupMenu1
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
        FieldName = 'NameTovar'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 380
      end
      item
        EditButtons = <>
        FieldName = 'BarCode'
        Footers = <>
        Title.Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
        Title.TitleButton = True
        Width = 120
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Title.TitleButton = True
        Width = 140
      end
      item
        EditButtons = <>
        FieldName = 'VidName'
        Footers = <>
        Title.Caption = #1042#1080#1076
        Title.TitleButton = True
        Width = 145
      end
      item
        EditButtons = <>
        FieldName = 'EdIzm'
        Footers = <>
        Title.Caption = #1045#1076'.'#1080#1079#1084'.'
        Title.TitleButton = True
        Width = 52
      end
      item
        EditButtons = <>
        FieldName = 'KolPerPak'
        Footers = <>
        Title.Caption = #1050'-'#1074#1086' '#1074' '#1103#1096'.'
        Title.TitleButton = True
        Width = 69
      end
      item
        EditButtons = <>
        FieldName = 'Liters'
        Footers = <>
        Title.Caption = #1051#1080#1090#1088
        Title.TitleButton = True
        Width = 40
      end
      item
        EditButtons = <>
        FieldName = 'Sertificat'
        Footers = <>
        Title.Caption = #1057#1077#1088#1090#1080#1092#1080#1082#1072#1090
        Title.TitleButton = True
        Width = 110
      end
      item
        EditButtons = <>
        FieldName = 'PointName'
        Footers = <>
        Title.Caption = #1060#1080#1083#1080#1072#1083
        Title.TitleButton = True
        Width = 71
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
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 440
    Top = 104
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
    object acFilterAll: TAction
      Caption = #1042#1089#1077' '#1090#1086#1074#1072#1088#1099
      ShortCut = 16449
      OnExecute = acFilterAllExecute
    end
    object acFilterBuyOnly: TAction
      Caption = #1058#1086#1074#1072#1088' '#1073#1077#1079' '#1087#1086#1084#1077#1090#1082#1080' "'#1042#1088#1077#1084#1077#1085#1085#1086' '#1085#1077' '#1087#1088#1086#1076#1072#1077#1090#1089#1103'"'
      Enabled = False
      ShortCut = 16450
      OnExecute = acFilterBuyOnlyExecute
    end
    object acFilterNotBuyOnly: TAction
      Caption = #1058#1086#1074#1072#1088' c '#1087#1086#1084#1077#1090#1082#1086#1081' "'#1042#1088#1077#1084#1077#1085#1085#1086' '#1085#1077' '#1087#1088#1086#1076#1072#1077#1090#1089#1103'"'
      Enabled = False
      ShortCut = 16462
      OnExecute = acFilterNotBuyOnlyExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 328
    Top = 96
    object N2: TMenuItem
      Action = acSelect
    end
    object N1: TMenuItem
      Action = acRefresh
    end
    object N4: TMenuItem
      Caption = #1060#1080#1083#1100#1090#1088#1099
      object N5: TMenuItem
        Action = acFilterAll
      end
      object N6: TMenuItem
        Action = acFilterBuyOnly
      end
      object c1: TMenuItem
        Action = acFilterNotBuyOnly
      end
    end
    object N3: TMenuItem
      Action = acExit
    end
  end
  object dsSelectTovar: TDataSource
    DataSet = spSelectTovar
    Left = 168
    Top = 56
  end
  object spSelectTovar: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectTovar'
    Left = 248
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Where'
        ParamType = ptInput
        Value = '0=0'
      end>
    object spSelectTovarPointName: TStringField
      FieldName = 'PointName'
      Origin = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spSelectTovarPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = '#Tmp.PointNo'
    end
    object spSelectTovarBarCode: TStringField
      FieldName = 'BarCode'
      Origin = '#Tmp.BarCode'
      FixedChar = True
      Size = 30
    end
    object spSelectTovarVidName: TStringField
      FieldName = 'VidName'
      Origin = '#Tmp.VidName'
      FixedChar = True
      Size = 30
    end
    object spSelectTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = '#Tmp.NameTovar'
      FixedChar = True
      Size = 50
    end
    object spSelectTovarEdIzm: TStringField
      FieldName = 'EdIzm'
      Origin = '#Tmp.EdIzm'
      FixedChar = True
      Size = 5
    end
    object spSelectTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = '#Tmp.CompanyName'
      FixedChar = True
    end
    object spSelectTovarKolPerPak: TSmallintField
      FieldName = 'KolPerPak'
      Origin = '#tmp.KolPerPak'
    end
    object spSelectTovarLiters: TBCDField
      FieldName = 'Liters'
      Origin = '#Tmp.Liters'
      Precision = 18
      Size = 3
    end
    object spSelectTovarSertificat: TStringField
      FieldName = 'Sertificat'
      Origin = '#Tmp.Sertificat'
      FixedChar = True
      Size = 60
    end
    object spSelectTovarNotBuy: TBooleanField
      FieldName = 'NotBuy'
    end
  end
end
