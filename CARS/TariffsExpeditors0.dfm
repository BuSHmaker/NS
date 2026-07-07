object fmTariffsExpeditors: TfmTariffsExpeditors
  Left = 320
  Top = 285
  Width = 628
  Height = 449
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 620
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 616
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 603
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 65
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Caption = 'ToolButton1'
        ImageIndex = 0
      end
      object ToolButton3: TToolButton
        Left = 65
        Top = 0
        Width = 16
        Caption = 'ToolButton3'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 81
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh: TDBGridEh
    Left = 0
    Top = 42
    Width = 620
    Height = 373
    Align = alClient
    DataSource = dsShowTariffsExpeditors
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 552
    Top = 200
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object Action2: TAction
      Caption = 'Action2'
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 512
    Top = 128
    object N1: TMenuItem
      Action = acExit
    end
  end
  object spShowTariffsExpeditors: TStoredProc
    AfterOpen = spShowTariffsExpeditorsAfterOpen
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ShowTariffsExpeditors'
    Left = 304
    Top = 144
  end
  object dsShowTariffsExpeditors: TDataSource
    DataSet = spShowTariffsExpeditors
    Left = 176
    Top = 152
  end
end
