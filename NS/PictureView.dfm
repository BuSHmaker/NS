object fmPicture: TfmPicture
  Left = 222
  Top = 154
  Width = 544
  Height = 375
  Caption = 'Фото'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 536
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 532
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 519
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object Label1: TLabel
        Left = 0
        Top = 0
        Width = 91
        Height = 22
        Alignment = taCenter
        Caption = 'Высота картинки:'
        Layout = tlCenter
        Visible = False
      end
      object SpinEdit1: TSpinEdit
        Left = 91
        Top = 0
        Width = 56
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 0
        Value = 175
        Visible = False
        OnChange = SpinEdit1Change
      end
      object ToolButton1: TToolButton
        Left = 147
        Top = 0
        Action = aExit
        AutoSize = True
        Wrap = True
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 28
    Width = 536
    Height = 320
    HorzScrollBar.Tracking = True
    VertScrollBar.Tracking = True
    Align = alClient
    TabOrder = 1
    object pbPic: TPaintBox
      Left = 0
      Top = 0
      Width = 532
      Height = 316
      Align = alClient
      OnClick = pbPicClick
      OnMouseDown = pbPicMouseDown
      OnPaint = pbPicPaint
    end
  end
  object ActionList: TActionList
    Images = dmDataModule.ImageList1
    Left = 483
    Top = 60
    object aExit: TAction
      Caption = 'Выход'
      ImageIndex = 2
      ShortCut = 16474
      OnExecute = aExitExecute
    end
  end
end
