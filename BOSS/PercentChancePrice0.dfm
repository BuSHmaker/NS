object fmPercentChancePrice: TfmPercentChancePrice
  Left = 316
  Top = 198
  Width = 696
  Height = 480
  Caption = #1055#1088#1086#1094#1077#1085#1090' '#1080#1079#1084#1077#1085#1077#1085#1080#1103' '#1094#1077#1085#1099' '#1087#1088#1080' '#1087#1077#1088#1077#1084#1077#1097#1077#1085#1080#1080' '#1089' '#1092#1080#1083#1080#1072#1083#1072' '#1085#1072' '#1092#1080#1083#1080#1072#1083
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 684
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 671
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object chCBPoints: TcxCheckComboBox
        Left = 0
        Top = 0
        Properties.Delimiter = ','
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.ClearKey = 189
        Properties.Items = <
          item
            Description = 'd'
            ShortDescription = 'dd'
          end>
        TabOrder = 0
        Width = 425
      end
      object ToolButton1: TToolButton
        Left = 425
        Top = 0
        Action = acRefresh
      end
      object ToolButton5: TToolButton
        Left = 448
        Top = 0
        Action = acChoice
      end
      object ToolButton3: TToolButton
        Left = 471
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 479
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 28
    Width = 688
    Height = 418
    Align = alClient
    DataSource = dsPointToPointPercent
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = DBGridEh1DblClick
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 600
    Top = 144
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 20
      ShortCut = 16466
      OnExecute = acRefreshExecute
    end
    object acPrint: TAction
      Caption = 'acPrint'
      ImageIndex = 0
      ShortCut = 16464
    end
    object acChoice: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 7
      ShortCut = 13
      OnExecute = acChoiceExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 440
    Top = 176
    object N1: TMenuItem
      Action = acRefresh
    end
    object acPrint1: TMenuItem
      Action = acPrint
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Action = acExit
    end
  end
  object spPointToPointPercent: TStoredProc
    AfterOpen = spPointToPointPercentAfterOpen
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PointToPointPercent'
    Left = 240
    Top = 136
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
      end>
  end
  object dsPointToPointPercent: TDataSource
    DataSet = spPointToPointPercent
    Left = 312
    Top = 112
  end
end
