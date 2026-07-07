object fmContracts: TfmContracts
  Left = 234
  Top = 110
  Width = 531
  Height = 480
  Caption = #1044#1086#1075#1086#1074#1086#1088#1072' '#1079#1072#1082#1091#1087#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 523
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 519
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 506
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 427
    Width = 523
    Height = 19
    Panels = <>
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 523
    Height = 385
    Align = alClient
    DataSource = dsSelectContracts
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 128
    Top = 104
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object Action2: TAction
      Caption = 'Action2'
    end
    object Action3: TAction
      Caption = 'Action3'
    end
    object Action4: TAction
      Caption = 'Action4'
    end
    object Action5: TAction
      Caption = 'Action5'
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 104
    Top = 192
  end
  object dsSelectContracts: TDataSource
    DataSet = spSelectContracts
    Left = 232
    Top = 160
  end
  object spSelectContracts: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectContracts'
    Left = 288
    Top = 80
  end
end
