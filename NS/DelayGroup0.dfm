object fmDelayGroup: TfmDelayGroup
  Left = 71
  Top = 176
  Width = 574
  Height = 375
  Caption = #1043#1088#1091#1087#1087#1099' '#1086#1090#1089#1088#1086#1095#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 29
    Width = 566
    Height = 313
    Align = alClient
    DataSource = dmDataModule.dsDelayGroup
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
        Expanded = False
        FieldName = 'DelayNo'
        Title.Caption = #1043#1088#1091#1087#1087#1072
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DelayName'
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1075#1088#1091#1087#1087#1099
        Width = 252
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DefaultDayDelayBank'
        Title.Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1073#1072#1085#1082
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DefaultDayDelayKASSA'
        Title.Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1082#1072#1089#1089#1072
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 566
    Height = 29
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 562
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 549
      Height = 25
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acIns
      end
      object ToolButton3: TToolButton
        Left = 23
        Top = 0
        Action = acDel
      end
      object ToolButton1: TToolButton
        Left = 46
        Top = 0
        Action = acExit
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 280
    Top = 176
    object acExit: TAction
      Caption = 'acExit'
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acIns: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 41
      ShortCut = 45
      OnExecute = acInsExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 40
      ShortCut = 46
      OnExecute = acDelExecute
    end
  end
end
