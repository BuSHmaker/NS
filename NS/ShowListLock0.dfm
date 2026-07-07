object fmShowListLock: TfmShowListLock
  Left = 188
  Top = 129
  Width = 724
  Height = 332
  Caption = #1041#1083#1086#1082#1080#1088#1086#1074#1082#1080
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 716
    Height = 298
    Align = alClient
    TabOrder = 0
    object RxDBGrid1: TRxDBGrid
      Left = 1
      Top = 43
      Width = 714
      Height = 254
      Align = alClient
      DataSource = dsListLock
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDrawColumnCell = RxDBGrid1DrawColumnCell
      Columns = <
        item
          Expanded = False
          FieldName = 'mdListLockMessage'
          Title.Caption = #1054#1087#1080#1089#1072#1085#1080#1077' '#1073#1083#1086#1082#1080#1088#1086#1074#1082#1080
          Width = 656
          Visible = True
        end
        item
          Expanded = False
          Width = 28
          Visible = True
        end>
    end
    object CoolBar1: TCoolBar
      Left = 1
      Top = 1
      Width = 714
      Height = 42
      AutoSize = True
      Bands = <
        item
          Control = ToolBar1
          ImageIndex = -1
          MinHeight = 38
          Width = 710
        end>
      object ToolBar1: TToolBar
        Left = 9
        Top = 0
        Width = 697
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
  end
  object mdListLock: TRxMemoryData
    FieldDefs = <
      item
        Name = 'mdListLockMessage'
        DataType = ftString
        Size = 250
      end
      item
        Name = 'mdListLockLock'
        DataType = ftBoolean
      end>
    Left = 352
    Top = 160
    object mdListLockmdListLockMessage: TStringField
      FieldName = 'mdListLockMessage'
      Size = 250
    end
    object mdListLockmdListLockLock: TBooleanField
      FieldName = 'mdListLockLock'
    end
  end
  object dsListLock: TDataSource
    DataSet = mdListLock
    Left = 288
    Top = 160
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 512
    Top = 144
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
  end
end
